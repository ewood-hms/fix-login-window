#!/bin/bash
# Toggle the macOS login window between "List of users" and "Name and password".
# Usage: sudo ./login-window-list.sh [list|name|status]
set -euo pipefail

PLIST=/Library/Preferences/com.apple.loginwindow

case "${1:-list}" in
  list)   defaults write "$PLIST" SHOWFULLNAME -bool false; echo "Login window: list of users" ;;
  name)   defaults write "$PLIST" SHOWFULLNAME -bool true;  echo "Login window: name and password" ;;
  status) defaults read "$PLIST" SHOWFULLNAME 2>/dev/null || echo "SHOWFULLNAME not set (default: list of users)" ;;
  *)      echo "Usage: sudo $0 [list|name|status]" >&2; exit 1 ;;
esac
