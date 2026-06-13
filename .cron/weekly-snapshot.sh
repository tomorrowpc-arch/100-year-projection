#!/usr/bin/env bash
# Weekly auto-snapshot of the wiki.
# Run every Sunday 23:00 via your LLM agent's cron interface.
# Output: append-only log at ~/.hermes/logs/wiki-cron.log

set -euo pipefail
WIKI="${WIKI_PATH:-$HOME/wiki}"
LOG="$HOME/.hermes/logs/wiki-cron.log"
TS="$(date '+%Y-%m-%d %H:%M:%S')"

mkdir -p "$(dirname "$LOG")"

{
  echo "[$TS] weekly-snapshot start"
  cd "$WIKI"

  # Pull if remote configured (best-effort, no error if no remote)
  if git remote get-url origin >/dev/null 2>&1; then
    echo "[$TS] pulling from remote..."
    git pull --rebase --autostash || echo "[$TS] pull failed (non-fatal, continuing)"
  fi

  # Stage and commit anything changed
  git add -A
  if git diff --cached --quiet; then
    echo "[$TS] no changes to commit"
  else
    CHANGED=$(git diff --cached --name-only | wc -l)
    CREATED=$(git diff --cached --name-only --diff-filter=A | wc -l)
    MODIFIED=$(git diff --cached --name-only --diff-filter=M | wc -l)
    DELETED=$(git diff --cached --name-only --diff-filter=D | wc -l)
    MSG="auto: weekly snapshot — ${CHANGED} files (${CREATED} new, ${MODIFIED} modified, ${DELETED} deleted)"
    git commit -m "$MSG" >/dev/null
    echo "[$TS] committed: $MSG"
  fi

  # Push if remote configured
  if git remote get-url origin >/dev/null 2>&1; then
    echo "[$TS] pushing to remote..."
    git push || echo "[$TS] push failed (non-fatal)"
  fi

  # Append to wiki log.md (only once per day)
  if [ -f "$WIKI/log.md" ]; then
    LAST_ENTRY_DATE=$(grep -m1 '^## \[' "$WIKI/log.md" | head -1 | grep -oE '[0-9]{4}-[0-9]{2}-[0-9]{2}' || true)
    TODAY=$(date '+%Y-%m-%d')
    if [ "$LAST_ENTRY_DATE" != "$TODAY" ]; then
      PAGES=$(find "$WIKI" -name "*.md" -not -path "*/raw/*" -not -path "*/.git/*" -not -path "*/_archive/*" -not -name "SCHEMA.md" -not -name "index.md" -not -name "log.md" -not -name "MAINTENANCE.md" -not -name "INTAKE_GUIDE.md" -not -name "BACKUP.md" -not -name "OBSIDIAN_SETUP.md" -not -name "MOC.md" 2>/dev/null | wc -l)
      echo "" >> "$WIKI/log.md"
      echo "## [$TODAY] snapshot | weekly auto-snapshot" >> "$WIKI/log.md"
      echo "- Auto-commit. Total wiki pages: $PAGES" >> "$WIKI/log.md"
      cd "$WIKI" && git add log.md && git commit -m "log: weekly snapshot entry" >/dev/null 2>&1 || true
      echo "[$TS] log.md updated with weekly entry (pages: $PAGES)"
    fi
  fi

  echo "[$TS] weekly-snapshot done"
} >> "$LOG" 2>&1
