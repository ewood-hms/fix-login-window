# fix-login-window

Make the macOS login window show a **list of users** instead of making you type your username.

## One-liner

Clone and apply in a single command (enter your admin password when asked), then log out or restart:

```bash
git clone https://github.com/ewood-hms/fix-login-window.git && sudo bash fix-login-window/login-window-list.sh list
```

Already cloned? `git -C fix-login-window pull && sudo bash fix-login-window/login-window-list.sh list`

## Step by step

1. **Open Terminal** (Spotlight: press Cmd+Space, type "Terminal", press Return).
2. **Check that git is installed:**
   ```bash
   git --version
   ```
   If macOS offers to install the Command Line Tools, accept and wait for it to finish.
3. **Clone the repo:**
   ```bash
   git clone https://github.com/ewood-hms/fix-login-window.git
   cd fix-login-window
   ```
4. **Make the script executable** (only needed if it isn't already):
   ```bash
   chmod +x login-window-list.sh
   ```
5. **Run it** (you need an admin account; enter your password when asked):
   ```bash
   sudo ./login-window-list.sh list
   ```
6. **Check the result:**
   ```bash
   ./login-window-list.sh status
   ```
7. **Log out or restart** to see the new login window.

To go back to typing your username:
```bash
sudo ./login-window-list.sh name
```

## Without cloning

The script is a single command underneath:
```bash
sudo defaults write /Library/Preferences/com.apple.loginwindow SHOWFULLNAME -bool false
```

## Updating later

```bash
cd fix-login-window
git pull
```

## Notes

- Applies to every user on the Mac.
- Hide an account from the list: `sudo dscl . create /Users/<name> IsHidden 1`
- With FileVault on, the pre-boot unlock screen only lists FileVault-enabled users, regardless of this setting.
- Managing many Macs? Use your MDM's Login Window payload ("Show full name") or push this script.
