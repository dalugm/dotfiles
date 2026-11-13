# mise — runtime version manager
command_exists mise && eval "$(mise activate zsh)"

# Shared settings; keep shell-specific initialization below.
[[ -r "$XDG_CONFIG_HOME/shell/tools.sh" ]] && . "$XDG_CONFIG_HOME/shell/tools.sh"

# zoxide — smarter cd
command_exists zoxide && eval "$(zoxide init zsh)"

# fzf — fuzzy finder
if command_exists fzf; then
    source <(fzf --zsh)
fi

# Optional completion from the official Bun installer.
[[ -s "${BUN_INSTALL:-$HOME/.bun}/_bun" ]] && . "${BUN_INSTALL:-$HOME/.bun}/_bun"
