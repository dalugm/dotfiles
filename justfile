# Keep command names and behavior independent of the dotfiles manager.

# List commands in workflow order
[private]
default:
    @just --list --unsorted

# Initialize this machine from the repository
[group('Setup')]
init:
    chezmoi init --source {{ quote(justfile_directory()) }} --apply

# Open a shell in the repository
[group('Setup')]
shell:
    chezmoi cd

# Summarize differences between repository and local configuration
[group('Inspect')]
status:
    chezmoi status

# Preview changes that apply would make locally
[group('Inspect')]
diff:
    chezmoi diff

# Update this repository from managed local configuration
[group('Transfer')]
update:
    chezmoi re-add

# Apply repository configuration to this machine
[group('Transfer')]
apply:
    chezmoi apply -v

# Track a local file or directory in the repository
[group('Manage')]
track path:
    chezmoi add -- {{ quote(path) }}

# Edit the repository copy of a managed file
[group('Manage')]
edit path:
    chezmoi edit -- {{ quote(path) }}

# Stop tracking a file or directory
[group('Manage')]
untrack path:
    chezmoi forget -- {{ quote(path) }}
