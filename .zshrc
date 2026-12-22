# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

DISABLE_AUTO_TITLE="true"

COMPLETION_WAITING_DOTS="true"

DISABLE_UNTRACKED_FILES_DIRTY="true"

HIST_STAMPS="mm/dd/yyyy"

fpath=(~/development/engine-tart/completions /opt/homebrew/share/zsh/site-functions $fpath)

plugins=(git)
autoload -U compinit && compinit

source $ZSH/oh-my-zsh.sh

DIRECTORY="$( cd "$( dirname "$( readlink ${funcsourcetrace[1]%:*})" )" && pwd )"
source "$DIRECTORY/.profile"

# tabtab source for packages
# uninstall by removing these lines
[[ -f ~/.config/tabtab/__tabtab.zsh ]] && . ~/.config/tabtab/__tabtab.zsh || true

# Add RVM to PATH for scripting. Make sure this is the last PATH variable change.
export PATH="$PATH:$HOME/.rvm/bin"
