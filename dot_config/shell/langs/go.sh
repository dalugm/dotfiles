# Preserve explicitly configured workspaces; only provide the usual default.
if [ -z "${GOPATH:-}" ] && [ -d "$HOME/go" ]; then
    export GOPATH="$HOME/go"
fi
if [ -n "${GOPATH:-}" ]; then
    add_path "$GOPATH/bin"
fi
