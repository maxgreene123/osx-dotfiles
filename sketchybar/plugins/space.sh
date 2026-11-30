#!/bin/bash
# Colors a space item: blue when it is the active space, lighter while hovered.

if [ "$SELECTED" = "true" ]; then
  BG=0xff5ca6f5        # active: blue
  HOVER_BG=0xff9ab8ff
  ICON=0xff1a1b26      # active: dark icon, readable on blue
else
  BG=0x40ffffff        # inactive: translucent white
  HOVER_BG=0x60ffffff
  ICON=0xffffffff
fi

[ "$SENDER" = "mouse.entered" ] && BG=$HOVER_BG

sketchybar --set "$NAME" background.drawing=on background.color="$BG" icon.color="$ICON"
