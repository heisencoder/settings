# Matt's addition: this must run before the stock ~/.bashrc below, which
# truncates ~/.bash_history to 2000 lines.  The first time through, copy the
# existing history to ~/.bash_history_full, which the customizations at the end
# of this file use as HISTFILE.  The copy is linked into place, so that shells
# starting at the same moment can't replace it with an already truncated copy.
if [ ! -e ~/.bash_history_full ] && [ -s ~/.bash_history ]; then
    cp -p ~/.bash_history ~/.bash_history_full.$$ &&
        ln ~/.bash_history_full.$$ ~/.bash_history_full 2>/dev/null
    rm -f ~/.bash_history_full.$$
fi

# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=1000
HISTFILESIZE=2000

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
#shopt -s globstar

# make less more friendly for non-text input files, see lesspipe(1)
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# set variable identifying the chroot you work in (used in the prompt below)
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# set a fancy prompt (non-color, unless we know we "want" color)
case "$TERM" in
    xterm-color|*-256color) color_prompt=yes;;
esac

# uncomment for a colored prompt, if the terminal has the capability; turned
# off by default to not distract the user: the focus in a terminal window
# should be on the output of commands, not on the prompt
#force_color_prompt=yes

if [ -n "$force_color_prompt" ]; then
    if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
	# We have color support; assume it's compliant with Ecma-48
	# (ISO/IEC-6429). (Lack of such support is extremely rare, and such
	# a case would tend to support setf rather than setaf.)
	color_prompt=yes
    else
	color_prompt=
    fi
fi

if [ "$color_prompt" = yes ]; then
    PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
else
    PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$ '
fi
unset color_prompt force_color_prompt

# If this is an xterm set the title to user@host:dir
case "$TERM" in
xterm*|rxvt*)
    PS1="\[\e]0;${debian_chroot:+($debian_chroot)}\u@\h: \w\a\]$PS1"
    ;;
*)
    ;;
esac

# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    #alias dir='dir --color=auto'
    #alias vdir='vdir --color=auto'

    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

# colored GCC warnings and errors
#export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# some more ls aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

# Add an "alert" alias for long running commands.  Use like so:
#   sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

# Alias definitions.
# You may want to put all your additions into a separate file like
# ~/.bash_aliases, instead of adding them here directly.
# See /usr/share/doc/bash-doc/examples in the bash-doc package.

if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# enable programmable completion features (you don't need to enable
# this, if it's already enabled in /etc/bash.bashrc and /etc/profile
# sources /etc/bash.bashrc).
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

# ----------------------------------------------------------------------------
# Start of Matt's customizations
#
# Everything above this line, after the history copy at the very top, is the
# stock Ubuntu ~/.bashrc from /etc/skel, as tracked on the `baseline` branch.
# Leave it unmodified and override it below, so that a new baseline merges in
# cleanly.

# --- History ---

# Keep a deep history in its own file, ~/.bash_history_full.
#
# Bash truncates $HISTFILE the moment HISTFILESIZE is assigned.  The stock
# HISTFILESIZE=2000 above does that to the default ~/.bash_history at every
# startup, and a bash that never reads this file (`bash --norc`, or `sh` where
# sh is bash) cuts it to 500 lines.  Neither can reach a file that only this
# section names, so set the sizes first and switch files last.  HISTFILE is
# deliberately not exported.
HISTSIZE=1000000
HISTFILESIZE=2000000
HISTFILE=~/.bash_history_full

# Always append when saving history instead of overwriting the whole file
shopt -s histappend

# --- Shell options ---

# Enable directory expansion via ** operator
shopt -s globstar

# run BASH in vi mode
set -o vi

# Disable Ctrl-S XON/XOFF. This allows Ctrl-S to be forward search. See https://stackoverflow.com/a/791800
[ -t 0 ] && stty -ixon

# By default, allow the write attribute for groups to assist with using rootless docker
umask 002

export EDITOR=vim

# --- PATH ---

