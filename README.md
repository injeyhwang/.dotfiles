# macOS dotfiles

My macOS dotfiles for an easy-peasy-lemon-squeezy setup with Tokyo Night!

I use [Rex](https://www.superlogical.com/rex) for terminal panes and tabs, with
Ghostty as a fallback. I edit in Neovim, preview Markdown with
[mddog](https://mddog.dev/), and start OpenCode manually in a separate Rex pane.

## Requirements

Start with macOS 15 or later, the Xcode Command Line Tools, and
[Homebrew](https://brew.sh/). The [Brewfile](Brewfile) lists the dependencies.

## Configurations

| Tool | Files managed by Stow |
| --- | --- |
| bat | `~/.config/bat/config` and `~/.config/bat/themes/` |
| Ghostty | `~/.config/ghostty/config` |
| Git and delta | `~/.config/git/config` and `~/.config/git/ignore` |
| mddog | `~/.config/mddog/config.toml` and `~/.config/mddog/themes/` |
| mise | `~/.config/mise/config.toml` |
| Neovim | `~/.config/nvim/` |
| OpenCode | `~/.config/opencode/` |
| Rex | `~/.config/rex/init.lua` |
| Starship | `~/.config/starship.toml` |
| xplr | `~/.config/xplr/init.lua` |
| Zsh | `~/.zprofile` (login environment) and `~/.zshrc` (interactive shell) |

## The setup

### 1. Clone the repo

```bash
git clone https://github.com/injeyhwang/.dotfiles.git ~/.dotfiles
cd ~/.dotfiles
```

### 2. Install the tools

```bash
brew bundle install --no-upgrade
brew bundle check --no-upgrade
```

The Brewfile installs JetBrainsMono Nerd Font, Ghostty as a fallback terminal,
the 1Password CLI (`op`), and Mole (`mo`). It preserves DMG installs of Rex
in `/Applications` or `~/Applications`. On a new Mac it installs `rex-app`.

To keep Apple's Git, prefix both bundle commands with
`HOMEBREW_BUNDLE_BREW_SKIP=git`.

### 3. Install Zinit

Zsh loads [Zinit](https://github.com/zdharma-continuum/zinit) for autosuggestions, completions, syntax highlighting, and fzf-tab. Skip this step if it's already installed at this path.

```bash
git clone https://github.com/zdharma-continuum/zinit.git "${XDG_DATA_HOME:-$HOME/.local/share}/zinit"
```

### 4. Symlink the dotfiles

From `~/.dotfiles`, preview the changes first. The repo's [`.stowrc`](.stowrc) sets `--no-folding` so Stow creates directories and symlinks individual files.

```bash
stow -nv .
```

If Stow reports conflicts, back up the existing files and move them out of the way. Once the preview looks good, apply the links:

```bash
stow .
```

### 5. Set up the shell, runtimes, and themes

Open a new login shell (`exec zsh -l`). Rex also reads `~/.zprofile` when
launching commands in panes, so they can find Homebrew tools and `$EDITOR`
without loading interactive plugins. Then run:

```bash
mise install
bat cache --build
bat --list-themes | grep tokyonight
```

mise installs the Node.js, Python, and Rust versions in [config.toml](.config/mise/config.toml). You should see both `tokyonight_night` and `tokyonight_day` in bat's theme list. Theme switching also works in pipelines and fzf previews.

### 6. Configure Rex

In Rex, set **Interface → Appearance → Color scheme** to **Auto**. I use
JetBrainsMono Nerd Font at 15 pt and two custom palettes: `TokyoNight Day`
for light mode and `TokyoNight` for dark mode. Rex stores those settings in
the app. On a new Mac, import or recreate the palettes under **Themes**.
Ghostty and bat follow macOS appearance. Neovim and mddog follow the terminal.

Run these commands in Rex after changing `~/.config/rex/init.lua`:

```bash
rex config check
rex config reload
```

The config forwards `Cmd+Backspace` to applications and allows Rex to reopen
mddog previews of files under your home directory after a server restart.

### 7. Start Neovim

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

## Zsh shortcuts

| Key or command | Action |
| --- | --- |
| `Ctrl+T` | Preview files with bat and insert paths into the command line |
| `Alt+C` or `Esc` then `c` | Preview a directory tree with eza and enter it |
| `Ctrl+R` | Search command history |
| `vf` | Pick a file with fzf and open it in `$EDITOR` |
| `finder` | Open the current directory in Finder |
| `cwd` | Copy the current directory path without a trailing newline |
| `ports` | List listening TCP ports and the processes using them |
| `awake <command>` | Prevent idle sleep while a command runs |

`Ctrl+T` and `vf` use fd to find files, including dotfiles. Press `Tab` in
`Ctrl+T` to select multiple paths. In the file and directory pickers, press
`Ctrl+/` to toggle the preview. It moves above the results in narrow panes.

## Git and delta

Git reads `~/.config/git/config` before `~/.gitconfig`. Keep your name, email,
and signing settings in `~/.gitconfig`. The global ignore file covers macOS,
Vim, and Xcode. Keep project rules in `.gitignore`.

Fetching prunes stale remote-tracking branches. The first `git push` on a new
branch sets its upstream. `git pull` only fast-forwards; if the branches
diverge, choose `git merge` or `git rebase` explicitly. Git remembers conflict
resolutions for review and groups fixup commits during interactive rebases.

[Delta](https://dandavison.github.io/delta/) uses the terminal background to
choose a Tokyo Night theme from bat's cache. Run `bat cache --build` after
changing those themes. Diffs use a single column to fit narrow Rex panes.
Press `n` / `N` to jump between diff sections and `q` to exit the pager.

```bash
git diff                         # Review unstaged changes
git diff --staged                # Review staged changes
git add -p                       # Stage individual hunks
git diff | delta --side-by-side  # Compare in a wide pane
git --no-pager diff              # Bypass delta for this command
```

## Browse files with xplr

Run `x` in Zsh to explore the current directory, or `x ~/.dotfiles` to start
elsewhere. Use `l` to enter a directory, then press `Enter` to change the
shell to the directory you're viewing. Press `q` to leave the shell where it
started. The original `xplr` command still prints the result on `Enter`.

| Key | Action |
| --- | --- |
| `h` / `j` / `k` / `l` | Parent directory, down, up, enter directory |
| `Ctrl+D` / `Ctrl+U` | Move half a page down or up |
| `gg` / `G` | Jump to the first or last entry |
| `/` / `.` | Search the directory or toggle hidden files |
| `e` | Open the focused path in `$EDITOR` |
| `p` | Preview Markdown with mddog or other files with bat; `q` returns |
| `y` | Copy the focused absolute path to the macOS clipboard |
| `Space` / `u` | Toggle selection or clear all selections |
| `D` | Duplicate under a new name |
| `dd` | Review the paths and press `y` to move them to macOS Trash |
| `Ctrl+W 1` / `Ctrl+W 4` | Show or hide the help and selection panels |
| `?` | Show all keybindings |

Selections persist across directories. With nothing selected, `dd` acts on
the focused entry. Pressing `Enter` at the Trash prompt cancels.

## Preview Markdown

Open a saved Markdown file in Neovim inside Rex. Press `Space m p` in normal
mode or run `:Mddog` to open a preview on the right. Focus stays in Neovim.
Each save refreshes the preview. Each invocation opens a new pane, so press
`q` in the preview when you're done.

From a shell in Rex or Ghostty, run `mdd README.md` or use `mdd` to browse
Markdown files. The Tokyo Night themes use GitHub's layout with a maximum
page width of 80 terminal cells. Press `r` to reload theme changes.
