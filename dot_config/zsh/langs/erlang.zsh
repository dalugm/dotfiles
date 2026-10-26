declare -a kerl_options

if command_exists javac; then
    kerl_options+=("--disable-debug")
else
    kerl_options+=("--disable-debug" "--without-javac")
fi

# Let kerl select the OpenSSL version for the Erlang/OTP release.

export KERL_BUILD_DOCS="yes"
export KERL_CONFIGURE_OPTIONS="${kerl_options[*]}"
