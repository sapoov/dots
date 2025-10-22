#!/bin/sh

mode=$(~/.local/scripts/get-theme)

lm="icon.color=0xffaaaaff label.color=0xffaaaaff"
dm="icon.color=0xffffffff label.color=0xffffffff"

case $mode in
    light)
        sketchybar --set "/.*/" $lm
        sketchybar --default $lm
        ;;
    dark)
        sketchybar --set "/.*/" $dm
        sketchybar --default $dm
        ;;
esac

