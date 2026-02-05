#!/bin/bash
# Symlink dotfiles to home directory

DOTFILES_DIR="$HOME/dotfiles"

echo "🔗 Linking dotfiles..."

# Backup existing files
backup_if_exists() {
    if [ -f "$1" ] && [ ! -L "$1" ]; then
        BACKUP="$1.backup.$(date +%Y%m%d_%H%M%S)"
        echo "  Backing up $1 → $BACKUP"
        mv "$1" "$BACKUP"
    fi
}

# Link .zshrc
backup_if_exists "$HOME/.zshrc"
ln -sf "$DOTFILES_DIR/.zshrc" "$HOME/.zshrc"
echo "✓ Linked .zshrc"

# Link .gitconfig
backup_if_exists "$HOME/.gitconfig"
ln -sf "$DOTFILES_DIR/.gitconfig" "$HOME/.gitconfig"
echo "✓ Linked .gitconfig"

echo ""
echo "✨ Dotfiles linked successfully!"
echo "Run: source ~/.zshrc to reload shell configuration"
