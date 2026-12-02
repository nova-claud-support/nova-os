#!/bin/bash
set -euo pipefail
sudo apt update
sudo apt install -y live-build debootstrap xorriso squashfs-tools
sudo lb clean --purge || true
sudo lb config --distribution bookworm --architectures amd64 --binary-images iso-hybrid --archive-areas "main contrib non-free non-free-firmware"
sudo lb build
