# If you come from bash you might have to change your $PATH.
export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# ==============================================================================
# 0. APPLE SILICON PATH ENVIRONMENT
# ==============================================================================
# Explicitly define Homebrew prefix for Apple Silicon M-series Macs
export HOMEBREW_PREFIX="/opt/homebrew"
export PATH="$HOMEBREW_PREFIX/bin:$HOMEBREW_PREFIX/sbin:$PATH"

export PATH="$HOMEBREW_PREFIX/share/google-cloud-sdk/bin:$PATH"

# ==============================================================================
# 1. ZINIT BOOTSTRAP & CORE SETUP
# ==============================================================================
# Set the directory to store zinit and plugins
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

# Download Zinit, if it's not there yet
[ ! -d $ZINIT_HOME ] && mkdir -p "$(dirname $ZINIT_HOME)"
[ ! -d $ZINIT_HOME/.git ] && git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"

# source/Load zinit
source "${ZINIT_HOME}/zinit.zsh"

# ==============================================================================
# 2. OH-MY-ZSH CORE CONFIGURATION (Must load before custom completion binds)
# ==============================================================================
zstyle ':omz:plugins:oh-my-zsh' skip-compinit yes

export ZSH="$HOME/.oh-my-zsh"
#ZSH_THEME="robbyrussell"
#ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )
#CASE_SENSITIVE="true"
#HYPHEN_INSENSITIVE="true"

#zstyle ':omz:update' mode disabled
#zstyle ':omz:update' frequency 13
#DISABLE_MAGIC_FUNCTIONS="true"
#DISABLE_LS_COLORS="true"
#DISABLE_AUTO_TITLE="true"
#ENABLE_CORRECTION="true"
#COMPLETION_WAITING_DOTS="true"
#DISABLE_UNTRACKED_FILES_DIRTY="true"
#HIST_STAMPS="mm/dd/yyyy"

bindkey '^p' history-search-backward
bindkey '^n' history-search-forward


HIST_SIZE=5000
HIST_FILE=~/.zsh_history
SAVEHIST=$HIST_SIZE
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups


plugins=(git)

# Source Oh My Zsh core libraries here so it doesn't break FZF keybindings later
source $ZSH/oh-my-zsh.sh

# ==============================================================================
# 3. FZF ENGINE & DESIGN VARIABLES
# ==============================================================================
# --- 1. SET FD AS DEFAULT SEARCH ENGINES ---
# Tells fzf to use fd for raw searches, respecting .gitignore and including hidden files
export FZF_DEFAULT_COMMAND="fd --type f --strip-cwd-prefix --hidden --exclude .git"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd --type d --strip-cwd-prefix --hidden --exclude .git"


# --- 2. DEFINE THE CATPPUCCIN MOCHA THEME FOR FZF ---
# Official color mappings directly from catppuccin/fzf github
export FZF_DEFAULT_OPTS="
  --color=bg+:#313244,bg:#1e1e2e,spinner:#f5e0dc,hl:#f38ba8 \
  --color=fg:#cdd6f4,fg+:#cdd6f4,info:#cba6f7 \
  --color=header:#f38ba8,marker:#b4befe,pointer:#f5e0dc,prompt:#cba6f7 \
  --color=hl+:#f38ba8 \
  --inline-info \
  --layout=reverse \
  --height=45% \
  --border \
  --prompt='❯ '
"

# --- 3. INTEGRATE BAT SYNTAX HIGHLIGHTING INTO PREVIEWS ---
# Ctrl+T (File Finder): Shows an interactive code preview using bat
export FZF_CTRL_T_OPTS="
  --preview 'bat --style=numbers --color=always --theme=\"Catppuccin Mocha\" --line-range :500 {}'
"

# Ctrl+R (History Finder): Cleans numbers, provides a minimalist layout
export FZF_CTRL_R_OPTS="
  --with-nth=2.. \
  --preview 'echo {}' \
  --preview-window=down:3:hidden:wrap \
  --bind 'ctrl-/:toggle-preview'
"

# Alt+C (Directory Finder): Previews directories using a tree layout
export FZF_ALT_C_OPTS="
  --preview 'fd --max-depth 2 . {} | head -50'
"

#export FZF_ALT_C_OPTS="--preview 'tree -C {} | head -50'"
# Initialize FZF core integration (Replaces your redundant double-loading)
eval "$(fzf --zsh)"

# Add in zsh plugins
zinit light zsh-users/zsh-completions
zinit snippet OMZP::git
zinit snippet OMZP::aws
zinit snippet OMZP::kubectl
zinit snippet OMZP::kubectx

# # --- CUSTOM INTERACTIVE CODE GREP SHORTCUT (Ctrl+G) ---
# # Interactive ripgrep utility that preserves your Catppuccin layout styling
# fzf-ripgrep-widget() {
#   local rg_command="rg --column --line-number --no-heading --color=always --smart-case --hidden --glob '!.git/'"
#
#   # Extracts existing FZF_DEFAULT_OPTS but switches to a 60% side-split preview layout
#   local selected=$(
#     FZF_DEFAULT_COMMAND="$rg_command ''" \
#     fzf --ansi \
#         --disabled \
#         --query "$BUFFER" \
#         --bind "change:reload:$rg_command {q} || true" \
#         # --delimiter ':' \
#         --preview 'bat --style=numbers --color=always --theme="Catppuccin Mocha" --highlight-line {2} {1} 2>/dev/null || cat {1}' \
#         --preview-window "right:60%:wrap"
#   )
#
#   # If a file and text match line was selected, extract the file name 
#   if [ -n "$selected" ]; then
#     local file_path=$(echo "$selected" | cut -d':' -f1)
#     LBUFFER="${LBUFFER}${file_path}"
#   fi
#
#   zle reset-prompt
# }
#
# # Register and bind the widget to Ctrl+G
# zle -N fzf-ripgrep-widget
# bindkey '^G' fzf-ripgrep-widget

