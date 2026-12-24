#!/data/data/com.termux/files/usr/bin/bash
# ==============================================================================
# Executable  : ai-hub.sh (Linked as `ai-hub`)
# Location    : ~/tools/addons/ai-hub/bin/ai-hub.sh
# ==============================================================================

set -e
SCRIPT_DIR="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" && pwd)"
SUITE_ROOT="$(dirname "$SCRIPT_DIR")"

source "$SUITE_ROOT/config/ai-hub.conf"
source "$SUITE_ROOT/lib/ai_core.sh"

show_help() {
    cat << 'HELP'
================================================================================
 AI-HUB: ZERO-SIGNUP FREE AI SUITE (Text, Code & Image Generation)
 Location: ~/tools/addons/ai-hub/ | Image Output: ~/ai-out/
================================================================================
Commands (100% Free, No API Key or Account Required):
  ai-hub ask "<prompt>" [model]      Ask any question to free AI models
  ai-hub code "<task>"               Generate commented Termux/Linux code
  ai-hub img "<prompt>" [file.jpg]   Generate an AI image into ~/ai-out/
  ai-hub models                      List live available zero-signup models
  ai-hub local "<prompt>" [model]    Query local offline Ollama (if installed)
  ai-hub help                        Show this help screen

Examples:
  ai-hub ask "Explain awk in 3 bullet points"
  ai-hub code "Bash script to monitor battery temperature"
  ai-hub img "cyberpunk terminal hacker desk neon" wallpaper.jpg
================================================================================
HELP
}

case "${1:-help}" in
    ask)    ai_ask "$2" "$3" ;;
    code)   ai_code "$2" ;;
    img)    ai_imagine "$2" "$3" ;;
    models) ai_models ;;
    local)  ai_ollama_local "$2" "$3" ;;
    *)      show_help ;;
esac
