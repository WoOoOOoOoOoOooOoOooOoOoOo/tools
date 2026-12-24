#!/data/data/com.termux/files/usr/bin/bash
# ==============================================================================
# Script: bash-aliases.sh (Linked as `aliases`)
# Location: ~/tools/addons/bash-aliases.sh
# ==============================================================================

ALIAS_FILE="$HOME/.bash_aliases"
CHEATSHEET_FILE="$HOME/tools/CHEATSHEET.md"

show_help() {
    cat << 'HELP'
================================================================================
 MASTER ALIASES & FUNCTIONS MANAGER (aliases)
 Location: ~/tools/addons/bash-aliases.sh
================================================================================
Commands:
  aliases                           Show this full help screen
  aliases all | -a | --all          List all active aliases AND custom functions
  aliases functions | funcs         List only custom Bash functions
  aliases search <pattern>          Plain / basic wildcard search (* and ?)
  aliases wsearch <pattern>         Advanced wildcard globbing search
  aliases rsearch <regex>           Full Regular Expression (ERE) search
  aliases gh-search <query> [mode]  Search GitHub for .bash_aliases repos
                                    Modes: plain (default), wildcard, regex
  aliases add [--update-cheatsheet] Add a new alias & update CHEATSHEET.md
  aliases remove <name> [reason]    Safely comment out an alias with date & reason
  aliases --update-cheatsheet       Regenerate ~/tools/CHEATSHEET.md now
  aliases edit                      Open ~/.bash_aliases in nano
================================================================================
HELP
}

