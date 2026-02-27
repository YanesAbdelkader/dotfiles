#!/usr/bin/env bash

# Collect all normal windows with their workspace name
windows=$(swaymsg -t get_tree | jq -r '
  .. | objects
  | select(.name? and (.app_id? or .window_properties?))
  | select(.type? == "con")
  | "\(.id)|\(.app_id // "App")|\(.name)"
')

# Format for display: show title, keep ID hidden at start
formatted=$(echo "$windows" | awk -F"|" '
BEGIN { app_width=7; title_width=22 }
{
    app = $2
    if (length(app) > app_width) { app = substr(app,1,app_width-3) "..." }
    else { app = sprintf("%-" app_width "s", app) }

    title = $3
    if (length(title) > title_width) { title = substr(title,1,title_width-3) "..." }
    else { title = sprintf("%-" title_width "s", title) }

    printf "%s | %s | (%s)\n", app, title, $1
}')

# Launch fuzzel
row=$(echo "$formatted" | fuzzel --dmenu --width=45 --lines=8 -p "Switch to : ")

# Extract ID from the end
if [ -n "$row" ]; then
    winid=$(echo "$row" | grep -oE '[0-9]+' | tail -1)
    if [[ "$winid" =~ ^[0-9]+$ ]]; then
        swaymsg "[con_id=$winid] focus"
    fi
fi