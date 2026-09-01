# Stereo Downsample Fix (CM5 / GPi Case 2)

## Source URL

- https://sinisterspatula.github.io/RetroflagGpiGuides/StereoDownsampleFix

## Purpose

This folder provides a simple profile switch to toggle stereo-downsample-to-mono behavior via `/etc/asound.conf`.

It targets the current 64-bit CM4/CM5 version and uses shared ALSA profiles for both models.

- `normal.conf`: normal profile
- `mono.conf`: downmix profile
- `switch.sh`: profile switch script (`on` / `off` / `status`)

## PulseAudio Notice (Important)

If ALSA `default` is routed to PulseAudio, changing `/etc/asound.conf` may not affect playback through `-D default`.

Check:

```bash
aplay -L | grep -A1 '^default$'
```

If `default` points to PulseAudio, either:

1. Use an explicit ALSA device/profile for testing and apps.
2. Disable/remove PulseAudio path if you want ALSA `/etc/asound.conf` to fully control `default`.

## Usage

```bash
sudo ./switch.sh on
./switch.sh status
sudo ./switch.sh off
```

After switching, restart EmulationStation/emulators to ensure the new audio path is used.
