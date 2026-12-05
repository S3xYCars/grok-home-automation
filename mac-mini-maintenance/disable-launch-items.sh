#!/bin/bash
# disable-launch-items.sh
#
# Reversibly disable third-party launch agents / daemons on macOS.
# Instead of deleting anything, each plist is unloaded and MOVED into a dated backup
# folder, so you can put it back with restore-launch-items.sh.
#
# Usage:
#   ./disable-launch-items.sh items.txt            # dry run (default): only prints what it would do
#   ./disable-launch-items.sh items.txt --apply    # really unload + move (asks for sudo)
#
# items.txt: one absolute plist path per line, '#' for comments. Example in items.example.txt.
# Only list items YOU have reviewed and decided to disable. Never list Apple's own
# (com.apple.*) services.

set -u

LIST="${1:-}"
APPLY=0
[ "${2:-}" = "--apply" ] && APPLY=1

if [ -z "$LIST" ] || [ ! -f "$LIST" ]; then
  echo "Usage: $0 items.txt [--apply]" >&2
  exit 1
fi

BACKUP="${BACKUP_DIR:-$HOME/.disabled_launch_items_$(date +%Y%m%d)}"
GUI_DOMAIN="gui/$(id -u)"
ok=0; skipped=0; failed=0

echo "Backup folder: $BACKUP"
[ "$APPLY" -eq 1 ] && echo "MODE: APPLY" || echo "MODE: dry run (nothing is changed)"
echo

while IFS= read -r plist; do
  # skip blanks and comments
  case "$plist" in ''|\#*) continue ;; esac

  echo "---- $plist"

  case "$plist" in
    /Library/LaunchAgents/*|/Library/LaunchDaemons/*|"$HOME"/Library/LaunchAgents/*) ;;
    *) echo "  refusing: path is not a launch agent/daemon location"; failed=$((failed+1)); continue ;;
  esac
  case "$(basename "$plist")" in
    com.apple.*) echo "  refusing: Apple system item"; failed=$((failed+1)); continue ;;
  esac

  if [ ! -f "$plist" ]; then
    echo "  not found, skipping"; skipped=$((skipped+1)); continue
  fi

  # Keep the original folder structure inside the backup so restore knows where it goes.
  dest="$BACKUP$plist"

  if [ -e "$dest" ]; then
    echo "  backup already exists, not overwriting: $dest"; skipped=$((skipped+1)); continue
  fi

  if [ "$APPLY" -eq 0 ]; then
    echo "  would unload and move to: $dest"
    continue
  fi

  label="$(/usr/libexec/PlistBuddy -c 'Print :Label' "$plist" 2>/dev/null || true)"
  # Unload (ignore errors: it may not be loaded)
  sudo launchctl bootout "$GUI_DOMAIN" "$plist" 2>/dev/null
  sudo launchctl bootout system "$plist" 2>/dev/null
  if [ -n "$label" ]; then
    sudo launchctl bootout "$GUI_DOMAIN/$label" 2>/dev/null
    sudo launchctl bootout "system/$label" 2>/dev/null
  fi

  mkdir -p "$(dirname "$dest")"
  if sudo mv -n -- "$plist" "$dest" && [ -f "$dest" ] && [ ! -e "$plist" ]; then
    echo "  moved to $dest"; ok=$((ok+1))
  else
    echo "  FAILED to move"; failed=$((failed+1))
  fi
done < "$LIST"

echo
echo "Done: $ok moved, $skipped skipped, $failed problems."
echo "Backup: $BACKUP"
echo "Restore with: ./restore-launch-items.sh \"$BACKUP\""
