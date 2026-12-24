#!/data/data/com.termux/files/usr/bin/bash
LATEST=$(ls -t /sdcard/Pictures/Screenshots/* /sdcard/DCIM/Screenshots/* 2>/dev/null | head -n 1)
if [ -n "$LATEST" ]; then
    tesseract "$LATEST" "$HOME/latest_ocr" -l eng+ukr+rus quiet
    cat "$HOME/latest_ocr.txt" | termux-clipboard-set
    termux-toast "OCR copied to clipboard!"
else
    termux-toast "No screenshots found."
fi
