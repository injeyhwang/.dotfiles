# AGENTS.md

## Overview

Personal macOS dotfiles managed with GNU Stow, designed around a keyboard-driven
development workflow and consistent Tokyo Night appearance.

Read README.md for installation instructions and existing workflows.

## Principles

- Prefer simplicity, consistency, and maintainability.
- Prefer native functionality over additional plugins and dependencies.
- Preserve existing workflows unless explicitly asked to change them.
- Avoid premature abstractions and unnecessary configuration.
- Check installed versions and official documentation before introducing
  configuration options.
- Target macOS today. Keep shared scripts portable for future Linux use.

## Environment

- macOS 15 or later, primarily Apple Silicon.
- Zsh is the default shell.
- Rex is the primary terminal and multiplexer.
- The Brewfile installs Ghostty as the fallback terminal.
- Neovim is the primary editor.
- JetBrainsMono Nerd Font is the preferred terminal font.

## Dependency Management

Respect the existing ownership of dependencies.

| Manager | Responsibility |
| --- | --- |
| Homebrew | Applications and command-line utilities |
| mise | Language runtimes and toolchains |
| Zinit | Zsh plugins |
| lazy.nvim | Neovim plugins |
| Mason | Language servers, formatters, and linters |

- Keep the Brewfile synchronized with required Homebrew dependencies.
- Avoid installing the same tool through multiple package managers.
- Preserve the existing DMG installation of Rex and its preferences.
- Preserve Apple Git unless explicitly asked to replace it.
- Avoid unrelated dependency upgrades and lockfile changes.

## Configuration Conventions

- Match the existing style of surrounding files.
- Use ASCII art banners for primary configuration files and standalone scripts.
  Keep the shebang on the first line of executable scripts.
- Use section dividers where helpful in modules and supporting configuration.
- Keep comments in small utility files short and descriptive.
- Leave generated files and strict JSON free of decorative comments.
- Use standard Markdown headings in documentation.
- Make every banner line and section divider exactly 80 columns wide,
  including the comment prefix.
- Wrap comments at 80 columns.
- Use concise comments that explain intent and non-obvious decisions.
- Prefer descriptive names and explicit configuration.
- Use environment variables instead of machine-specific absolute paths.
- Keep configuration files self-contained where practical.

## Appearance

- Use Tokyo Night (Night) for dark mode and Tokyo Night Day for light mode.
- Follow macOS or terminal appearance automatically where supported.
- Prefer terminal-inherited colors for terminal utilities.
- Preserve Nerd Font icons and consistent visual conventions.
- Consider narrow terminal panes when designing layouts.

## Zsh

- Keep login environment and PATH configuration in .zprofile.
- Keep interactive configuration, aliases, and functions in .zshrc.
- Preserve support for interactive non-login shells and SSH sessions.
- Guard optional integrations with executable checks.
- Avoid unnecessary shell startup overhead.

## Neovim

- Use Lua and follow the existing modular configuration structure.
- Use Space as the leader key.
- Prefer Vim-native navigation and mnemonic keybindings.
- Check for existing mappings before adding new ones.
- Include descriptions for custom keybindings.
- Keep filetype-specific behavior in after/ftplugin where appropriate.
- Use the repository's StyLua configuration.
- Keep terminal management outside Neovim.

## Terminal Workflow

- Rex manages terminal panes, tabs, and sessions.
- OpenCode is launched manually in a separate Rex pane.
- Keep OpenCode permission requests and edit approvals in its TUI.
- Use mddog for Markdown previews and bat for text previews.
- Prefer Zsh, zoxide, and fzf for directory navigation.
- Preserve confirmation prompts for destructive file operations.

## Stow

- Edit files in the repository rather than their home directory symlinks.
- Preserve the existing --no-folding configuration.
- Exclude repository-only files through .stowrc.
- Preview changes with `stow -nv .` before applying them.
- Never overwrite conflicting files or use --adopt without approval.

## Validation

Run `./check.sh` from the repository root. Review any skipped checks and
pending Stow changes.

Verify behavior when syntax checks alone are insufficient.
Report any checks that could not be completed.

## Documentation

- Keep README.md synchronized with setup and workflow changes.
- Document new dependencies, keybindings, and manual setup steps.
- Keep documentation concise and practical.

## Git

- Review the working tree before making changes.
- Preserve unrelated and uncommitted user changes.
- Group commits by logical responsibility.
- Use `(refactor): <imperative description>` for commit messages.
- Commit and push only when explicitly requested.
- Never force-push or discard existing changes without approval.

## Safety

- These dotfiles are actively used and symlinked into the home directory.
- Treat configuration changes as changes to a live environment.
- Never commit credentials, tokens, secrets, or machine-specific state.
- Avoid destructive commands, application reinstalls, and preference resets
  without explicit approval.
- Use temporary directories and isolated sessions for testing.
