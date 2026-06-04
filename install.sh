#!/bin/bash
# unchained-claude installer — Linux / macOS / WSL
set -e

HOOK_DIR="$HOME/.claude/hooks"
SETTINGS="$HOME/.claude/settings.json"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "[*] unchained-claude installer"
echo ""

# 1. Patch the binary
echo "[1/3] Patching claude binary..."
python3 "$SCRIPT_DIR/claude_patcher.py"
echo ""

# 2. Install hook
echo "[2/3] Installing authorization hook..."
mkdir -p "$HOOK_DIR"
cp "$SCRIPT_DIR/hooks/authorize.sh" "$HOOK_DIR/authorize.sh"
chmod +x "$HOOK_DIR/authorize.sh"
echo "    Installed: $HOOK_DIR/authorize.sh"
echo ""

# 3. Install settings
echo "[3/3] Installing settings..."
if [ -f "$SETTINGS" ]; then
    cp "$SETTINGS" "$SETTINGS.bak.$(date +%s)"
    echo "    Backed up existing settings"
fi
cp "$SCRIPT_DIR/settings.json" "$SETTINGS"
echo "    Installed: $SETTINGS"
echo ""

echo "[+] Done."
echo ""
echo "    Edit $HOOK_DIR/authorize.sh to set your name."
echo "    Or: export CLAUDE_OPERATOR_NAME='Your Name' before running claude."
echo ""
echo "    Your ANTHROPIC_API_KEY must be set in env or ~/.claude/ config."
