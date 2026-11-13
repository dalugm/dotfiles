command_exists mise && eval "$(mise activate bash)"

# Shared settings; keep shell-specific initialization below.
[[ -r "$XDG_CONFIG_HOME/shell/tools.sh" ]] && . "$XDG_CONFIG_HOME/shell/tools.sh"

command_exists zoxide && eval "$(zoxide init bash)"

if command_exists fzf; then
    eval "$(fzf --bash)"
fi
