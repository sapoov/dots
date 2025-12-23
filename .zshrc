
command_not_found_handler() {
    print -P "%F{13}i don't recognize $@ ?%f"
    return 127
}

alias cls=clear
alias l="ls"
alias la="ls -la"

export PATH="$PATH:/Users/sally/.local/bin"
export PATH="$PATH:/Users/sally/.local/scripts"
export PATH="$PATH:/opt/homebrew/opt/llvm/bin"
export PATH="$PATH:/opt/homebrew/bin"
export PATH="$PATH:/Library/Tex/texbin"

export EDITOR="nvim"


export PATH=$PATH:/Users/sally/.spicetify
export PATH="/opt/homebrew/opt/swift/bin:$PATH"
