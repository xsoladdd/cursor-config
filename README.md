# Cursor Config

My Cursor IDE settings, keybindings, and extensions.

## Setup on a new Mac

```bash
git clone <your-repo-url> ~/Dev/cursor-config
cd ~/Dev/cursor-config
chmod +x install.sh
./install.sh
```

Restart Cursor after running.

## What's included

| File | Description |
|------|-------------|
| `settings.json` | Editor settings (formatter, theme, tailwind, todo-tree, etc.) |
| `keybindings.json` | Custom keyboard shortcuts |
| `extensions.txt` | List of extension IDs to install |
| `install.sh` | One-command setup script |

## Updating

After changing settings in Cursor, copy them back:

```bash
cp ~/Library/Application\ Support/Cursor/User/settings.json .
cp ~/Library/Application\ Support/Cursor/User/keybindings.json .
```

Then commit and push.
