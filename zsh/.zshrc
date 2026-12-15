# # This executes fastfetch whenever the terminal is opened
# fastfetch

# Path to Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

# Use hyphen-insensitive completion.
HYPHEN_INSENSITIVE="true"

# Plugins to load:
# Standard plugins can be found in $ZSH/plugins/
plugins=(
  git
  zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh

precmd() { echo } # this adds a one line space between commands to make them look better

# Preferred editor for local and remote sessions
 if [[ -n $SSH_CONNECTION ]]; then
   export EDITOR='vim'
 else
   export EDITOR='nvim'
 fi

# Custom aliases
alias summon="paru -S"
alias exile="paru -Rns"
alias transcend="paru -Syyu"
alias hunt="paru -Ss"
alias scout="paru -Q"
alias inspect="paru -Qi"

alias v="nvim"
alias cat="bat"
alias dc="concord"
alias clr="clear"
alias man="tldr"
# alias wine="WINEDLLOVERRIDES='d3d11,d3d10,d3d10core,dxgi,d3d12,d3d12core=n,b' wine"  # forces opengl
alias ls="ls --color"
alias ll="ls -lah --color"
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias als="grep '^alias' ~/.zshrc | cat -l bash -p"
alias md="mkdir -p"
alias rm="rm -rf"
alias si="fastfetch"
alias e="exit"
alias rld="source ~/.zshrc"

alias ga="git add"
alias gc="git commit"
alias gp="git push"
alias gs="git status"
alias gcm="git commit -m"
alias gcl="git clone"

alias cppc="clang++ -std=c++20 -pedantic-errors -Wall -Wextra -Wshadow -Wsign-conversion -Weffc++ -O2"

# Some path related settings
export PATH=$HOME/.local/bin:$PATH
export PATH="$HOME/bin:$PATH"
export PATH="$HOME/.local/go/bin:$HOME/go/bin:$PATH" # Go toolchain (user install, no sudo)
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
export MANPAGER="bat --color always"

export __GLX_VENDOR_LIBRARY_NAME=mesa
export MESA_LOADER_DRIVER_OVERRIDE=crocus
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"

# opencode
export PATH=/home/atsushi/.opencode/bin:$PATH

# ZVM
export ZVM_INSTALL="$HOME/.zvm/self"
if [ -d "$ZVM_INSTALL" ]; then
  export PATH="$PATH:$HOME/.zvm/bin"
  export PATH="$PATH:$ZVM_INSTALL"
fi

# spicetify
export PATH=$PATH:/home/atsushi/.spicetify