generate_cheatsheet() {
    mkdir -p "$(dirname "$CHEATSHEET_FILE")"
    cat << MD > "$CHEATSHEET_FILE"
# Termux Tools, Aliases & Functions Cheatsheet
> Auto-generated on $(date "+%Y-%m-%d %H:%M:%S") by \`bash-aliases.sh\`

## Active Aliases (\`~/.bash_aliases\`)

| Alias | Command | Notes |
| :--- | :--- | :--- |
MD
    grep -E "^[[:space:]]*alias " "$ALIAS_FILE" | sed -E "s/^[[:space:]]*alias //" | while IFS="=" read -r name rest; do
        cmd=$(echo "$rest" | sed -E "s/[[:space:]]*#.*$//")
        note=$(echo "$rest" | grep -o "#.*$" | sed "s/^#[[:space:]]*//")
        echo "| \`$name\` | \`$cmd\` | ${note:-—} |" >> "$CHEATSHEET_FILE"
    done

    cat << MD >> "$CHEATSHEET_FILE"

## Custom Bash Functions (\`~/.bash_aliases\`)

| Function | Purpose |
| :--- | :--- |
MD
    awk '/^[a-zA-Z0-9_-]+\(\)[[:space:]]*\{/ {
        fname=$1; sub(/\(\).*/, "", fname);
        print "| `" fname "` | Custom Bash function in `~/.bash_aliases` |"
    }' "$ALIAS_FILE" >> "$CHEATSHEET_FILE"

    echo "[+] Regenerated $CHEATSHEET_FILE"
}

list_functions() {
    echo "=== CUSTOM BASH FUNCTIONS ($ALIAS_FILE) ==="
    awk '/^[a-zA-Z0-9_-]+\(\)[[:space:]]*\{/ {
        fname=$1; sub(/\(\).*/, "", fname);
        printf "  \033[1;36m%-16s\033[0m -> function %s() { ... }\n", fname, fname
    }' "$ALIAS_FILE"
}

case "$1" in
    ""|help|-h|--help)
        show_help
        ;;
    all|-a|--all)
        echo "========================================================"
        echo " ACTIVE ALIASES ($ALIAS_FILE)"
        echo "========================================================"
        grep -E "^[[:space:]]*alias " "$ALIAS_FILE" | sed -E "s/^[[:space:]]*alias //" | awk -F"=" '{printf "  \033[1;32m%-16s\033[0m -> %s\n", $1, $2}'
        echo ""
        list_functions
        echo "========================================================"
        ;;
    functions|funcs)
        list_functions
        ;;
    search)
        [ -z "$2" ] && { echo "Usage: aliases search <pattern>"; exit 1; }
        PAT=$(echo "$2" | sed 's/\*/.*/g; s/?/./g')
        echo "=== Matches for '$2' ==="
        grep -iE "^[[:space:]]*(alias .*${PAT}|[a-zA-Z0-9_-]*${PAT}[a-zA-Z0-9_-]*\(\))" "$ALIAS_FILE" || echo "No matches found."
        ;;
    wsearch)
        [ -z "$2" ] && { echo "Usage: aliases wsearch <advanced_wildcard>"; exit 1; }
        echo "=== Advanced Wildcard Matches for '$2' ==="
        while IFS= read -r line; do
            [[ "$line" == $2 ]] && echo "  $line"
        done < <(grep -E "^[[:space:]]*(alias |[a-zA-Z0-9_-]+\(\))" "$ALIAS_FILE")
        ;;
    rsearch)
        [ -z "$2" ] && { echo "Usage: aliases rsearch <regex>"; exit 1; }
        echo "=== Regex Matches for '$2' ==="
        grep -E "^[[:space:]]*(alias |[a-zA-Z0-9_-]+\(\))" "$ALIAS_FILE" | grep -E "$2" || echo "No regex matches found."
        ;;
    gh-search)
        QUERY="${2:-termux}"
        MODE="${3:-plain}"
        echo "=== Searching GitHub for '.bash_aliases' matching '$QUERY' (Mode: $MODE) ==="
        API_URL="https://api.github.com/search/repositories?q=${QUERY}+bash_aliases&sort=stars&per_page=10"
        RESULTS=$(curl -s -H "Accept: application/vnd.github.v3+json" "$API_URL" | jq -r '.items[]? | "\(.full_name) | ★\(.stargazers_count) | \(.html_url) | \(.description // "No description")"')
        case "$MODE" in
            wildcard)
                PAT=$(echo "$QUERY" | sed 's/\*/.*/g; s/?/./g')
                echo "$RESULTS" | grep -iE "$PAT" || echo "No wildcard matches."
                ;;
            regex|regexp)
                echo "$RESULTS" | grep -E "$QUERY" || echo "No regex matches."
                ;;
            *)
                echo "$RESULTS"
                ;;
        esac
        ;;
    --update-cheatsheet)
        generate_cheatsheet
        ;;
    add)
        read -rp "1. Alias shortcut name: " ANAME
        [ -z "$ANAME" ] && { echo "Aborted: Name required."; exit 1; }
        read -rp "2. Command to run: " ACMD
        read -rp "3. Description/Comment: " ADESC
        TODAY=$(date "+%Y-%m-%d")

        if grep -qE "^[[:space:]]*alias ${ANAME}=" "$ALIAS_FILE"; then
            sed -i -E "s|^([[:space:]]*alias ${ANAME}=.*)|# [REPLACED $TODAY] \1|g" "$ALIAS_FILE"
        fi

        cat << BLOCK >> "$ALIAS_FILE"

# +----------------------------------------------------------------------------+
# | ALIAS: $ANAME | Added: $TODAY
# | Info : ${ADESC:-Custom shortcut}
# +----------------------------------------------------------------------------+
alias $ANAME="$ACMD" # $ADESC
BLOCK
        echo "[+] Added '$ANAME' to $ALIAS_FILE"
        generate_cheatsheet
        echo "[!] Run 'source ~/.bashrc' (or 'reload') to activate."
        ;;
    remove|rm)
        TARGET="$2"
        REASON="${3:-Deprecated by user}"
        if [ -z "$TARGET" ]; then
            read -rp "Enter alias name to comment out: " TARGET
        fi
        [ -z "$TARGET" ] && { echo "Aborted: Name required."; exit 1; }

        if grep -qE "^[[:space:]]*alias ${TARGET}=" "$ALIAS_FILE"; then
            TODAY=$(date "+%Y-%m-%d")
            sed -i -E "s|^([[:space:]]*alias ${TARGET}=.*)|# [REMOVED $TODAY - Reason: $REASON] \1|g" "$ALIAS_FILE"
            echo "[+] Safely commented out alias '$TARGET' in $ALIAS_FILE"
            generate_cheatsheet
            echo "[!] Run 'unalias $TARGET 2>/dev/null; source ~/.bashrc' to unload."
        else
            echo "[!] Active alias '$TARGET' not found in $ALIAS_FILE."
        fi
        ;;
    edit)
        ${EDITOR:-nano} "$ALIAS_FILE"
        ;;
    *)
        show_help
        ;;
esac
