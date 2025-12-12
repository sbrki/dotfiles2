# Utilities
function is_installed {
  if command -v $1 >/dev/null 2>&1; then
    return 0
  else
    return 1
  fi
}


# Antigen
source $HOME/Code/antigen/bin/antigen.zsh

antigen use oh-my-zsh

antigen bundle git
# antigen bundle pip

# syntax highlighting bundle.
antigen bundle zsh-users/zsh-syntax-highlighting
antigen bundle zsh-users/zsh-completions # hand-crafted completition for most common programs
antigen bundle zsh-users/zsh-autosuggestions

# load the theme.
antigen theme robbyrussell

# tell Antigen that you're done.
antigen apply

# Aliases
alias k='kubectl'
alias kc='kubectx'
alias kn='kubens'

alias gs='git status'
alias gl='git log'
alias gla='git log --all --decorate --graph'

# Fzf
if is_installed "fzf"; then
  source <(fzf --zsh)
fi;


# Go
export GOPATH=$HOME/go
export GOBIN=$GOPATH/bin
export PATH=$PATH:$GOBIN


if [ -e "$HOME/$(hostname).sh" ]; then
    source "$HOME/$(hostname).sh"
    echo "-> loaded machine specific config ($(hostname).sh)"
fi;
