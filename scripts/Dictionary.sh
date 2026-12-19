#!/usr/bin/env bash
# ~/.local/bin/dict

lookup() {
    sdcv -enj -u 'reader.dict EN' "$1" 2>/dev/null \
        | jq -r '.[].definition' \
        | w3m -T text/html -dump
}

# Terminal mode: dict word
if [ -n "$1" ]; then
    lookup "$*"
    exit
fi

# Rofi mode: no arguments
word=$(rofi -dmenu -p "define" -lines 0 < /dev/null)
[ -z "$word" ] && exit

result=$(lookup "$word")
[ -z "$result" ] && result="No definition found for: $word"

printf '%s\n' "$result" | rofi -dmenu -p "$word" -i -no-custom -theme-str 'window {width: 60%; height: 80%;}'
