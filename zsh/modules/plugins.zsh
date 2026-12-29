#!/usr/bin/env zsh

MISE_INSTALLS="${MISE_DATA_DIR}/installs"
export ABBR_AUTOLOAD=1
export FZF_DEFAULT_COMMAND='rg --hidden --no-ignore --files'

fpath=("${MISE_INSTALLS}/http-zsh-completions/global/src" $fpath)

source "${MISE_INSTALLS}/http-zsh-defer/global/zsh-defer.plugin.zsh" || return 1
zsh-defer compinit -C
zsh-defer source "${HOMEBREW_PREFIX}/opt/fzf/shell/key-bindings.zsh"
zsh-defer source "${MISE_INSTALLS}/github-olets-zsh-abbr/global/zsh-abbr.plugin.zsh"
zsh-defer source "${MISE_INSTALLS}/http-zsh-autosuggestions/global/zsh-autosuggestions.plugin.zsh"

zsh-defer source "${ZDOTDIR}/zle/_editor"
zsh-defer source "${ZDOTDIR}/zle/_fzf_ghq_lookup"
zsh-defer source "${ZDOTDIR}/zle/_gh_copilot_suggest"
zsh-defer source "${ZDOTDIR}/zle/_pet_select"

bindkey '^o' _editor
bindkey '^G' _fzf_ghq_lookup
bindkey '^s' _gh_copilot_suggest
bindkey '^p' _pet_select

typeset -gA ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[path]='none'
ZSH_HIGHLIGHT_STYLES[alias]='fg=cyan,bold'
ZSH_HIGHLIGHT_STYLES[arg0]='fg=cyan,bold'
zsh-defer source "${MISE_INSTALLS}/http-zsh-syntax-highlighting/global/zsh-syntax-highlighting.plugin.zsh"
unset MISE_INSTALLS
