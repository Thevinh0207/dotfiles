HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt share_history hist_ignore_dups

autoload -Uz compinit && compinit
zstyle ':completion:*' menu select

bindkey -v
bindkey -M viins '^H' backward-kill-word

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PROMPT='[%n@%m %1~]%# '
case ":$PATH:" in
*":$HOME/.local/bin:"*) ;;
*) export PATH="$HOME/.local/bin:$PATH" ;;
esac
export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"

alias start-localhost='php -S localhost:8080 -t public public/index.php'

eval "$(zoxide init zsh)"

alias pgstart='sudo systemctl start postgresql'
alias pgstop='sudo systemctl stop postgresql'
alias mdbstart='sudo systemctl start mariadb'
alias mdbstop='sudo systemctl stop mariadb'
alias dbstatus='systemctl is-active postgresql mariadb'
alias packettracer='/usr/lib/packettracer/packettracer.AppImage'

source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

bindkey -M viins '^H' backward-kill-word
bindkey -M viins '^[[3;5~' kill-word
bindkey -M viins '^[[3~' delete-char
bindkey -M viins '^U' backward-kill-line
bindkey -M viins '^K' kill-line
bindkey -M viins '^W' backward-kill-word

# Generated for envman. Do not edit.
[ -s "$HOME/.config/envman/load.sh" ] && source "$HOME/.config/envman/load.sh"


# Added by Antigravity CLI installer
export PATH="/home/vinh/.local/bin:$PATH"

# opencode
export PATH=/home/vinh/.opencode/bin:$PATH
