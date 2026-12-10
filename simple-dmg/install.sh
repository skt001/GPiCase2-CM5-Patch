#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
THEME_NAME="$(basename "$SCRIPT_DIR")"
FONT_DIR="$SCRIPT_DIR/assets/fonts"
FONT_FILE="$FONT_DIR/misaki_gothic.ttf"
THEMES_ROOT="${HOME}/.emulationstation/themes"
TARGET_DIR="$THEMES_ROOT/$THEME_NAME"
TMP_DIR="$(mktemp -d)"
ZIP_FILE="$TMP_DIR/misaki.zip"

cleanup() {
  rm -rf "$TMP_DIR"
}
trap cleanup EXIT

log() {
  printf '[install] %s\n' "$1"
}

download_font_zip() {
  local -a urls=(
    "https://littlelimit.net/arc/misaki/misaki_ttf_2021-05-05.zip"
  )
  local url

  for url in "${urls[@]}"; do
    if command -v curl >/dev/null 2>&1; then
      if curl -fL --retry 2 --retry-delay 1 "$url" -o "$ZIP_FILE"; then
        return 0
      fi
    elif command -v wget >/dev/null 2>&1; then
      if wget -O "$ZIP_FILE" "$url"; then
        return 0
      fi
    else
      log "curl or wget is required."
      return 1
    fi
  done

  return 1
}

extract_font() {
  if command -v unzip >/dev/null 2>&1; then
    unzip -o "$ZIP_FILE" -d "$TMP_DIR" >/dev/null
  elif command -v bsdtar >/dev/null 2>&1; then
    bsdtar -xf "$ZIP_FILE" -C "$TMP_DIR"
  else
    log "unzip or bsdtar is required."
    return 1
  fi

  mkdir -p "$FONT_DIR"

  local found
  found="$(find "$TMP_DIR" -type f \( -iname 'misaki_gothic.ttf' -o -iname 'misaki_gothic*.ttf' \) | head -n 1 || true)"

  if [[ -z "$found" ]]; then
    log "misaki_gothic.ttf was not found inside the archive."
    return 1
  fi

  cp "$found" "$FONT_FILE"
}

copy_local_font_if_present() {
  local local_font
  local_font="${MISAKI_FONT_PATH:-$FONT_FILE}"

  if [[ -f "$local_font" ]]; then
    if [[ "$local_font" -ef "$FONT_FILE" ]]; then
      return 0
    fi

    mkdir -p "$FONT_DIR"
    cp "$local_font" "$FONT_FILE"
    return 0
  fi

  return 1
}

find_system_font() {
  local found
  found="$(find "$HOME/.fonts" "$HOME/.local/share/fonts" /usr/share/fonts -type f -iname 'misaki_gothic*.ttf' 2>/dev/null | head -n 1 || true)"

  if [[ -n "$found" ]]; then
    mkdir -p "$FONT_DIR"
    cp "$found" "$FONT_FILE"
    return 0
  fi

  return 1
}

ensure_font() {
  if copy_local_font_if_present; then
    log "Using local Misaki font."
    return
  fi

  log "Fetching Misaki font."
  if download_font_zip && extract_font; then
    return
  fi

  log "Failed to download from network. Searching for system-installed font."
  if find_system_font; then
    log "Using system-installed Misaki font."
    return
  fi

  log "Could not obtain Misaki font. Please place assets/fonts/misaki_gothic.ttf and rerun."
  exit 1
}

copy_theme() {
  mkdir -p "$THEMES_ROOT"

  if command -v rsync >/dev/null 2>&1; then
    rsync -a --delete "$SCRIPT_DIR/" "$TARGET_DIR/"
  else
    rm -rf "$TARGET_DIR"
    mkdir -p "$TARGET_DIR"
    cp -a "$SCRIPT_DIR/." "$TARGET_DIR/"
  fi
}

ensure_font

log "Copying theme to ${TARGET_DIR}"
copy_theme

log "Done: ${TARGET_DIR}"
