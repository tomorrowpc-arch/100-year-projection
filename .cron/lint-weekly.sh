#!/usr/bin/env bash
# Weekly wiki lint — detect orphan / broken / stale / frontmatter / size / tag issues.
# Run every Sunday 22:00 via your LLM agent's cron interface (1h before weekly-snapshot).
# Output: ~/.hermes/logs/wiki-lint.log (also appended to wiki log.md as a 1-line summary)

set -euo pipefail
WIKI="${WIKI_PATH:-$HOME/wiki}"
LOG="$HOME/.hermes/logs/wiki-lint.log"
TS="$(date '+%Y-%m-%d %H:%M:%S')"

mkdir -p "$(dirname "$LOG")"

# Use the wiki's venv if present, else fallback to system python
PY="$(command -v python3)"
if [ -x /tmp/yt-venv/bin/python ]; then
  PY=/tmp/yt-venv/bin/python
fi

{
  echo "[$TS] lint start (WIKI=$WIKI)"
  "$PY" - "$WIKI" <<'PY'
import sys, re, time
from pathlib import Path
from collections import defaultdict

WIKI = Path(sys.argv[1])
SKIP_NAMES = {"SCHEMA.md", "index.md", "log.md", "MAINTENANCE.md", "INTAKE_GUIDE.md",
              "BACKUP.md", "OBSIDIAN_SETUP.md", "MOC.md"}
LAYER2_DIRS = ["entities", "concepts", "comparisons", "queries",
               "life-events/milestones", "life-events/people"]

# Root-level framework files are part of the graph too: a dead link in
# AGENTS.md or MOC.md is exactly as broken as a dead wikilink in a page,
# and those files are what every agent reads first.
ROOT_DOCS = ["AGENTS.md", "MOC.md", "index.md", "GEMINI.md"]

pages = {}
for sub in LAYER2_DIRS:
    for md in (WIKI / sub).glob("*.md"):
        if md.name in SKIP_NAMES:
            continue
        pages[md.stem] = md

# Docs that are linked-to but live outside the scanned layer (e.g. the
# framework's own docs/ folder) are known-good targets, not dead links.
DOCS_DIR = WIKI / "docs"

# Find all wikilinks (case-insensitive normalisation, ignore path-like links)
def _is_real_page_link(target):
    """Filter out path-like wikilinks like `../MAINTENANCE` or `raw/`."""
    if "/" in target:
        return False
    if not re.match(r"^[A-Za-z0-9 \-_]+$", target):
        return False
    return True

def _norm(name):
    return re.sub(r"[\s_]+", "-", name.strip().lower())

all_links = defaultdict(set)
for stem, path in pages.items():
    content = path.read_text(encoding="utf-8", errors="replace")
    for m in re.finditer(r"\[\[([^\]]+)\]\]", content):
        target = m.group(1).strip()
        if _is_real_page_link(target):
            all_links[_norm(target)].add(stem)

page_norms = {_norm(stem) for stem in pages}

# Issues
issues = defaultdict(list)

# 1. Orphan
for stem in pages:
    if _norm(stem) not in all_links:
        issues["orphan"].append(stem)

# 2. Broken
for target, sources in all_links.items():
    if target not in page_norms:
        issues["broken"].append((target, sorted(sources)[:3]))

# 2b. Dead relative links in root-level docs and pages.
# A markdown link like [X](CLAUDE.md) or (raw/foo.md) points at a file that
# must exist relative to the linking file. Report it when it does not.
def _check_dead_links(path):
    content = path.read_text(encoding="utf-8", errors="replace")
    # Strip HTML comments — a link inside a comment is an illustration,
    # not a navigation target, and must not be reported as broken.
    content = re.sub(r"<!--.*?-->", "", content, flags=re.DOTALL)
    found = []
    for m in re.finditer(r"\[[^\]]*\]\(([^)\s]+)\)", content):
        target = m.group(1).strip()
        if target.startswith(("http://", "https://", "mailto:", "#")):
            continue
        # strip an optional anchor and any title
        target = target.split("#", 1)[0].split('"')[0].strip()
        if not target:
            continue
        base = path.parent
        resolved = (base / target).resolve()
        if resolved.exists():
            continue
        # A link written against the wiki root (docs/SCHEMA.md, raw/x.md)
        # is valid when the file exists at the wiki root.
        alt = (WIKI / target).resolve()
        if alt.exists():
            continue
        # A link written without the docs/ prefix (SCHEMA.md) is valid
        # when the file exists inside the framework's docs/ folder.
        if DOCS_DIR.exists() and (DOCS_DIR / target).exists():
            continue
        found.append(target)
    return found

for root_doc in ROOT_DOCS:
    rp = WIKI / root_doc
    if rp.exists():
        for target in _check_dead_links(rp):
            issues["dead_link"].append((root_doc, target))

for stem, path in pages.items():
    for target in _check_dead_links(path):
        issues["dead_link"].append((stem, target))

# 3. Frontmatter completeness
required = ["title", "created", "updated", "type", "tags", "sources"]
for stem, path in pages.items():
    content = path.read_text(encoding="utf-8", errors="replace")
    if not content.startswith("---"):
        issues["frontmatter_missing"].append(stem)
        continue
    parts = content.split("---", 2)
    fm = parts[1] if len(parts) >= 2 else ""
    for field in required:
        if f"{field}:" not in fm:
            issues[f"missing_{field}"].append(stem)

# 4. Stale (mtime > 180 days, importance != high)
now = time.time()
for stem, path in pages.items():
    content = path.read_text(encoding="utf-8", errors="replace")
    if "importance: high" in content:
        continue
    if path.stat().st_mtime < now - 180 * 86400:
        issues["stale"].append(stem)

# 5. Page size > 200 lines
for stem, path in pages.items():
    content = path.read_text(encoding="utf-8", errors="replace")
    if content.count("\n") > 200:
        issues["too_long"].append((stem, content.count("\n")))

# 6. Tag audit
# The schema lives at the wiki root in a personal instance, but at docs/SCHEMA.md
# in the framework repo (where the root is reserved for the framework's own files).
schema_tags = set()
schema_path = WIKI / "SCHEMA.md"
if not schema_path.exists():
    schema_path = WIKI / "docs" / "SCHEMA.md"
if schema_path.exists():
    schema_content = schema_path.read_text(encoding="utf-8", errors="replace")
    for m in re.finditer(r"`([a-z][a-z\-/]*)`", schema_content):
        schema_tags.add(m.group(1))

tag_pattern = re.compile(r"^tags:\s*\[([^\]]+)\]\s*$", re.MULTILINE)
for stem, path in pages.items():
    content = path.read_text(encoding="utf-8", errors="replace")
    for tag_match in tag_pattern.finditer(content):
        raw = tag_match.group(1)
        for tag in [t.strip() for t in raw.split(",")]:
            if not tag:
                continue
            prefix = tag.split("/")[0] if "/" in tag else tag
            if prefix not in schema_tags and tag not in schema_tags:
                issues["unknown_tag"].append((stem, tag))

# Output
print("=" * 60)
print(f"PAGES SCANNED: {len(pages)}")
print("=" * 60)
total = 0
for category, items in issues.items():
    print(f"\n[{category}] ({len(items)})")
    total += len(items)
    for item in items[:15]:
        print(f"  - {item}")
    if len(items) > 15:
        print(f"  ... and {len(items) - 15} more")
print(f"\nTOTAL ISSUES: {total}")
print("=" * 60)

# Append summary to log.md
log_path = WIKI / "log.md"
if log_path.exists():
    today = time.strftime("%Y-%m-%d")
    summary = f"## [{today}] lint | {total} issues ({len(pages)} pages scanned)"
    if issues:
        breakdown = ", ".join(f"{k}={len(v)}" for k, v in issues.items())
        summary += f" — {breakdown}"
    with open(log_path, "a", encoding="utf-8") as f:
        f.write(f"\n{summary}\n")
PY
  echo "[$TS] lint done"
} >> "$LOG" 2>&1
