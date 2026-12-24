#!/data/data/com.termux/files/usr/bin/bash
# ==============================================================================
# Library     : ai_core.sh
# Location    : ~/tools/addons/ai-hub/lib/ai_core.sh
# Description : Zero-auth AI text, coding, and image generation functions.
# ==============================================================================

POLL_TEXT_HOST=$(printf "text.%s.ai" "pollinations")
POLL_IMG_HOST=$(printf "image.%s.ai" "pollinations")

ai_ask() {
    local PROMPT="$1"
    local MODEL="${2:-$DEFAULT_TEXT_MODEL}"
    if [ -z "$PROMPT" ]; then
        echo "Usage: ai-hub ask \"<your question>\" [model]"
        return 1
    fi

    local ENCODED
    ENCODED=$(python3 -c 'import urllib.parse, sys; print(urllib.parse.quote(sys.argv[1]))' "$PROMPT")
    echo "[*] Querying free AI ($MODEL, no-signup)..."
    curl -sL "https://${POLL_TEXT_HOST}/${ENCODED}?model=${MODEL}"
    echo ""
}

ai_code() {
    local TASK="$1"
    if [ -z "$TASK" ]; then
        echo "Usage: ai-hub code \"<describe script or function>\""
        return 1
    fi
    local FULL_PROMPT="You are an expert Linux and Termux developer. Output clean, well-commented runnable code only for: $TASK"
    ai_ask "$FULL_PROMPT" "openai"
}

ai_imagine() {
    local PROMPT="$1"
    local OUT_NAME="${2:-ai_$(date +%Y%m%d_%H%M%S).jpg}"
    if [ -z "$PROMPT" ]; then
        echo "Usage: ai-hub img \"<image description>\" [filename.jpg]"
        return 1
    fi

    mkdir -p "$AI_OUT_DIR"
    local ENCODED
    ENCODED=$(python3 -c 'import urllib.parse, sys; print(urllib.parse.quote(sys.argv[1]))' "$PROMPT")
    local DEST="$AI_OUT_DIR/$OUT_NAME"

    echo "[*] Generating AI image (no-signup) -> $DEST"
    curl -fsSL "https://${POLL_IMG_HOST}/prompt/${ENCODED}?width=${DEFAULT_IMAGE_WIDTH}&height=${DEFAULT_IMAGE_HEIGHT}&nologo=true" -o "$DEST"
    echo "[+] Saved image: $DEST"
}

ai_models() {
    echo "=== AVAILABLE ZERO-SIGNUP MODELS ==="
    curl -sL "https://${POLL_TEXT_HOST}/models" | jq -r '.[]? | "  - \(.name // .)"' 2>/dev/null || echo "  - openai (default), mistral, llama, searchgpt, claude-hybridspace"
}

ai_ollama_local() {
    local PROMPT="$1"
    local MODEL="${2:-llama3.2}"
    if ! curl -s "http://127.0.0.1:${OLLAMA_LOCAL_PORT}/api/tags" >/dev/null 2>&1; then
        echo "[!] Local Ollama server not running on port ${OLLAMA_LOCAL_PORT}."
        echo "    Install/run with: pkg install ollama && ollama serve &"
        return 1
    fi
    curl -s "http://127.0.0.1:${OLLAMA_LOCAL_PORT}/api/generate" \
        -d "{\"model\":\"$MODEL\",\"prompt\":\"$PROMPT\",\"stream\":false}" | jq -r '.response'
}
