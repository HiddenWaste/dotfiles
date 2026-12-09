#!/usr/bin/env bash
# Keybind cheatsheet, shown via toggle_tui_window.sh (class: tui-help)

B=$'\e[1m'; C=$'\e[36m'; Y=$'\e[33m'; R=$'\e[0m'

section() { printf "\n${B}${C}== %s ==${R}\n" "$1"; }
row()     { printf "  ${Y}%-20s${R} %s\n" "$1" "$2"; }

{
section "TUI APPLETS"
row "SUPER + W"          "WiFi (nmtui)"
row "SUPER + B"          "Bluetooth (bluetui)"
row "SUPER + M"          "System monitor (btop)"
row "SUPER + A"          "Audio mixer (pulsemixer)"
row "SUPER + T"          "Translate"
row "SUPER + SHIFT + T"  "Translate selection"
row "SUPER + SHIFT + /"  "This cheatsheet"

section "APPLICATIONS"
row "SUPER + Q"          "Kitty"
row "SUPER + SHIFT + Z"  "Kitty + zellij"
row "SUPER + Z"          "Zen browser"
row "SUPER + D"          "Discord"

section "ROFI"
row "SUPER + SPACE"      "App launcher"
row "SUPER + TAB"        "Window switcher"
row "SUPER + ESCAPE"     "Scripts hub"
row "SUPER + S"          "SSH"
row "SUPER + E"          "Unicode picker"

section "WINDOWS"
row "SUPER + h/j/k/l"        "Focus left/down/up/right"
row "SUPER + SHIFT + h/j/k/l" "Move window"
row "SUPER + F"          "Fullscreen"
row "SUPER + V"          "Toggle floating"
row "SUPER + C"          "Close window"
row "SUPER + 1-0"        "Go to workspace"
row "SUPER + SHIFT + 1-0" "Move window to workspace"

section "UTILITY"
row "SUPER + BACKSPACE"  "Lock screen"
row "SUPER + SHIFT + S"  "Screenshot to clipboard"
row "SUPER + P"          "Color picker script"
} | less -R
