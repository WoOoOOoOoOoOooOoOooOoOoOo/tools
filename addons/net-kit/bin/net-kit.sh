#!/data/data/com.termux/files/usr/bin/bash
# ==============================================================================
# Executable  : net-kit.sh (Linked as `net-kit`)
# Location    : ~/tools/addons/net-kit/bin/net-kit.sh
# ==============================================================================

set -e
SCRIPT_DIR="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" && pwd)"
SUITE_ROOT="$(dirname "$SCRIPT_DIR")"

source "$SUITE_ROOT/config/net-kit.conf"
source "$SUITE_ROOT/lib/net_core.sh"

show_help() {
    cat << 'HELP'
================================================================================
 NET-KIT: NETWORK, WI-FI & SSH TOOLKIT
 Location: ~/tools/addons/net-kit/
================================================================================
Commands:
  net-kit status                 Show Public IP, Local IP, Wi-Fi speed & ping
  net-kit ports                  List all active listening ports on Termux
  net-kit check <host> <port>    Test if a remote TCP port is open
  net-kit serve [port]           Instant Wi-Fi HTTP file server (default: 8080)
  net-kit ssh-keys               Display local SSH public keys safely
  net-kit help                   Show this help screen
================================================================================
HELP
}

case "${1:-help}" in
    status)   net_status ;;
    ports)    net_ports ;;
    check)    net_portcheck "$2" "$3" ;;
    serve)    net_serve "$2" ;;
    ssh-keys) net_ssh_keys ;;
    *)        show_help ;;
esac
