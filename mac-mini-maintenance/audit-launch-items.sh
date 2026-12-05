#!/bin/bash
# audit-launch-items.sh  (read-only)
#
# Lists non-Apple launch agents/daemons so you can decide what to disable.
# Changes nothing.

for dir in /Library/LaunchAgents /Library/LaunchDaemons "$HOME/Library/LaunchAgents"; do
  echo "== $dir"
  ls -1 "$dir" 2>/dev/null | grep -v '^com\.apple\.' | sed 's/^/  /'
done

echo
echo "== Currently loaded, non-Apple (launchctl list)"
launchctl list 2>/dev/null | awk 'NR>1 && $3 !~ /^com\.apple\./ {print "  " $3}'
