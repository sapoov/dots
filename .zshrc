
# @quakenotch-zsh-integration-begin
[[ "$TERM_PROGRAM" == "QuakeNotch" && -f ~/.quakenotch_zsh_init ]] && source ~/.quakenotch_zsh_init
# @quakenotch-zsh-integration-end

alias cls=clear
alias cd=z
alias ls="eza"
alias l="ls"
alias la="ls -la"
alias lg="lazygit"

export PATH="$PATH:/Users/sally/.local/bin"
export PATH="$PATH:/Users/sally/.local/scripts"
export VK_LAYER_PATH=/opt/homebrew/opt/vulkan-validationlayers/share/vulkan/explicit_layer.d

eval "$(zoxide init zsh)"


# Shopify Hydrogen alias to local projects
alias h2='$(npm prefix -s)/node_modules/.bin/shopify hydrogen'
