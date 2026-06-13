# 100-Year Projection

> A self-growing markdown knowledge base designed to last a century.

A complete, opinionated scaffolding for a personal knowledge base that:

- **Outlives you** — pure markdown + git + multi-redundant storage, readable in 2126 the same way as today
- **Self-maintains** — an LLM agent (Hermes, Claude Code, etc.) does the heavy lifting of ingestion, cross-linking, and consistency
- **Compounds** — every source you ingest spawns 5-15 interlinked pages, growing the knowledge graph without effort
- **Stays lean** — automatic weekly lint, monthly prune of stale low-value pages, hard cap of 200 lines per page

Inspired by [Andrej Karpathy's "LLM Wiki" gist](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f) (2025), generalised for century-scale personal use.

## Quick start (5 minutes)

```bash
# 1. Clone
git clone https://github.com/yourname/100-year-projection.git ~/wiki
cd ~/wiki

# 2. Add a daily-wiki raw source — say anything to your LLM agent:
#    "ingest https://example.com/article-you-want-to-remember"
#    "new idea: cold shower at the end of a hot shower, not the start"
#    "ingest https://youtu.be/xxxxx"

# 3. The agent will:
#    - Save the raw source to raw/
#    - Create or update entity/ concept/ pages
#    - Cross-link them
#    - Update index.md, log.md
#    - Git-commit on Sunday (auto via .cron/weekly-snapshot.sh)

# 4. Open the wiki in Obsidian (see OBSIDIAN_SETUP.md)
```

## What's in the box

| File | Purpose |
|---|---|
| `README.md` | This file |
| `SCHEMA.md` | 9-domain taxonomy, frontmatter rules, page thresholds, self-grow rules |
| `MAINTENANCE.md` | Daily operations, lint policy, prune policy |
| `INTAKE_GUIDE.md` | 7 ways to feed the wiki (URL, YouTube, image, voice, idea, PDF, meeting) |
| `BACKUP.md` | git + rclone + OneDrive + external HDD strategy |
| `OBSIDIAN_SETUP.md` | Connect Obsidian as a viewer over the markdown folder |
| `MOC.md` | Map of Content — master navigation for 50+ page wikis |
| `index.md` | Auto-populated catalog of all pages |
| `log.md` | Chronological action log |
| `entities/_TEMPLATE.md` | Template for entity pages (people, orgs, products) |
| `concepts/_TEMPLATE.md` | Template for concept pages (ideas, methods) |
| `.cron/weekly-snapshot.sh` | Sunday 23:00 auto-commit |
| `.cron/lint-weekly.sh` | Sunday 22:00 auto health check |
| `scripts/ingest-url.sh` | One-shot video/audio ingest (yt-dlp + faster-whisper) |
| `LICENSE` | MIT |
| `CONTRIBUTING.md` | How to extend the framework |

## The 9 life domains

Every page is tagged with at least one of these (see SCHEMA.md for the full taxonomy):

`self-growth` · `health` · `finance` · `career` · `relationships` · `hobbies` · `tech` · `life-events` · `meta`

## Why "100-Year Projection"?

A knowledge base named for 100 years is constrained to:
- **Format that lasts** — markdown, not a SaaS database
- **Storage that lasts** — git + multiple cloud mirrors + offline cold storage
- **Tools that last** — `cat`, `vim`, `git`, `rclone` will exist long after Notion, Evernote, and any current AI app
- **Conventions that last** — SCHEMA.md is the single source of truth, the rest is just files

If a future-you (in 2126) can open this folder and read everything, the project succeeded.

## License

MIT — see [LICENSE](LICENSE).
