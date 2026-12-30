# Ubuntu Desktop for Termux (Termux:X11 + VNC)

Run a full **Ubuntu Desktop (GNOME Flashback)** environment on Android inside **Termux** with **Termux:X11** hardware-accelerated display, **TigerVNC**, **OBS Studio**, **Firefox**, **Chromium**, **VS Code**, and a macOS-inspired **WhiteSur Dark** theme.

---

## Screenshots

| Desktop Preview | Browser & Dock |
| :---: | :---: |
| ![Desktop Preview](assets/desktop_preview.png) | ![Ubuntu Desktop](assets/ubuntu_desktop.jpg) |

---

## Features

- **Termux:X11 Native Display (`:0`)**: Smooth X11 desktop session via `termux-x11 :0 -ac` with PulseAudio sound (`127.0.0.1`).
- **TigerVNC Server (`:1` / Port `5901`)**: Built-in VNC server with custom resolution support (default `1280x720`, password `123456`).
- **GNOME Flashback + WhiteSur Dark UI**: Top bar + centered floating dock, `WhiteSur-Dark` GTK theme, `WhiteSur-dark` icons, and `Bibata-Modern-Classic` cursor.
- **Pre-configured Apps**:
  - **OBS Studio** (tuned for ARM64 `proot` software `x264` encoding + XSHM screen capture)
  - **Firefox** & **Chromium** (`--no-sandbox` wrapper)
  - **VS Code** (`--no-sandbox` wrapper)
  - **VLC**, **GDebi**, **Synaptic**, **Discover**
- **Interactive Colored Menu (`menu.sh`)**:
  - **Green** `[1] Desktop (Termux:X11)`
  - **Blue** `[2] VNC Server (:1 / Port 5901)`
  - **Red** `[3] Exit`

---

## Requirements

- [Termux](https://github.com/termux/termux-app/releases) (F-Droid / GitHub release — do not use the outdated Play Store version)
- [Termux:X11 Android App](https://github.com/termux/termux-x11/releases) (for Desktop mode)
- Optional: any VNC Viewer app (for VNC mode on `127.0.0.1:5901`)

---

## Quick Installation

```bash
git clone https://github.com/shadow955king-alt/ubuntu-termux-desktop.git
cd ubuntu-termux-desktop
bash install.sh
```

> If you downloaded the split prebuilt release (`ubuntu-termux-desktop.zip.partaa` + `ubuntu-termux-desktop.zip.partab`) from [Releases](https://github.com/shadow955king-alt/ubuntu-termux-desktop/releases), combine and unzip it first:
> ```bash
> cat ubuntu-termux-desktop.zip.part* > ubuntu-termux-desktop.zip
> unzip ubuntu-termux-desktop.zip
> cd ubuntu-termux-desktop
> bash install.sh
> ```

When installation finishes, it will prompt:
```text
Done Installation
Run bash menu.sh
```

---

## Commands

| Command | Description |
| :--- | :--- |
| `bash install.sh` | Install Termux dependencies, Ubuntu container, and launchers |
| `bash menu.sh` | Open the interactive Green/Blue/Red launch menu |
| `ubuntu-desktop` | Launch Ubuntu Desktop directly on Termux:X11 (`:0`) |
| `ubuntu-vnc` | Start TigerVNC server on `:1` (`127.0.0.1:5901`, default `1280x720`) |
| `ubuntu-vnc 1920x1080` | Start TigerVNC server with a custom resolution |
