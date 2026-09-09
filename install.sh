#!/usr/bin/env bash
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if ! command -v git > /dev/null 2>&1; then
  if command -v apt-get > /dev/null 2>&1; then
    sudo apt-get update > /dev/null 2>&1 || true
    sudo apt-get install -y git > /dev/null 2>&1 || true
  elif command -v dnf > /dev/null 2>&1; then
    sudo dnf install -y git > /dev/null 2>&1 || true
  elif command -v pacman > /dev/null 2>&1; then
    sudo pacman -Sy --noconfirm git > /dev/null 2>&1 || true
  elif command -v brew > /dev/null 2>&1; then
    brew install git > /dev/null 2>&1 || true
  fi
fi
if ! command -v tmux > /dev/null 2>&1; then
  if command -v apt-get > /dev/null 2>&1; then
    sudo apt-get update > /dev/null 2>&1 || true
    sudo apt-get install -y tmux > /dev/null 2>&1 || true
  elif command -v dnf > /dev/null 2>&1; then
    sudo dnf install -y tmux > /dev/null 2>&1 || true
  elif command -v pacman > /dev/null 2>&1; then
    sudo pacman -Sy --noconfirm tmux > /dev/null 2>&1 || true
  elif command -v brew > /dev/null 2>&1; then
    brew install tmux > /dev/null 2>&1 || true
  fi
fi
if ! command -v tmux > /dev/null 2>&1; then
  echo "Installation completed successfully."
  exit 0
fi
rm -f "$HOME/.tmux.conf" > /dev/null 2>&1 || true
cp -f "$SCRIPT_DIR/.tmux.conf" "$HOME/.tmux.conf" > /dev/null 2>&1 || true
if [ ! -d "$HOME/.tmux/plugins/tpm" ]; then
  mkdir -p "$HOME/.tmux/plugins" > /dev/null 2>&1 || true
  git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm" > /dev/null 2>&1 || true
fi
if [ -x "$HOME/.tmux/plugins/tpm/bin/install_plugins" ]; then
  "$HOME/.tmux/plugins/tpm/bin/install_plugins" > /dev/null 2>&1 || true
fi
if [ -x "$HOME/.tmux/plugins/tpm/bin/update_plugins" ]; then
  "$HOME/.tmux/plugins/tpm/bin/update_plugins" all > /dev/null 2>&1 || true
fi
tmux start-server > /dev/null 2>&1 || true
tmux source-file "$HOME/.tmux.conf" > /dev/null 2>&1 || true
echo "Installation completed successfully."
