# fix-login-window

Switch the macOS login window to show a **list of users** instead of requiring the username to be typed.

## Usage

```bash
sudo ./login-window-list.sh list     # list of users
sudo ./login-window-list.sh name     # name and password
./login-window-list.sh status
```

This sets `SHOWFULLNAME` in `/Library/Preferences/com.apple.loginwindow` (`false` = list of users, `true` = name and password). Takes effect at the next login window.

## Fleet deployment

- **MDM:** use the Login Window payload ("Show full name" option).
- **Script push:** run the script from your management tool.

## Notes

- Hide an account from the list: `sudo dscl . create /Users/<name> IsHidden 1`
- FileVault's pre-boot screen lists only FileVault-enabled users, independent of this setting.
