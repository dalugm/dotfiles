# Shared CLI settings; loaded only by interactive Bash and Zsh.

# Bun — official installer binaries and the actual global package directory.
add_path "${BUN_INSTALL:-$HOME/.bun}/bin"
if command_exists bun; then
    # Bun warns that the directory is not in PATH before we add it.
    add_path "$(bun pm bin -g 2>/dev/null)"
fi

# pnpm — respect explicit configuration and support both executable layouts.
if [ -z "${PNPM_HOME:-}" ]; then
    if [ -d "$HOME/Library/pnpm" ]; then
        export PNPM_HOME="$HOME/Library/pnpm"
    elif [ -d "$XDG_DATA_HOME/pnpm" ]; then
        export PNPM_HOME="$XDG_DATA_HOME/pnpm"
    fi
fi
if [ -n "${PNPM_HOME:-}" ]; then
    add_path "$PNPM_HOME"
    add_path "$PNPM_HOME/bin"
fi

if command_exists fzf; then
    export FZF_DEFAULT_OPTS="--preview 'fzf-preview.sh {}' \
--bind 'ctrl-a:preview-top' \
--bind 'ctrl-e:preview-bottom' \
--bind 'ctrl-f:preview-page-down' \
--bind 'ctrl-b:preview-page-up' \
--bind 'ctrl-d:preview-half-page-down' \
--bind 'ctrl-u:preview-half-page-up' \
--bind 'ctrl-j:preview-down' \
--bind 'ctrl-k:preview-up' \
--bind 'ctrl-g:toggle-preview'"
fi

if command_exists brew; then
    export HOMEBREW_CLEANUP_MAX_AGE_DAYS=30
    add_path /usr/local/sbin
fi

if [ -f "$HOME/.globalrc" ]; then
    export GTAGSCONF="$HOME/.globalrc"
elif [ -f /usr/local/share/gtags/gtags.conf ]; then
    export GTAGSCONF=/usr/local/share/gtags/gtags.conf
elif [ -f /opt/homebrew/share/gtags/gtags.conf ]; then
    export GTAGSCONF=/opt/homebrew/share/gtags/gtags.conf
elif [ -f /usr/share/global/gtags/gtags.conf ]; then
    export GTAGSCONF=/usr/share/global/gtags/gtags.conf
fi
export GTAGSLABEL=native-pygments

export SCREENRC="$XDG_CONFIG_HOME/screen/screenrc"
export SCREENDIR="$HOME/.local/run/screen"
