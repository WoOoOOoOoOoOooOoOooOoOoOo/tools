#!/data/data/com.termux/files/usr/bin/bash
# ==============================================================================
# Script: addons-manager.sh
# Location: ~/tools/addons/addons-manager.sh
# URL: https://github.com
# ==============================================================================

ADDONS_DIR="$HOME/tools/addons"
WIDGET_DIR="$HOME/.shortcuts"
REPO_DIR="$HOME/tools"
TODAY=$(date "+%Y-%m-%d")

show_help() {
    cat << 'HELP'
================================================================================
 ADDONS & WIDGET MANAGER (~/tools/addons/)
 Repo: https://github.com
================================================================================
Commands:
  new-mini      Create a commented mini-script (.sh, .py, .pl, .js, .txt)
  new-project   Create a full multi-folder tool suite with README & bin/
  new-widget    Generate a Termux:Widget home-screen button (~/.shortcuts/)
  add-file      Copy an existing local file into ~/tools/addons/
  add-url       Download a script/file from a URL into ~/tools/addons/
  edit          Browse and edit any addon in nano
  list          List all installed addons, projects, and widgets
  save          Commit and push all changes in ~/tools/ to GitHub
================================================================================
HELP
}

create_header() {
    local FILE="$1"
    local EXT="$2"
    local DESC="$3"
    case "$EXT" in
        sh)
            cat << HEADER > "$FILE"
#!/data/data/com.termux/files/usr/bin/bash
# Created: $TODAY | Description: $DESC
set -e
echo "Running $(basename "$FILE")..."
HEADER
            ;;
        py)
            cat << HEADER > "$FILE"
#!/usr/bin/env python3
# Created: $TODAY | Description: $DESC

def main():
    print("Running $(basename "$FILE")...")

if __name__ == "__main__":
    main()
HEADER
            ;;
        pl)
            cat << HEADER > "$FILE"
#!/usr/bin/env perl
# Created: $TODAY | Description: $DESC
use strict;
use warnings;
print "Running $(basename "$FILE")...\n";
HEADER
            ;;
        js)
            cat << HEADER > "$FILE"
#!/usr/bin/env node
// Created: $TODAY | Description: $DESC
console.log("Running $(basename "$FILE")...");
HEADER
            ;;
        *)
            echo "# Created: $TODAY | Description: $DESC" > "$FILE"
            ;;
    esac
    chmod +x "$FILE"
}

case "$1" in
    new-mini)
        read -rp "Script name (without extension): " NAME
        read -rp "Extension (sh / py / pl / js / txt): " EXT
        read -rp "Description: " DESC
        TARGET="$ADDONS_DIR/${NAME}.${EXT}"
        create_header "$TARGET" "$EXT" "$DESC"
        ln -sf "$TARGET" "$HOME/bin/${NAME}"
        echo "[+] Created $TARGET and linked to ~/bin/${NAME}"
        ;;
    new-project)
        read -rp "Project folder name: " PROJ
        read -rp "Primary language (sh / py / pl / js): " EXT
        read -rp "Project description: " DESC
        PDIR="$ADDONS_DIR/$PROJ"
        mkdir -p "$PDIR/bin" "$PDIR/lib" "$PDIR/docs" "$PDIR/examples"
        create_header "$PDIR/bin/${PROJ}.${EXT}" "$EXT" "$DESC"
        cat << README > "$PDIR/README.md"
# $PROJ
> Created: $TODAY

