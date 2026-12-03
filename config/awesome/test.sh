#!/bin/sh

# Run this config in a nested Xephyr session, from wherever the script is called
CONFIG_DIR="$(cd "$(dirname "$0")" && pwd)"

Xephyr :5 -screen 1280x800 &
XEPHYR_PID=$!
trap 'kill $XEPHYR_PID 2>/dev/null' EXIT

sleep 1
DISPLAY=:5 awesome -c "$CONFIG_DIR/rc.lua"
