#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CURSOR_USER_DIR="$HOME/Library/Application Support/Cursor/User"

green() { printf '\033[0;32m%s\033[0m\n' "$1"; }
yellow() { printf '\033[0;33m%s\033[0m\n' "$1"; }
red() { printf '\033[0;31m%s\033[0m\n' "$1"; }

backup_file() {
  local file="$1"
  if [ -f "$file" ]; then
    local backup="${file}.backup.$(date +%Y%m%d%H%M%S)"
    cp "$file" "$backup"
    yellow "  Backed up existing file to $(basename "$backup")"
  fi
}

echo ""
green "=== Cursor Config Installer ==="
echo ""

# --- Settings & Keybindings ---
echo "1. Installing settings.json and keybindings.json..."
mkdir -p "$CURSOR_USER_DIR"

backup_file "$CURSOR_USER_DIR/settings.json"
cp "$SCRIPT_DIR/settings.json" "$CURSOR_USER_DIR/settings.json"
green "   ✓ settings.json"

backup_file "$CURSOR_USER_DIR/keybindings.json"
cp "$SCRIPT_DIR/keybindings.json" "$CURSOR_USER_DIR/keybindings.json"
green "   ✓ keybindings.json"

# --- Extensions ---
echo ""
echo "2. Installing extensions..."

CURSOR_CMD=""
if command -v cursor &>/dev/null; then
  CURSOR_CMD="cursor"
elif [ -f "/Applications/Cursor.app/Contents/Resources/app/bin/cursor" ]; then
  CURSOR_CMD="/Applications/Cursor.app/Contents/Resources/app/bin/cursor"
fi

if [ -n "$CURSOR_CMD" ]; then
  while IFS= read -r ext || [ -n "$ext" ]; do
    ext="$(echo "$ext" | tr -d '[:space:]')"
    [ -z "$ext" ] && continue
    echo "   Installing $ext..."
    "$CURSOR_CMD" --install-extension "$ext" 2>/dev/null || yellow "   ⚠ Failed to install $ext (may already be installed or unavailable)"
  done < "$SCRIPT_DIR/extensions.txt"
  green "   ✓ Extensions done"
else
  red "   ✗ Cursor CLI not found. Install extensions manually:"
  red "     Open Cursor → Cmd+Shift+P → 'Shell Command: Install cursor command'"
  red "     Then re-run this script."
fi

echo ""
green "=== Done! Restart Cursor to apply all changes. ==="
echo ""
