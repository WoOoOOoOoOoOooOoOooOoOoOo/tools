# ocr-vault
A modular Termux OCR suite (`eng+ukr+rus`) that extracts text from images and screenshots, archives searchable Markdown notes in `~/ocr-vault-notes/`, and copies text to the Android clipboard.

## Structure
- `bin/ocr-vault.sh` — Main CLI executable (`ocr-vault`)
- `lib/ocr_core.sh` — Core Tesseract extraction and grep search functions
- `config/ocr-vault.conf` — Default language, vault path, and clipboard settings
- `docs/WORKFLOWS.md` — Practical usage guides
- `examples/demo.sh` — Runnable example script
