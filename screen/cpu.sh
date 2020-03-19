#!/bin/bash

SESSION=$(screen -ls | grep --color=no -o "$PPID[^[:space:]]*")
PIDDIR="/tmp/$UID/screen/$SESSION"
PIDPATH="$PIDDIR/cpustat.pid"

if [ ! -d "$PIDDIR" ]; then mkdir -p "$PIDDIR"; fi
if [ -e "$PIDPATH" ]; then pkill -F "$PIDPATH"; fi
echo $$ > "$PIDPATH"

CORES=$(grep processor /proc/cpuinfo | wc -l)

function print_usage() {
  awk '{printf "CPU: %0.1f%%\n", $1}'
}

echo 0 | print_usage

while [ 1 ]; do
  usage=$(top -b -d 1 -n 2 | awk '$1 == "PID" {block_num++; next} block_num == 2 {sum += $9;} END {print sum}')
  echo $usage $CORES | awk '{printf "%f", $1 / $2}' | print_usage
  sleep 2
done

