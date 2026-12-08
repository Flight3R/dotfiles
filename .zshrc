# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=10000
SAVEHIST=10000
bindkey -e
# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall
zstyle :compinstall filename "$HOME/.zshrc"

autoload -Uz compinit
compinit
# End of lines added by compinstall

#############################################################
#                         PROMPT
#############################################################
source <(fzf --zsh)
export FZF_CTRL_R_OPTS="
  --height=60%
  --layout=reverse
  --border
  --info=inline
"
bindkey "^R" fzf-history-widget

copy-buffer-to-clipboard() {
  print -rn -- "$BUFFER" | pbcopy
  zle -M "Command in prompt copied to clipboard."
}
zle -N copy-buffer-to-clipboard
bindkey '^X^Y' copy-buffer-to-clipboard

# Zsh autosuggestions and command comppletion 
zstyle ":completion:*" menu select
# git clone https://github.com/zsh-users/zsh-autosuggestions ~/.zsh/zsh-autosuggestions
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh

# Edit command with ctrl+x+e in editor (nvim)
autoload -z edit-command-line
zle -N edit-command-line
bindkey "^X^E" edit-command-line

# Git branch in prompt
autoload -Uz vcs_info
precmd() { vcs_info }
setopt prompt_subst
zstyle ":vcs_info:git:*" formats "(%b)"

# Interactive git branch switcher
git_switch_interactive() {
  if (( $# == 0 )); then
    local branch
    branch=$(git branch --format='%(refname:lstrip=2)' |
      fzf --exit-0 --height='~40%' --layout=reverse) || return
    set -- -- "$branch"
  fi
  git switch "$@"
}
alias gsw=git_switch_interactive

# Interactive repo switcher
cd_repo_interactive() {
  local entry
  entry=$({ print './'; command ls -1Ap ~/repos; } |
    fzf --height='~40%' --layout=reverse) || return
  builtin cd -- "$HOME/repos/$entry"
}
alias cdr=cd_repo_interactive

# Ghostty tmux notifications on command completion
if [[ -n ${TMUX-} ]]; then
  autoload -Uz add-zsh-hook

  tmux_notify() {
    local esc=$'\e' notification=$'\ePtmux;\e\e]9;Polecenie zakończone\a\e\\'
    case "$(tmux display-message -p '#{client_termname}')" in
      tmux*|screen*) notification=$'\ePtmux;'"${notification//$esc/$esc$esc}"$'\e\\' ;;
    esac
    unset _ghostty_tmux_pending
    builtin printf '%s' "$notification"
  }

  _ghostty_tmux_preexec() { _ghostty_tmux_pending=1; }

  _ghostty_tmux_precmd() {
    [[ -n ${_ghostty_tmux_pending-} ]] || return 0
    tmux_notify
  }

  add-zsh-hook preexec _ghostty_tmux_preexec
  add-zsh-hook precmd _ghostty_tmux_precmd
fi

# Color definitions
RED="%F{red}"
YELLOW="%F{yellow}"
BLUE="%F{blue}"
GREEN="%F{green}"
MAGENTA="%F{magenta}"
RESET="%f"
# Default prompt (override in .zshrc.local file)
PROMPT="%B${RED}[${RESET}${BLUE}%n@%m${RESET} (%*) %~${RED}]${vcs_info_msg_0_}${RESET} > %b"

# Auto resume job in background after ctrl+z
autoload -Uz add-zsh-hook
_auto_bg_stopped_job() {
  emulate -L zsh
  if jobs -s >/dev/null 2>&1; then
    bg %+ >/dev/null 2>&1
  fi
}
add-zsh-hook precmd _auto_bg_stopped_job
#############################################################
#                         ALIASES
#############################################################
# GIT ALIASES
alias gal="alias | grep -E 'git [a-z]+.*[^'\'']'"
alias gre="git restore"
alias gsw='git_switch_interactive'
alias gb="git branch"
alias ga="git add"
alias gs="git status"
alias gd="git diff"
alias gl="git log -3 --name-only"
alias gg="git log --graph --branches --oneline -10"
alias gcm="git commit"
alias gr="git rebase"
alias gfo="git fetch origin"
alias gp="git push"
alias gpl="git pull"
alias gbc="git branch --show-current"

# DOTFILES ALIASES
alias dotfiles="git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME"
alias dfal="alias | grep -E 'dotfiles [a-z]+.*[^'\'']'"
alias dfre="dotfiles restore"
alias dfsw="dotfiles switch"
alias dfb="dotfiles branch"
alias dfa="dotfiles add"
alias dfs="dotfiles status"
alias dfd="dotfiles diff"
alias dfl="dotfiles log -2 --name-only"
alias dflo="dotfiles log -10 --oneline"
alias dfcm="dotfiles commit"
alias dfr="dotfiles rebase"
alias dffo="dotfiles fetch origin"
alias dfp="dotfiles push"
alias dfpl="dotfiles pull"
alias dfbc="dotfiles branch --show-current"

# MISC ALIASES
#alias cdr="cd ~/repos"
alias se="source venv/bin/activate"
alias ip="ip -c"
# -G color output, -F slash after pathname, -q force printing ? for non graphic chars
alias ll="ls -GalFq"
alias de="tmux detach"
alias vi=nvim
alias rp=realpath
alias bn=basename
alias dn=dirname
alias lls="ll $HOME/.local/bin"
alias myip="curl -s ipinfo.io"
alias l="less"
alias h="head"
alias t="tail"
alias c="cat"
alias p="print -l"
alias f="find"
alias v="vi"

# DOCKER ALIASES
alias d="docker"
alias dc="docker compose"
alias dps="docker ps --format 'table {{.ID}}\t{{.Image}}\t{{.Names}}\t{{.RunningFor}}\t{{.Status}}'"
alias dpsa="dps -a"

#############################################################
#                         LOCAL
#############################################################
[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"
