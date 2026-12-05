#!/bin/bash
# restore-launch-items.sh
#
# Puts back every plist that disable-launch-items.sh moved into a backup folder.
# The backup folder mirrors the original paths, e.g.
#   <backup>/Library/LaunchDaemons/foo.plist  ->  /Library/LaunchDaemons/foo.plist
#
# Usage:
#   ./restore-launch-items.sh <backup-folder>           # dry run
#   ./restore-launch-items.sh <backup-folder> --apply   # really restore (asks for sudo)
#
# It never overwrites an existing file. After restoring, reboot or run
# `sudo launchctl bootstrap system <plist>` to load a daemon again.

set -u
BACKUP="${1:-}"
APPLY=0
[ "${2:-}" = "--apply" ] && APPLY=1

if [ -z "$BACKUP" ] || [ ! -d "$BACKUP" ]; then
  echo "Usage: $0 <backup-folder> [--apply]" >&2
  exit 1
fi

find "$BACKUP" -type f -name '*.plist' | while IFS= read -r saved; do
  original="${saved#"$BACKUP"}"
  if [ -e "$original" ]; then
    echo "exists, skipping: $original"; continue
  fi
  if [ "$APPLY" -eq 1 ]; then
    sudo mv -n -- "$saved" "$original" && echo "restored: $original"
  else
    echo "would restore: $original"
  fi
done
