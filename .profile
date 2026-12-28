# ~/.profile
#
# Executed by Bourne-compatible login shells.
# Used on some systems such as dietpi.
# Based on Debian's default.
#
# Author: Rafael Cavalcanti <dev@rafaelc.org>

if [ "$BASH" ]; then
  if [ -f ~/.zprofile ]; then
    . ~/.zprofile
  fi

  if [ -f ~/.bashrc ]; then
    . ~/.bashrc
  fi
fi

mesg n 2> /dev/null || true