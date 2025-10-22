
# if [[ ! -v TMUX && $TERM_PROGRAM != "vscode" && $NO_TMUX != "yes" ]]; then
#   # output_names=($(tmux list-sessions -F\#S))
#   # exec tmux attach -t "${output_names[0]}"
#   tmux has-session -t "main" 2>/dev/null
#
#   if [ $? != 0 ]; then
#     # Set up your session
#     tmux new -s "main"
#   fi
#   exec tmux attach -t "main"
# fi

command_not_found_handler() {
    print -P "%F{13}i don't recognize $@ ?%f"
    return 127
}

alias cls=clear
alias ls = "eza"
alias l="ls"
alias la="ls -la"

export PATH="$PATH:/Users/sally/.local/bin"
export PATH="$PATH:/Users/sally/.local/scripts"
export PATH="$PATH:/opt/homebrew/opt/llvm/bin"
export PATH="$PATH:/opt/homebrew/bin"
export PATH="$PATH:/Library/Tex/texbin"

export DYLD_FALLBACK_LIBRARY_PATH="$DYLD_FALLBACK_LIBRARY_PATH:/Users/sally/.local/libs"

export EDITOR="nvim"

# eval "$(zoxide init zsh)"
eval "$(direnv hook zsh)"
export PATH="/opt/homebrew/opt/openjdk@17/bin:$PATH"
