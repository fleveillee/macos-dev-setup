###############################################
# ForgeCode
###############################################

is-headless-shell && return 0

# >>> forge initialize >>>
if (( ${plugins[(I)zsh-autosuggestions]} == 0 )); then
    plugins+=(zsh-autosuggestions)
fi
if (( ${plugins[(I)zsh-syntax-highlighting]} == 0 )); then
    plugins+=(zsh-syntax-highlighting)
fi

if [[ -z "$_FORGE_PLUGIN_LOADED" ]]; then
    eval "$(forge zsh plugin)"
fi

if [[ -z "$_FORGE_THEME_LOADED" ]]; then
    eval "$(forge zsh theme)"
fi
# <<< forge initialize <<<
