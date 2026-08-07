# Powerlevel10k instant prompt. Keep this close to the top.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Homebrew
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

# Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"

DISABLE_MAGIC_FUNCTIONS="true"
COMPLETION_WAITING_DOTS="true"
HIST_STAMPS="yyyy-mm-dd"
ZSH_DISABLE_COMPFIX=true

# History
HISTFILE="$HOME/.zhistory"
HISTSIZE=20000
SAVEHIST=20000
setopt append_history
setopt share_history
setopt hist_ignore_all_dups
setopt hist_reduce_blanks
setopt hist_verify

# Completion style
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' menu no
zstyle ':omz:plugins:eza' 'git-status' yes
zstyle ':omz:plugins:eza' 'icons' yes
zstyle ':omz:plugins:eza' 'dirs-first' yes
zstyle ':omz:plugins:eza' 'header' yes

plugins=(
  git
  brew
  macos
  sudo
  copyfile
  copypath
  colored-man-pages
  fzf
  zoxide
  eza
  npm
  node
  python
  pip
  zsh-autosuggestions
  fzf-tab
  zsh-syntax-highlighting
)

source "$ZSH/oh-my-zsh.sh"

# Powerlevel10k prompt config.
[[ -f "$HOME/.p10k.zsh" ]] && source "$HOME/.p10k.zsh"

# Preferred tools
export EDITOR="nvim"
export VISUAL="nvim"
export PAGER="less"
export BAT_THEME="TwoDark"
export PATH="$HOME/.local/bin:$HOME/bin:$PATH"

# fzf defaults
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git --exclude node_modules --exclude .venv --exclude venv'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git --exclude node_modules --exclude .venv --exclude venv'
export FZF_DEFAULT_OPTS='--height 45% --layout=reverse --border --inline-info'
zstyle ':fzf-tab:*' fzf-command fzf
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza --tree --level=2 --color=always "$realpath" 2>/dev/null'
zstyle ':fzf-tab:complete:*' fzf-preview '[[ -d "$realpath" ]] && eza --tree --level=2 --color=always "$realpath" 2>/dev/null || bat --style=numbers --color=always --line-range=:200 "$realpath" 2>/dev/null'

# Aliases
alias vim="nvim"
alias vi="nvim"
alias cat="bat --paging=never"
alias grep="rg"
alias lg="lazygit"
alias g="git"
alias gs="git status --short --branch"
alias gcmsg="git commit -m"
alias gp="git push"
alias gl="git pull"
alias c="z"
alias ports="lsof -i -P -n | grep LISTEN"
alias path='echo $PATH | tr ":" "\n"'

# A compact tree view.
lt() {
  local depth="${1:-2}"
  eza --tree --level="$depth" --icons=auto --git --group-directories-first
}

# Create a directory and cd into it.
mkcd() {
  mkdir -p "$1" && cd "$1"
}

# Local user tools
export PATH="$HOME/.opencode/bin:$HOME/.local/bin:$HOME/Library/Python/3.9/bin:$HOME/.cargo/bin:$PATH"

# Secretive SSH Agent
if [[ -S "$HOME/Library/Containers/com.maxgoedjen.Secretive.SecretAgent/Data/socket.ssh" ]]; then
  export SSH_AUTH_SOCK="$HOME/Library/Containers/com.maxgoedjen.Secretive.SecretAgent/Data/socket.ssh"
fi

# Google Cloud SDK
if [[ -f "/opt/homebrew/share/google-cloud-sdk/path.zsh.inc" ]]; then
  source "/opt/homebrew/share/google-cloud-sdk/path.zsh.inc"
fi
if [[ -f "/opt/homebrew/share/google-cloud-sdk/completion.zsh.inc" ]]; then
  source "/opt/homebrew/share/google-cloud-sdk/completion.zsh.inc"
fi

# Local secrets and machine-specific environment.
[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"

# Handy command aliases
alias cc='claude'
export PATH="$HOME/.mistral/bin:$PATH"
