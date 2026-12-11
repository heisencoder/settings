# ~/.profile: executed by the command interpreter for login shells.
# This file is not read by bash(1), if ~/.bash_profile or ~/.bash_login
# exists.
# see /usr/share/doc/bash/examples/startup-files for examples.
# the files are located in the bash-doc package.

# the default umask is set in /etc/profile; for setting the umask
# for ssh logins, install and configure the libpam-umask package.
#umask 022

# if running bash
if [ -n "$BASH_VERSION" ]; then
    # include .bashrc if it exists
    if [ -f "$HOME/.bashrc" ]; then
	. "$HOME/.bashrc"
    fi
fi

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/bin" ] ; then
    PATH="$HOME/bin:$PATH"
fi

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/.local/bin" ] ; then
    PATH="$HOME/.local/bin:$PATH"
fi

#============================================================================
# Start of Matt's customizations
#
# Everything above this line is the stock Ubuntu ~/.profile from /etc/skel, as
# tracked on the `baseline` branch.  Interactive bash settings (history,
# prompt, aliases, vi mode) are in ~/.bashrc.

# Keep a deep bash history.  ~/.bashrc sets these for interactive shells.  They
# are exported here as well, so that every program in the session passes them
# on.  Without them, a bash that skips ~/.bashrc (`bash --norc`, or `sh` where
# sh is bash) truncates ~/.bash_history to 500 lines as soon as it starts.
export HISTSIZE=1000000
export HISTFILESIZE=2000000

# Rust toolchain installed by rustup
if [ -f "$HOME/.cargo/env" ]; then
    . "$HOME/.cargo/env"
fi
