# Georges Younes - ZSH Configuration
# MacBook Air M4 - Backend/Distributed Systems Development

# --- Path & Homebrew ---
eval "$(/opt/homebrew/bin/brew shellenv)"
export PATH="$HOME/.local/bin:$PATH"

# --- Tool Intitializations ---
eval "$(mise activate zsh)"
eval "$(direnv hook zsh)"
eval "$(starship init zsh)"

# --- Aliases for Distributed Systems & DevOps ---
alias k='kubectl'
alias d='docker'
alias dc='docker-compose'
alias ..='cd ..'
alias g='git'

# --- FZF (Fuzzy Finder) Setup ---
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# --- Zsh Plugins ---
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# --- Better History ---
HISTSIZE=50000
SAVEHIST=50000
setopt HIST_IGNORE_ALL_DUPS
setopt SHARE_HISTORY
