# GPi Case 2 - CM5 Patch Files

**[日本語版はこちら (Japanese)](README_ja.md)**

> **⚠️ WIP (Work In Progress): CM5 support is experimental. No guarantees.**

## File Structure

| File | Purpose |
|---|---|
| `en/config_lcd.txt` | CM4 / CM5 built-in LCD mode (DPI 640x480) — English comments |
| `en/config_hdmi.txt` | CM4 / CM5 HDMI output mode — English comments |
| `ja/config_lcd.txt` | CM4 / CM5 built-in LCD mode — Japanese comments |
| `ja/config_hdmi.txt` | CM4 / CM5 HDMI output mode — Japanese comments |

Pick the language you prefer, then copy the appropriate file to `/boot/firmware/config.txt`.

> See `ja/config_changes.md` for the Bookworm 64-bit / KMS change notes and the rationale behind the current config updates.

## Setup Guide

### Prerequisites

- Raspberry Pi OS (Bookworm or later) written to SD card
- CM5 installed on the GPi Case 2 carrier board

### Step 1: Prepare the SD Card

Mount the SD card on your PC and apply the config:

```bash
# For LCD mode (built-in screen)
cp en/config_lcd.txt /boot/firmware/config.txt

# For HDMI mode (external monitor)
# cp en/config_hdmi.txt /boot/firmware/config.txt

# Enable SSH (create empty file)
touch /boot/firmware/ssh
```

Configure WiFi via Raspberry Pi Imager or `raspi-config` beforehand.

### Step 2: Boot and Verify

1. Insert the SD card into CM5 and power on the GPi Case 2
2. LCD mode: check if the built-in screen displays video
3. HDMI mode: check if external monitor displays video
4. If no video, SSH in and troubleshoot:

```bash
# Check DPI/display kernel logs
dmesg | grep -E 'dpi|pinctrl|drm'

# Check GPIO state
cat /sys/kernel/debug/gpio

# Check display status
modetest -M vc4
```

> Note: HDMI mode has not been fully validated in this patch set. Use HDMI output at your own risk.

> If you need HDMI audio, remove PulseAudio on the Raspberry Pi OS image before booting:
>
> ```bash
> sudo apt remove --purge pulseaudio
> sudo reboot
> ```
>
> This helps avoid audio routing conflicts on KMS-based Bookworm systems.

### LCD Troubleshooting

If no video appears, refer to comments in `config_lcd.txt` and try in order:

1. Change `rgb666-padhi` → `rgb888`
2. Uncomment `hsync-invert`
3. Switch to `vsync-invert`
4. Try `pixclk-invert` (if noise is visible)
5. Fine-tune `clock-frequency` (23500000–25000000)

## Technical Differences: CM4 vs CM5

| Item | CM4 | CM5 |
|---|---|---|
| SoC | BCM2711 | BCM2712 |
| GPIO controller | On-SoC | Via RP1 chip |
| Display pipeline | FKMS | KMS/DRM only |
| DPI LCD | `dpi24.dtbo` + legacy config | `vc4-kms-dpi-generic` |
| DT overlay | `vc4-fkms-v3d` | `vc4-kms-v3d-pi5` |
| USB OTG | `dwc2` | `dwc2` (separate from RP1 xHCI) |

### LCD Timing Conversion

CM4 legacy config:

```ini
hdmi_timings=640 0 41 40 41 480 0 18 9 18 0 0 0 60 0 24000000 1
dpi_output_format=0x00016
```

CM5 (KMS) equivalent:

```ini
dtoverlay=vc4-kms-dpi-generic
dtparam=hactive=640,hfp=41,hsync=40,hbp=41
dtparam=vactive=480,vfp=18,vsync=9,vbp=18
dtparam=clock-frequency=24000000
dtparam=rgb666-padhi
```

## Known Risks

**The GPi Case 2 carrier board must be physically and electrically compatible with CM5.** While CM5 uses the same form-factor connector as CM4, some pin assignments differ. Depending on the carrier board's circuitry, DPI wiring may not be connected.
