# ╔════════════════════════════════════════════════════════════════════════════╗
# ║                                                                            ║
# ║                   ███████╗███████╗██╗  ██╗██████╗  ██████╗                 ║
# ║                   ╚══███╔╝██╔════╝██║  ██║██╔══██╗██╔════╝                 ║
# ║                     ███╔╝ ███████╗███████║██████╔╝██║                      ║
# ║                    ███╔╝  ╚════██║██╔══██║██╔══██╗██║                      ║
# ║                ██╗███████╗███████║██║  ██║██║  ██║╚██████╗                 ║
# ║                ╚═╝╚══════╝╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝                 ║
# ║                                                                            ║
# ╚════════════════════════════════════════════════════════════════════════════╝

# ==============================================================================
# Environment
# ==============================================================================

# Interactive non-login shells skip .zprofile, including `exec zsh`.
if [[ ! -o login && -r ${ZDOTDIR:-$HOME}/.zprofile ]]; then
  source "${ZDOTDIR:-$HOME}/.zprofile"
fi

# ==============================================================================
# Shell Options & History
# ==============================================================================

setopt auto_cd

HISTFILE="$HOME/.zsh_history"
HISTSIZE=20000
SAVEHIST=10000
setopt share_history
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_find_no_dups

# Search history by the prefix already typed.
bindkey '^P' history-search-backward
bindkey '^N' history-search-forward

# ==============================================================================
# Completion & fzf
# ==============================================================================

# Match lowercase input against both cases.
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
if [[ -n $LS_COLORS ]]; then
  zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
fi

# Inherit the terminal palette, including live theme changes.
export FZF_DEFAULT_OPTS="\
--color=base16,bg:-1,fg:-1,query:-1,gutter:-1 \
--color=bg+:bright-black,fg+:bright-white,selected-bg:black \
--color=spinner:cyan,hl:blue,hl+:blue \
--color=header:yellow,info:magenta,pointer:cyan \
--color=marker:magenta,prompt:blue,border:bright-black,label:-1"

if (( $+commands[fd] )); then
  export FZF_DEFAULT_COMMAND='fd --type file --follow --hidden --exclude .git'
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
fi

# Stack previews above results in narrow panes. Leave history search alone.
fzf_preview_opts="--preview-window='right,55%,<50(up,50%)' \
--bind=ctrl-/:toggle-preview"
if (( $+commands[bat] )); then
  export FZF_CTRL_T_OPTS="$fzf_preview_opts \
--preview 'bat --color=always --paging=never --line-range=:500 -- {}'"
fi
if (( $+commands[eza] )); then
  export FZF_ALT_C_OPTS="$fzf_preview_opts \
--preview 'eza -aTL2 --git-ignore -I .git --color=always --icons=always -- {}'"
fi
unset fzf_preview_opts

zstyle ':fzf-tab:*' use-fzf-default-opts yes
zstyle ':fzf-tab:*' switch-group '<' '>'
zstyle ':fzf-tab:complete:*' fzf-preview '
  if [[ -d $realpath ]] && (( $+commands[eza] )); then
    eza -1a --color=always --icons=always -- "$realpath"
  elif [[ -f $realpath ]] && (( $+commands[bat] )); then
    bat --color=always --line-range=:500 -- "$realpath"
  fi'

# ==============================================================================
# Zinit & Completion Plugins
# ==============================================================================

export ZINIT_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/zinit"

# Add plugin completions to fpath before compinit scans it.
if [[ -r "$ZINIT_HOME/zinit.zsh" ]]; then
  source "$ZINIT_HOME/zinit.zsh"
  zinit light zsh-users/zsh-completions
else
  print -P '%F{yellow}[zsh]%f Zinit is missing. Install it manually:'
  print -r '  git clone https://github.com/zdharma-continuum/zinit.git' \
    '"$ZINIT_HOME"'
fi

autoload -Uz compinit && compinit

# Let fzf handle **<Tab> and fall back to fzf-tab for ordinary completion.
if (( $+commands[fzf] )); then
  if (( $+functions[zinit] )); then
    zstyle ':completion:*' menu no
    zinit light Aloxaf/fzf-tab
  fi
  eval "$(fzf --zsh)"
fi

# ==============================================================================
# Aliases & Functions
# ==============================================================================

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# Confirm before overwriting or deleting files.
alias cp='cp -iv'
alias mv='mv -iv'
alias rm='rm -iv'

alias grep='grep --color=auto'
alias fgrep='grep -F'
alias egrep='grep -E'

alias nv='nvim'
alias oc='opencode'
alias -s txt="$EDITOR"
alias reload='exec zsh'

# macOS shortcuts
alias finder='open .'
alias cwd='print -rn -- "$PWD" | pbcopy'
alias ports='lsof -nP -iTCP -sTCP:LISTEN'
alias awake='caffeinate -i'

(( $+commands[bat] )) && alias cat='bat'

# Keep colors and icons out of pipelines.
if (( $+commands[eza] )); then
  alias ls='eza --color=auto --icons=auto'
  alias ll='ls -l --no-user --git-repos-no-status --time-style=long-iso'
  alias lt='ls --tree'
  alias lta='lt -a'
else
  alias ls='ls -h --color=auto'
  alias ll='ls -l'
fi
alias l='ls -1'
alias la='l -a'
alias lsa='ls -a'
alias lla='ll -a'

# Enter the exact directory we created, bypassing zoxide's fuzzy matching.
md() {
  mkdir -p -- "$1" && builtin cd -- "$1"
}

# Reuse the Ctrl+T preview and open the selected file in the current pane.
if (( $+commands[fzf] )); then
  vf() {
    local file
    file=$(FZF_DEFAULT_OPTS="$FZF_DEFAULT_OPTS $FZF_CTRL_T_OPTS" \
      fzf --scheme=path --no-multi) || return
    "$EDITOR" -- "$file"
  }
fi

# Enter accepts the directory open in xplr. Quitting leaves the shell in place.
if (( $+commands[xplr] )); then
  x() {
    local dir
    dir=$(command xplr --print-pwd-as-result --write0 -- "${1:-.}") || return
    dir=${dir%$'\0'}
    if [[ -n $dir && $dir != "$PWD" ]]; then
      builtin cd -- "$dir"
    fi
  }
fi

# ==============================================================================
# Shell Integrations
# ==============================================================================

[[ -r "$HOME/.config/op/plugins.sh" ]] && source "$HOME/.config/op/plugins.sh"

(( $+commands[mise] )) && eval "$(mise activate zsh)"
(( $+commands[zoxide] )) && eval "$(zoxide init --cmd cd zsh)"
(( $+commands[starship] )) && eval "$(starship init zsh)"

# Load widget wrappers after keybindings and keep syntax highlighting last.
if (( $+functions[zinit] )); then
  zinit light zsh-users/zsh-autosuggestions
  zinit light zsh-users/zsh-syntax-highlighting
fi
