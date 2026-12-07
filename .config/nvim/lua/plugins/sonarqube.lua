local M = {}

local DEFAULT_SERVER_URL = "https://sonarqube.glideyoke.com"
local CONNECTION_ID = "glideyoke"
local TOKEN_FILE = vim.fn.stdpath("config") .. "/sonarqube-token"

local function trim(value)
  if not value then
    return nil
  end
  return (value:gsub("^%s+", ""):gsub("%s+$", ""))
end

local function file_exists(path)
  return (vim.uv or vim.loop).fs_stat(path) ~= nil
end

local function read_first_line(path)
  if not file_exists(path) then
    return nil
  end

  local handle = io.open(path, "r")
  if not handle then
    return nil
  end

  local line = handle:read("*l")
  handle:close()
  return trim(line)
end

local function git_root(path)
  local result = vim.system({ "git", "-C", path, "rev-parse", "--show-toplevel" }, { text = true }):wait()
  if result.code == 0 then
    return trim(result.stdout) or path
  end
  return path
end

local function normalized_url(url)
  return (tostring(url):gsub("/+$", ""))
end

local function token()
  local from_env = trim(vim.env.SONARQUBE_TOKEN)
  if from_env and from_env ~= "" then
    return from_env
  end

  return read_first_line(vim.env.SONARQUBE_TOKEN_FILE or TOKEN_FILE)
end

local function project_key_from(root)
  local from_env = trim(vim.env.SONARQUBE_PROJECT_KEY)
  if from_env and from_env ~= "" then
    return from_env
  end

  local from_dotfile = read_first_line(root .. "/.sonar-key")
  if from_dotfile and from_dotfile ~= "" then
    return from_dotfile
  end

  local properties = root .. "/sonar-project.properties"
  if file_exists(properties) then
    for _, line in ipairs(vim.fn.readfile(properties)) do
      local key = trim(line:match("^%s*sonar%.projectKey%s*=%s*(.-)%s*$"))
      if key and key ~= "" then
        return key
      end
    end
  end

  local shared = root .. "/.sonar-config.json"
  if file_exists(shared) then
    local ok, data = pcall(vim.json.decode, table.concat(vim.fn.readfile(shared), "\n"))
    if ok and type(data) == "table" and type(data.projects) == "table" then
      for _, entry in ipairs(data.projects) do
        if type(entry.projectKey) == "string" and entry.projectKey ~= "" then
          return entry.projectKey
        end
      end
    end
  end

  local binding = root .. "/.sonarlint/connectedMode.json"
  if file_exists(binding) then
    local ok, data = pcall(vim.json.decode, table.concat(vim.fn.readfile(binding), "\n"))
    if ok and type(data) == "table" and type(data.projectKey) == "string" and data.projectKey ~= "" then
      return data.projectKey
    end
  end

  return vim.fs.basename(root)
end

local function connected_settings(root)
  local user_token = token()
  if not user_token or user_token == "" then
    return nil
  end

  local server_url = trim(vim.env.SONARQUBE_URL) or DEFAULT_SERVER_URL
  local project_key = project_key_from(root)
  if not project_key or project_key == "" then
    return nil
  end

  return {
    sonarlint = {
      connectedMode = {
        connections = {
          sonarqube = {
            {
              connectionId = CONNECTION_ID,
              serverUrl = server_url,
            },
          },
        },
        project = {
          connectionId = CONNECTION_ID,
          projectKey = project_key,
        },
      },
    },
  },
    server_url,
    project_key
end

