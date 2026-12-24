#!/data/data/com.termux/files/usr/bin/bash
# ==============================================================================
# Library     : api_core.sh
# Location    : ~/tools/addons/api-hub/lib/api_core.sh
# Description : Category listing, regex search, live API execution & GitHub sync.
# ==============================================================================

mkdir -p "$CACHE_DIR" "$(dirname "$CATALOG_FILE")"

api_list_categories() {
    if [ ! -f "$CATALOG_FILE" ]; then
        echo "[!] Catalog not found at $CATALOG_FILE"
        return 1
    fi
    echo "================================================================================"
    echo " API-HUB CATEGORIES & SUBCATEGORIES"
    echo "================================================================================"
    awk -F'\t' 'NR>1 && $1 !~ /^#/ && NF>=3 {
        key = $2 " -> " $3
        count[key]++
    } END {
        for (k in count) printf "  %-32s (%d endpoints)\n", k, count[k]
    }' "$CATALOG_FILE" | sort
    echo "================================================================================"
}

api_list_all() {
    local CAT_FILTER="$1"
    if [ ! -f "$CATALOG_FILE" ]; then
        echo "[!] Catalog not found at $CATALOG_FILE"
        return 1
    fi
    echo "================================================================================"
    echo " API-HUB ENDPOINTS ${CAT_FILTER:+(Filter: $CAT_FILTER)}"
    echo "================================================================================"
    awk -F'\t' -v filter="$CAT_FILTER" 'NR>1 && $1 !~ /^#/ && NF>=6 {
        if (filter == "" || tolower($2) ~ tolower(filter) || tolower($3) ~ tolower(filter)) {
            printf "  \033[1;32m%-24s\033[0m [%-8s / %-10s] %s\n", $1, $2, $3, $6
        }
    }' "$CATALOG_FILE"
    echo "================================================================================"
}

api_search() {
    local QUERY="$1"
    [ -z "$QUERY" ] && { echo "Usage: api-hub search <keyword_or_regex>"; return 1; }
    echo "=== Search Matches for '$QUERY' ==="
    awk -F'\t' 'NR>1 && $1 !~ /^#/ && NF>=6 {
        printf "%-24s | %-8s | %-10s | %s\n", $1, $2, $3, $6
    }' "$CATALOG_FILE" | grep -iE --color=always "$QUERY" || echo "No matching APIs found."
}

api_run() {
    local API_ID="$1"
    local ARG="$2"
    [ -z "$API_ID" ] && { echo "Usage: api-hub run <api_id> [query_arg]"; return 1; }

    local LINE
    LINE=$(awk -F'\t' -v id="$API_ID" 'NR>1 && $1 == id {print; exit}' "$CATALOG_FILE")
    if [ -z "$LINE" ]; then
        echo "[!] API ID '$API_ID' not found. Run 'api-hub list' to see available IDs."
        return 1
    fi

    local METHOD URL_TEMPLATE
    METHOD=$(echo "$LINE" | cut -f4)
    URL_TEMPLATE=$(echo "$LINE" | cut -f5)

    local ENCODED_ARG
    ENCODED_ARG=$(python3 -c 'import urllib.parse, sys; print(urllib.parse.quote(sys.argv[1]))' "${ARG:-hello}")
    local FINAL_URL="${URL_TEMPLATE//\{QUERY\}/$ENCODED_ARG}"

    echo "[*] Calling [$METHOD] $FINAL_URL"
    echo "--------------------------------------------------------------------------------"
    local RESP
    RESP=$(curl -sS -L --max-time "${HTTP_TIMEOUT:-15}" -A "${USER_AGENT:-Termux-API-Hub}" -X "$METHOD" "$FINAL_URL")

    if echo "$RESP" | jq . >/dev/null 2>&1; then
        echo "$RESP" | jq .
    else
        echo "$RESP"
    fi
    echo ""
    echo "--------------------------------------------------------------------------------"
}

api_sync_directory() {
    echo "[*] Fetching public no-auth API directory from GitHub..."
    local RAW_HOST
    RAW_HOST=$(printf "%s.%s.com" "raw" "githubusercontent")
    local SRC_URL="https://${RAW_HOST}/public-apis/public-apis/master/README.md"
    local TMP_MD="$CACHE_DIR/public-apis.md"

    if ! curl -fsSL --max-time 20 "$SRC_URL" -o "$TMP_MD"; then
        echo "[!] Could not download remote directory. Check internet connection."
        return 1
    fi

    python3 - "$TMP_MD" "$CATALOG_FILE" << 'PYEOF'
import re, sys

md_path, tsv_path = sys.argv[1], sys.argv[2]
with open(md_path, "r", encoding="utf-8", errors="ignore") as f:
    lines = f.readlines()

existing_ids = set()
try:
    with open(tsv_path, "r", encoding="utf-8") as f:
        for line in f:
            if "\t" in line:
                existing_ids.add(line.split("\t")[0].strip())
except FileNotFoundError:
    pass

current_cat = "general"
added = 0
new_rows = []

for line in lines:
    line = line.strip()
    if line.startswith("### "):
        current_cat = re.sub(r'[^a-z0-9]+', '-', line[4:].lower()).strip('-')
    elif line.startswith("|") and "http" in line:
        parts = [p.strip() for p in line.split("|")[1:-1]]
        if len(parts) >= 5:
            name_cell, desc, auth, https_flag, cors = parts[:5]
            if auth.lower() in ("no", "`no`"):
                m = re.search(r'\[([^\]]+)\]\((https?://[^\)]+)\)', name_cell)
                if m:
                    title, url = m.group(1), m.group(2)
                    slug = "pub-" + re.sub(r'[^a-z0-9]+', '-', title.lower()).strip('-')[:24]
                    if slug not in existing_ids:
                        existing_ids.add(slug)
                        clean_desc = desc.replace("\t", " ")
                        new_rows.append(f"{slug}\t{current_cat}\tpublic\tGET\t{url}\t{clean_desc}\n")
                        added += 1

with open(tsv_path, "a", encoding="utf-8") as f:
    f.writelines(new_rows)

print(f"[+] Synced {added} new no-auth APIs into {tsv_path} (Total catalog entries: {len(existing_ids)})")
PYEOF
}
