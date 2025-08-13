export PATH="/opt/homebrew/bin:/opt/homebrew/opt/:/usr/local/sbin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:$HOME/dev/go/bin:/usr/local/opt/postgresql@11/bin:/usr/local/opt/openjdk@11/bin:$PATH"

export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="robbyrussell"

ZSH_CUSTOM=~/.dotfiles/zsh-custom

plugins=(
  profiles
  git
  git-prompt
  tmux
  colored-man-pages
  dotenv
  docker
  terraform
  zsh-completions
  zsh-autosuggestions
)
fpath=(~/.dotfiles/zsh-custom/autocomplete/ $fpath)

source $ZSH/oh-my-zsh.sh
fpath=(~/.dotfiles/zsh-custom/autocomplete/ $fpath)

# User configuration

autoload -U compinit && compinit

export HIST_STAMPS='%d/%m/%y %T '

# Senstive functions which are not pushed to Github
if [ -f ~/.bash_private ]; then
  . ~/.bash_private
fi

# z navigation
. /opt/homebrew/etc/profile.d/z.sh

# of course
export EDITOR=nvim

if [ ! "$TMUX" = "" ]; then export TERM=xterm-256color; fi

autoload -U +X bashcompinit && bashcompinit
complete -o nospace -C /usr/local/bin/terraform terraform

#
compdef __start_kubectl k
source <(kubectl completion zsh)

alias vim=nvim

alias bat="bat --theme gruvbox-dark"
alias nvimdiff="nvim -d"
alias rgi="rg --ignore-case"
eval "$(gh copilot alias -- zsh)"

alias ls=eza

claude(){
  AWS_PROFILE=development-bedrock CLAUDE_CODE_USE_BEDROCK=1 /opt/homebrew/bin/claude $*
}

export DOCKER_HOST=unix:///Users/$USER/.colima/default/docker.sock
export TESTCONTAINERS_DOCKER_SOCKET_OVERRIDE=/var/run/docker.sock

export MANPAGER='nvim +Man!'

export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"
eval "$(pyenv virtualenv-init -)"
