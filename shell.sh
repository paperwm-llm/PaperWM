#!/usr/bin/env bash

# Simple helper script to start a nested Wayland GNOME Shell session

# The new dbus address is copied into the clipboard so you're able to run
# `M-x # gnome-shell-set-dbus-address` and paste the address.

export XDG_CONFIG_HOME=$HOME/paperwm/.config

eval $(dbus-launch --exit-with-session --sh-syntax)
echo $DBUS_SESSION_BUS_ADDRESS

if command -v wl-copy >/dev/null; then
    echo -n $DBUS_SESSION_BUS_ADDRESS | wl-copy
fi

echo "Running Wayland Gnome Shell"

dconf reset -f /  # Reset settings
dconf write /org/gnome/shell/enabled-extensions "['paperwm@paperwm.github.com']"

gnome-shell --nested --wayland

