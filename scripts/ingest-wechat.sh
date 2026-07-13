#!/usr/bin/env bash
# Ingest a WeChat MP (公众号) article URL into the wiki.
#
# Pipeline: URL → curl (with iPhone UA + Referer) → HTML → python regex
#           extract (id="js_content") → markdown → raw/articles/<date>-<slug>.md
#
# Usage: bash scripts/ingest-wechat.sh <wechat_mp_url> [slug]
#
# Requirements:
#   - curl (with iPhone User-Agent + Referer: https://mp.weixin.qq.com/)
#   - python3 (built-in re, no extra deps)
#   - WIKI_PATH set or default to ~/wiki
#   - proxy via 127.0.0.1:10808 if WeChat is blocked (set PROXY env var)
#
# Why this method works:
#   - WeChat MP renders the article in HTML with the main content in a div
#     with id="js_content". The iPhone User-Agent + correct Referer
#     bypasses the basic anti-bot check.
#   - The script then strips all HTML tags and entities, leaving clean text.
#   - For more complex extraction (images, code blocks, etc.), use the
#     browser_navigate tool which renders the full page.

set -euo pipefail

URL="${1:?Usage: bash scripts/ingest-wechat.sh <wechat_mp_url> [slug]}"
SLUG="${2:-}"
WIKI="${WIKI_PATH:-$HOME/wiki}"
PROXY="${PROXY:-http://127.0.0.1:10808}"

if [ -n "$PROXY" ]; then
  export http_proxy="$PROXY"
  export https_proxy="$PROXY"
  export HTTP_PROXY="$PROXY"
  export HTTPS_PROXY="$PROXY"
fi

TODAY=$(date +%Y-%m-%d)
TMP_HTML="/tmp/wx-article-$TODAY.html"
TMP_TXT="/tmp/wx-content-$TODAY.txt"

echo "=== fetch WeChat article ==="
echo "URL: $URL"
curl -sL --max-time 20 \
     -A "Mozilla/5.0 (iPhone; CPU iPhone OS 17_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Mobile/15E148 Safari/604.1" \
     -H "Referer: https://mp.weixin.qq.com/" \
     "$URL" \
     -o "$TMP_HTML"
echo "HTML size: $(wc -c < "$TMP_HTML") bytes"

if [ ! -s "$TMP_HTML" ]; then
  echo "ERROR: Empty response. Check proxy / network."
  exit 1
fi

echo ""
echo "=== extract content ==="
python3 - "$TMP_HTML" "$TMP_TXT" <<'PY'
import sys, re
from pathlib import Path

html_path = Path(sys.argv[1])
out_path = Path(sys.argv[2])
html = html_path.read_text(encoding="utf-8", errors="replace")

# Try multiple patterns
patterns = [
    r'id="js_content"[^>]*>(.*?)</div>\s*<script',
    r'<div class="rich_media_content[^"]*"[^>]*>(.*?)</div>',
    r'<div[^>]*data-content="(.*?)"',
]
text = None
for p in patterns:
    m = re.search(p, html, re.DOTALL)
    if m:
        text = m.group(1)
        break

if not text:
    m = re.search(r'<meta name="description" content="([^"]+)"', html)
    if m:
        text = m.group(1)
        print(f"WARNING: Fallback to meta description only ({len(text)} chars)")
    else:
        print("ERROR: No content found in any pattern")
        sys.exit(1)

# Strip all HTML tags & entities
text = re.sub(r'<br\s*/?>', '\n', text)
text = re.sub(r'</p>', '\n\n', text)
text = re.sub(r'<[^>]+>', ' ', text)
text = re.sub(r'&nbsp;', ' ', text)
text = re.sub(r'&amp;', '&', text)
text = re.sub(r'&lt;', '<', text)
text = re.sub(r'&gt;', '>', text)
text = re.sub(r'&quot;', '"', text)
text = re.sub(r'&#39;', "'", text)
text = re.sub(r'\n\s*\n\s*\n+', '\n\n', text)
text = text.strip()

out_path.write_text(text, encoding="utf-8")
print(f"EXTRACTED: {len(text)} chars → {out_path}")

# Extract title + author
title_m = re.search(r'<title>([^<]+)</title>', html)
if title_m:
    print(f"TITLE: {title_m.group(1)[:100]}")
author_m = re.search(r'<meta name="author" content="([^"]+)"', html) or \
           re.search(r'"nickname":"([^"]+)"', html)
if author_m:
    print(f"AUTHOR: {author_m.group(1)}")
PY

if [ ! -s "$TMP_TXT" ]; then
  echo "ERROR: No text extracted"
  exit 1
fi

# Generate slug from URL
if [ -z "$SLUG" ]; then
  SLUG=$(echo "$URL" | sed 's|.*/s/||;s|?.*||' | head -c 30)
fi

# Get title for filename
TITLE=$(python3 -c "
import re
with open('$TMP_HTML', encoding='utf-8', errors='replace') as f:
    html = f.read()
m = re.search(r'<title>([^<]+)</title>', html)
print(m.group(1) if m else 'untitled')
" 2>/dev/null | tr ' ' '-' | tr -cd 'a-zA-Z0-9-' | head -c 40)
if [ -z "$TITLE" ]; then TITLE="untitled"; fi

OUTFILE="$WIKI/raw/articles/${TODAY}-wechat-${SLUG:0:20}.md"

echo ""
echo "=== write raw file ==="
echo "Output: $OUTFILE"
mkdir -p "$(dirname "$OUTFILE")"

cat > "$OUTFILE" <<EOF
---
source_url: $URL
title: "$TITLE"
ingested: $TODAY
wechat_mp_article: true
fetched_via: ingest-wechat.sh (curl + python regex)
fetch_proxy: ${PROXY:-none}
---

# $(cat "$TMP_HTML" 2>/dev/null | python3 -c "import sys, re; m=re.search(r'<title>([^<]+)</title>', sys.stdin.read()); print(m.group(1) if m else 'untitled')" 2>/dev/null)

\`\`\`
$(cat "$TMP_TXT")
\`\`\`

## Next steps
1. Open the wiki in Obsidian: \`~/wiki/\`
2. Run \`/lint\` to find orphan / broken wikilinks
3. Use Hermes \`llm-wiki\` skill to extract entities, concepts, and cross-links
4. Update \`index.md\` and \`log.md\`
EOF

echo ""
echo "=== done ==="
echo "✓ Saved to $OUTFILE"
echo "  (article text is preserved as a code block — run /lint to validate)"
echo ""
echo "Recommended next: Hermes llm-wiki skill will extract entities/concepts from this raw."
