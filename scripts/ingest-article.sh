#!/usr/bin/env bash
# Ingest a web article (WeChat 公众号, 知乎, 簡書, generic blog) into the wiki.
# Pipeline: URL → fetch HTML → extract content (regex) → save to raw/articles/
#
# Usage:
#   bash scripts/ingest-article.sh <article_url>
#   PROXY=http://127.0.0.1:10808 bash scripts/ingest-article.sh <url>
#
# Requirements:
#   - Python 3 with stdlib only (re, html, urllib)
#   - For WeChat (mp.weixin.qq.com): requires a working proxy
#     (the domain blocks direct curl from most server IPs)
#
# Output:
#   - Prints extracted plain text to stdout
#   - User copies into $WIKI/raw/articles/YYYY-MM-DD-{slug}.md
#   - Adds frontmatter manually, then asks LLM agent to extract
#     entities/concepts and cross-link

set -euo pipefail
URL="${1:?Usage: bash scripts/ingest-article.sh <article_url>}"
WIKI="${WIKI_PATH:-$HOME/wiki}"
PROXY="${PROXY:-}"
RAW_DIR="$WIKI/raw/articles"

if [ -n "$PROXY" ]; then
  export http_proxy="$PROXY"
  export https_proxy="$PROXY"
  export HTTP_PROXY="$PROXY"
  export HTTPS_PROXY="$PROXY"
fi

# 1. Fetch HTML
echo "=== Fetching ==="
UA="Mozilla/5.0 (iPhone; CPU iPhone OS 17_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Mobile/15E148 Safari/604.1"

TMP_HTML=$(mktemp /tmp/ingest-html-XXXXXX.html)
curl -sL --max-time 30 \
  -A "$UA" \
  -H "Referer: ${URL}" \
  -o "$TMP_HTML" \
  -w "HTTP %{http_code} size=%{size_download}\n" \
  "$URL" 2>&1

# 2. Extract content (site-specific first, generic fallback)
echo "=== Extracting ==="
CONTENT_FILE=$(mktemp /tmp/ingest-content-XXXXXX.txt)
python3 - "$TMP_HTML" "$CONTENT_FILE" <<'PY'
import sys, re, html as htmlmod
src, dst = sys.argv[1], sys.argv[2]
with open(src, encoding='utf-8', errors='replace') as f:
    raw = f.read()

content = None
extractor_used = "none"

# WeChat 公众号 (mp.weixin.qq.com)
m = re.search(r'<div[^>]*id="js_content"[^>]*>(.*?)</div>\s*(?:<script|$)', raw, re.DOTALL)
if not m:
    m = re.search(r'<div[^>]*id="js_content"[^>]*>(.*?)</body>', raw, re.DOTALL)
if m:
    content = m.group(1)
    extractor_used = "wechat:js_content"

# Generic article fallback
if not content:
    for pat in [
        (r'<article[^>]*>(.*?)</article>', "generic:article"),
        (r'<main[^>]*>(.*?)</main>', "generic:main"),
        (r'class="[^"]*article-content[^"]*"[^>]*>(.*?)(?:</body>|$)', "generic:article-content-class"),
        (r'class="[^"]*post-content[^"]*"[^>]*>(.*?)(?:</body>|$)', "generic:post-content-class"),
        (r'class="[^"]*rich_media_content[^"]*"[^>]*>(.*?)(?:</body>|$)', "wechat:rich_media_content"),
    ]:
        m = re.search(pat, raw, re.DOTALL)
        if m and len(m.group(1)) > 500:
            content = m.group(1)
            extractor_used = pat[1]
            break

if not content:
    print("ERROR: could not extract content. Try adding a custom selector.", file=sys.stderr)
    sys.exit(2)

# Strip HTML but keep structure
content = re.sub(r'<(p|div|h[1-6])[^>]*>', '\n', content)
content = re.sub(r'</(p|div|h[1-6])>', '\n', content)
content = re.sub(r'<li[^>]*>', '\n• ', content)
content = re.sub(r'<br[^>]*>', '\n', content)
content = re.sub(r'<[^>]+>', '', content)
content = htmlmod.unescape(content)
content = re.sub(r'\n\s*\n+', '\n\n', content)
content = re.sub(r'[ \t]+', ' ', content)
content = content.strip()

with open(dst, 'w', encoding='utf-8') as f:
    f.write(content)

print(f"Extractor: {extractor_used}", file=sys.stderr)
print(f"Content extracted: {len(content)} chars")
PY

# 3. Extract metadata
echo "=== Metadata ==="
python3 - <<PY
import re
with open("$TMP_HTML", encoding='utf-8', errors='replace') as f:
    html = f.read()
title = re.search(r'<meta property="og:title"[^>]*content="([^"]+)"', html)
if not title:
    title = re.search(r'<title>([^<]+)</title>', html)
author = re.search(r'<meta property="og:article:author"[^>]*content="([^"]+)"', html)
if not author:
    author = re.search(r'<meta name="author"[^>]*content="([^"]+)"', html)
desc = re.search(r'<meta property="og:description"[^>]*content="([^"]+)"', html)
if not desc:
    desc = re.search(r'<meta name="description"[^>]*content="([^"]+)"', html)
print(f"title:       {title.group(1) if title else 'unknown'}")
print(f"author:      {author.group(1) if author else 'unknown'}")
print(f"description: {desc.group(1) if desc else 'unknown'}")
PY

# 4. Print content for user to copy
echo ""
echo "=== Content (copy into \$WIKI/raw/articles/YYYY-MM-DD-{slug}.md) ==="
cat "$CONTENT_FILE"
echo ""
echo "=== Next steps ==="
echo "1. Save the above content to: $RAW_DIR/YYYY-MM-DD-{slug}.md"
echo "2. Add frontmatter (source_url, ingested, author, etc.)"
echo "3. Ask your LLM agent to extract entities/concepts and cross-link"

# Cleanup
rm -f "$TMP_HTML" "$CONTENT_FILE"
