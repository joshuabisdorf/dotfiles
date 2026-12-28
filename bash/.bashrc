# shellcheck shell=bash
# shellcheck disable=SC1091

case $- in
  *i*) ;;
  *) return ;;
esac

HISTCONTROL=ignoredups:erasedups
HISTSIZE=10000
HISTFILESIZE=10000
shopt -s histappend
shopt -s checkwinsize

if [[ "${PROMPT_COMMAND:-}" != *"history -a; history -n"* ]]; then
  if [[ -n "${PROMPT_COMMAND:-}" ]]; then
    PROMPT_COMMAND="history -a; history -n; $PROMPT_COMMAND"
  else
    PROMPT_COMMAND="history -a; history -n"
  fi
fi

if ! shopt -oq posix; then
  if [[ -r /usr/share/bash-completion/bash_completion ]]; then
    . /usr/share/bash-completion/bash_completion
  elif [[ -r /etc/bash_completion ]]; then
    . /etc/bash_completion
  fi
fi

__dotfiles_git_context() {
  command -v git >/dev/null 2>&1 || return 0

  local ref
  if ref="$(git symbolic-ref --quiet --short HEAD 2>/dev/null)"; then
    printf ' (%s)' "$ref"
    return 0
  fi

  if ref="$(git rev-parse --short HEAD 2>/dev/null)"; then
    printf ' (@%s)' "$ref"
  fi
}

# shellcheck disable=SC2016
if [[ -t 1 ]]; then
  PS1='\[\033[01;32m\]\u@\h\[\033[00m\] \[\033[01;34m\]\w\[\033[01;35m\]$(__dotfiles_git_context)\[\033[00m\] \$ '
else
  PS1='\u@\h \w$(__dotfiles_git_context) \$ '
fi

if [[ -r "$HOME/.bashrc.local" ]]; then
  # shellcheck source=/dev/null
  . "$HOME/.bashrc.local"
fi
