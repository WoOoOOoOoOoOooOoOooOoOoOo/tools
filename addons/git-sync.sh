#!/data/data/com.termux/files/usr/bin/bash
# ==============================================================================
# Script: git-sync.sh
# Location: ~/tools/addons/git-sync.sh
# ==============================================================================

REPO_DIR="$HOME/tools"
LOG_FILE="$HOME/tools/git-sync.log"
NOW=$(date "+%Y-%m-%d %H:%M:%S")

cd "$REPO_DIR" || exit 1
echo "[$NOW] Starting git-sync..." >> "$LOG_FILE"

"$HOME/tools/addons/bash-aliases.sh" --update-cheatsheet >/dev/null 2>&1 || true
git pull --rebase origin main >> "$LOG_FILE" 2>&1 || true

if [ -n "$(git status --porcelain)" ]; then
    git add .
    git commit -m "Auto-sync: $NOW" >> "$LOG_FILE" 2>&1
    git push origin main >> "$LOG_FILE" 2>&1 && echo "[$NOW] Pushed updates to GitHub." >> "$LOG_FILE"
else
    echo "[$NOW] Working tree clean. Nothing to push." >> "$LOG_FILE"
fi
