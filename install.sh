#!/usr/bin/env bash
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$HOME/.termux-pro-toolkit"
cp "$DIR/toolkit.sh" "$HOME/.termux-pro-toolkit/toolkit.sh"
chmod +x "$HOME/.termux-pro-toolkit/toolkit.sh"
RC="$HOME/.bashrc"; touch "$RC"
grep -q "alias toolkit=" "$RC" || echo "alias toolkit='bash \$HOME/.termux-pro-toolkit/toolkit.sh'" >> "$RC"
echo "✅ Termux Pro Toolkit installed! Type 'toolkit' anytime."
echo "📢 Telegram: https://t.me/anonymous_modder_king"
bash "$HOME/.termux-pro-toolkit/toolkit.sh"
