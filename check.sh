#!/bin/sh

# ╔════════════════════════════════════════════════════════════════════════════╗
# ║                                                                            ║
# ║                   ██████╗██╗  ██╗███████╗ ██████╗██╗  ██╗                  ║
# ║                  ██╔════╝██║  ██║██╔════╝██╔════╝██║ ██╔╝                  ║
# ║                  ██║     ███████║█████╗  ██║     █████╔╝                   ║
# ║                  ██║     ██╔══██║██╔══╝  ██║     ██╔═██╗                   ║
# ║                  ╚██████╗██║  ██║███████╗╚██████╗██║  ██╗                  ║
# ║                   ╚═════╝╚═╝  ╚═╝╚══════╝ ╚═════╝╚═╝  ╚═╝                  ║
# ║                                                                            ║
# ╚════════════════════════════════════════════════════════════════════════════╝

# Check the dotfiles without installing packages or changing symlinks.
set -eu
cd "$(dirname "$0")"

# ==============================================================================
# Core Checks
# ==============================================================================

echo "Checking Zsh and Git..."
zsh -n .zprofile
zsh -n .zshrc
git config --file .config/git/config --list >/dev/null
git diff --check HEAD

echo "Previewing Stow links..."
stow -nv .

# Look for Neovim's tools even when running outside the editor.
PATH="$PATH:${XDG_DATA_HOME:-$HOME/.local/share}/nvim/mason/bin"

# ==============================================================================
# macOS
# ==============================================================================

if [ "$(uname -s)" = Darwin ]; then
  PATH="$PATH:/Applications/Ghostty.app/Contents/MacOS"
  echo "Checking the Brewfile (using Apple Git)..."
  HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_BUNDLE_BREW_SKIP=git \
    brew bundle check --no-upgrade
fi

# ==============================================================================
# Optional Tools
# ==============================================================================

# Keep verbose reports out of the way unless a check fails.
optional() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "Skipping $1 (not found)"
    return
  fi
  echo "Checking $1..."
  report=$("$@") || {
    printf '%s\n' "$report" >&2
    exit 1
  }
}

optional stylua --check --config-path .config/nvim/stylua.toml \
  .config/nvim .config/rex
optional tombi lint --offline .config/*.toml .config/*/*.toml
optional rex config check .config/rex/init.lua
optional ghostty +validate-config --config-file="$PWD/.config/ghostty/config"

echo "All available checks passed."
