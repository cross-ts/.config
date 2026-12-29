#!/usr/bin/env zsh

ZSH_PLUGIN_DIR="${XDG_DATA_HOME}/zsh/plugins"
export ABBR_AUTO_LOAD=1
export FZF_DEFAULT_COMMAND='rg --hidden --no-ignore --files'

fpath=("${ZSH_PLUGIN_DIR}/zsh-completions/src" $fpath)

source "${ZSH_PLUGIN_DIR}/zsh-defer/zsh-defer.plugin.zsh" || return 1
zsh-defer compinit -C
zsh-defer source "${HOMEBREW_PREFIX}/opt/fzf/shell/key-bindings.zsh"
zsh-defer source "${ZSH_PLUGIN_DIR}/zsh-abbr/zsh-abbr.plugin.zsh"
zsh-defer source "${ZSH_PLUGIN_DIR}/zsh-autosuggestions/zsh-autosuggestions.plugin.zsh"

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
zsh-defer source "${ZSH_PLUGIN_DIR}/zsh-syntax-highlighting/zsh-syntax-highlighting.plugin.zsh"
