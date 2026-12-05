#!/usr/bin/env bash
# Lists dunst's notification history in rofi.
#   Enter  -> show the chosen notification again
#   Alt+c  -> clear the whole history

history=$(dunstctl history)

if [ "$(jq '.data[0] | length' <<<"$history")" -eq 0 ]; then
    notify-send -t 2000 "Notifications" "No notifications in history"
    exit 0
fi

# One line per notification: "<id>\t<app>: <summary> - <body>".
# The id column is hidden in rofi and only used to pick the notification.
choice=$(jq -r '.data[0][]
    | "\(.id.data)\t\(.appname.data): \(.summary.data) - \(.body.data | gsub("\\s+"; " ") | .[0:120])"' <<<"$history" \
    | rofi -dmenu -i \
        -p "Notifications" \
        -mesg "Enter: show again   ·   Alt+c: clear all" \
        -display-columns 2 \
        -display-column-separator $'\t' \
        -kb-custom-1 "Alt+c")
status=$?

case $status in
    0)  dunstctl history-pop "$(cut -f1 <<<"$choice")" ;;
    10) dunstctl history-clear ;;
esac
