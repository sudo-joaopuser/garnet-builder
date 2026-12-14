#!/usr/bin/env bash
# Runs a part of the chosen ROM: rom.sh sync, rom.sh patches or rom.sh build.
. "$(dirname "$0")/lib.sh"

if [ "$1" = sync ] && [ "$FIX" = true ]; then
  echo "Just fix and build: nothing is downloaded"
  exit 0
fi
part=$TASK/roms/$ROM/$1.sh
if [ "$1" = patches ] && [ ! -f "$part" ]; then
  echo "$ROM uses the trees as they are"
  exit 0
fi
[ -f "$part" ] || fail "$ROM has no $1.sh"
cd "$SOURCE"
. "$part"
