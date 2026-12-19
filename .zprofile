# ╔════════════════════════════════════════════════════════════════════════════╗
# ║                                                                            ║
# ║        ███████╗██████╗ ██████╗  ██████╗ ███████╗██╗██╗     ███████╗        ║
# ║        ╚══███╔╝██╔══██╗██╔══██╗██╔═══██╗██╔════╝██║██║     ██╔════╝        ║
# ║          ███╔╝ ██████╔╝██████╔╝██║   ██║█████╗  ██║██║     █████╗          ║
# ║         ███╔╝  ██╔═══╝ ██╔══██╗██║   ██║██╔══╝  ██║██║     ██╔══╝          ║
# ║        ███████╗██║     ██║  ██║╚██████╔╝██║     ██║███████╗███████╗        ║
# ║        ╚══════╝╚═╝     ╚═╝  ╚═╝ ╚═════╝ ╚═╝     ╚═╝╚══════╝╚══════╝        ║
# ║                                                                            ║
# ╚════════════════════════════════════════════════════════════════════════════╝

# ==============================================================================
# Login Environment
# ==============================================================================

# Rex runs pane commands in a login shell without loading .zshrc.
typeset -U path PATH fpath FPATH

if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv zsh)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv zsh)"
fi
path=("$HOME/.local/bin" $path)

if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR=vim
else
  export EDITOR=nvim
fi
export VISUAL="$EDITOR"
