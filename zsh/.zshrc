HISTSIZE=10000
SAVEHIST=10000
HIST_STAMPS="yyyy-mm-dd"

setopt APPEND_HISTORY
setopt EXTENDED_HISTORY
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_IGNORE_DUPS # ignore duplication command history list
setopt HIST_IGNORE_SPACE
setopt HIST_VERIFY
setopt INC_APPEND_HISTORY
setopt SHARE_HISTORY # share command history data


# Antigen
zsh_plugins=${ZDOTDIR:-~}/.zsh_plugins

[[ -f ${zsh_plugins}.txt ]] || touch ${zsh_plugins}.txt

fpath=(${ZDOTDIR:-~}/.antidote/functions $fpath)
autoload -Uz antidote

autoload -Uz compinit
compinit

if [[ ! ${zsh_plugins}.zsh -nt ${zsh_plugins}.txt ]]; then
  antidote bundle <${zsh_plugins}.txt >|${zsh_plugins}.zsh
fi

source ${zsh_plugins}.zsh

# Editor configuration
export EDITOR='vim'

# Path configuration
export PATH="$HOME/.local/bin:$PATH"
export PATH=$PATH:/usr/local/go/bin

# Tool initialization
eval "$(starship init zsh)"
eval "$(atuin init zsh)"
eval "$(zoxide init zsh)"

# Aliases - Modern alternatives
if command -v eza &> /dev/null; then
	alias ls="eza"
	alias la="eza -la --icons"
	alias ll="eza -l --icons"
	alias lt="eza -T --icons"
fi

if command -v bat &> /dev/null; then 
	alias cat="bat"
elif command -v batcat &> /dev/null; then
	alias bat="batcat"
	alias cat="batcat"
fi

if ! command -v fd &> /dev/null && command -v fdfind &> /dev/null; then
	alias fd="fdfind"
fi

if command -v z &> /dev/null; then 
	alias cd="z"
fi

alias activate="source .venv/bin/activate"

# Vite+ bin (https://viteplus.dev)
[[ -f "$HOME/.vite-plus/env" ]] && . "$HOME/.vite-plus/env"

# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/han/.lmstudio/bin"
# End of LM Studio CLI section


# opencode
export PATH="$PATH:/Users/han/.opencode/bin"

# mise
eval "$(mise activate zsh)"
