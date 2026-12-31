#!/usr/bin/env bash
set -euo pipefail

# Provisioning script for fresh ubuntu-desktop installs (when no rootfs tarball is present)
export DEBIAN_FRONTEND=noninteractive

apt-get update -y
apt-get upgrade -y
apt-get install -y \
  sudo curl wget git dbus-x11 x11-xserver-utils \
  gnome-session-flashback gnome-panel metacity gnome-terminal nautilus \
  gnome-tweaks gnome-system-monitor tigervnc-standalone-server \
  pulseaudio-utils libgl1-mesa-dri mesa-utils \
  firefox chromium obs-studio vlc gdebi synaptic \
  fonts-inter fonts-ubuntu ubuntu-wallpapers

# Create default ubuntu user with passwordless sudo
if ! id -u ubuntu >/dev/null 2>&1; then
  useradd -m -s /bin/bash -G sudo ubuntu
  echo "ubuntu:ubuntu" | chpasswd
fi
echo "ubuntu ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/90-ubuntu
chmod 440 /etc/sudoers.d/90-ubuntu

# Configure VNC password (123456) and xstartup
mkdir -p /home/ubuntu/.vnc
printf "123456\n123456\nn\n" | su - ubuntu -c "vncpasswd" >/dev/null 2>&1 || true

cat > /home/ubuntu/.vnc/xstartup <<'EOF'
#!/usr/bin/env bash
unset SESSION_MANAGER
unset DBUS_SESSION_BUS_ADDRESS
exec /usr/local/bin/start-ubuntu-gnome-session
EOF
chmod +x /home/ubuntu/.vnc/xstartup

cat > /usr/local/bin/start-vnc <<'EOF'
#!/usr/bin/env bash
vncserver -kill :1 >/dev/null 2>&1 || true
exec vncserver :1 -fg -geometry "${1:-1280x720}" -depth 24 -localhost no
EOF
chmod +x /usr/local/bin/start-vnc

cat > /usr/local/bin/start-ubuntu-gnome-session <<'EOF'
#!/usr/bin/env bash
set -u
unset DBUS_SESSION_BUS_ADDRESS
export HOME="${HOME:-/home/ubuntu}"
export USER="${USER:-ubuntu}"
export LANG="${LANG:-C.UTF-8}"
export LC_ALL="${LC_ALL:-C.UTF-8}"
export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
export XDG_CURRENT_DESKTOP="GNOME-Flashback:GNOME"
export XDG_SESSION_DESKTOP="gnome-flashback-metacity"
export XDG_SESSION_TYPE="x11"
export GDK_BACKEND="x11"
export LIBGL_ALWAYS_SOFTWARE=1
export NO_AT_BRIDGE=1
export QT_QPA_PLATFORM=xcb

xdg-user-dirs-update >/dev/null 2>&1 || true

dbus-run-session -- bash -c '
  gsettings set org.gnome.desktop.interface color-scheme "prefer-dark" 2>/dev/null || true
  /usr/libexec/gsd-xsettings >/dev/null 2>&1 &
  /usr/libexec/gsd-keyboard >/dev/null 2>&1 &
  /usr/libexec/gsd-media-keys >/dev/null 2>&1 &
  /usr/libexec/gsd-sound >/dev/null 2>&1 &
  metacity --replace >/dev/null 2>&1 &
  sleep 0.5
  gnome-flashback >/dev/null 2>&1 &
  sleep 0.5
  exec gnome-panel
'
EOF
chmod +x /usr/local/bin/start-ubuntu-gnome-session

# Configure OBS Studio for proot software rendering
mkdir -p /home/ubuntu/.config/obs-studio/basic/profiles/Untitled \
         /home/ubuntu/.config/obs-studio/basic/scenes \
         /home/ubuntu/Videos

cat > /home/ubuntu/.config/obs-studio/global.ini <<'EOF'
[General]
FirstRun=true

[BasicWindow]
PreviewEnabled=true
AlwaysOnTop=false
EOF

cat > /home/ubuntu/.config/obs-studio/basic/profiles/Untitled/basic.ini <<'EOF'
[General]
Name=Untitled

[Video]
BaseCX=1280
BaseCY=720
OutputCX=1280
OutputCY=720
FPSType=0
FPSCommon=30
ScaleType=bilinear

[Output]
Mode=Simple

[SimpleOutput]
FilePath=/home/ubuntu/Videos
RecFormat2=mkv
RecQuality=Stream
RecEncoder=x264
VBitrate=2500
ABitrate=128
Preset=ultrafast
StreamEncoder=x264

[Audio]
SampleRate=48000
ChannelSetup=Stereo
EOF

chown -R ubuntu:ubuntu /home/ubuntu
