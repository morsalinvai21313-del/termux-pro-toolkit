#!/usr/bin/env bash
rm -rf "$HOME/.termux-pro-toolkit"
if [ -f "$HOME/.bashrc" ]; then
  grep -v "alias toolkit=" "$HOME/.bashrc" > "$HOME/.bashrc.tmp" || true
  mv "$HOME/.bashrc.tmp" "$HOME/.bashrc"
fi
echo "✅ Termux Pro Toolkit removed."
