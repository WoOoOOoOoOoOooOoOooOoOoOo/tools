#!/data/data/com.termux/files/usr/bin/bash
# ==============================================================================
# Library     : media_core.sh
# Location    : ~/tools/addons/media-kit/lib/media_core.sh
# Description : Audio/video conversion, compression, downloading & metadata.
# ==============================================================================

media_dl_video() {
    local URL="$1"
    [ -z "$URL" ] && { echo "Usage: media-kit dl <url>"; return 1; }
    mkdir -p "$OUTPUT_DIR"
    yt-dlp -f "bestvideo[ext=mp4]+bestaudio[ext=m4a]/best[ext=mp4]/best" \
        -o "$OUTPUT_DIR/%(title)s.%(ext)s" "$URL"
    echo "[+] Saved video to $OUTPUT_DIR/"
}

media_dl_audio() {
    local URL="$1"
    [ -z "$URL" ] && { echo "Usage: media-kit dl-mp3 <url>"; return 1; }
    mkdir -p "$OUTPUT_DIR"
    yt-dlp -x --audio-format "${AUDIO_FORMAT:-mp3}" --audio-quality "${AUDIO_QUALITY:-192K}" \
        -o "$OUTPUT_DIR/%(title)s.%(ext)s" "$URL"
    echo "[+] Saved audio to $OUTPUT_DIR/"
}

media_to_mp3() {
    local INPUT="$1"
    [ ! -f "$INPUT" ] && { echo "[!] File not found: $INPUT"; return 1; }
    mkdir -p "$OUTPUT_DIR"
    local BASE
    BASE=$(basename "${INPUT%.*}")
    ffmpeg -i "$INPUT" -vn -ab "${AUDIO_QUALITY:-192K}" -ar 44100 -y "$OUTPUT_DIR/${BASE}.mp3"
    echo "[+] Extracted MP3 -> $OUTPUT_DIR/${BASE}.mp3"
}

media_compress() {
    local INPUT="$1"
    local CRF="${2:-$VIDEO_CRF}"
    [ ! -f "$INPUT" ] && { echo "[!] File not found: $INPUT"; return 1; }
    mkdir -p "$OUTPUT_DIR"
    local BASE
    BASE=$(basename "${INPUT%.*}")
    ffmpeg -i "$INPUT" -vcodec libx264 -crf "$CRF" -preset fast -acodec aac -y "$OUTPUT_DIR/${BASE}_compressed.mp4"
    echo "[+] Compressed video -> $OUTPUT_DIR/${BASE}_compressed.mp4"
}

media_to_gif() {
    local INPUT="$1"
    [ ! -f "$INPUT" ] && { echo "[!] File not found: $INPUT"; return 1; }
    mkdir -p "$OUTPUT_DIR"
    local BASE
    BASE=$(basename "${INPUT%.*}")
    ffmpeg -i "$INPUT" -vf "fps=12,scale=480:-1:flags=lanczos" -y "$OUTPUT_DIR/${BASE}.gif"
    echo "[+] Created GIF -> $OUTPUT_DIR/${BASE}.gif"
}

media_info() {
    local INPUT="$1"
    [ ! -f "$INPUT" ] && { echo "[!] File not found: $INPUT"; return 1; }
    ffprobe -hide_banner "$INPUT"
}
