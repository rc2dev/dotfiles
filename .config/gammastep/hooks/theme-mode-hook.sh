#!/usr/bin/env bash
#
# Hook to automatically set light/dark themes for day/night.
#
# Copyright (C) 2023 Rafael Cavalcanti <https://rafaelc.org/dev>
# Licensed under GPLv3

set -euo pipefail

set_theme() {
   theme-mode-xsettingsd "$1"
   notify-send --urgency=low --icon=gammastep "Gammastep" "Theme set to $1."
}

if [[ "$1" != "period-changed" ]]; then
   exit
fi

case "$3" in
    daytime)
       set_theme light
       ;;
    night)
       set_theme dark
       ;;
    transition)
       if [[ "$(date +%H)" -lt 12 ]]; then
          set_theme light
       else
          set_theme dark
       fi
       ;;
esac
