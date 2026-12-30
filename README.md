<div align="center">

<img src="assets/logo.jpg" alt="Ubuntu Desktop for Termux Logo" width="160" />

# Ubuntu Desktop for Termux

**A full, macOS-styled Ubuntu 26.10 Desktop (`GNOME Flashback`) running on Android via Termux, Termux:X11, and TigerVNC.**

![Platform](https://img.shields.io/badge/Platform-Android%20(Termux)-3DDC84?style=for-the-badge&logo=android&logoColor=white)
![Distro](https://img.shields.io/badge/Ubuntu-26.10%20ARM64-E95420?style=for-the-badge&logo=ubuntu&logoColor=white)
![Display](https://img.shields.io/badge/Display-Termux%3AX11%20%2B%20VNC-0ea5e9?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-blue?style=for-the-badge)

</div>

---

## About

**Ubuntu Desktop for Termux** turns your Android phone or tablet into a complete Linux desktop workstation — **without root**.

Built on top of `proot-distro` and **Termux:X11**, it delivers a responsive **GNOME Flashback** (`gnome-panel` + `metacity`) desktop customized with the **WhiteSur Dark** GTK/Libadwaita theme, **WhiteSur-dark** icons, **Bibata-Modern-Classic** cursor, and **PulseAudio** sound streaming. Whether you want to code in **VS Code**, browse with **Firefox / Chromium**, record with **OBS Studio**, or connect remotely over **TigerVNC**, everything is pre-configured and ready from one interactive menu.

---

## Screenshots

> *(Screenshots coming soon — upload your screenshots to `assets/` and link them below!)*

| Desktop View | Apps & Launcher |
| :---: | :---: |
| `assets/screenshot-1.png` | `assets/screenshot-2.png` |

---

## Features

- **Hardware-Accelerated Display (`Termux:X11 :0`)**: Fast, low-latency X11 rendering directly in the Termux:X11 Android app.
- **Built-in VNC Server (`:1` / Port `5901`)**: Connect with any VNC Viewer (e.g. BallVNC / RealVNC) on `127.0.0.1:5901` (default password: `123456`).
- **Polished WhiteSur Dark UI**: Top menu bar, centered floating dock, dark GTK3/Libadwaita theme, and crisp `Inter` typography.
- **Pre-installed & Configured Apps**:
  - **VS Code** (`--no-sandbox` wrapper for `proot`)
  - **Firefox** & **Chromium** (`--no-sandbox` wrapper)
  - **OBS Studio** (`32.2.2`, tuned for ARM64 software `x264` MP4 recording + 44.1 kHz PulseAudio capture)
  - **VLC Media Player**, **GDebi**, **Synaptic**, **Discover**, **Universal `.deb`/`.tar.gz` Installer**
- **Interactive Colored Menu (`menu.sh`)**:
  - **Green** `[1] Desktop (Termux:X11)` — Launch Ubuntu Desktop on `:0`
  - **Blue** `[2] VNC Server (:1 / Port 5901)` — Start TigerVNC with custom resolution
  - **Red** `[3] Exit` — Exit cleanly

---

## Requirements

- **Termux** (install from [GitHub Releases](https://github.com/termux/termux-app/releases) or F-Droid — *not* Google Play)
- **Termux:X11** Android APK ([GitHub Releases](https://github.com/termux/termux-x11/releases))
- ~6 GB free internal storage (for the prebuilt Ubuntu desktop rootfs)

---

## Installation

### Option A: Fresh / Git Clone Install
```bash
pkg update -y && pkg install -y git
git clone https://github.com/shadow955king-alt/ubuntu-termux-desktop.git
cd ubuntu-termux-desktop
bash install.sh
```

### Option B: Prebuilt Rootfs Release (Fastest)
Download both split parts (`ubuntu-termux-desktop.zip.partaa` and `ubuntu-termux-desktop.zip.partab`) from [Releases](https://github.com/shadow955king-alt/ubuntu-termux-desktop/releases), then run:
```bash
cat ubuntu-termux-desktop.zip.part* > ubuntu-termux-desktop.zip
unzip ubuntu-termux-desktop.zip
cd ubuntu-termux-desktop
bash install.sh
```

When installation completes, you will see:
```text
Done Installation
Run bash menu.sh
```

---

## Commands

| Command | Description |
| :--- | :--- |
| `bash install.sh` | Install Termux dependencies, restore/provision Ubuntu, and install launchers |
| `bash menu.sh` | Open the interactive Green / Blue / Red menu |
| `ubuntu-desktop` | Launch Ubuntu Desktop directly on Termux:X11 (`:0`) |
| `ubuntu-vnc` | Start TigerVNC on `:1` (`127.0.0.1:5901`, default `1280x720`) |
| `ubuntu-vnc 1920x1080` | Start TigerVNC with a custom screen resolution |

---

## Default Credentials

| Service | User / Host | Password |
| :--- | :--- | :--- |
| **Ubuntu (`sudo`)** | `ubuntu` | `ubuntu` (passwordless `sudo` enabled) |
| **VNC Server** | `127.0.0.1:5901` (`:1`) | `123456` |
