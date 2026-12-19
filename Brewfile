# ╔════════════════════════════════════════════════════════════════════════════╗
# ║                                                                            ║
# ║       ██████╗ ██████╗ ███████╗██╗    ██╗███████╗██╗██╗     ███████╗        ║
# ║       ██╔══██╗██╔══██╗██╔════╝██║    ██║██╔════╝██║██║     ██╔════╝        ║
# ║       ██████╔╝██████╔╝█████╗  ██║ █╗ ██║█████╗  ██║██║     █████╗          ║
# ║       ██╔══██╗██╔══██╗██╔══╝  ██║███╗██║██╔══╝  ██║██║     ██╔══╝          ║
# ║       ██████╔╝██║  ██║███████╗╚███╔███╔╝██║     ██║███████╗███████╗        ║
# ║       ╚═════╝ ╚═╝  ╚═╝╚══════╝ ╚══╝╚══╝ ╚═╝     ╚═╝╚══════╝╚══════╝        ║
# ║                                                                            ║
# ╚════════════════════════════════════════════════════════════════════════════╝

# ==============================================================================
# Command-Line Tools
# ==============================================================================

brew "bat"
brew "eza"
brew "fd"
brew "fzf"
brew "git"
brew "git-delta"
brew "mddog"
brew "mise"
brew "mole"
brew "neovim"
brew "ripgrep"
brew "starship"
brew "stow"
brew "tree-sitter-cli"
brew "xplr"
brew "zoxide"
brew "anomalyco/tap/opencode-v2"
cask "1password-cli"

# ==============================================================================
# Terminals
# ==============================================================================

cask "font-jetbrains-mono-nerd-font"
cask "ghostty"

# Leave existing DMG installations under Rex's own updater.
rex_installed = File.directory?("/Applications/Rex.app") ||
                File.directory?(File.expand_path("~/Applications/Rex.app"))
if !rex_installed || (HOMEBREW_PREFIX/"Caskroom/rex-app").directory?
  cask "rex-app"
end
