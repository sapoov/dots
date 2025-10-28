
echo "Installing homebrew..."
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
PATH="/opt/homebrew/bin:$PATH" brew analytics off


PATH="/opt/homebrew/bin:$PATH" brew install just
PATH="/opt/homebrew/bin:$PATH" just