$DESC
README
        ln -sf "$PDIR/bin/${PROJ}.${EXT}" "$HOME/bin/${PROJ}"
        echo "[+] Created full project suite at $PDIR"
        ;;
    new-widget)
        mkdir -p "$WIDGET_DIR" "$WIDGET_DIR/tasks"
        echo "Select Termux:Widget template:"
        echo "  1) OCR Latest Screenshot -> Clipboard (Foreground)"
        echo "  2) Instant Git-Sync ~/tools -> GitHub (Background Task)"
        echo "  3) System Update & Cleanup (Foreground)"
        echo "  4) Custom Widget Script"
        read -rp "Choice [1-4]: " WCHOICE
        read -rp "Widget button label (e.g., Sync-Tools): " WLABEL
        WLABEL="${WLABEL// /-}"
        [ -z "$WLABEL" ] && WLABEL="Custom-Widget"

        case "$WCHOICE" in
            1)
                WFILE="$WIDGET_DIR/${WLABEL}.sh"
                cat << 'WIDGET' > "$WFILE"
#!/data/data/com.termux/files/usr/bin/bash
LATEST=$(ls -t /sdcard/Pictures/Screenshots/* /sdcard/DCIM/Screenshots/* 2>/dev/null | head -n 1)
if [ -n "$LATEST" ]; then
    tesseract "$LATEST" "$HOME/latest_ocr" -l eng+ukr+rus quiet
    cat "$HOME/latest_ocr.txt" | termux-clipboard-set
    termux-toast "OCR copied to clipboard!"
else
    termux-toast "No screenshots found."
fi
WIDGET
                ;;
            2)
                WFILE="$WIDGET_DIR/tasks/${WLABEL}.sh"
                cat << 'WIDGET' > "$WFILE"
#!/data/data/com.termux/files/usr/bin/bash
"$HOME/tools/addons/git-sync.sh"
termux-toast "GitHub tools synced!"
WIDGET
                ;;
            3)
                WFILE="$WIDGET_DIR/${WLABEL}.sh"
                cat << 'WIDGET' > "$WFILE"
#!/data/data/com.termux/files/usr/bin/bash
pkg update && pkg upgrade -y && pkg autoclean
termux-toast "Termux packages updated!"
read -rp "Press Enter to close..."
WIDGET
                ;;
            *)
                WFILE="$WIDGET_DIR/${WLABEL}.sh"
                cat << WIDGET > "$WFILE"
#!/data/data/com.termux/files/usr/bin/bash
# Custom Termux:Widget Button: $WLABEL
termux-toast "Running $WLABEL..."
WIDGET
                ;;
        esac
        chmod +x "$WFILE"
        cp "$WFILE" "$ADDONS_DIR/widget-${WLABEL}.sh"
        echo "[+] Created widget at $WFILE (backed up to $ADDONS_DIR/widget-${WLABEL}.sh)"
        ;;
    add-file)
        read -rp "Path to local file: " SRC
        if [ -f "$SRC" ]; then
            cp "$SRC" "$ADDONS_DIR/"
            chmod +x "$ADDONS_DIR/$(basename "$SRC")"
            echo "[+] Copied $(basename "$SRC") into $ADDONS_DIR/"
        else
            echo "[!] File not found: $SRC"
        fi
        ;;
    add-url)
        read -rp "Raw URL to download: " URL
        read -rp "Save as filename (e.g., mytool.sh): " FNAME
        curl -fsSL "$URL" -o "$ADDONS_DIR/$FNAME"
        chmod +x "$ADDONS_DIR/$FNAME"
        echo "[+] Downloaded $FNAME to $ADDONS_DIR/"
        ;;
    edit)
        ls -1 "$ADDONS_DIR"
        read -rp "Enter file or project path inside addons/ to edit: " TARGET
        ${EDITOR:-nano} "$ADDONS_DIR/$TARGET"
        ;;
    list)
        echo "=== Addons ($ADDONS_DIR) ==="
        ls -lah "$ADDONS_DIR"
        echo ""
        echo "=== Termux:Widget Shortcuts ($WIDGET_DIR) ==="
        ls -lah "$WIDGET_DIR" 2>/dev/null || echo "None yet."
        ;;
    save)
        "$HOME/tools/addons/git-sync.sh"
        ;;
    *)
        show_help
        ;;
esac
