# Quick Reference - Georges Younes Dev Setup

## Daily Workflows

### Starting a Go Project
```bash
mkdir project && cd project
mise use go@latest              # Lock Go version
go mod init github.com/gyounes/project
direnv allow                    # If you created .envrc
```

### Starting a Python Project
```bash
mkdir project && cd project
mise use python@3.12            # Lock Python version
uv init                         # Create project structure
uv add <packages>               # Add dependencies
direnv allow                    # If you created .envrc
```

### Switching Between Projects
```bash
cd ~/projects/project-a
# mise automatically switches to project-a's versions
# direnv automatically loads project-a's env vars

cd ~/projects/project-b
# mise automatically switches to project-b's versions
# direnv automatically loads project-b's env vars (unloads project-a's)
```

## Common Commands

### Version Management (mise)
```bash
mise use python@3.12            # Set Python for current project
mise use -g go@latest           # Set global default Go
mise current                    # Show current versions
mise list                       # Show installed versions
```

### Python (uv)
```bash
uv init                         # Create new project
uv add fastapi                  # Add dependency
uv add --dev pytest             # Add dev dependency
uv sync                         # Install dependencies
uv run python main.py           # Run script
uv tool install <tool>          # Install global tool
```

### Docker (OrbStack)
```bash
docker ps                       # List containers
docker-compose up -d            # Start services
docker logs -f <container>      # Follow logs
```

### Database
```bash
pgcli postgres://localhost:5432/mydb
redis-cli
```

### Search & Find
```bash
rg "search term"                # Fast code search
fd "filename"                   # Fast file find
bat file.py                     # View with syntax
```

### Git Aliases
```bash
g status                        # git status
g commit -m "msg"               # git commit
g push                          # git push
```

## Environment Variables (direnv)

Create `.envrc` in project root:
```bash
export DATABASE_URL="postgres://localhost:5432/db"
export REDIS_URL="redis://localhost:6379"
export DEBUG="true"
```

Then:
```bash
direnv allow                    # Approve the .envrc
# Variables auto-load on cd
```

## Troubleshooting

### direnv not loading
```bash
direnv allow                    # Explicitly allow .envrc
```

### Wrong Python/Go version
```bash
mise current                    # Check active versions
mise use python@3.12            # Set version
```

### Docker not working
```bash
# Check if OrbStack is running
open -a OrbStack
```

### VSCode not finding Python/Go
```bash
# Python
which python                    # Should show mise path

# Go
which go                        # Should show mise path
```

## Files to Ignore in Git

Always add to `.gitignore`:
```
.envrc
.env
.venv/
__pycache__/
*.pyc
.DS_Store
```

## Useful Locations

- Dotfiles: `~/dotfiles`
- Mise config: `~/.config/mise/`
- uv tools: `~/.local/bin/`
- Projects: `~/projects/` (or wherever you keep them)

## Next Machine Setup

```bash
git clone https://github.com/gyounes/dotfiles.git ~/dotfiles
cd ~/dotfiles
./setup.sh
source ~/.zshrc
```
