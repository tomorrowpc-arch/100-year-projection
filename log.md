# Wiki Log

> Chronological record of all wiki actions. Append-only.
> Format: `## [YYYY-MM-DD] action | subject`
> Actions: ingest, update, query, lint, create, archive, delete
> When this file exceeds 500 entries, rotate: rename to `log-YYYY.md`, start
> fresh.

## [2026-06-14] create | Wiki initialised
- Domain: personal lifetime knowledge base (9 life domains)
- Structure created:
  - `SCHEMA.md` — conventions, taxonomy, century-KB special rules
  - `index.md` — sectioned content catalog
  - `log.md` — this file
  - `MOC.md` — map of content (master index)
  - `raw/articles/` `raw/papers/` `raw/transcripts/` `raw/assets/`
    `raw/videos/` — Layer 1 immutable sources
  - `entities/` `concepts/` `comparisons/` `queries/` — Layer 2 agent-owned
    wiki pages
  - `life-events/milestones/` `life-events/people/` — Layer 2 personal
    timeline
  - `_meta/` — meta notes (MOCs, topic maps)
  - `_archive/` — archived/superseded pages
  - `.cron/` — automated scripts
  - `scripts/` — one-shot tools
