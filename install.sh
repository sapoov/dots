
install-xcode-command-line-tools() {
    echo "Installing Xcode Command Line Tools"
    xcode-select --install
}

install-nix() {
    echo "Installing nix (determinate systems)"
    curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
}

uninstall-nix() {
    echo "Uninstalling nix (determinate systems)"
	/nix/nix-installer uninstall
}

install-homebrew() {
    echo "Installing homebrew..."
	/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
	brew analytics off
}

uninstall-homebrew() {
    echo "Uninstalling homebrew..."
	NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/uninstall.sh)"
}

install-brew-packages() {
	echo "Installing Homebrew packages..."
	brew bundle --file=./Brewfile
}

stow-dotfiles() {
    echo "Stowing dotfiles"
    stow . --adopt
}

start-services() {
    echo "Starting skhd, yabai, sketchybar"
    skhd --start-service
	yabai --start-service
	brew services start sketchybar
}

reload-shell() {
    echo "Reloading shell..."
	source ~/.zshrc
}

install-xcode-command-line-tools
install-homebrew
install-brew-packages
install-nix
stow-dotfiles
start-services
reload-shell
