# GPi Case 2 - CM5 Patch Bundle

**[日本語版はこちら (Japanese)](README_ja.md)**

> **⚠️ WIP (Work In Progress): CM5 support is experimental. No guarantees.**

This repository contains two CM5-focused components for RetroFlag GPi Case 2:

1. Boot/display configuration files for CM5
2. Safe shutdown scripts and installer for CM5

## Repository Structure

| Folder | Purpose |
|---|---|
| `cm5_boot_configs/` | CM5 boot/display config templates (LCD and HDMI, English/Japanese comments) |
| `cm5_safe_shutdown/` | Safe shutdown Python script, systemd service, and installer script |

## Quick Start

### 1) Configure display mode (LCD or HDMI)

Go to `cm5_boot_configs` and follow the guide:

- [Boot Config Guide (EN)](cm5_boot_configs/README.md)
- [Boot Config Guide (JA)](cm5_boot_configs/README_ja.md)

### 2) Install SafeShutdown

Go to `cm5_safe_shutdown` and follow the guide:

- [SafeShutdown Guide (EN)](cm5_safe_shutdown/README.md)
- [SafeShutdown Guide (JA)](cm5_safe_shutdown/README_ja.md)

## Suggested Setup Flow

1. Prepare SD card and apply one display config from `cm5_boot_configs/`
2. Boot CM5 and verify display output (LCD or HDMI)
3. Install SafeShutdown from `cm5_safe_shutdown/`
4. Reboot and test the physical power button shutdown

## Notes

- The carrier board must be physically and electrically compatible with CM5.
- This project keeps CM4 compatibility considerations in comments, but the target is CM5.
- For detailed troubleshooting, use each folder's README.
