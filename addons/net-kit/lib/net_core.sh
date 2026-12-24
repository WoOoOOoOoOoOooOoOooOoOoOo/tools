#!/data/data/com.termux/files/usr/bin/bash
# ==============================================================================
# Library     : net_core.sh
# Location    : ~/tools/addons/net-kit/lib/net_core.sh
# Description : Network diagnostics, Wi-Fi status, port checks & SSH helpers.
# ==============================================================================

net_status() {
    echo "=== NETWORK & WI-FI STATUS ==="
    echo -n "Public IP  : "
    curl -s --max-time 4 ifconfig.me || echo "Offline"
    echo ""
    echo -n "Local IP   : "
    ip -4 addr show wlan0 2>/dev/null | awk '/inet / {print $2}' | head -n 1 || echo "N/A"

    if command -v termux-wifi-connectioninfo >/dev/null 2>&1; then
        echo "--- Android Wi-Fi Info ---"
        termux-wifi-connectioninfo | jq -r '"SSID: \(.ssid // "N/A") | Speed: \(.link_speed_mbps // 0) Mbps | IP: \(.ip // "N/A")"' 2>/dev/null || true
    fi

    echo "--- Connectivity Check ---"
    if ping -c 1 -W 2 "$PING_TARGET" >/dev/null 2>&1; then
        echo "[OK] Internet reachable ($PING_TARGET)"
    else
        echo "[FAIL] Cannot reach $PING_TARGET"
    fi
}

net_ports() {
    echo "=== ACTIVE LISTENING PORTS ==="
    ss -tulnp 2>/dev/null || netstat -tuln 2>/dev/null || echo "Install iproute2 or net-tools."
}

net_portcheck() {
    local HOST="$1"
    local PORT="$2"
    if [ -z "$HOST" ] || [ -z "$PORT" ]; then
        echo "Usage: net-kit check <host> <port>"
        return 1
    fi
    if timeout "${SCAN_TIMEOUT:-1}" bash -c "echo >/dev/tcp/$HOST/$PORT" 2>/dev/null; then
        echo "[OPEN] $HOST:$PORT is accepting connections."
    else
        echo "[CLOSED/FILTERED] $HOST:$PORT is unreachable."
    fi
}

net_serve() {
    local PORT="${1:-$DEFAULT_HTTP_PORT}"
    local LOCAL_IP
    LOCAL_IP=$(ip -4 addr show wlan0 2>/dev/null | awk '/inet / {print $2}' | cut -d/ -f1 | head -n 1)
    echo "[*] Sharing $(pwd) over local Wi-Fi..."
    echo "[*] Open on another device: http://${LOCAL_IP:-localhost}:${PORT}"
    python3 -m http.server "$PORT"
}

net_ssh_keys() {
    echo "=== LOCAL SSH PUBLIC KEYS (~/.ssh/*.pub) ==="
    if ls "$HOME/.ssh/"*.pub >/dev/null 2>&1; then
        for k in "$HOME/.ssh/"*.pub; do
            echo "--- $(basename "$k") ---"
            cat "$k"
        done
    else
        echo "No SSH public keys found. Generate one with: ssh-keygen -t ed25519"
    fi
}
