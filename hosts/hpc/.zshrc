# Completions
fpath=("$ZSH_COMPLETIONS" $fpath)

# Oh My Zsh
ZSH_THEME=""
plugins=(git ssh-agent vi-mode virtualenv)
zstyle :omz:plugins:ssh-agent identities id_ed25519
export ZSH_COMPDUMP=$ZSH/cache/.zcompdump-$HOST
source "$ZSH/oh-my-zsh.sh"

# Autosuggestions
source "$ZSH_AUTOSUGGESTIONS"

# Powerlevel10k
source "$POWERLEVEL10K"
[[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh

# Enable ctrl+backspace
bindkey '^H' backward-kill-word

HISTFILE=~/.histfile
HISTSIZE=100000
SAVEHIST=100000

export LESSHISTFILE=/dev/null

[[ -f "$HOME/.aliasrc" ]] && source "$HOME/.aliasrc"
[[ -f "$HOME/.toolsrc" ]] && source "$HOME/.toolsrc"

PATH_SLURM_TOOLS="${HOME}/the-lair/hosts/hpc/slurm_tools.sh"
[[ -f "${PATH_SLURM_TOOLS}" ]] && source "${PATH_SLURM_TOOLS}"
