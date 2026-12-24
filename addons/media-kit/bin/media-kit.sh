#!/data/data/com.termux/files/usr/bin/bash
# ==============================================================================
# Executable  : media-kit.sh (Linked as `media-kit`)
# Location    : ~/tools/addons/media-kit/bin/media-kit.sh
# ==============================================================================

set -e
SCRIPT_DIR="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" && pwd)"
SUITE_ROOT="$(dirname "$SCRIPT_DIR")"

source "$SUITE_ROOT/config/media-kit.conf"
source "$SUITE_ROOT/lib/media_core.sh"

show_help() {
    cat << 'HELP'
================================================================================
 MEDIA-KIT: DOWNLOADER, CONVERTER & COMPRESSOR SUITE
 Location: ~/tools/addons/media-kit/ | Output: ~/media-out/
================================================================================
Commands:
  media-kit dl <url>               Download best MP4 video via yt-dlp
  media-kit dl-mp3 <url>           Download & extract MP3 audio via yt-dlp
  media-kit to-mp3 <file>          Convert local video/audio file to MP3
  media-kit compress <file> [crf]  Shrink video size (default CRF: 26)
  media-kit to-gif <file>          Convert video clip to 480p optimized GIF
  media-kit info <file>            Inspect codec, resolution & bitrate info
  media-kit help                   Show this help screen
================================================================================
HELP
}

case "${1:-help}" in
    dl)       media_dl_video "$2" ;;
    dl-mp3)   media_dl_audio "$2" ;;
    to-mp3)   media_to_mp3 "$2" ;;
    compress) media_compress "$2" "$3" ;;
    to-gif)   media_to_gif "$2" ;;
    info)     media_info "$2" ;;
    *)        show_help ;;
esac
