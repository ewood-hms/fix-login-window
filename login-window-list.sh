#!/bin/bash
# login-window-list.sh
# Switch the macOS login window between "List of users" and "Name and password".
#
# Usage:
#   sudo ./login-window-list.sh list     # show a list of users (default)
#   sudo ./login-window-list.sh name     # show name and password fields
#   ./login-window-list.sh status        # show the current setting
#
# Sets SHOWFULLNAME in /Library/Preferences/com.apple.loginwindow:
#   false = list of users, true = name and password.
# Takes effect the next time the login window appears.

set -euo pipefail

PLIST="/Library/Preferences/com.apple.loginwindow"
KEY="SHOWFULLNAME"

if [[ "$(uname)" != "Darwin" ]]; then
  echo "This script only works on macOS." >&2
  exit 1
fi

current() {
  if val=$(defaults read "$PLIST" "$KEY" 2>/dev/null); then
    [[ "$val" == "1" ]] && echo "name and password" || echo "list of users"
  else
    echo "list of users (key not set, system default)"
  fi
}

need_root() {
  if [[ $EUID -ne 0 ]]; then
    echo "This needs admin rights. Run: sudo $0 ${1:-list}" >&2
    exit 1
  fi
}

case "${1:-list}" in
  list)
    need_root list
    defaults write "$PLIST" "$KEY" -bool false
    echo "Login window is now: $(current)"
    ;;
  name)
    need_root name
    defaults write "$PLIST" "$KEY" -bool true
    echo "Login window is now: $(current)"
    ;;
  status)
    echo "Login window is currently: $(current)"
    ;;
  *)
    echo "Usage: sudo $0 [list|name]   or   $0 status" >&2
    exit 1
    ;;
esac

echo "Change applies at the next login window (log out or restart to see it)."
