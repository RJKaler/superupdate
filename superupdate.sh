#!/bin/bash

#This is much more robust than my original. In this current form, an update is done on the following package managers: apt, snap and flatpak. 
#I'm still testing the code but so far am pleased with the results. 

set -euo pipefail

if ! [[ -d "$HOME/logs" ]]; then
    mkdir -vp "$HOME/logs"
fi

shortname="$(basename "$0")"

logfile="$HOME/logs/$shortname.log"

proc() {
    {
        echo "updated via superupdate"
        date
        echo "========================="
    } >> "$logfile"

}

{
    sudo apt-get update &&
    sudo apt-get upgrade -y &&
    sudo snap refresh &&
    sudo  systemctl daemon-reload  &&
    echo "Interpreting Flatpak state..." &&
    flatpak update -y | grep -v '^$' &&
    proc
    echo "finished!"

} 2>&1  | tee -a "$logfile"
