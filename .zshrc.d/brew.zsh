(( $+commands[brew] )) || return 1
eval "$(brew shellenv)"

# Homebrew completions
fpath=("$(brew --prefix)/share/zsh/site-functions" "${fpath[@]}")

# Disable some Homebrew Features in IDE shells
if is-headless-shell; then
  # No ENV var hints for Homebrew
  export HOMEBREW_NO_ENV_HINTS=true
  # No auto-update for Homebrew
  export HOMEBREW_NO_AUTO_UPDATE=true
fi