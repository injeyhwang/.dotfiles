# macOS dotfiles

My macOS dotfiles for an easy-peasy-lemon-squeezy setup with Tokyo Night!

I use [Rex](https://www.superlogical.com/rex) as my terminal and multiplexer and keep Ghostty around as a fallback. Ghostty and bat follow macOS appearance, and Neovim switches between Tokyo Night and Tokyo Night Day when the terminal reports an appearance change.

## Requirements

On macOS 15 or later, install [Homebrew](https://brew.sh/), then grab the tools I use:

```bash
brew install bat eza fd fzf git mise neovim ripgrep starship stow tree-sitter-cli zoxide
brew install anomalyco/tap/opencode-v2
brew install --cask rex-app
```

Optional: install Ghostty as a fallback. It includes JetBrains Mono.

```bash
brew install --cask ghostty
```

## Configurations

| Tool | Files managed by Stow |
| --- | --- |
| bat | `~/.config/bat/config` and `~/.config/bat/themes/` |
| Ghostty | `~/.config/ghostty/config` |
| mise | `~/.config/mise/config.toml` |
| Neovim | `~/.config/nvim/` |
| OpenCode | `~/.config/opencode/` |
| Starship | `~/.config/starship.toml` |
| Zsh | `~/.zshrc` |

## The setup

### 1. Clone the repo

```bash
git clone https://github.com/injeyhwang/.dotfiles.git ~/.dotfiles
cd ~/.dotfiles
```

### 2. Install Zinit

Zsh loads [Zinit](https://github.com/zdharma-continuum/zinit) for autosuggestions, completions, syntax highlighting, and fzf-tab. Skip this step if it's already installed at this path.

```bash
git clone https://github.com/zdharma-continuum/zinit.git "${XDG_DATA_HOME:-$HOME/.local/share}/zinit"
```

### 3. Symlink the dotfiles

From `~/.dotfiles`, preview the changes first. The repo's [`.stowrc`](.stowrc) sets `--no-folding` so Stow creates directories and symlinks individual files.

```bash
stow -nv .
```

If Stow reports conflicts, back up the existing files and move them out of the way. Once the preview looks good, apply the links:

```bash
stow .
```

### 4. Install runtimes and build the bat theme cache

Open a new Zsh session to load `~/.zshrc`, then run:

```bash
mise install
bat cache --build
bat --list-themes | grep tokyonight
```

mise installs the Node.js, Python, and Rust versions in [config.toml](.config/mise/config.toml). You should see both `tokyonight_night` and `tokyonight_day` in bat's theme list. Theme switching also works in pipelines and fzf previews.

### 5. Start Neovim

```bash
nvim
```

On first launch, lazy.nvim installs plugins and nvim-treesitter installs parsers. Mason installs the following tools as the relevant plugins load:

- **Language servers:** JSON Language Server (JSON/JSONC), LuaLS, Pyright, Ruff,
  rust-analyzer, Tombi (TOML), and vtsls
- **Formatters:** Prettier, shfmt, StyLua, and SwiftFormat
- **Linters:** ShellCheck and SwiftLint

Homebrew provides the Tree-sitter CLI. If Mason already has `tree-sitter-cli`
installed, run `:MasonUninstall tree-sitter-cli` to use the Homebrew version.

The Rust toolchain provides `rustfmt` and Clippy. For Swift development, install Xcode or a Swift toolchain that includes `sourcekit-lsp`.
