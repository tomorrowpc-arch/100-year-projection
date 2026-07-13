# Intake Guide — How to Feed the Wiki

> [English](INTAKE_GUIDE.md) · [简体中文](INTAKE_GUIDE.zh-CN.md) · [繁體中文](INTAKE_GUIDE.zh-TW.md)

> All the ways you can save knowledge into your wiki. Pick the one that matches what you have.

## 📺 YouTube video

**You**: paste the YouTube URL (full URL or just the ID).
**The pipeline will**:
1. Fetch metadata (title, channel, duration, upload date)
2. Get auto-generated or human transcript
3. Save to `raw/videos/YYYY-MM-DD-{video-slug}.md` (metadata + transcript)
4. Identify key entities and concepts
5. Update or create entity/concept pages
6. Add 2+ wikilinks, update `index.md`, append to `log.md`

```bash
# Manual fast-path via yt-dlp (recommended for non-Captions videos)
yt-dlp --write-auto-sub --sub-langs "en.*,zh-Hant.*,zh-Hans.*" \
       --convert-subs srt "<VIDEO_URL>" -o "/tmp/video.%(ext)s"
# Then paste /tmp/video.en.srt to your AI agent for ingestion
```

## 🌐 WeChat MP (公众号) article

**You**: paste any `https://mp.weixin.qq.com/s/...` URL.
**The pipeline will**:
1. Resolve short URL via curl with iPhone UA + Referer
2. Extract main content from `id="js_content"` div
3. Strip HTML tags, preserve plain text
4. Save to `raw/articles/<date>-wechat-<slug>.md` (immutable source)
5. Identify entities + concepts (公众号 author, mentioned people/companies/tools)
6. Update or create pages, cross-link

```bash
# Manual fast-path (also shipped as scripts/ingest-wechat.sh)
PROXY=http://127.0.0.1:10808 \
  curl -sL --max-time 20 \
       -A "Mozilla/5.0 (iPhone; CPU iPhone OS 17_5 like Mac OS X) AppleWebKit/605.1.15" \
       -H "Referer: https://mp.weixin.qq.com/" \
       "<WECHAT_URL>" -o /tmp/wx.html

# Then extract content from id="js_content"
python3 -c "
import re
html = open('/tmp/wx.html', encoding='utf-8').read()
m = re.search(r'id=\"js_content\"[^>]*>(.*?)</div>\s*<script', html, re.DOTALL)
if m:
    text = re.sub(r'<[^>]+>', ' ', m.group(1))
    text = re.sub(r'&nbsp;', ' ', text)
    print(text.strip())
"
```

**Why this works**: WeChat MP renders articles in HTML with the main content in `<div id="js_content">`. The iPhone User-Agent + correct Referer bypasses the basic anti-bot check.

**When it fails**:
- Empty response → check proxy (`PROXY=http://127.0.0.1:10808` env var)
- Anti-bot blocks → use `browser_navigate` tool to render the full page
- Complex layout (images, code blocks) → browser is more reliable but slower

**Reusable script**: `scripts/ingest-wechat.sh <url> [slug]`

## 📄 Web article (generic)

**You**: paste the URL.
**The pipeline will**: same as YouTube flow, save to `raw/articles/`.

```bash
# Automated one-shot for any HTML article (works for most blogs, 知乎, 簡書, Medium, etc.)
bash scripts/ingest-article.sh "https://example.com/some-article"
PROXY=http://127.0.0.1:10808 bash scripts/ingest-article.sh "https://example.com/article"  # if blocked
```

**What the script does**: fetches HTML → extracts content via site-specific regex (article/main/div[class*="content"]) → prints plain text + metadata. You copy the output into `raw/articles/YYYY-MM-DD-{slug}.md` with frontmatter, then ask the agent to extract entities/concepts.

## 📱 WeChat 公众号 article

**You**: paste the WeChat 公众号 URL (`https://mp.weixin.qq.com/s/...`).
**The pipeline will**: same as generic web article, save to `raw/articles/`.

```bash
# WeChat is the most common case — uses a dedicated extractor for js_content div
PROXY=http://127.0.0.1:10808 bash scripts/ingest-article.sh "https://mp.weixin.qq.com/s/uQgLUbFNLXmrVyUC89dDRw"
```

**Why WeChat needs special handling**:
- `mp.weixin.qq.com` blocks direct curl from most server IPs — **must use a proxy** (e.g. `127.0.0.1:10808`).
- Content lives inside `<div id="js_content">` — the script auto-detects this.
- Mobile UA is recommended to avoid desktop-specific anti-bot.
- The script extracts the title, author, and description from `<meta property="og:*">` tags.

**Custom selector fallback**: if a site doesn't match the built-in extractors, edit `scripts/ingest-article.sh` and add a new regex pattern to the fallback list (around line 65).

## 🎙️ Voice memo

**You**: send an audio file (mp3, m4a, wav, ogg).
**The pipeline will**: speech-to-text → save transcript → extract takeaways.

## 📸 Screenshot / image

**You**: send the image.
**The pipeline will**: OCR + describe → save to `raw/assets/` → create/update related page.

## 💡 Spontaneous thought

**You**: tell the agent in chat.
**The pipeline will**: classify → file to `concepts/`, `meta/`, or `life-events/`.

## 🔗 Just a URL (no context)

**You**: paste URL.
**The pipeline will**: fetch the content, summarise, ask if you want to add personal context.

## 📚 PDF / arXiv paper

**You**: send the file or paste the arXiv URL.
**The pipeline will**: extract text → summarise → key concepts → cross-link.

## 🤝 Meeting / interview transcript

**You**: send a text file or paste.
**The pipeline will**: identify people mentioned → create/update `entities/people/` → extract decisions → flag as `life-events/milestones/` if significant.

## 🚫 When NOT to create a page

If your input is:
- A single passing mention ("X company is small")
- Pure trivia without 2+ sources
- A one-time question with no value to recall

Just ask the question; don't file it.

## 🏷️ Tagging rules (automatic)

- Domain tag is **required** (one of 9 from SCHEMA.md)
- Sub-tag optional but encouraged
- New tags are added to SCHEMA.md first

## 🔁 Re-ingest (drift detection)

If a URL changes or you want to re-process a source:
- Recompute SHA256 of `raw/` content
- If unchanged → skip (idempotent)
- If changed → flag drift, ask how to update wiki

## 🎯 Priority rules

When ingesting, the agent will:
1. First update `index.md` / `log.md` (navigational backbone)
2. Then create `entity/` pages for new people/orgs/products
3. Then create `concept/` pages for new ideas
4. Then create `comparison/` pages only if 2+ things are explicitly compared
5. Create `query/` pages only for substantial answers
6. File as `meta/` for raw ideas/quotes/observations

If more than 10 pages would be touched, the agent will **ask first** before bulk-updating.

## 🔌 Recommended tooling

- **yt-dlp** + **faster-whisper** for video → transcript
- **pandoc** for PDF → markdown
- **surya-ocr** or **tesseract** for image → text
- **rclone** for OneDrive backup

See [BACKUP.md](BACKUP.md) for backup strategy and [OBSIDIAN_SETUP.md](OBSIDIAN_SETUP.md) for Obsidian connection.
