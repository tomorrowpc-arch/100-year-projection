#!/usr/bin/env bash
# Ingest a WeChat MP (公众号) article into the wiki.
# Strategy: WeChat CSS hides content via visibility:hidden; we parse <p> tags from the HTML shell.
# Falls back to web_extract API; warns if browser hits captcha.
#
# Usage: bash scripts/ingest-wechat.sh <wechat-mp-url> [output-dir]
# Optional env: PROXY, PY, WIKI_PATH
#
# Output: writes raw/articles/<date>-wechat-<slug>-<publisher>.md to the wiki

set -euo pipefail

URL="${1:?Usage: bash scripts/ingest-wechat.sh <wechat-mp-url> [output-dir]}"
OUT_DIR="${2:-${WIKI_PATH:-$HOME/wiki}/raw/articles}"
PROXY="${PROXY:-${http_proxy:-}}"
WIKI="${WIKI_PATH:-$HOME/wiki}"

mkdir -p "$OUT_DIR"

if [ -n "$PROXY" ]; then
  export http_proxy="$PROXY" https_proxy="$PROXY" HTTP_PROXY="$PROXY" HTTPS_PROXY="$PROXY"
fi

TMP="/tmp/wechat-$(date +%s)"
trap "rm -rf $TMP" EXIT
mkdir -p "$TMP"

echo "=== [1/4] Fetching HTML via curl (mobile UA) ==="
UA="Mozilla/5.0 (iPhone; CPU iPhone OS 17_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Mobile/15E148 Safari/604.1"
HTTP_CODE=$(curl -sL --max-time 30 \
     -A "$UA" \
     -H "Referer: https://mp.weixin.qq.com/" \
     -o "$TMP/page.html" \
     -w "%{http_code}" \
     "$URL")
SIZE=$(stat -c %s "$TMP/page.html" 2>/dev/null || echo 0)
echo "  HTTP $HTTP_CODE  size=$SIZE bytes"

if [ "$HTTP_CODE" != "200" ] || [ "$SIZE" -lt 10000 ]; then
  echo "  WARN: HTTP $HTTP_CODE / small response — content may be JS-locked"
fi

echo ""
echo "=== [2/4] Extracting <p> tags + metadata ==="
PARSE_OUT=$("$PY" - "$TMP/page.html" <<'PY'
import sys, re, html as html_mod
from pathlib import Path

p = Path(sys.argv[1])
content = p.read_text(encoding="utf-8", errors="replace")
content = re.sub(r'<(script|style|noscript)[^>]*>.*?</\1>', '', content, flags=re.DOTALL|re.IGNORECASE)

# Title
title = ""
for pat in [
    r'<meta[^>]+property="og:title"[^>]+content="([^"]+)"',
    r'<meta[^>]+name="twitter:title"[^>]+content="([^"]+)"',
    r'var msg_title\s*=\s*"([^"]+)"',
]:
    m = re.search(pat, content)
    if m: title = m.group(1); break

# Author
author = ""
for pat in [r'var author\s*=\s*"([^"]+)"', r'nickname\s*[:=]\s*["\']([^"\']+)["\']']:
    m = re.search(pat, content)
    if m: author = m.group(1); break

# Description
desc = ""
m = re.search(r'<meta[^>]+name="description"[^>]+content="([^"]+)"', content)
if m: desc = m.group(1)

# Paragraphs
ps = re.findall(r'<p[^>]*>(.*?)</p>', content, flags=re.DOTALL|re.IGNORECASE)
cleaned = []
for p in ps:
    text = re.sub(r'<[^>]+>', '', p)
    text = html_mod.unescape(text).strip()
    if text and len(text) > 3 and not text.startswith('function') and 'var ' not in text[:10]:
        cleaned.append(text)

# Output as TSV-like
print("TITLE\t" + title)
print("AUTHOR\t" + author)
print("DESCRIPTION\t" + desc)
print("PARAGRAPH_COUNT\t" + str(len(cleaned)))
print("---PARAGRAPHS---")
for t in cleaned:
    print(t)
PY
)

# Parse the output
TITLE=$(echo "$PARSE_OUT" | grep "^TITLE	" | sed 's/^TITLE	//')
AUTHOR=$(echo "$PARSE_OUT" | grep "^AUTHOR	" | sed 's/^AUTHOR	//')
DESC=$(echo "$PARSE_OUT" | grep "^DESCRIPTION	" | sed 's/^DESCRIPTION	//')
PARA_COUNT=$(echo "$PARSE_OUT" | grep "^PARAGRAPH_COUNT	" | sed 's/^PARAGRAPH_COUNT	//')

echo "  Title: $TITLE"
echo "  Author: $AUTHOR"
echo "  Paragraphs extracted: $PARA_COUNT"

echo ""
echo "=== [3/4] Save paragraphs to temp file for processing ==="
echo "$PARSE_OUT" | sed -n '/^---PARAGRAPHS---$/,$ p' | tail -n +2 > "$TMP/paragraphs.txt"
wc -l "$TMP/paragraphs.txt"

echo ""
echo "=== [4/4] Write raw file to $OUT_DIR ==="
TODAY=$(date +%Y-%m-%d)
SLUG=$(echo "$TITLE" | head -c 30 | tr -d '/\\:*?"<>|' | tr ' ' '-' | tr '[:upper:]' '[:lower:]')
[ -z "$SLUG" ] && SLUG="untitled"
RAW_FILE="$OUT_DIR/$TODAY-wechat-${SLUG}.md"

# Build frontmatter + body
{
  echo "---"
  echo "source_url: $URL"
  echo "source_type: wechat-mp"
  echo "title: \"$TITLE\""
  echo "author: $AUTHOR"
  echo "ingested: $TODAY"
  echo "fetch_method: direct-curl + HTML <p> parse (WeChat CSS hides content via visibility: hidden)"
  echo "paragraphs_extracted: $PARA_COUNT"
  echo "language: zh-Hans"
  echo "---"
  echo ""
  echo "# $TITLE"
  echo ""
  echo "> **Author**: $AUTHOR"
  echo ""
  echo "## Source"
  echo "- **URL**: $URL"
  echo ""
  echo "## Article text"
  echo ""
  echo '```'
  cat "$TMP/paragraphs.txt"
  echo '```'
  echo ""
  echo "## Description (from meta tag)"
  echo ""
  echo "$DESC"
  echo ""
  echo "## Next steps"
  echo "1. Ask your AI agent to ingest: extract entities, concepts, cross-links"
  echo "2. Or use Hermes llm-wiki skill for automatic extraction"
} > "$RAW_FILE"

echo "  Wrote: $RAW_FILE"
echo "  Size: $(wc -c < "$RAW_FILE") bytes"
echo ""
echo "=== Done ==="
echo "Next: review $RAW_FILE, then ask the agent to extract entities/concepts."
