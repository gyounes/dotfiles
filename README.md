# Georges Younes - Development Environment

MacBook Air M4 dotfiles and setup for backend/distributed systems development.

## 🚀 Quick Start (New Machine)

```bash
# Clone this repo
git clone https://github.com/gyounes/dotfiles.git ~/dotfiles
cd ~/dotfiles

# Run setup script
./setup.sh

# Restart terminal
source ~/.zshrc
```

## 🛠️ Stack

### Core Tools
- **mise** - Version manager for Go, Python, Node, etc.
- **uv** - Fast Python package and project manager
- **direnv** - Automatic environment variable loading per directory
- **OrbStack** - Docker Desktop replacement (faster, lighter on M-series)
- **Homebrew** - Package manager

### Shell
- **zsh** with:
  - **starship** - Fast, customizable prompt
  - **zsh-autosuggestions** - Command suggestions from history
  - **zsh-syntax-highlighting** - Real-time command validation
  - **fzf** - Fuzzy finder for files, history, etc.

### CLI Tools
- **ripgrep (rg)** - Fast code search (10-100x faster than grep)
- **fd** - Fast file finder (better than find)
- **bat** - cat with syntax highlighting
- **httpie** - User-friendly HTTP client
- **jq** - JSON processor
- **btop** - Resource monitor
- **tldr** - Simplified man pages

### Databases
- **pgcli** - PostgreSQL client with autocomplete
- **redis-cli** - Redis client

### Go Development
- **gopls** - Go language server
- **golangci-lint** - Comprehensive Go linter

### Python Development
- **ruff** - Fast linter/formatter (replaces black, flake8, isort)
- **mypy** - Static type checker
- **pre-commit** - Git hook framework

### VSCode Extensions
- Error Lens - Inline error display
- GitLens - Advanced Git features
- Ruff - Python linting/formatting
- Go - Go language support
- YAML - YAML language support

## 📁 Project Workflows

### Go Project

```bash
# Create new project
mkdir my-go-project && cd my-go-project

# Pin Go version (optional but recommended)
mise use go@latest

# Initialize Go module
go mod init github.com/gyounes/my-go-project

# Set up environment variables (if needed)
cat > .envrc << 'EOF'
export ENV="development"
export LOG_LEVEL="debug"
EOF
direnv allow

# Create .gitignore
cat > .gitignore << 'EOF'
*.exe
*.dll
*.so
*.dylib
*.test
*.out
bin/
dist/
vendor/
.vscode/
.idea/
.envrc
.env
EOF

# Start coding
touch main.go
```

### Python Project

```bash
# Create new project
mkdir my-python-project && cd my-python-project

# Pin Python version (optional but recommended)
mise use python@3.12

# Initialize uv project
uv init

# Set up environment variables (if needed)
cat > .envrc << 'EOF'
export ENV="development"
export DATABASE_URL="postgres://localhost:5432/mydb"
export DEBUG="true"
EOF
direnv allow

# Add to .gitignore
echo ".envrc" >> .gitignore
echo ".env" >> .gitignore

# Add dependencies
uv add fastapi uvicorn

# Add dev dependencies
uv add --dev ruff mypy pytest

# Start coding
```

## 🔄 Version Management with mise

```bash
# Global defaults
mise use -g python@3.12
mise use -g go@latest

# Project-specific (creates .mise.toml)
mise use python@3.11      # This project uses Python 3.11
mise use go@1.22         # This project uses Go 1.22

# Check current versions
mise current

# List installed versions
mise list

# Update to latest
mise upgrade
```

## 🌍 Environment Management with direnv

```bash
# direnv automatically loads .envrc when you cd into a directory

# Example .envrc for a project
export DATABASE_URL="postgres://localhost:5432/mydb"
export REDIS_URL="redis://localhost:6379"
export API_KEY="dev-key-123"
export ENV="development"

# After creating/editing .envrc
direnv allow

# Variables are automatically:
# - Loaded when you cd into the directory
# - Unloaded when you cd out
# - Never accidentally shared between projects
```

## 🐳 Docker with OrbStack

OrbStack is a faster, lighter Docker Desktop alternative optimized for M-series Macs.

```bash
# Same Docker commands as before
docker run -it ubuntu
docker-compose up
docker build -t myapp .

# Advantages over Docker Desktop:
# - 2-5x faster file system operations
# - Uses less RAM (500MB vs 2-4GB)
# - Instant startup (2-3s vs 30-60s)
# - Built-in Linux shell
```

## 🔍 Useful CLI Commands

```bash
# Fast code search
rg "function_name"              # Search current directory
rg "TODO" --type py             # Search only Python files

# Fast file finding
fd "*.go"                       # Find all Go files
fd "test" --type d              # Find directories named "test"

# Better file viewing
bat main.py                     # View with syntax highlighting

# HTTP requests
http POST localhost:8000/api key=value
http GET api.github.com/users/gyounes

# Database
pgcli postgres://localhost:5432/mydb
redis-cli

# Git
g status                        # alias for git status
g commit -m "message"
g push
```

## 🔧 Maintenance

```bash
# Update Homebrew packages
brew update && brew upgrade

# Update mise tools
mise upgrade

# Update uv tools
uv tool upgrade --all

# Update Go tools
go install golang.org/x/tools/gopls@latest
go install github.com/golangci/golangci-lint/cmd/golangci-lint@latest
```

## 📚 Resources

- [mise documentation](https://mise.jdx.dev/)
- [uv documentation](https://docs.astral.sh/uv/)
- [direnv documentation](https://direnv.net/)
- [OrbStack documentation](https://orbstack.dev/docs)
- [Claude API documentation](https://docs.anthropic.com/)

## 🎯 Philosophy

This setup prioritizes:
- **Speed** - Fast tools (ripgrep, fd, uv, OrbStack)
- **Isolation** - Per-project versions and environments (mise, direnv)
- **Simplicity** - Modern tools that just work (uv vs pip/poetry)
- **Standards** - Industry-adopted tools and practices

## 🤝 Contributing

This is a personal setup, but feel free to fork and adapt for your own use!

## 📝 License

MIT - Do whatever you want with this.
