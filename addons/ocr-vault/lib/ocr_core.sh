#!/data/data/com.termux/files/usr/bin/bash
# ==============================================================================
# Library     : ocr_core.sh
# Location    : ~/tools/addons/ocr-vault/lib/ocr_core.sh
# Description : Core Tesseract OCR extraction, indexing, and search functions.
# ==============================================================================

vault_scan_image() {
    local IMG="$1"
    local TAG="${2:-general}"
    local LANGS="${3:-$DEFAULT_LANGS}"

    if [ -z "$IMG" ] || [ ! -f "$IMG" ]; then
        echo "[!] Error: Image file not found -> $IMG"
        return 1
    fi

    mkdir -p "$VAULT_DIR"
    local STAMP
    STAMP=$(date "+%Y-%m-%d_%H-%M-%S")
    local BASE
    BASE=$(basename "${IMG%.*}")
    local TMP_OUT="/tmp/ocr_tmp_$$"
    local NOTE_FILE="$VAULT_DIR/${STAMP}_${TAG}_${BASE}.md"

    tesseract "$IMG" "$TMP_OUT" -l "$LANGS" --psm "${TESS_PSM:-3}" quiet

    if [ ! -f "${TMP_OUT}.txt" ]; then
        echo "[!] Tesseract failed to process $IMG"
        return 1
    fi

    cat << NOTE > "$NOTE_FILE"
# OCR Note: $BASE
- **Date**: $(date "+%Y-%m-%d %H:%M:%S")
- **Tag**: #$TAG
- **Languages**: $LANGS
- **Source**: $(basename "$IMG")

---

$(cat "${TMP_OUT}.txt")
NOTE

    if [ "$AUTO_CLIPBOARD" = "true" ] && command -v termux-clipboard-set >/dev/null 2>&1; then
        cat "${TMP_OUT}.txt" | termux-clipboard-set 2>/dev/null || true
    fi

    rm -f "${TMP_OUT}.txt"
    echo "[+] Saved OCR note : $NOTE_FILE"
    echo "[+] Text copied to Android clipboard!"
    echo "----------------------------------------------------------------"
    cat "$NOTE_FILE"
}

vault_batch_folder() {
    local FOLDER="$1"
    local TAG="${2:-batch}"
    if [ ! -d "$FOLDER" ]; then
        echo "[!] Folder not found: $FOLDER"
        return 1
    fi
    local COUNT=0
    for f in "$FOLDER"/*.{png,jpg,jpeg,webp,PNG,JPG,JPEG}; do
        [ -f "$f" ] || continue
        vault_scan_image "$f" "$TAG"
        COUNT=$((COUNT + 1))
    done
    echo "[+] Batch complete: Processed $COUNT image(s)."
}

vault_search() {
    local QUERY="$1"
    if [ -z "$QUERY" ]; then
        echo "Usage: ocr-vault search <keyword_or_regex>"
        return 1
    fi
    echo "=== Searching OCR Vault ($VAULT_DIR) for '$QUERY' ==="
    grep -rnIiE --color=always "$QUERY" "$VAULT_DIR" || echo "No matching notes found."
}

vault_list() {
    echo "=== Saved OCR Notes in $VAULT_DIR ==="
    ls -lh --color=auto "$VAULT_DIR" 2>/dev/null || echo "Vault is empty."
}
