#!/data/data/com.termux/files/usr/bin/bash
# ==============================================================================
# Executable  : ocr-vault.sh (Linked as `ocr-vault`)
# Location    : ~/tools/addons/ocr-vault/bin/ocr-vault.sh
# Description : CLI entrypoint for the multi-language OCR Vault suite.
# ==============================================================================

set -e

SCRIPT_DIR="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" && pwd)"
SUITE_ROOT="$(dirname "$SCRIPT_DIR")"

source "$SUITE_ROOT/config/ocr-vault.conf"
source "$SUITE_ROOT/lib/ocr_core.sh"

show_help() {
    cat << 'HELP'
================================================================================
 OCR-VAULT SUITE (eng + ukr + rus)
 Location: ~/tools/addons/ocr-vault/
================================================================================
Commands:
  ocr-vault scan <image> [tag] [langs]   Scan image -> Markdown note + clipboard
  ocr-vault latest [tag]                 Scan newest Android screenshot
  ocr-vault batch <folder> [tag]         OCR all images in a folder
  ocr-vault search <pattern>             Search all saved OCR notes (regex/plain)
  ocr-vault list                         List all saved OCR notes
  ocr-vault help                         Show this help screen
================================================================================
HELP
}

case "${1:-help}" in
    scan)
        vault_scan_image "$2" "$3" "$4"
        ;;
    latest)
        LATEST=$(ls -t /sdcard/Pictures/Screenshots/* /sdcard/DCIM/Screenshots/* 2>/dev/null | head -n 1)
        [ -z "$LATEST" ] && { echo "[!] No screenshots found."; exit 1; }
        vault_scan_image "$LATEST" "${2:-screenshot}"
        ;;
    batch)
        vault_batch_folder "$2" "$3"
        ;;
    search)
        vault_search "$2"
        ;;
    list)
        vault_list
        ;;
    *)
        show_help
        ;;
esac
