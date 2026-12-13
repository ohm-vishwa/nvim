
#!/usr/bin/env bash

set -e

# ==========================================
# SETTINGS
# ==========================================

REPO="https://github.com/ohm-vishwa/nvim.git"

# ==========================================
# UPDATE UBUNTU
# ==========================================

echo "==> Updating Ubuntu..."

export DEBIAN_FRONTEND=noninteractive

apt update
apt upgrade -y

# ==========================================
# INSTALL DEPENDENCIES
# ==========================================

echo "==> Installing development dependencies..."

apt install -y \
  build-essential \
  clang \
  gcc \
  g++ \
  make \
  cmake \
  ninja-build \
  pkg-config \
  libtool \
  autoconf \
  automake \
  gettext \
  git \
  curl \
  wget \
  unzip \
  zip \
  ripgrep \
  fd-find \
  python3 \
  python3-pip \
  python3-venv \
  nodejs \
  npm \
  golang \
  lua5.4 \
  luarocks

# ==========================================
# INSTALL NEOVIM
# ==========================================

echo "==> Installing Neovim..."

apt install -y neovim

# ==========================================
# CONFIGURE BASH ALIAS
# ==========================================

echo "==> Setting Vim alias..."

if ! grep -qxF 'alias vim=nvim' "$HOME/.bashrc"; then
    echo 'alias vim=nvim' >> "$HOME/.bashrc"
fi

# ==========================================
# CLONE NEOVIM CONFIGURATION
# ==========================================

echo "==> Creating Neovim config directory..."

mkdir -p "$HOME/.config"

cd "$HOME/.config"

if [ -d "$HOME/.config/nvim/.git" ]; then
    echo "==> Neovim configuration already cloned."
elif [ -e "$HOME/.config/nvim" ]; then
    echo "ERROR: ~/.config/nvim exists but is not a Git repository."
    echo "Back up or move it before retrying."
    exit 1
else
    echo "==> Cloning GitHub configuration..."

    git clone "$REPO" nvim
fi

# ==========================================
# VERIFY INSTALLATION
# ==========================================

echo ""
echo "=========================================="
echo " INSTALLATION COMPLETED"
echo "=========================================="

nvim --version | head -n 1
git --version
gcc --version | head -n 1
clang --version | head -n 1
node --version
python3 --version

# ==========================================
# LAUNCH NEOVIM
# ==========================================

cd "$HOME"

source "$HOME/.bashrc"

echo ""
echo "==> Launching Neovim..."

exec nvim

