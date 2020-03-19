#!/bin/bash

SESSION=$(screen -ls | grep --color=no -o "$PPID[^[:space:]]*")
PIDDIR="/tmp/$UID/screen/$SESSION"
PIDPATH="$PIDDIR/memstat.pid"

if [ ! -d "$PIDDIR" ]; then mkdir -p "$PIDDIR"; fi
if [ -e "$PIDPATH" ]; then pkill -F "$PIDPATH"; fi
echo $$ > "$PIDPATH"

while [ 1 ]; do
  free -m | head -n 2 | tail -n 1 | awk '{printf "MEM: %0.1f/%0.1fGB\n", $3 / 1024, $2 / 1024}'
  sleep 7
done


