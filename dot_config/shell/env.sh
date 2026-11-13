# Shared environment for POSIX sh, Bash and Zsh. Keep this quiet and lightweight:
# .zshenv also loads it for scripts and remote commands.
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"

# Only add existing directories, without duplicating entries on reload.
add_path() {
    [ -d "$1" ] || return 0
    case ":${PATH:-}:" in
        *:"$1":*) ;;
        *) export PATH="$1${PATH:+:$PATH}" ;;
    esac
}

add_path_behind() {
    [ -d "$1" ] || return 0
    case ":${PATH:-}:" in
        *:"$1":*) ;;
        *) export PATH="${PATH:+$PATH:}$1" ;;
    esac
}

command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# External setup such as brew shellenv can prepend entries already in PATH.
# Keep the first occurrence, preserving order and empty entries (current dir).
deduplicate_path() {
    _dotfiles_path_pending=${PATH-}
    _dotfiles_path_seen=:
    _dotfiles_path_result=
    _dotfiles_path_separator=
    while :; do
        _dotfiles_path_entry=${_dotfiles_path_pending%%:*}
        case "$_dotfiles_path_seen" in
            *:"$_dotfiles_path_entry":*) ;;
            *)
                _dotfiles_path_seen="$_dotfiles_path_seen$_dotfiles_path_entry:"
                _dotfiles_path_result="$_dotfiles_path_result$_dotfiles_path_separator$_dotfiles_path_entry"
                _dotfiles_path_separator=:
                ;;
        esac
        case "$_dotfiles_path_pending" in
            *:*) _dotfiles_path_pending=${_dotfiles_path_pending#*:} ;;
            *) break ;;
        esac
    done
    export PATH="$_dotfiles_path_result"
    unset _dotfiles_path_pending _dotfiles_path_seen _dotfiles_path_result
    unset _dotfiles_path_separator _dotfiles_path_entry
}

# Bootstrap Homebrew even in an interactive shell without a login-shell parent.
if [ -x /opt/homebrew/bin/brew ]; then
    add_path /opt/homebrew/sbin
    add_path /opt/homebrew/bin
elif [ -x /home/linuxbrew/.linuxbrew/bin/brew ]; then
    add_path /home/linuxbrew/.linuxbrew/sbin
    add_path /home/linuxbrew/.linuxbrew/bin
elif [ -x /usr/local/bin/brew ]; then
    add_path /usr/local/sbin
    add_path /usr/local/bin
fi

add_path "$HOME/.local/bin"
add_path "${GOPATH:-$HOME/go}/bin"
add_path "$HOME/.dotnet/tools"
add_path "$XDG_DATA_HOME/coursier/bin"
add_path "$HOME/flutter/bin"
add_path "$HOME/.pub-cache/bin"
