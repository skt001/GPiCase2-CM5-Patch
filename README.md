# GPi Case 2 - CM5 Patch Bundle

**[日本語版はこちら (Japanese)](README_ja.md)**

> **⚠️ WIP (Work In Progress): CM5 support is experimental. No guarantees.**

This repository contains patches and utilities for RetroFlag GPi Case 2 with Raspberry Pi CM5 support.

## Repository Structure

| Folder | Purpose |
|---|---|
| `cm5_boot_configs/` | CM5 boot/display config templates (LCD and HDMI, English/Japanese comments) |
| `cm5_safe_shutdown/` | Safe shutdown Python script, systemd service, and installer script |
| `simple-dmg/` | EmulationStation theme with install helper and optional font support |
| `stereo_downsample_fix/` | ALSA profile switch for stereo-downsample-to-mono fix |

## Quick Start

### 1) Configure display mode (LCD or HDMI)

Go to `cm5_boot_configs` and follow the guide:

- [Boot Config Guide (EN)](cm5_boot_configs/README.md)
- [Boot Config Guide (JA)](cm5_boot_configs/README_ja.md)

### 2) Install SafeShutdown

Go to `cm5_safe_shutdown` and follow the guide:

- [SafeShutdown Guide (EN)](cm5_safe_shutdown/README.md)
- [SafeShutdown Guide (JA)](cm5_safe_shutdown/README_ja.md)

### 3) Install the GNOME-style theme (optional)

Go to `simple-dmg` and read the theme instructions:

- [Theme Setup](simple-dmg/README.md)

### 4) Apply audio profile fix (optional)

Go to `stereo_downsample_fix` for ALSA profile switching:

- [Audio Fix Guide](stereo_downsample_fix/README.md)

## Suggested Setup Flow

1. Prepare SD card and apply one display config from `cm5_boot_configs/`
2. Boot CM5 and verify display output (LCD or HDMI)
3. Install SafeShutdown from `cm5_safe_shutdown/`
4. Reboot and test the physical power button shutdown

## Notes

- The carrier board must be physically and electrically compatible with CM5.
- This project keeps CM4 compatibility considerations in comments, but the target is CM5.
- For detailed troubleshooting, use each folder's README.
