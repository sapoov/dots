
all: install-homebrew-packages stow-dotfiles reload-shell start-services install-nix

install-xcode-command-line-tools:
  @echo "Installing XCode Command Line Tools"
  xcode-select --install

install-nix:
  @echo "Installing nix (determinate systems)"
  curl -fsSL https://install.determinate.systems/nix | sh -s -- install --determinate

uninstall-nix:
  @echo "Uninstalling nix (determinate systems)"
  /nix/nix-installer uninstall

install-homebrew:
  @echo "Installing homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  PATH="/opt/homebrew/bin:$PATH" brew analytics off

uninstall-homebrew:
  @echo "Uninstalling homebrew..."
  NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/uninstall.sh)"

install-homebrew-packages:
  @echo "Installing homebrew packages..."
  PATH="/opt/homebrew/bin:$PATH" brew bundle --file=./Brewfile

stow-dotfiles:
  @echo "Stowing dotfiles"
  PATH="/opt/homebrew/bin:$PATH" stow . --adopt

start-services:
  @echo "Starting skhd, yabai, sketchybar..."
  skhd --start-service
  yabai --start-service
  brew services start sketchybar

reload-shell:
  @echo "Reloading shell"
  source ~/.zshrc
