###############################################
# iTerm2 integration
###############################################

is-headless-shell && return 0
test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"
