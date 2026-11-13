#!/usr/bin/env bash

# Strict check if variable is array
if [[ -n "${PROMPT_RANDOM_CANDIDATES[@]}" ]]; then
    themes=("${PROMPT_RANDOM_CANDIDATES[@]}")
else
    themes=()
    for theme_file in "$BASH_CONFIG_DIR"/themes/*.bash-theme; do
        [[ -f "$theme_file" ]] || continue
        theme_name=${theme_file##*/}
        themes+=("${theme_name%.bash-theme}")
    done
    unset theme_file theme_name
fi

# Check if themes array not empty
((${#themes[@]})) || {
    echo "No themes found" >&2
    return 1
}

# Randomly pick a theme
theme="${themes[RANDOM % ${#themes[@]}]}"
file="$BASH_CONFIG_DIR/themes/$theme.bash-theme"

# Source theme if exists
if [[ -f "$file" ]]; then
    source "$file" || return $?
    echo "Theme '$theme' loaded"
    return 0
else
    echo "Theme '$theme' not found" >&2
    return 1
fi
