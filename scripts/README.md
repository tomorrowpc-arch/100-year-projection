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

## `ingest-article.sh`

Ingest any web article (WeChat 公众号, 知乎, 簡書, generic blog, Medium, etc.)
into the wiki via HTML fetch + regex extraction. **No audio, no STT** — just
text content.

```bash
# Generic HTML article
bash scripts/ingest-article.sh "https://example.com/some-article"

# WeChat 公众号 (most common case — requires proxy because mp.weixin.qq.com blocks server IPs)
PROXY=http://127.0.0.1:10808 bash scripts/ingest-article.sh "https://mp.weixin.qq.com/s/uQgLUbFNLXmrVyUC89dDRw"
```

**Pipeline**:
1. Fetch HTML (with mobile UA + Referer header)
2. Extract content using site-specific regex:
   - WeChat: `<div id="js_content">`
   - Fallbacks: `<article>`, `<main>`, `class="*article-content*"`, `class="*post-content*"`
3. Strip HTML tags, preserve paragraph/heading structure
4. Extract metadata (title, author, description) from `<meta property="og:*">`
5. Print plain text + metadata to stdout

**Output**: copy the printed content into
`raw/articles/YYYY-MM-DD-{slug}.md` with frontmatter, then ask your LLM
agent to extract entities/concepts and cross-link.

**When to add a custom selector**: if a site doesn't match any built-in
extractor, add a new regex pattern to the fallback list inside the script
(around line 65). Common targets: `class="*article*content*"`,
`class="*blog*post*"`, `<section class="content">`.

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
