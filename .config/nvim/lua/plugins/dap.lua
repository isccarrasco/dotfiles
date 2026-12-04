return {
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "nvim-neotest/nvim-nio",
    },
    opts = function()
      local dap = require("dap")
      -- Reuse an existing source-code window or open a normal split.
      -- This prevents DAP from replacing protected windows such as
      -- the Neotest summary, which uses winfixbuf.
      dap.defaults.fallback.switchbuf = "useopen,split"

      -- Ensure the java adapter configuration table exists
      dap.configurations.java = dap.configurations.java or {}

      -- Define your microservices parameters
      local quarkus_services = {
        { name = "entity-mservice", port = 5005 },
        { name = "schema-mservice", port = 5006 },
        { name = "auth-mservice", port = 5008 },
      }

      for _, service in ipairs(quarkus_services) do
        local config_name = string.format("Debug: Attach to Quarkus (%s - Port %d)", service.name, service.port)

        local exists = false
        for _, cfg in ipairs(dap.configurations.java) do
          if cfg.name == config_name then
            exists = true
            break
          end
        end

        if not exists then
          table.insert(dap.configurations.java, {
            type = "java",
            request = "attach",
            name = config_name,
            hostName = "127.0.0.1",
            port = service.port,
            projectName = service.name,
          })
        end
      end
    end,
  },
  {
    "rcarriga/nvim-dap-ui",
    dependencies = {
      "nvim-neotest/nvim-nio",
    },
  },
}
