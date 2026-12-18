#!/usr/bin/env bash
# install.sh - dependencies and dotfiles setup for Debian
set -u   # fail if an undefined variable is used

# ---------- Variables ----------
NVIM_URL="https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz"
NODE_VERSION="v26.15.1"   # adjust to the version you use
NODE_DIR="node-${NODE_VERSION}-linux-x64"
NODE_URL="https://nodejs.org/dist/${NODE_VERSION}/${NODE_DIR}.tar.gz"
TS_URL="https://github.com/tree-sitter/tree-sitter/releases/download/v0.26.1/tree-sitter-linux-x64.gz"
FONT_URL="https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.1/FiraCode.zip"
P10K_DIR="$HOME/powerlevel10k"   # must match the source line in your .zshrc
DOTFILES="$(cd "$(dirname "$0")" && pwd)"   # absolute path of the folder containing this script

# ---------- Functions ----------
# Install only the apt packages that are not installed yet
apt_install() {
  local missing=()
  for p in "$@"; do
    dpkg -s "$p" >/dev/null 2>&1 || missing+=("$p")
  done
  if [ ${#missing[@]} -gt 0 ]; then
    sudo apt update && sudo apt install -y "${missing[@]}"
  fi
}

# ---------- apt packages ----------
# Base tools, C compiler and cmake (treesitter/coc/telescope), search tools,
# font cache, emoji font, Go, kubectl and zsh-autosuggestions
echo "==> Base packages"
apt_install git curl wget unzip stow zsh build-essential cmake \
            ripgrep fd-find fontconfig fonts-noto-color-emoji \
            golang-go kubectl zsh-autosuggestions zsh-syntax-highlighting

# ---------- Neovim ----------
# Download the official tarball, extract it to /opt and link the binary into PATH
echo "==> Neovim"
if [ ! -d /opt/nvim-linux-x86_64 ]; then
  wget -O /tmp/nvim.tar.gz "$NVIM_URL" &&
  sudo tar -C /opt -xzf /tmp/nvim.tar.gz &&
  sudo chmod -R o+rX /opt/nvim-linux-x86_64 &&
  sudo ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
else
  echo "already installed"
fi

# ---------- Node.js ----------
# Same approach as Neovim: tarball (.tar.gz) in /opt, symlinks in /usr/local/bin
echo "==> Node.js"
if [ ! -d "/opt/$NODE_DIR" ]; then
  wget -O /tmp/node.tar.gz "$NODE_URL" &&
  sudo tar -C /opt -xzf /tmp/node.tar.gz &&
  sudo chmod -R o+rX "/opt/$NODE_DIR" &&
  for b in node npm npx; do
    sudo ln -sf "/opt/$NODE_DIR/bin/$b" "/usr/local/bin/$b"
  done
else
  echo "already installed"
fi

# ---------- tree-sitter-cli ----------
# Required by nvim-treesitter to compile parsers; single gzipped binary
echo "==> tree-sitter-cli"
if ! command -v tree-sitter >/dev/null 2>&1; then
  wget -O /tmp/tree-sitter.gz "$TS_URL" &&
  gunzip -f /tmp/tree-sitter.gz &&
  chmod +x /tmp/tree-sitter &&
  sudo mv /tmp/tree-sitter /usr/local/bin/tree-sitter
else
  echo "already installed"
fi

# ---------- vim-plug ----------
# Plugin manager for Neovim; PLUG is the standard autoload path
echo "==> vim-plug"
PLUG="${XDG_DATA_HOME:-$HOME/.local/share}/nvim/site/autoload/plug.vim"
if [ ! -f "$PLUG" ]; then
  curl -fLo "$PLUG" --create-dirs \
    https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
else
  echo "already installed"
fi

# ---------- Nerd Font ----------
# Download FiraMono Nerd Font, unzip it to the user fonts folder and refresh the cache
echo "==> FiraMono Nerd Font"
if ! fc-list : family | grep -qi "FiraMono Nerd Font"; then
  mkdir -p "$HOME/.local/share/fonts/FiraMono"
  wget -O /tmp/FiraMono.zip "$FONT_URL" &&
  unzip -oq /tmp/FiraMono.zip -d "$HOME/.local/share/fonts/FiraMono" &&
  fc-cache -f
else
  echo "already installed"
fi

# ---------- Powerlevel10k ----------
# Clone the theme only if the directory does not exist
echo "==> Powerlevel10k"
[ -d "$P10K_DIR" ] || git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$P10K_DIR"

# ---------- Stow ----------
echo "==> Stow"
cd "$DOTFILES" || exit 1

# Make sure ~/.config exists so stow links only nvim, not the whole folder
mkdir -p "$HOME/.config"

# Move existing real files aside so stow does not report conflicts
for f in .zshrc .p10k.zsh; do
  [ -e "$HOME/$f" ] && [ ! -L "$HOME/$f" ] && mv "$HOME/$f" "$HOME/$f.bak"
done
[ -d "$HOME/.config/nvim" ] && [ ! -L "$HOME/.config/nvim" ] && mv "$HOME/.config/nvim" "$HOME/.config/nvim.bak"

# Create the symlinks in $HOME for each package
stow -t "$HOME" nvim zsh

# ---------- Neovim plugins ----------
# Install plugins listed in init.vim without opening the UI
echo "==> Neovim plugins"
nvim --headless +PlugInstall +qall

echo
echo "Done. Manual steps:"
echo " - Select 'FiraMono Nerd Font Propo' in your terminal"
echo " - Run: chsh -s \"\$(which zsh)\" and log in again"
