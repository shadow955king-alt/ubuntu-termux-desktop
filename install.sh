#!/usr/bin/env bash
set -euo pipefail

GREEN='\033[1;32m'
BLUE='\033[1;34m'
YELLOW='\033[1;33m'
RED='\033[1;31m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TERMUX_PREFIX="${PREFIX:-/data/data/com.termux/files/usr}"
CONTAINER_NAME="ubuntu-desktop"
ROOTFS_DIR="$TERMUX_PREFIX/var/lib/proot-distro/containers/$CONTAINER_NAME/rootfs"

echo -e "${BLUE}============================================${NC}"
echo -e "${GREEN}   Ubuntu Desktop Installer for Termux      ${NC}"
echo -e "${BLUE}============================================${NC}"
echo ""

echo -e "${YELLOW}[1/4] Updating Termux packages and installing dependencies...${NC}"
pkg update -y
pkg upgrade -y -o Dpkg::Options::="--force-confnew" || true
pkg install -y x11-repo
pkg install -y termux-x11-nightly proot-distro pulseaudio wget curl git dbus

echo ""
echo -e "${YELLOW}[2/4] Preparing Ubuntu container ($CONTAINER_NAME)...${NC}"
if [ -d "$ROOTFS_DIR" ]; then
  echo -e "${GREEN}Container '$CONTAINER_NAME' already exists. Skipping rootfs install.${NC}"
elif [ -f "$SCRIPT_DIR/ubuntu-desktop-rootfs.tar.gz" ]; then
  echo -e "${BLUE}Found exported rootfs archive. Restoring '$CONTAINER_NAME'...${NC}"
  proot-distro restore "$SCRIPT_DIR/ubuntu-desktop-rootfs.tar.gz"
elif [ -f "$SCRIPT_DIR/ubuntu-desktop-rootfs.tar.xz" ]; then
  echo -e "${BLUE}Found exported rootfs archive. Restoring '$CONTAINER_NAME'...${NC}"
  proot-distro restore "$SCRIPT_DIR/ubuntu-desktop-rootfs.tar.xz"
else
  echo -e "${BLUE}Installing fresh Ubuntu via proot-distro...${NC}"
  proot-distro install ubuntu --override-alias "$CONTAINER_NAME"
  echo -e "${BLUE}Running Ubuntu desktop & OBS setup inside container...${NC}"
  proot-distro login "$CONTAINER_NAME" \
    --bind "$SCRIPT_DIR/scripts:/mnt/setup-scripts" \
    -- bash /mnt/setup-scripts/setup-ubuntu.sh
fi

echo ""
echo -e "${YELLOW}[3/4] Installing Termux:X11 & VNC launchers...${NC}"
mkdir -p "$HOME/.local/bin" "$TERMUX_PREFIX/bin"
cp "$SCRIPT_DIR/scripts/start-ubuntu-gnome" "$HOME/.local/bin/start-ubuntu-gnome"
cp "$SCRIPT_DIR/scripts/ubuntu-vnc" "$HOME/.local/bin/ubuntu-vnc"
chmod +x "$HOME/.local/bin/start-ubuntu-gnome" "$HOME/.local/bin/ubuntu-vnc"
ln -sf "$HOME/.local/bin/start-ubuntu-gnome" "$TERMUX_PREFIX/bin/ubuntu-desktop"
ln -sf "$HOME/.local/bin/ubuntu-vnc" "$TERMUX_PREFIX/bin/ubuntu-vnc"
chmod +x "$SCRIPT_DIR/menu.sh"

echo ""
echo -e "${YELLOW}[4/4] Verifying installation...${NC}"
command -v termux-x11 >/dev/null 2>&1 || echo -e "${RED}Warning: termux-x11 binary not found in PATH.${NC}"
command -v proot-distro >/dev/null 2>&1 || { echo -e "${RED}Error: proot-distro missing.${NC}"; exit 1; }

echo ""
echo -e "${GREEN}Done Installation${NC}"
echo -e "${BLUE}Run bash menu.sh${NC}"
echo ""
