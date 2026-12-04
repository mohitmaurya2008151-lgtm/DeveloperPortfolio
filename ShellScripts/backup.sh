#!/usr/bin/env bash
# Author: Mohit Maurya

set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: ./backup.sh <folder>" >&2
  exit 1
fi

source_folder=${1%/}
if [[ ! -d "$source_folder" ]]; then
  echo "Error: folder does not exist: $source_folder" >&2
  exit 1
fi

backup_dir="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$backup_dir"
timestamp=$(date '+%Y-%m-%d_%H-%M-%S')
archive="$backup_dir/backup_${timestamp}.tar.gz"

if tar -czf "$archive" -C "$(dirname "$source_folder")" "$(basename "$source_folder")"; then
  size=$(du -h "$archive" | awk '{print $1}')
  result="SUCCESS: $archive ($size)"
  echo "$result"
else
  result="FAILED: $archive"
  echo "$result" >&2
  printf '%s %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$result" >> "$backup_dir/backup.log"
  exit 1
fi

printf '%s %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$result" >> "$backup_dir/backup.log"
