#!/bin/bash
# Georges Younes - MacBook Setup Script
# Automates development environment setup for MacBook M-series

set -e  # Exit on error

echo "🚀 Starting MacBook Development Setup..."
echo ""

# Check if on macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo "❌ This script is for macOS only"
    exit 1
fi

# Check if on Apple Silicon
if [[ $(uname -m) != "arm64" ]]; then
    echo "⚠️  Warning: This script is optimized for Apple Silicon (M-series)"
    read -p "Continue anyway? (y/n) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

echo "📦 Installing Rosetta 2 (if needed)..."
if ! /usr/bin/pgrep oahd >/dev/null 2>&1; then
    softwareupdate --install-rosetta --agree-to-license
fi

echo ""
echo "🍺 Installing Homebrew..."
if ! command -v brew &> /dev/null; then
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval "$(/opt/homebrew/bin/brew shellenv)"
else
    echo "✓ Homebrew already installed"
fi

echo ""
echo "🔧 Installing CLI tools..."
brew install \
    mise \
    starship \
    uv \
    jq \
    gh \
    fzf \
    btop \
    tldr \
    ripgrep \
    fd \
    bat \
    httpie \
    direnv \
    pgcli \
    redis \
    zsh-autosuggestions \
    zsh-syntax-highlighting \
    docker-compose

echo ""
echo "🐳 Installing OrbStack (Docker replacement)..."
brew install --cask orbstack

echo ""
echo "🖥️  Installing terminal & editor..."
brew install --cask ghostty
brew install --cask visual-studio-code

echo ""
echo "🔗 Linking dotfiles..."
DOTFILES_DIR="$HOME/dotfiles"

# Backup existing configs
if [ -f "$HOME/.zshrc" ]; then
    mv "$HOME/.zshrc" "$HOME/.zshrc.backup.$(date +%Y%m%d_%H%M%S)"
    echo "✓ Backed up existing .zshrc"
fi

if [ -f "$HOME/.gitconfig" ]; then
    mv "$HOME/.gitconfig" "$HOME/.gitconfig.backup.$(date +%Y%m%d_%H%M%S)"
    echo "✓ Backed up existing .gitconfig"
fi

# Create symlinks
ln -sf "$DOTFILES_DIR/.zshrc" "$HOME/.zshrc"
ln -sf "$DOTFILES_DIR/.gitconfig" "$HOME/.gitconfig"

echo ""
echo "🐍 Installing Python..."
mise use -g python@3.12

echo ""
echo "🐹 Installing Go..."
mise use -g go@latest

echo ""
echo "🔨 Installing Go tools..."
go install golang.org/x/tools/gopls@latest
go install github.com/golangci/golangci-lint/cmd/golangci-lint@latest

echo ""
echo "🐍 Installing Python tools..."
uv tool install ruff
uv tool install mypy
uv tool install pre-commit

echo ""
echo "🔑 Setting up SSH key for GitHub..."
if [ ! -f "$HOME/.ssh/id_ed25519" ]; then
    read -p "Enter your email for SSH key: " email
    ssh-keygen -t ed25519 -C "$email"
    eval "$(ssh-agent -s)"
    ssh-add ~/.ssh/id_ed25519
    
    echo ""
    echo "📋 SSH public key copied to clipboard!"
    cat ~/.ssh/id_ed25519.pub | pbcopy
    echo "Public key:"
    cat ~/.ssh/id_ed25519.pub
    echo ""
    echo "Next steps:"
    echo "1. Run: gh auth login"
    echo "2. Choose SSH and upload the key"
else
    echo "✓ SSH key already exists"
fi

echo ""
echo "🎨 Installing VSCode extensions..."
code --install-extension usernamehw.errorlens
code --install-extension eamodio.gitlens
code --install-extension charliermarsh.ruff
code --install-extension golang.go
code --install-extension redhat.vscode-yaml

echo ""
echo "✨ Setup complete!"
echo ""
echo "📝 Next steps:"
echo "1. Restart your terminal (or run: source ~/.zshrc)"
echo "2. Open OrbStack from Applications"
echo "3. Run: gh auth login (to authenticate with GitHub)"
echo "4. Start coding!"
echo ""
echo "📚 Helpful commands:"
echo "  - mise use python@3.12   # Set Python version for project"
echo "  - mise use go@latest     # Set Go version for project"
echo "  - uv init                # Initialize Python project"
echo "  - go mod init <module>   # Initialize Go project"
echo ""
