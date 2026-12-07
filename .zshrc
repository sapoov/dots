
if command -v tmux >/dev/null 2>&1 && [ -n "$PS1" ] && [ -z "$TMUX" ]; then
  exec tmux new-session -A -s main
fi

alias cls=clear
alias cd=z
alias l="ls"
alias la="ls -la"
alias lg="lazygit"

export PATH="$PATH:/Users/sally/.local/bin"
export PATH="$PATH:/Users/sally/.local/scripts"
export PATH="$(brew --prefix)/opt/python@3.11/libexec/bin:$PATH"

eval "$(zoxide init zsh)"

export JAVA_HOME=$(/usr/libexec/java_home -v 21)

autoload -Uz compinit
compinit


# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/opt/homebrew/anaconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/opt/homebrew/anaconda3/etc/profile.d/conda.sh" ]; then
        . "/opt/homebrew/anaconda3/etc/profile.d/conda.sh"
    else
        export PATH="/opt/homebrew/anaconda3/bin:$PATH"
    fi
fi
unset __conda_setup

export CONDA_PKGS_DIRS="$HOME/.conda-local/pkgs"
export CONDA_ENVS_PATH="$HOME/.conda-local/envs"

# <<< conda initialize <<<

export ARES="/Users/sally/Development/sardonyx"

