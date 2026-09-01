#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_CONF="/etc/asound.conf"

require_root() {
  if [[ "${EUID}" -ne 0 ]]; then
    echo "Run as root: sudo ./switch.sh <on|off>"
    exit 1
  fi
}

get_conf() {
  local mode="${1}"
  echo "${SCRIPT_DIR}/${mode}.conf"
}

status_cmd() {
  if [[ ! -f "${TARGET_CONF}" ]]; then
    echo "status: unknown (/etc/asound.conf not found)"
    exit 0
  fi

  local tag
  tag=$(grep "PROFILE:" "${TARGET_CONF}" | head -1 | awk '{print $2}' || true)

  case "${tag}" in
    "MONO"|"NORMAL")
      echo "status: ${tag}"
      ;;
    *)
      echo "status: custom"
      ;;
  esac
}

on_cmd() {
  local conf
  conf=$(get_conf "mono")
  if [[ ! -f "${conf}" ]]; then
    echo "Error: ${conf} not found"
    exit 1
  fi
  require_root
  cp -f "${conf}" "${TARGET_CONF}"
  echo "mono: on"
}

off_cmd() {
  local conf
  conf=$(get_conf "normal")
  if [[ ! -f "${conf}" ]]; then
    echo "Error: ${conf} not found"
    exit 1
  fi
  require_root
  cp -f "${conf}" "${TARGET_CONF}"
  echo "mono: off"
}

usage() {
  cat <<'EOF'
Usage:
  sudo ./switch.sh on       # apply mono.conf
  sudo ./switch.sh off      # apply normal.conf
       ./switch.sh status   # show current mode
EOF
}

main() {
  local cmd="${1:-}"

  case "${cmd}" in
    on)
      on_cmd
      ;;
    off)
      off_cmd
      ;;
    status)
      status_cmd
      ;;
    *)
      usage
      exit 1
      ;;
  esac
}

main "$@"
