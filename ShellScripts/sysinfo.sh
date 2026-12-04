#!/usr/bin/env bash
# Author: Mohit Maurya

set -eu

STUDENT_NAME="Mohit Maurya"
ROLL_NUMBER="2601010145"

cpu_model=$(lscpu | awk -F: '/Model name:/ {sub(/^[[:space:]]+/, "", $2); print $2; exit}')
core_count=$(lscpu | awk -F: '
  /^Core\(s\) per socket:/ {gsub(/[[:space:]]/, "", $2); cores=$2}
  /^Socket\(s\):/ {gsub(/[[:space:]]/, "", $2); sockets=$2}
  END {if (cores && sockets) print cores * sockets; else print "Unknown"}
')
memory=$(free -h | awk '/^Mem:/ {printf "Total: %s | Used: %s", $2, $3}')

printf '%s\n' "========================================"
printf 'System Information Report\n'
printf 'Name: %s | Roll Number: %s\n' "$STUDENT_NAME" "$ROLL_NUMBER"
printf 'Date: %s\n' "$(date '+%Y-%m-%d')"
printf '%s\n' "========================================"
printf 'CPU: %s\n' "$cpu_model"
printf 'Physical cores: %s\n' "$core_count"
printf 'Memory: %s\n' "$memory"
printf '\nTop 3 processes by CPU usage:\n'
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
printf '\nReport generated successfully.\n'
