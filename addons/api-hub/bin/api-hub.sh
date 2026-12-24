#!/data/data/com.termux/files/usr/bin/bash
# ==============================================================================
# Executable  : api-hub.sh (Linked as `api-hub`)
# Location    : ~/tools/addons/api-hub/bin/api-hub.sh
# Description : CLI runner & search engine for hundreds of free, no-auth APIs
#               and free AI endpoints across categorized catalogs.
# ==============================================================================

set -e
SCRIPT_DIR="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" && pwd)"
SUITE_ROOT="$(dirname "$SCRIPT_DIR")"

source "$SUITE_ROOT/config/api-hub.conf"
source "$SUITE_ROOT/lib/api_core.sh"

show_help() {
    cat << 'HELP'
================================================================================
 API-HUB: FREE NO-SIGN-UP PUBLIC API & AI CATALOG RUNNER
 Location: ~/tools/addons/api-hub/
================================================================================
Commands:
  api-hub categories                  List all API categories & subcategories
  api-hub list [category]             List endpoints (all or filtered by category)
  api-hub search <keyword_or_regex>   Search all APIs by name, tag, or description
  api-hub run <api_id> [query_arg]    Execute a free API call & pretty-print JSON/text
  api-hub ai "<prompt>"               Quick free AI text prompt (no API key needed)
  api-hub sync-directory              Fetch extra public APIs from GitHub public-apis
  api-hub help                        Show this help screen

Examples:
  api-hub categories
  api-hub list ai
  api-hub search "weather|crypto"
  api-hub run ai-pollinations "Write a 3-line bash tip"
  api-hub run crypto-coingecko-btc
  api-hub ai "Explain awk in one sentence"
================================================================================
HELP
}

case "${1:-help}" in
    categories|cats)
        api_list_categories
        ;;
    list|ls)
        api_list_all "$2"
        ;;
    search|find)
        api_search "$2"
        ;;
    run|call)
        api_run "$2" "$3"
        ;;
    ai)
        api_run "ai-pollinations" "$2"
        ;;
    sync-directory)
        api_sync_directory
        ;;
    *)
        show_help
        ;;
esac
