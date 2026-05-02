#!/bin/bash

WALL_DIR="$HOME/Pictures/wallpapers"
CACHE="$HOME/.cache/current_wall"

mapfile -t WALLS < <(ls "$WALL_DIR")
TOTAL=${#WALLS[@]}

[[ ! -f $CACHE ]] && echo 0 > "$CACHE"

IDX=$(cat "$CACHE")

if [ "$1" = "next" ]; then
  IDX=$(( (IDX + 1) % TOTAL ))
else
  IDX=$(( (IDX - 1 + TOTAL) % TOTAL ))
fi

echo "$IDX" > "$CACHE"
feh --bg-fill "$WALL_DIR/${WALLS[$IDX]}"
