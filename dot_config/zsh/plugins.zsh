# Homebrew plugins are optional. Syntax highlighting must be loaded last.
for plugin in zsh-autosuggestions zsh-syntax-highlighting; do
    for plugin_prefix in "${HOMEBREW_PREFIX:-/opt/homebrew}" /usr/local /home/linuxbrew/.linuxbrew; do
        if [[ -r "$plugin_prefix/share/$plugin/$plugin.zsh" ]]; then
            . "$plugin_prefix/share/$plugin/$plugin.zsh"
            break
        fi
    done
done
unset plugin plugin_prefix
