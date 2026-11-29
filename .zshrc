# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# ==========================================================
# ZSH - Catppuccin Mocha
# ==========================================================

# Environment
export PATH="$HOME/.cargo/bin:$HOME/.local/bin:$PATH"
export HISTFILE="$HOME/.zsh_history"
export HISTSIZE=50000
export SAVEHIST=50000

# VirtualGL-safe sudo
sudo() {
    command env -u LD_PRELOAD /usr/bin/sudo "$@"
}

#Lazyvim alias
alias lvim='NVIM_APPNAME=nvim-lazyvim nvim'
alias sedit='sudoedit'
export SUDO_EDITOR='env NVIM_APPNAME=nvim-lazyvim nvim'

# Eza aliases
alias ls='eza --icons --color=always'
alias ll='eza -lah --icons --color=always'
alias la='eza -a --icons --color=always'
alias lt='eza --tree --icons'

# ==========================================================
# History
# ==========================================================

setopt EXTENDED_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_SAVE_NO_DUPS
setopt HIST_REDUCE_BLANKS
setopt SHARE_HISTORY
setopt HIST_VERIFY

# ==========================================================
# ZSH options
# ==========================================================

setopt AUTO_CD
setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS
setopt INTERACTIVE_COMMENTS
setopt NO_BEEP

# ==========================================================
# Completion
# ==========================================================

fpath=(/usr/share/zsh/site-functions $fpath)

autoload -Uz compinit
mkdir -p "${XDG_CACHE_HOME:-$HOME/.cache}/zsh"
compinit -d "${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump"

# Catppuccin Mocha completion colors
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# ==========================================================
# FZF - Catppuccin Mocha
# ==========================================================

export FZF_DEFAULT_OPTS='
--height=80%
--layout=reverse
--border=rounded
--info=inline
--color=fg:#cdd6f4,bg:#1e1e2e,hl:#f38ba8
--color=fg+:#cdd6f4,bg+:#313244,hl+:#f38ba8
--color=info:#cba6f7,prompt:#cba6f7,pointer:#f5c2e7
--color=marker:#a6e3a1,spinner:#f5c2e7,header:#89b4fa
'

# FZF key bindings
[[ -f /usr/share/fzf/key-bindings.zsh ]] && \
    source /usr/share/fzf/key-bindings.zsh

# ==========================================================
# FZF-TAB
# ==========================================================

source "$HOME/.config/zsh/plugins/fzf-tab/fzf-tab.plugin.zsh"

zstyle ':fzf-tab:*' fzf-flags \
    --color=fg:#cdd6f4,bg:#1e1e2e,hl:#f38ba8 \
    --color=fg+:#cdd6f4,bg+:#313244,hl+:#f38ba8 \
    --color=info:#cba6f7,prompt:#cba6f7,pointer:#f5c2e7 \
    --border=rounded

# Directory preview
zstyle ':fzf-tab:complete:cd:*' \
    fzf-preview 'ls -la --color=always ${(q)realpath}'

# ==========================================================
# AUTOSUGGESTIONS
# ==========================================================

source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.plugin.zsh

ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#6c7086'
ZSH_AUTOSUGGEST_STRATEGY=(history completion)

# ==========================================================
# ZOXIDE
# ==========================================================

if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init zsh)"
fi

# ==========================================================
# ==========================================================
# POWERLEVEL10K PROMPT
# ==========================================================

source ~/powerlevel10k/powerlevel10k.zsh-theme
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# ==========================================================
# FAST SYNTAX HIGHLIGHTING - LOAD LAST
# ==========================================================

source "$HOME/.config/zsh/plugins/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh"
fast-theme XDG:catppuccin-mocha >/dev/null 2>&1

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
