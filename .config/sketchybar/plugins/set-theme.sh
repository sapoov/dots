#!/bin/sh

mode=$(~/.local/scripts/get-theme)

lm="icon.color=0xff575279 label.color=0xff575279"
dm="icon.color=0xffe0def4 label.color=0xffe0def4"

case $mode in
    light)
        sketchybar --set "/.*/" $lm
        sketchybar --default $lm
        sketchybar --bar color=0xfffaf4ed
        # osascript -e 'tell application "System Events" to tell every desktop to set picture to "~/Documents/Wallpapers/light-mode.jpeg"'
        rm $HOME/.config/alacritty/active.toml
        ln -s $HOME/.config/alacritty/dawn.toml $HOME/.config/alacritty/active.toml
        touch $HOME/.config/alacritty/alacritty.toml
        ;;
    dark)
        sketchybar --set "/.*/" $dm
        sketchybar --default $dm
        sketchybar --bar color=0xff232136
        # osascript -e 'tell application "System Events" to tell every desktop to set picture to "~/Documents/Wallpapers/dark-mode.jpeg"'
        rm $HOME/.config/alacritty/active.toml
        ln -s $HOME/.config/alacritty/moon.toml $HOME/.config/alacritty/active.toml
        touch $HOME/.config/alacritty/alacritty.toml
        ;;
esac

