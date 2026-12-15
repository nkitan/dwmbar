#!/usr/bin/env bash

# Resolve the modules/ directory relative to this script so dwmbar works
# from any clone location (scripts/ sits next to modules/).
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
MODULE_DIR="$SCRIPT_DIR/../modules"

mkdir -p ~/cache

while true; do
	echo "$("$MODULE_DIR/update")" > ~/cache/dwmupdates.txt

	sleep 7200s
done &


while true; do
    UPT="  $("$MODULE_DIR/upt")"
	VOL="$("$MODULE_DIR/volume")"
	NET="$("$MODULE_DIR/network")"
    CPU=$("$MODULE_DIR/cpu")
	MEM="  $("$MODULE_DIR/memory")"
	TEMP="  $("$MODULE_DIR/temp")"
	UPDATES="  $(< ~/cache/dwmupdates.txt)"
	TIME="  $("$MODULE_DIR/clock")"
    BATT=$("$MODULE_DIR/battery")

	xsetroot -name "| $CPU | $MEM | $TEMP | $UPT | $UPDATES | $NET | $VOL | $BATT | $TIME"

	sleep 5s

done &
