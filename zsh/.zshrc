# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

#Alias section
alias godir="cd Documentos/Programming/Go"
alias pyenv=". env/bin/activate"
alias virtenv="python -m venv env"
alias clima="curl wttr.in"
# Lines configured by zsh-newuser-install
setopt correctall #Autocorrect syntax and arguments like files or dirs
#enable color
autoload -U colors && colors
PS1="%B%{$fg[red]%}[%{$fg[yellow]%}%n%{$fg[green]%}@%{$fg[blue]%}%M %{$fg[magenta]%}%~%{$fg[red]%}]%{$reset_color%}$%b "


#History
HISTFILE=~/.histfile
HISTSIZE=10000
SAVEHIST=10000

#bindkey -v
# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall

zstyle :compinstall filename '/home/edmartt/.zshrc'

export PATH=/usr/local/go/bin/:$PATH
export PATH=/usr/local/go/bin/:$(go env GOPATH)/bin:$PATH
export GO111MODULE=on

# Load the edit-command-line function lazily (only when first used)
autoload -Uz edit-command-line

# Register it as a zle widget so it can be bound to a key
zle -N edit-command-line

# Bind Ctrl+x Ctrl+e to open the current command in $EDITOR (returns to the prompt without running it)
bindkey '^x^e' edit-command-line

# Autocomplete
autoload -Uz compinit
compinit

zstyle ':completion:*' menu select # tab choose to browse files and directories
_comp_options+=(globdots) #includes hidden file for browse

source ~/powerlevel10k/powerlevel10k.zsh-theme
source <(kubectl completion zsh)
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
# End of lines added by compinstall
# Load zsh-syntax-highlighting; should be last.


source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh 2>/dev/null

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

#default editor
export VISUAL=nvim
export EDITOR="$VISUAL"

export PATH="$PATH:/home/$USER/.local/lib/python3.11/site-packages"

# for asking passphrase

export GPG_TTY=$(tty)
