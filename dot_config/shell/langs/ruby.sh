# Let explicit user options win. Homebrew's prefix differs across machines.
if [ -z "${RUBY_CONFIGURE_OPTS:-}" ] && command_exists brew; then
    _dotfiles_ruby_brew_prefix="${HOMEBREW_PREFIX:-$(brew --prefix 2>/dev/null)}"
    if [ -n "$_dotfiles_ruby_brew_prefix" ] && [ -d "$_dotfiles_ruby_brew_prefix/opt/openssl@3" ]; then
        export RUBY_CONFIGURE_OPTS="--with-openssl-dir=$_dotfiles_ruby_brew_prefix/opt/openssl@3"
    fi
    unset _dotfiles_ruby_brew_prefix
fi
