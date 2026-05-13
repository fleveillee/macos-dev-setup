# _HEADLESS_SHELL est défini dans .zshenv, disponible ici et dans tous les .zshrc.d/

###############################################
# Zsh Functions (autoload inconditionnel)
# Doit être fait tôt pour que is-headless-shell et is-macos soient disponibles partout.
###############################################

ZFUNCDIR=${ZDOTDIR:-$HOME}/.zfunctions
fpath=($ZFUNCDIR $fpath)
autoload -Uz $ZFUNCDIR/*(.:t)

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if ! is-headless-shell; then
  if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
    source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
  fi
fi

###############################################
# Antidote + Plugins + Prompt + ForgeCode
###############################################

if ! is-headless-shell; then
  # Set any zstyles you might use for configuration.
  [[ ! -f ${ZDOTDIR:-$HOME}/.zstyles ]] || source ${ZDOTDIR:-$HOME}/.zstyles
fi

###############################################
# Antidote
###############################################

if ! is-headless-shell; then
  # Charger Antidote
  source /opt/homebrew/opt/antidote/share/antidote/antidote.zsh

  # Charger les plugins listés dans ~/.zsh_plugins.txt
  antidote load
fi

# Source anything in .zshrc.d.
for _rc in ${ZDOTDIR:-$HOME}/.zshrc.d/*.zsh; do
  # Ignore tilde files.
  if [[ $_rc:t != '~'* ]]; then
    source "$_rc"
  fi
done
unset _rc

###############################################
# Automate Daily RUN - Excluding IDE shells
###############################################

if ! is-headless-shell; then
	marker_file="$HOME/.updates_last_run_date"

	if [[ ! -f "$marker_file" ]]; then
    	# Create the marker file with today's date
    	echo "$(date +%Y-%m-%d)" > "$marker_file"
    	updates
	else
    	# Read the date from the marker file
    	stored_date=$(cat "$marker_file")
    	today=$(date +%Y-%m-%d)

    	if [[ "$stored_date" != "$today" ]]; then
        	# If the stored date is not today, update it and run the command
        	echo "$today" > "$marker_file"
        	updates
    	fi
	fi
fi

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
if ! is-headless-shell; then
  [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
fi
