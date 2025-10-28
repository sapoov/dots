
install-xcode-command-line-tools() {
  echo "Installing Xcode Command Line Tools"
  xcode-select --install
}

install-homebrew() {
  echo "Installing homebrew..."
	/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
	PATH="/opt/homebrew/bin:$PATH" brew analytics off
}

install-xcode-command-line-tools
install-homebrew

PATH="/opt/homebrew/bin:$PATH" brew install just
PATH="/opt/homebrew/bin:$PATH" just

