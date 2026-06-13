# 100-Year Projection — Maintenance

> Daily operations, lint policy, and prune policy. The framework runs itself
> for ~95% of the time — the rest is human review.

## Daily use

| You want to... | Do this |
|---|---|
| Save a YouTube video | Paste URL into chat with your LLM agent. Say "ingest this". |
| Save an article | Paste URL. Same. |
| Save a thought / idea | "new idea: ..." — gets filed in `concepts/` or `meta/` |
| Save a screenshot / photo | Send image. OCR + context. |
| Save a voice memo | Send audio file. Auto-transcript. |
| Recall something | Ask your agent: "do I know anything about X?" — semantic search. |
| Reflect / change your mind | "I no longer think X, now I think Y." Updates the page + flags `contested`. |
| Mark something important forever | Agent sets `importance: high`. |

## Periodic tasks (mostly automated)

| Cadence | Task | How |
|---|---|---|
| **Weekly (Sunday 22:00)** | Auto **lint** — orphan / broken / stale / frontmatter / tag audit | `.cron/lint-weekly.sh` |
| **Weekly (Sunday 23:00)** | Auto git commit | `.cron/weekly-snapshot.sh` |
| **Monthly** | Review lint findings | `~/.hermes/logs/wiki-lint.log` |
| **Quarterly** | Backup verification | Check rclone to OneDrive is current |
| **Yearly (Jan 1)** | Rotate `log.md` if >500 entries | Manual or scripted |
| **Every 5 years** | Format migration check | Read docs/SCHEMA.md, confirm plain-text still readable |
| **On demand** | `/lint` in your agent | Full health check (also auto-runs weekly) |
| **On demand** | `/prune` in your agent | Archive stale `importance: low` pages |

## Lint policy (auto weekly)

`.cron/lint-weekly.sh` scans all `entities/`, `concepts/`, `comparisons/`,
`queries/`, `life-events/` pages and reports:

| Issue | Severity | Auto-fix? |
|---|---|---|
| Orphan page (no inbound `[[wikilink]]`) | medium | no — human review |
| Broken `[[wikilink]]` (target page missing) | high | no |
| Missing frontmatter field | high | no |
| Tag not in docs/SCHEMA.md taxonomy | medium | no |
| Stale > 180 days + `importance: low\|medium` | low | auto-archive candidate |
| Page > 200 lines | medium | split into sub-topics |
| `contested: true` or `confidence: low` | review | human review queue |

## Prune policy (auto monthly, when `/prune` is called)

Pages meeting **all** of these are moved to `_archive/`:

- `importance: low` or `importance: medium` (never `high`)
- `updated` date > 180 days ago
- Not referenced by any inbound `[[wikilink]]` (orphan)

`importance: high` pages are **never auto-archived** even if stale.

## Manual operations (rare)

| You want to... | Edit |
|---|---|
| Add a new tag | `docs/SCHEMA.md` — domain taxonomy table. Add FIRST, then use. |
| Add a new domain | `docs/SCHEMA.md` — add a row to domain taxonomy. |
| Archive a stale page | Move to `_archive/`. Remove from `index.md`. Update links. Log it. |
| Split a long page | Create sub-topic page, move 50% of content, cross-link. |
| Update docs/SCHEMA.md rules | Edit rules, then bump "Last revised" date. |

## Emergency recovery

| Disaster | Recovery |
|---|---|
| Accidentally edited `raw/` | `git checkout HEAD -- raw/...` |
| Lost local copy | Pull from OneDrive mirror |
| Lost OneDrive mirror | Pull from git remote (or last external HDD backup) |
| Wiki is corrupted | `git log` to find last good state, then `git reset --hard <commit>` |
| Schema rules out of date | Read `docs/SCHEMA.md` and update. The wiki does NOT enforce rules — you/your agent do. |

## File-system layout (one-page reference)

```
~/wiki/
├── docs/SCHEMA.md           ← rules (read first)
├── index.md            ← all pages catalog
├── log.md              ← chronological action log
├── MAINTENANCE.md      ← this file
├── docs/INTAKE_GUIDE.md     ← how to ingest sources
├── BACKUP.md           ← OneDrive + git backup strategy
├── MOC.md              ← map of content (master index)
├── raw/                ← Layer 1: immutable sources
│   ├── articles/
│   ├── papers/
│   ├── transcripts/
│   ├── assets/
│   └── videos/
├── entities/           ← Layer 2: people, orgs, products, places
├── concepts/           ← Layer 2: ideas, techniques, methods
├── comparisons/        ← Layer 2: side-by-side analyses
├── queries/            ← Layer 2: substantial answers
├── life-events/
│   ├── milestones/
│   └── people/
├── _meta/              ← MOCs, topic maps
├── _archive/           ← superseded pages (never deleted)
├── .cron/              ← automated scripts
└── scripts/            ← one-shot tools
```
