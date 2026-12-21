#!/usr/bin/env bash
set -euo pipefail

yay -S --needed --noconfirm ttf-liberation noto-fonts-cjk

ln -sfn ~/code/dotfiles/common/.config/fontconfig/ ~/.config/
