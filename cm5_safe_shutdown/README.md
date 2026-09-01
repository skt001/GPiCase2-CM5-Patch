# GPi Case 2 SafeShutdown — CM5 Port

**[日本語版はこちら (Japanese)](README_ja.md)**

Safe shutdown script for RetroFlag GPi Case 2, ported from Raspberry Pi CM4 to CM5. This version targets current 64-bit Raspberry Pi OS builds and CM5-based GPi Case 2 hardware.

## Changes (CM4 → CM5)

### retropie_safe_shutdown_gpi2.py

| Item | CM4 (Original) | CM5 (This version) |
|------|-----------------|---------------------|
| GPIO library | `RPi.GPIO` | `gpiozero` (`Button`, `OutputDevice`) |
| Architecture | `multiprocessing` + busy loop | `signal.pause()` event-driven |
| Command execution | `os.system()` + `sudo` | `subprocess.run()` (no sudo needed) |
| Double-run prevention | None | `_shutting_down` flag |
| Signal handling | None | SIGTERM / SIGINT with GPIO cleanup |
| LCD toggle feature | `lcdrun()` always-on monitor | Removed |
| Python version | `python` (2/3) | `python3` required |
| Shebang | None | `#!/usr/bin/env python3` |

### retropie_install_gpi2.sh

| Item | CM4 (Original) | CM5 (This version) |
|------|-----------------|---------------------|
| Dependencies | None | `python3-gpiozero` auto-installed via apt |
| File deployment | wget from GitHub | Local `cp` |
| LCD script download | `lcdfirst.sh`, `lcdnext.sh` | Removed |
| Auto-start method | `/etc/rc.local` append | systemd service (`gpi-safeshutdown.service`) |
| alsa-base.conf | wget download | Removed (unnecessary) |
| Error handling | None | `set -e` for fail-fast |

### Removed Files

- `retropielcdfirst.sh` — LCD/HDMI first-time toggle (unnecessary)
- `retropielcdnext.sh` — LCD/HDMI resident monitor (unnecessary)

## GPIO Pin Assignment

| Pin | BCM | Direction | Purpose |
|-----|-----|-----------|---------|
| GPIO 26 | 26 | IN (pull-up) | Power button detection |
| GPIO 27 | 27 | OUT (HIGH) | Power enable signal |

## Installation

### Prerequisites

- Raspberry Pi CM5 + GPi Case 2
- RetroPie installed
- Internet connection (for apt)

### Steps

```bash
# 1. Place this repository folder on your device
cd GPiCase2-CM5-Patch/cm5_safe_shutdown

# 2. Run as root
sudo bash retropie_install_gpi2.sh
```

The script will automatically:

1. Install `python3-gpiozero` package
2. Copy `retropie_safe_shutdown_gpi2.py` → `/opt/RetroFlag/SafeShutdown.py`
3. Copy `gpi-safeshutdown.service` → `/etc/systemd/system/`
4. Enable the systemd service
5. Reboot

### Manual Installation

```bash
sudo apt-get update
sudo apt-get install -y python3-gpiozero

sudo mkdir -p /opt/RetroFlag
sudo cp retropie_safe_shutdown_gpi2.py /opt/RetroFlag/SafeShutdown.py
sudo cp gpi-safeshutdown.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable gpi-safeshutdown.service
```

Reboot to apply:

```bash
sudo reboot
```

## Verification

After reboot, pressing the GPi Case 2 power button should quit EmulationStation and safely shut down the system.

## Troubleshooting

### Check service status

```bash
sudo systemctl status gpi-safeshutdown
```
