#!/bin/sh

mode=$(~/.local/scripts/get-theme)

lm="icon.color=0xff000000 label.color=0xff000000"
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

