# Scripts

One-shot tools for the wiki. Run from your local `~/wiki/` directory.

## `ingest-url.sh`

Ingest any video URL (YouTube, Douyin, etc.) into the wiki via audio
download + speech-to-text pipeline.

```bash
# Basic usage
bash scripts/ingest-url.sh "https://www.youtube.com/watch?v=xxxxx"

# If YouTube is blocked by your network, use a proxy
PROXY=http://127.0.0.1:10808 bash scripts/ingest-url.sh "https://youtu.be/xxxxx"
```

**Pipeline**:
1. Resolve short URL → canonical video ID
2. Download audio (yt-dlp, MP3, 64K quality)
3. STT via faster-whisper (`base` model, Chinese auto-detect)
4. Print transcript to stdout

**Output**: copy the printed transcript into
`raw/videos/YYYY-MM-DD-{video-id}.md` and ask your LLM agent to ingest.

## Requirements

```bash
# Install in a Python venv
uv venv /tmp/yt-venv
uv pip install --python /tmp/yt-venv/bin/python yt-dlp faster-whisper

# Node.js for yt-dlp's JavaScript runtime (already-installed is fine)
# Check with: which node
```

## Coming soon

- `prune.sh` — auto-archive stale low-importance pages
- `migrate-to-obsidian.sh` — set up Obsidian vault
- `one-drive-sync.sh` — rclone to OneDrive
- `format-check.sh` — verify all pages readable in 2126 standards
