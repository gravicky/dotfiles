typeset -U path PATH
# ================= PATH =================
export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"

# ================= History & options =================
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt share_history hist_ignore_all_dups hist_ignore_space extended_history
setopt auto_cd interactive_comments long_list_jobs

# Directory stack: `d` lists recent dirs, `1`..`9` jumps to them
setopt auto_pushd pushd_ignore_dups pushd_minus
alias d='dirs -v'
for index ({1..9}) alias "$index"="cd +${index}"; unset index

# ================= Completion =================
fpath=(~/.zfunc $fpath)
autoload -Uz compinit
# Full security check once a day, fast cached load otherwise
() {
  setopt local_options extended_glob
  if [[ -n ~/.zcompdump(#qN.mh+24) ]]; then compinit; else compinit -C; fi
}

[[ -d ~/.cache/zsh ]] || mkdir -p ~/.cache/zsh
[[ -z $LS_COLORS ]] && eval "$(dircolors -b)"
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' special-dirs true
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path ~/.cache/zsh/compcache
zstyle ':completion:*:descriptions' format '[%d]'
zstyle ':completion:*:git-checkout:*' sort false
zstyle ':completion:*' menu no

# fzf-tab look and previews
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -1 --color=always $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'eza -1 --color=always $realpath'
zstyle ':fzf-tab:*' switch-group '<' '>'

# ================= Key bindings =================
bindkey -e
WORDCHARS='' # stop ctrl + w etc at special chars
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search edit-command-line
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
zle -N edit-command-line
bindkey '^[[A' up-line-or-beginning-search   '^[OA' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search '^[OB' down-line-or-beginning-search
bindkey '^[[H' beginning-of-line '^[OH' beginning-of-line   # Home
bindkey '^[[F' end-of-line       '^[OF' end-of-line         # End
bindkey '^[[3~' delete-char                                 # Delete
bindkey '^[[1;5C' forward-word                              # Ctrl+Right
bindkey '^[[1;5D' backward-word                             # Ctrl+Left
bindkey '^[[Z' reverse-menu-complete                        # Shift+Tab
bindkey '^X^E' edit-command-line                            # Ctrl+X Ctrl+E: edit in nvim

# ================= Clipboard (copybuffer / copyfile) =================
# Wayland: wl-copy replaces xsel
copybuffer() { printf '%s' "$BUFFER" | wl-copy; }
zle -N copybuffer
bindkey '^O' copybuffer
copyfile() { wl-copy < "$1" && echo "Copied $1"; }

# ================= Git aliases (all of oh-my-zsh's) =================
# Helpers the plugin expects from oh-my-zsh's lib
__git_prompt_git() { GIT_OPTIONAL_LOCKS=0 command git "$@"; }
git_current_branch() {
  local ref
  ref=$(__git_prompt_git symbolic-ref --quiet HEAD 2>/dev/null)
  local ret=$?
  if [[ $ret != 0 ]]; then
    [[ $ret == 128 ]] && return
    ref=$(__git_prompt_git rev-parse --short HEAD 2>/dev/null) || return
  fi
  echo ${ref#refs/heads/}
}
source ~/.zsh/git.plugin.zsh

# ================= Aliases =================
alias ls='eza --color=auto --group-directories-first'
alias ll='eza -lh --color=auto --group-directories-first'
alias l='eza -lah --color=auto --group-directories-first'
alias la='eza -a --color=auto --group-directories-first'
alias tree='eza --tree'
alias cat='bat'
alias grep='rg'
alias vi='nvim'
alias du='ncdu'
alias md='mkdir -p'
alias ...='../..'
alias ....='../../..'
alias xit='exit'

# ================= Environment =================
export EDITOR=nvim
export PAGER=less
export LESS='-R'

# ================= Tools (order matters) =================
eval "$(starship init zsh)"
source <(fzf --zsh)                       # Ctrl+R history, Ctrl+T files, Alt+C cd
source ~/.zsh/fzf-tab/fzf-tab.plugin.zsh  # after compinit + fzf, before widget plugins
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
bindkey '^ ' autosuggest-accept           # Ctrl+Space accepts the grey suggestion
eval "$(zoxide init zsh)"

# Must be last
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

