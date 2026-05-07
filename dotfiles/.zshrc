# ─── History ──────────────────────────────────────────────────────────────────
HISTFILE="$HOME/.zsh_history"
HISTSIZE=100000
SAVEHIST=100000
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt SHARE_HISTORY
setopt EXTENDED_HISTORY

# ─── Options ──────────────────────────────────────────────────────────────────
setopt AUTO_CD            # cd by typing directory name
setopt CORRECT            # spell correction
setopt NO_CASE_GLOB       # case-insensitive globbing
setopt GLOB_COMPLETE      # cycle through glob matches

# ─── Completion ───────────────────────────────────────────────────────────────
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# ─── Keybindings ──────────────────────────────────────────────────────────────
bindkey -e                        # emacs keybindings (Ctrl+A, Ctrl+E, etc.)
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word

# ─── Prompt ───────────────────────────────────────────────────────────────────
autoload -Uz vcs_info
precmd() { vcs_info }
zstyle ':vcs_info:git:*' formats ' (%b)'
setopt PROMPT_SUBST
PROMPT='%F{cyan}%~%f%F{yellow}${vcs_info_msg_0_}%f %# '

# ─── Aliases — Navigation ─────────────────────────────────────────────────────
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias ~="cd ~"
alias -- -="cd -"

# ─── Aliases — Listing ────────────────────────────────────────────────────────
if command -v eza &>/dev/null; then
  alias ls="eza --icons --group-directories-first"
  alias ll="eza -la --icons --group-directories-first --git"
  alias lt="eza --tree --icons --level=2"
else
  alias ls="ls --color=auto"
  alias ll="ls -lahF --color=auto"
fi

# ─── Aliases — Git ────────────────────────────────────────────────────────────
alias g="git"
alias gs="git status -sb"
alias ga="git add"
alias gaa="git add -A"
alias gc="git commit"
alias gcm="git commit -m"
alias gca="git commit --amend --no-edit"
alias gco="git checkout"
alias gcb="git checkout -b"
alias gd="git diff"
alias gds="git diff --staged"
alias gl="git lg"
alias gp="git push"
alias gpf="git push --force-with-lease"
alias gpl="git pull"
alias grb="git rebase"
alias gst="git stash"
alias gstp="git stash pop"

# ─── Aliases — Docker ─────────────────────────────────────────────────────────
alias dk="docker"
alias dkps="docker ps"
alias dkpsa="docker ps -a"
alias dki="docker images"
alias dkl="docker logs -f"
alias dkrm="docker rm"
alias dkrmi="docker rmi"
alias dkex="docker exec -it"
alias dc="docker compose"
alias dcu="docker compose up -d"
alias dcd="docker compose down"
alias dcl="docker compose logs -f"

# ─── Aliases — Misc ───────────────────────────────────────────────────────────
alias cp="cp -iv"
alias mv="mv -iv"
alias rm="rm -iv"
alias mkdir="mkdir -pv"
alias grep="grep --color=auto"
alias h="history | grep"
alias ports="ss -tulnp 2>/dev/null || netstat -tulnp"
alias myip="curl -s ifconfig.me && echo"
alias path='echo -e ${PATH//:/\\n}'
alias reload="source ~/.zshrc && echo 'Shell reloaded'"
alias week="date +%V"

# ─── Aliases — Node / npm ─────────────────────────────────────────────────────
alias ni="npm install"
alias nr="npm run"
alias ns="npm start"
alias nt="npm test"
alias nrd="npm run dev"
alias nb="npm run build"

# ─── Functions ────────────────────────────────────────────────────────────────

# Make a directory and cd into it
mkcd() { mkdir -p "$1" && cd "$1"; }

# Extract any archive
extract() {
  if [ -f "$1" ]; then
    case "$1" in
      *.tar.bz2) tar xjf "$1"   ;;
      *.tar.gz)  tar xzf "$1"   ;;
      *.bz2)     bunzip2 "$1"   ;;
      *.gz)      gunzip "$1"    ;;
      *.tar)     tar xf "$1"    ;;
      *.tbz2)    tar xjf "$1"   ;;
      *.tgz)     tar xzf "$1"   ;;
      *.zip)     unzip "$1"     ;;
      *.7z)      7z x "$1"      ;;
      *)         echo "'$1' cannot be extracted via extract()" ;;
    esac
  else
    echo "'$1' is not a valid file"
  fi
}

# Quickly find a file by name
ff() { find . -name "*$1*" 2>/dev/null; }

# Show PATH entries one per line
showpath() { echo "$PATH" | tr ':' '\n' | nl; }

# Back up a file with a timestamp suffix
bak() { cp "$1" "$1.bak.$(date +%Y%m%d_%H%M%S)"; }

# ─── Tool integrations ────────────────────────────────────────────────────────

# fzf (if installed)
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# zoxide (better cd, if installed)
command -v zoxide &>/dev/null && eval "$(zoxide init zsh)"

# nvm (if installed)
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && source "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && source "$NVM_DIR/bash_completion"

# pyenv (if installed)
command -v pyenv &>/dev/null && eval "$(pyenv init -)"
