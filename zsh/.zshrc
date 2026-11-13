export ZSH="$HOME/.oh-my-zsh"

# theme
ZSH_THEME="oxide"

# plugin
plugins=(
  git
  zsh-nvm
  z
)

source $ZSH/oh-my-zsh.sh

# Preferred editor for local and remote sessions
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='vim'
else
  export EDITOR='nvim'
fi

# Custom paths
export PATH="$HOME/bin:/usr/local/bin:$PATH"
export PATH="$PATH:/opt/nvim-linux-x86_64/bin"

# Aliases
alias ll="ls -lah"
alias gs="git status"
alias gp="git pull"
alias vim="nvim"
alias tmux-ide="~/.dotfiles/scripts/tmux-ide"
alias tmux-ide2="~/.dotfiles/scripts/tmux-ide2"
alias tmux-new="~/.dotfiles/scripts/tmux-new"
alias herdr-ide="~/.dotfiles/scripts/herdr-ide"
alias herdr-ide2="~/.dotfiles/scripts/herdr-ide2"

# Load custom plugins
for file in $ZSH/custom/plugins/**/*.zsh; do
  source $file
done

export PATH="/home/fatah/.local/bin:$PATH"