function M.setup()
  local extension_path = vim.fn.stdpath("data") .. "/mason/packages/sonarlint-language-server/extension"
  local server_jar = extension_path .. "/server/sonarlint-ls.jar"
  local java_bin = vim.fn.exepath("java")
  local node_bin = vim.fn.exepath("node")

  if java_bin == "" or not file_exists(server_jar) then
    vim.notify("SonarQube: java or sonarlint-ls.jar not found", vim.log.levels.WARN)
    return
  end

  local analyzers_dir = extension_path .. "/analyzers/"
  local candidate_analyzers = {
    -- TypeScript, JavaScript and React
    "sonarjs.jar",

    -- Java and Quarkus
    "sonarjava.jar",
    "sonarjavasymbolicexecution.jar",

    -- Python
    "sonarpython.jar",

    -- Supporting formats
    "sonarhtml.jar",
    "sonariac.jar",
    "sonartext.jar",
    "sonarxml.jar",
  }

  local cmd = { java_bin, "-jar", server_jar, "-stdio", "-analyzers" }
  for _, jar in ipairs(candidate_analyzers) do
    local full_path = analyzers_dir .. jar
    if file_exists(full_path) then
      table.insert(cmd, full_path)
    end
  end

  require("sonarqube").setup({
    -- This plugin runs SonarLint locally. Connected Mode is injected below as
    -- sonarlint.* settings, which is the layer SonarLint LS actually reads.
    lsp = {
      log_level = "OFF",
      cmd = cmd,
    },

    rules = {
      enabled = true,
    },

    csharp = { enabled = false },
    go = { enabled = false },
    html = { enabled = true },
    iac = { enabled = true },

    java = {
      enabled = true,
      await_jdtls = true,
    },

    javascript = {
      enabled = true,
      clientNodePath = node_bin ~= "" and node_bin or nil,
    },

    php = { enabled = false },
    python = { enabled = true },
    text = { enabled = true },
    xml = { enabled = true },
  })

  local server = require("sonarqube.lsp.server")
  local initial_root = git_root(vim.fn.getcwd())
  local initial_settings, initial_url = connected_settings(initial_root)
  local expected_url = normalized_url(initial_url or DEFAULT_SERVER_URL)

  if initial_settings then
    server.settings = vim.tbl_deep_extend("force", server.settings, initial_settings)
  end

  -- SonarLint LS 4.x asks the editor for the token instead of reading it from
  -- settings when using the modern connections.sonarqube schema.
  server.register_handler("sonarlint/getTokenForServer", function(_, request)
    local requested_url = type(request) == "table" and request[1] or request
    if normalized_url(requested_url) ~= expected_url then
      return ""
    end
    return token() or ""
  end)

  local last_connection_error
  server.register_handler("sonarlint/reportConnectionCheckResult", function(_, result)
    local payload = type(result) == "table" and (result[1] or result) or result
    if type(payload) ~= "table" then
      return
    end

    if payload.success then
      last_connection_error = nil
      return
    end

    local reason = payload.reason or "unknown error"
    if reason == last_connection_error then
      return
    end
    last_connection_error = reason
    vim.notify("SonarQube Connected Mode: " .. reason, vim.log.levels.ERROR)
  end)

  local original_on_attach = server.did_change_configuration
  server.did_change_configuration = function(client, bufnr)
    local root = git_root((client.config and client.config.root_dir) or vim.fn.getcwd())
    local settings, url = connected_settings(root)

    if settings then
      server.settings = vim.tbl_deep_extend("force", server.settings, settings)
      client.settings = server.settings
      expected_url = normalized_url(url)
    end

    original_on_attach(client, bufnr)
  end

  vim.api.nvim_create_user_command("SonarQubeConnectedMode", function()
    local root = git_root(vim.fn.getcwd())
    local _, server_url, project_key = connected_settings(root)
    local configured_token = token()

    vim.notify(
      table.concat({
        "SonarQube Connected Mode",
        "server: " .. (server_url or DEFAULT_SERVER_URL),
        "project: " .. (project_key or "<unresolved>"),
        "connection: " .. CONNECTION_ID,
        "token: " .. (configured_token and "configured" or "MISSING"),
      }, "\n"),
      vim.log.levels.INFO
    )
  end, {})
end

return {
  {
    "iamkarasik/sonarqube.nvim",
    event = "VeryLazy",
    dependencies = { "neovim/nvim-lspconfig" },
    config = M.setup,
  },
}