# ==============================================================================
# 4. INITIALIZE COMPLETION SYSTEM
# ==============================================================================
autoload -Uz compinit && compinit

# Force case-insensitive matching for all completions (e.g. deve matches Deve)
#zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

zinit cdclear -q
zinit cdreplay -q

# ==============================================================================
# 5. INTERACTIVE PLUGINS (MUST be loaded AFTER compinit)
# ==============================================================================
zinit light Aloxaf/fzf-tab

# Force fzf-tab to utilize exact-matching over loose fuzzy-matching
zstyle ':fzf-tab:*' fzf-flags --exact

zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'

zinit light zsh-users/zsh-autosuggestions
zinit light zsh-users/zsh-syntax-highlighting

# ==============================================================================
# 6. STARSHIP PROMPT SETUP
# ==============================================================================
# Load starship theme
# line 1: `starship` binary as command, from github release
# line 2: starship setup at clone(create init.zsh, completion)
# line 3: pull behavior same as clone, source init.zsh
zinit ice as"command" from"gh-r" \
          atclone"./starship init zsh > init.zsh; ./starship completions zsh > _starship" \
          atpull"%atclone" src"init.zsh"
zinit light starship/starship

# ==============================================================================
# 7. USER CONFIGURATION, ENVS & TOOLS
# ==============================================================================
#export STARSHIP_CONFIG="$HOME/.config/starship.toml"
#export MANPATH="/usr/local/man:$MANPATH"
#export LANG=en_US.UTF-8

#if [[ -n $SSH_CONNECTION ]]; then
#    export EDITOR='vim'
#else
#    export EDITOR='nvim'
#fi

#export ARCHFLAGS="-arch $(uname -m)"

# Initialize zoxide
#eval "$(zoxide init --cmd cd zsh)"


# zstyle ':omz:plugins:oh-my-zsh' skip-compinit yes

# Path to your Oh My Zsh installation.
#export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
# ZSH_THEME="robbyrussell"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
#plugins=(git)

#source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# Git Delta Aliases
# alias gd="git diff"
# alias gds="git diff --staged"
# alias gl="git log --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit"

# ==============================================================================
# 6. ENVIRONMENTS, VERSION MANAGERS & TOOLS
# ==============================================================================
export NVM_DIR="$HOME/.nvm"
[ -s "$HOMEBREW_PREFIX/opt/nvm/nvm.sh" ] && \. "$HOMEBREW_PREFIX/opt/nvm/nvm.sh"
[ -s "$HOMEBREW_PREFIX/opt/nvm/etc/bash_completion.d/nvm" ] && \. "$HOMEBREW_PREFIX/opt/nvm/etc/bash_completion.d/nvm"

# opencode
export PATH=/Users/mario/.opencode/bin:$PATH

# Node Virtual Environment Wrapper for pnpm
nodeenv() {
    if [ -z "$1" ]; then
        echo "❌ Please provide an environment name. Usage: nodeenv my-env-name"
        return 1
    fi

    local ENV_DIR="$HOME/.node_envs/$1"

    # Create the central module directory if it doesn't exist
    mkdir -p "$ENV_DIR"

    # Inject the redirection rule into the local project
    echo "modules-dir=$ENV_DIR" > .npmrc

    echo "✅ Project isolated! Dependencies will now install to: $ENV_DIR"
}

# Delete the isolated node environment and local configuration
rmenv() {
    if [ -f .npmrc ] && grep -q "modules-dir=" .npmrc; then
        # Extract the path from .npmrc
        local ENV_DIR=$(grep "modules-dir=" .npmrc | cut -d'=' -f2)

        # Expand tilde ~ to full home path if present
        ENV_DIR="${ENV_DIR/#\~/$HOME}"

        # Remove the external directory and local .npmrc
        rm -rf "$ENV_DIR"
        rm .npmrc
        echo "🗑️ Removed environment directory and .npmrc file."
    else
        echo "❌ No nodeenv environment configuration found in this directory."
    fi
}


# Pyenv Setup (Configured with correct M-series compilation flags)
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"

# Fallback compiler paths for building old Python versions on M5 ARM chips
export LDFLAGS="-L$HOMEBREW_PREFIX/opt/readline/lib -L$HOMEBREW_PREFIX/opt/openssl@3/lib"
export CPPFLAGS="-I$HOMEBREW_PREFIX/opt/readline/include -I$HOMEBREW_PREFIX/opt/openssl@3/include"
export PKG_CONFIG_PATH="$HOMEBREW_PREFIX/opt/readline/lib/pkgconfig:$HOMEBREW_PREFIX/opt/openssl@3/lib/pkgconfig"

# ==============================================================================
# 7. SDKMAN (CRITICAL: Strictly kept at the absolute end of the file)
# ==============================================================================
#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"


# pnpm
export PNPM_HOME="/Users/mario/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end

eval "$(zoxide init zsh --cmd z)"
alias j="__zoxide_zi"


export CLOUDSDK_PYTHON="/opt/homebrew/bin/python3"

alias glab='HTTPS_PROXY=http://127.0.0.1:8118 glab'

alias dotfiles="$HOMEBREW_PREFIX/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME"
