#!/usr/bin/env bash
# Ingest any video URL (YouTube, Douyin, etc.) into the wiki.
# Pipeline: URL → audio download (yt-dlp) → STT (faster-whisper) → raw page
#
# Usage:
#   bash scripts/ingest-url.sh <video_url>
#   PROXY=http://127.0.0.1:10808 bash scripts/ingest-url.sh <video_url>
#
# Requirements:
#   - yt-dlp, faster-whisper installed (see scripts/README.md)
#   - Python venv at /tmp/yt-venv (or override PY env var)
#   - WIKI_PATH set, or default to ~/wiki

set -euo pipefail

URL="${1:?Usage: bash scripts/ingest-url.sh <video_url>}"
WIKI="${WIKI_PATH:-$HOME/wiki}"
PROXY="${PROXY:-}"
PY="${PY:-/tmp/yt-venv/bin/python}"
YT_DLP="${YT_DLP:-/tmp/yt-venv/bin/yt-dlp}"

if [ -n "$PROXY" ]; then
  export http_proxy="$PROXY"
  export https_proxy="$PROXY"
  export HTTP_PROXY="$PROXY"
  export HTTPS_PROXY="$PROXY"
fi

if [ ! -x "$PY" ]; then
  echo "ERROR: $PY not found."
  echo "Install: uv venv /tmp/yt-venv && uv pip install --python $PY yt-dlp faster-whisper"
  exit 1
fi

if [ ! -x "$YT_DLP" ]; then
  echo "ERROR: $YT_DLP not found."
  echo "Install: uv pip install --python $PY yt-dlp"
  exit 1
fi

# Resolve short URL
echo "=== Resolving URL ==="
RESOLVED=$(curl -sLI -o /dev/null -w "%{url_effective}\n" --max-time 15 "$URL" 2>/dev/null || echo "$URL")
echo "Resolved: $RESOLVED"

# Extract video ID
VIDEO_ID=$(echo "$RESOLVED" | grep -oE '(v=|video/)([a-zA-Z0-9_-]+)' | head -1 | sed 's/.*=//;s|.*/||')
if [ -z "$VIDEO_ID" ]; then
  echo "ERROR: Could not extract video ID from $URL"
  exit 1
fi
echo "Video ID: $VIDEO_ID"

# Download audio
echo "=== Downloading audio ==="
AUDIO="/tmp/ingest-${VIDEO_ID}.mp3"
"$YT_DLP" --js-runtimes node \
       -x --audio-format mp3 --audio-quality 64K \
       "$RESOLVED" \
       -o "/tmp/ingest-${VIDEO_ID}.%(ext)s" 2>&1 | tail -5
ls -la "$AUDIO" || { echo "ERROR: audio download failed"; exit 1; }

# STT
echo "=== Transcribing ==="
"$PY" - "$AUDIO" <<'PY'
import sys
from faster_whisper import WhisperModel
model = WhisperModel("base", device="cpu", compute_type="int8")
segments, info = model.transcribe(sys.argv[1], language="zh", beam_size=5, vad_filter=True)
print(f"Duration: {info.duration:.1f}s | Language: {info.language} ({info.language_probability:.2f})")
for seg in segments:
    print(f"[{seg.start:6.1f}s -> {seg.end:6.1f}s] {seg.text}")
PY

echo ""
echo "=== Next steps ==="
echo "1. Copy the transcript above into a new file:"
echo "   $WIKI/raw/videos/\$(date +%Y-%m-%d)-${VIDEO_ID}.md"
echo "2. Ask your LLM agent to ingest (extract entities, concepts, cross-links)"
echo "3. Or use the agent's 'llm-wiki' skill for automatic extraction"
