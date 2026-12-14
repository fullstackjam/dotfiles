# Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(git helm kubectl fast-syntax-highlighting zsh-autosuggestions)
source $ZSH/oh-my-zsh.sh

# Agent CLIs without permission prompts
alias agyy='agy --dangerously-skip-permissions'
alias ccy='claude --dangerously-skip-permissions'
alias cxy='codex --dangerously-bypass-approvals-and-sandbox'

# Tools
source <(fzf --zsh)
eval "$(zoxide init zsh)"
eval "$(pyenv init -)"

if [[ -d "$HOME/.bun" ]]; then
    export BUN_INSTALL="$HOME/.bun"
    export PATH="$BUN_INSTALL/bin:$PATH"
    [[ ! -s "$BUN_INSTALL/_bun" ]] || source "$BUN_INSTALL/_bun"
fi

# OrbStack: command-line tools and integration
source ~/.orbstack/shell/init.zsh 2>/dev/null || :

# Optional machine-specific shell functions; keep credential reads out of startup.
[[ ! -r "$HOME/.config/zsh/local.zsh" ]] || source "$HOME/.config/zsh/local.zsh"

# macOS path_helper runs after .zshenv; restore the local CLI precedence
# (~/.local/bin first, which also covers the Antigravity CLI).
source "$HOME/.zshenv"
