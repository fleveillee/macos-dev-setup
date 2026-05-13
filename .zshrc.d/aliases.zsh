####### Overwrites Oh My ZSH Bad Aliases #######
# We are using GNU ls to be able to group directories first
# Requires 'brew install coreutils'
alias ll='gls -lAhp --color=auto --group-directories-first'

# Git Reset Hard Alias
alias clr='git reset HEAD --hard && git clean -f -d'

# Benchmarks zsh
alias zbench='for i in {1..10}; do /usr/bin/time zsh -lic exit; done'

### Update Aliases
if [[ -n "$TERM" ]]; then
  BREW_STYLE_POINTER="$(tput bold)$(tput setaf 4)==>$(tput setaf 7)"
else
  BREW_STYLE_POINTER="==>"
fi

alias brewup='brew update && brew upgrade'
alias npmgup='echo "\n$BREW_STYLE_POINTER Updating Global NPM Packages..." && npm update --global'
alias antidoteup='antidote update'
alias updates='antidoteup && brewup && npmgup'
