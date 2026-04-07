#!/bin/bash
# ════════════════════════════════════════
# AI Translator for Hammerspoon — Installer
# ════════════════════════════════════════

set -e

HAMMERSPOON_DIR="$HOME/.hammerspoon"
INSTALL_DIR="$HAMMERSPOON_DIR/ai-translator"

echo "Installing AI Translator..."

# Check Hammerspoon
if [ ! -d "/Applications/Hammerspoon.app" ]; then
  echo "Hammerspoon not found. Installing via Homebrew..."
  brew install --cask hammerspoon
fi

# Create install directory
mkdir -p "$INSTALL_DIR"

# Copy files
cp translator.lua "$INSTALL_DIR/"
cp config.lua "$INSTALL_DIR/"

# Add require to init.lua if not already there
INIT="$HAMMERSPOON_DIR/init.lua"
touch "$INIT"

if ! grep -q "ai-translator" "$INIT"; then
  echo "" >> "$INIT"
  echo '-- AI Translator' >> "$INIT"
  echo 'require("ai-translator.translator")' >> "$INIT"
  echo "Added to $INIT"
fi

echo ""
echo "✓ Installed to $INSTALL_DIR"
echo ""
echo "Next steps:"
echo "  1. Edit $INSTALL_DIR/config.lua — fill in your API key"
echo "  2. Open Hammerspoon → Reload Config"
echo "  3. Grant Accessibility permission when prompted"
echo ""
echo "Default hotkeys:"
echo "  Option+Q → Translate selected text"
echo "  Option+W → Paste result"
