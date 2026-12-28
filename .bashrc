# ~/.bashrc
#
# Used on some systems such as dietpi.
# Based on Debian skel's bashrc.
# Author: Rafael Cavalcanti <dev@rafaelc.org>

# If not running interactively, don't do anything
# or e.g. rsync may throw warnings on some commands
[[ $- != *i* ]] && return


############################################################
### Prompt
############################################################

# Set variable identifying the chroot you work in (used in the prompt below)
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# Colorful PS1
PS1='\n${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\n\$ '


############################################################
### Behaviour
############################################################

# Check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize


############################################################
### History
############################################################

# Don't save lines starting with space to history
HISTCONTROL=ignorespace

# Append to the history file, don't overwrite it
shopt -s histappend

# History length
HISTSIZE=10000
HISTFILESIZE=10000

# Record and show the timestamp of commands
HISTTIMEFORMAT="%Y-%m-%d %H:%M  "

# Save each command to the history file right away, not only on exit
PROMPT_COMMAND="history -a${PROMPT_COMMAND:+; $PROMPT_COMMAND}"

# History completion
bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'


############################################################
### Completion
############################################################

# Enable programmable completion features (you don't need to enable
# this, if it's already enabled in /etc/bash.bashrc and /etc/profile
# sources /etc/bash.bashrc).
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

# Ignore case on completion (readline has no smart case)
bind 'set completion-ignore-case on'
# List the options on the first tab, instead of the second
bind 'set show-all-if-ambiguous on'
# Complete the common prefix first, before cycling through options
bind 'set menu-complete-display-prefix on'
# Color the options by file type, like ls
bind 'set colored-stats on'
# Cycle through options with tab (forward) and shift+tab (backward)
bind 'TAB: menu-complete'
bind '"\e[Z": menu-complete-backward'


############################################################
### Sourcing
############################################################

# zoxide
if command -v zoxide > /dev/null; then
  eval "$(zoxide init bash)"
fi

# aliases
source "$HOME/.config/zsh/aliases"
