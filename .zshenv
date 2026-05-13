#!/bin/zsh
#
# .zshenv - Zsh environment file, loaded always.
#

# NOTE: .zshenv needs to live at ~/.zshenv, not in $ZDOTDIR!

# Set ZDOTDIR if you want to re-home Zsh.
export XDG_CONFIG_HOME=${XDG_CONFIG_HOME:-$HOME/.config}
export XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}
export XDG_CACHE_HOME=${XDG_CACHE_HOME:-$HOME/.cache}
# export ZDOTDIR=${ZDOTDIR:-$XDG_CONFIG_HOME/zsh}

# Détection universelle des lecteurs d'environnement IDE (pas un vrai terminal interactif)
# Placé dans .zshenv pour être disponible dès la première invocation de zsh, avant .zshrc.
# Ajouter ici toute nouvelle variable propre à un IDE le cas échéant.
export _HEADLESS_SHELL=false
[[ -n "$INTELLIJ_ENVIRONMENT_READER"  ]] && export _HEADLESS_SHELL=true  # JetBrains (WebStorm, IntelliJ, etc.)
[[ -n "$VSCODE_RESOLVING_ENVIRONMENT" ]] && export _HEADLESS_SHELL=true  # VS Code

# Ensure path arrays do not contain duplicates.
typeset -gU path fpath

# Make nano the default editor
export EDITOR='nano'

# Disable LESS pagination (fix for git)
export LESS=-FRX

# OMZ magic enter auto commands
MAGIC_ENTER_GIT_COMMAND='gst'
MAGIC_ENTER_OTHER_COMMAND='ll'

# Set the list of directories that zsh searches for commands.
path=(
  $HOME/{,s}bin(N)
  $HOME/.local/{,s}bin(N)
  /opt/{homebrew,local}/{,s}bin(N)
  /usr/local/{,s}bin(N)
  # Added by JetBrains Toolbox App
  $HOME/Library/Application Support/JetBrains/Toolbox/scripts
  # Setting PATH for Python 3.12
  /Library/Frameworks/Python.framework/Versions/3.12/bin
  # Setting PATH for Ruby from Homebrew Install
  /opt/homebrew/opt/ruby/bin
  # Settings PATH for Gnu-Sed (gsed to replace sed) - Backstage related
  /opt/homebrew/opt/gnu-sed/libexec/gnubin
  $path
)
