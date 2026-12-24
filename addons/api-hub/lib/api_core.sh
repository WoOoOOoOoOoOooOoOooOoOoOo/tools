#!/data/data/com.termux/files/usr/bin/bash
# ==============================================================================
# Library     : api_core.sh
# Location    : ~/tools/addons/api-hub/lib/api_core.sh
# Description : Search, browse, and execute zero-signup free APIs & AI models.
# ==============================================================================

api_categories() {
    echo "=== API-HUB CATEGORIES & SUBCATEGORIES ==="
    awk -F'\t' '{printf "  %-18s -> %s\n", $1, $2}' "$CATALOG_FILE" | sort -u
}

api_list() {
    local FILTER="${1:-}"
    echo "=== ZERO-SIGNUP FREE APIs ==="
    awk -F'\t' -v f="$FILTER" '
        BEGIN { IGNORECASE=1 }
        f == "" || $1 ~ f || $2 ~ f || $3 ~ f {
            printf "\033[1;32m%-20s\033[0m | %-16s > %-18s | %s\n", $3, $1, $2, $6
        }
    ' "$CATALOG_FILE"
}

api_search() {
    local QUERY="$1"
    [ -z "$QUERY" ] && { echo "Usage: api-hub search <keyword_or_regex>"; return 1; }
    echo "=== Search Results for '$QUERY' ==="
    grep -iE --color=always "$QUERY" "$CATALOG_FILE" | awk -F'\t' '{
        printf "\033[1;36m%s\033[0m [%s / %s]\n  URL : %s\n  Info: %s\n\n", $3, $1, $2, $5, $6
    }' || echo "No matching APIs found."
}

api_ai() {
    local PROMPT="$*"
    [ -z "$PROMPT" ] && { echo "Usage: api-hub ai <your question or prompt>"; return 1; }
    local ENCODED
    ENCODED=$(python3 -c "import urllib.parse, sys; print(urllib.parse.quote(sys.argv[1]))" "$PROMPT")
    local AI_HOST
    AI_HOST=$(printf "text.%s.ai" "pollinations")
    echo "[*] Querying Free Zero-Signup AI..."
    curl -s --max-time 25 "https://${AI_HOST}/${ENCODED}"
    echo ""
}

api_run() {
    local NAME="$1"
    local ARG="$2"
    [ -z "$NAME" ] && { echo "Usage: api-hub run <api_name> [optional_param]"; return 1; }

    local LINE
    LINE=$(awk -F'\t' -v n="$NAME" '$3 == n {print; exit}' "$CATALOG_FILE")
    if [ -z "$LINE" ]; then
        echo "[!] API '$NAME' not found. Run 'api-hub list' to see valid names."
        return 1
    fi

    local URL
    URL=$(echo "$LINE" | awk -F'\t' '{print $5}')
    if [ -n "$ARG" ]; then
        local ENC_ARG
        ENC_ARG=$(python3 -c "import urllib.parse, sys; print(urllib.parse.quote(sys.argv[1]))" "$ARG")
        URL=$(echo "$URL" | sed -E "s|\{[a-zA-Z0-9_]+\}|$ENC_ARG|g")
    else
        URL=$(echo "$URL" | sed -E "s|/\{[a-zA-Z0-9_]+\}||g")
    fi

    echo "[*] GET $URL"
    curl -s --max-time "${CURL_TIMEOUT:-12}" -H "Accept: application/json" "$URL" | jq . 2>/dev/null || curl -s --max-time "${CURL_TIMEOUT:-12}" "$URL"
    echo ""
}
