#!/usr/bin/env bash
set -u

GREEN='\033[1;32m'
BLUE='\033[1;34m'
RED='\033[1;31m'
CYAN='\033[1;36m'
YELLOW='\033[1;33m'
BOLD='\033[1m'
NC='\033[0m'

show_banner() {
  clear 2>/dev/null || true
  echo -e "${CYAN}====================================================${NC}"
  echo -e "${BOLD}         Ubuntu Desktop Menu (Termux:X11)           ${NC}"
  echo -e "${CYAN}====================================================${NC}"
  echo -e "${YELLOW}Guide:${NC}"
  echo -e "  • ${GREEN}Desktop${NC}: Starts Ubuntu GNOME Flashback on Termux:X11 (:0)."
  echo -e "    Open the ${BOLD}Termux:X11${NC} Android app to view the desktop."
  echo -e "  • ${BLUE}VNC${NC}: Starts TigerVNC server on display ${BOLD}:1${NC} (port ${BOLD}5901${NC})."
  echo -e "    Connect with any VNC Viewer to ${BOLD}127.0.0.1:5901${NC} (Pass: ${BOLD}123456${NC})."
  echo -e "  • ${RED}Exit${NC}: Close this menu."
  echo -e "${CYAN}----------------------------------------------------${NC}"
  echo ""
  echo -e "  ${GREEN}[1] Desktop (Termux:X11)${NC}"
  echo -e "  ${BLUE}[2] VNC Server (:1 / Port 5901)${NC}"
  echo -e "  ${RED}[3] Exit${NC}"
  echo ""
}

while true; do
  show_banner
  read -rp "Choose an option [1-3]: " choice
  case "$choice" in
    1)
      echo -e "\n${GREEN}Starting Ubuntu Desktop on Termux:X11 (:0)...${NC}"
      echo -e "${YELLOW}Open the Termux:X11 app now. Press Ctrl+C here to stop.${NC}\n"
      if command -v ubuntu-desktop >/dev/null 2>&1; then
        ubuntu-desktop
      elif [ -x "$HOME/.local/bin/start-ubuntu-gnome" ]; then
        "$HOME/.local/bin/start-ubuntu-gnome"
      else
        echo -e "${RED}Launcher not found. Please run: bash install.sh${NC}"
      fi
      read -rp "Press Enter to return to menu..." _
      ;;
    2)
      echo -e "\n${BLUE}Starting VNC Server on :1 (127.0.0.1:5901)...${NC}"
      read -rp "Resolution [default 1280x720]: " vnc_res
      vnc_res="${vnc_res:-1280x720}"
      echo -e "${BLUE}Connect VNC Viewer to 127.0.0.1:5901 (Password: 123456)${NC}"
      echo -e "${YELLOW}Keep this running. Press Ctrl+C here to stop VNC.${NC}\n"
      if command -v ubuntu-vnc >/dev/null 2>&1; then
        ubuntu-vnc "$vnc_res"
      elif [ -x "$HOME/.local/bin/ubuntu-vnc" ]; then
        "$HOME/.local/bin/ubuntu-vnc" "$vnc_res"
      else
        echo -e "${RED}VNC launcher not found. Please run: bash install.sh${NC}"
      fi
      read -rp "Press Enter to return to menu..." _
      ;;
    3)
      echo -e "\n${RED}Exiting... Goodbye!${NC}"
      exit 0
      ;;
    *)
      echo -e "\n${RED}Invalid option. Please enter 1, 2, or 3.${NC}"
      sleep 1
      ;;
  esac
done
