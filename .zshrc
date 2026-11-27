alias ks="echo '(｀・ω・´) カスは貴様だ！'"
# alias vim="nvim"
# alias vi="nvim"
# alias v="nvim"
alias g='git'
alias r='cd $(ghq root)/$(ghq list | fzf)'
alias xopen="xdg-open"
alias tf='terraform'
alias ls='ls --color=auto'

setopt share_history
# Ctrl + 矢印 / Backspace / Delete で単語単位に移動・削除する
WORDCHARS=${WORDCHARS//\/}             # "/" を単語の区切りにする
bindkey "^[[1;5C" forward-word         # Ctrl + →
bindkey "^[[1;5D" backward-word        # Ctrl + ←
bindkey "^H" backward-kill-word        # Ctrl + Backspace
bindkey "^[[3;5~" kill-word            # Ctrl + Delete

autoload -Uz compinit && compinit

typeset -U path PATH

eval "$(direnv hook zsh)"
eval "$(starship init zsh)"

export NVM_DIR="$([ -z "${XDG_CONFIG_HOME-}" ] && printf %s "${HOME}/.nvm" || printf %s "${XDG_CONFIG_HOME}/nvm")"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh" # This loads nvm
. "$HOME/.cargo/env"
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
[ -f ~/.zshrc.local ] && source ~/.zshrc.local

ZSH_AUTOSUGGEST_STRATEGY=(history completion)
source ~/dotfiles/zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/dotfiles/zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
if [ -f /etc/zsh_command_not_found ]; then
  . /etc/zsh_command_not_found
fi
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
