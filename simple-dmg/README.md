# simple-dmg Theme for EmulationStation

**[日本語版はこちら (Japanese)](README_ja.md)**

This folder contains a RetroPie / EmulationStation theme and a small installer script for the GPi Case 2 environment.

The theme prefers `misaki_gothic.ttf`, a compact bitmap Japanese font known for its crisp, pixel-friendly readability on small screens. Thank you to the Misaki font community for this classic style.

## Contents

- `theme.xml` — EmulationStation theme definition
- `install.sh` — installation helper for copying the theme and obtaining the required font
- `assets/` — theme resources and font support directory

## Installation

1. Copy or clone this repository to your RetroPie device.
2. Open a terminal and change to this folder:

```bash
cd ~/GPiCase2-CM5-Patch/simple-dmg
```

3. Run the installer:

```bash
bash install.sh
```

If the script prints a success message, the theme is installed to `~/.emulationstation/themes/simple-dmg`.

## Font requirements

The theme prefers `misaki_gothic.ttf`, and the installer tries the following methods to obtain it:

1. Copy from `MISAKI_FONT_PATH` if that environment variable is set.
2. Download from the configured URL.
3. Search for an existing `misaki_gothic*.ttf` file in common font locations.

If all methods fail, place `assets/fonts/misaki_gothic.ttf` manually and rerun the installer.

If the Misaki font is not available, EmulationStation can still fall back to a normal system font so the theme remains usable.

## Usage

Launch EmulationStation and select the `simple-dmg` theme from the theme settings.

## Notes

- The theme is designed for EmulationStation format version 6.
- `theme.xml` references `./assets/bg.png` and the optional font file.
- The theme is primarily a visual style package and does not modify RetroPie runtime behavior.