# Add personal bin directories, unless ~/.profile or a parent shell already did
for dir in ~/.cargo/bin ~/.local/bin ~/bin; do
  if [ -d "$dir" ] && [[ ":$PATH:" != *":$dir:"* ]]; then
    PATH=$dir:$PATH
  fi
done
unset dir

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# --- Aliases and functions ---

alias ls='ls --color=auto -A'
alias diff='diff -u --color=auto'
alias cd1='cd ..'
alias cd2='cd ../..'
alias cd3='cd ../../..'
alias cd4='cd ../../../..'
alias cd5='cd ../../../../..'
alias cd6='cd ../../../../../..'
alias gt='git town'

# Search and replace within git
# $1 = search string, $2 = replace string
gitsed() {
  echo "Before:"
  git grep $1
  git grep -lz $1 | xargs -0 -l sed -i -e "s/$1/$2/g"
  echo "After:"
  git grep $2
}

# --- Prompt ---

# Add run time to your prompt.
# See http://jakemccrary.com/blog/2015/05/03/put-the-last-commands-run-time-in-your-bash-prompt/
function timer_start {
  timer=${timer:-$SECONDS}
}

function timer_stop {
  timer_show=$(($SECONDS - $timer))
  # Also, immediately flush last command to .bash_history
  history -a
  unset timer
}

trap 'timer_start' DEBUG

# Append last command to .bash_history and show elapsed seconds
PROMPT_COMMAND="timer_stop"

# __git_ps1 normally arrives with bash-completion above.  Load it directly on
# machines that don't have bash-completion installed.
if ! declare -F __git_ps1 >/dev/null && [ -r /usr/lib/git-core/git-sh-prompt ]; then
  . /usr/lib/git-core/git-sh-prompt
fi

# See https://github.com/jcgoble3/gitstuff/blob/master/gitprompt.sh
git_status() {
    # Outputs a series of indicators based on the status of the
    # working directory:
    # + changes are staged and ready to commit
    # ! unstaged changes are present
    # ? untracked files are present
    # S changes have been stashed
    # P local commits need to be pushed to the remote
    local status="$(git status --porcelain 2>/dev/null)"
    local output=''
    if [[ -n $status ]]; then
        [[ -n $(grep -E '^[MADRC]' <<<"$status") ]] && output="$output+"
        [[ -n $(grep -E '^.[MD]' <<<"$status") ]] && output="$output!"
        [[ -n $(grep -E '^\?\?' <<<"$status") ]] && output="$output?"
    fi
    [[ -n $(git stash list 2>/dev/null) ]] && output="${output}S"
    [[ -n $(git log --branches --not --remotes 2>/dev/null) ]] && output="${output}P"
    echo $output
}

# The user name and the host name each get their own color, to show at a glance
# which account and which machine a terminal belongs to.
#   * Green is never used: it is the stock Ubuntu prompt color, so it marks an
#     account that doesn't have these settings installed.
#   * Red marks a user or host that isn't listed here yet.
case "$USER" in
  matt)  user_color='1;33' ;;  # yellow
  agent) user_color='1;35' ;;  # magenta
  *)     user_color='1;31' ;;  # red
esac

case "${HOSTNAME%%.*}" in
  heisenbook) host_color='1;36' ;;        # cyan
  aragorn)    host_color='1;38;5;208' ;;  # orange
  virtbox)    host_color='1;34' ;;        # blue
  rasp5)      host_color='1;38;5;205' ;;  # pink
  *)          host_color='1;31' ;;        # red
esac

# Line 1: exit status, user@host: directory [day time] (git branch)flags elapsed-seconds
# Line 2: $
PS1='\[\e]0;\u@\h: \w\a\]\n$? ${debian_chroot:+($debian_chroot)}'
PS1+="\[\e[${user_color}m\]\u\[\e[00m\]@\[\e[${host_color}m\]\h\[\e[00m\]"
PS1+=': \[\e[01;34m\]\w [\D{%a} \t]\[\e[01;32m\]$(__git_ps1)$(git_status) ${timer_show}s\n\[\e[00m\]\$ '
unset user_color host_color
