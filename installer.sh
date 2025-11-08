#!/bin/bash

if [[ $EUID -ne 0 ]]; then
   echo "This script must be run as root" 
   exit 1
fi

USER_HOME=$(eval echo ~${SUDO_USER})

mkdir -p /usr/local/share/i3glock/
cp -p ./wallp.jpg /usr/local/share/i3glock/

mkdir -p $USER_HOME/.config/i3glock/
cp -p ./config $USER_HOME/.config/i3glock/

cp -p ./i3glock /usr/local/bin/
chmod +x /usr/local/bin/i3glock
