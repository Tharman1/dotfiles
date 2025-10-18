#!/usr/bin/env bash
set -e

# Directory containing this script
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
echo "$DOTFILES_DIR"

# Files to install
FILES=(.tmux.conf .zshrc)

for file in "${FILES[@]}"; do
    target="$HOME/${file}"

    # Backup existing file
    if [ -f "$target" ]; then
        echo "Backing up existing $target to ${target}.bak"
        mv "$target" "${target}.bak"
    fi

    # Copy new file
    echo "Copying $file to $target"
    cp "$DOTFILES_DIR/$file" "$target"
done

echo "✅ Dotfiles installed successfully!"

