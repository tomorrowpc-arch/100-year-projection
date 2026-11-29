# 100-Year Projection — Map of Content

> Master index. When the wiki grows past 50 pages, this file becomes the
> primary navigation surface. Updated by `lint-weekly.sh` automatically and
> on every manual ingest.

## By domain

<!-- Sections are populated manually or by an external tool. Re-organise
     freely as the wiki grows. -->

### Career / Business
<!-- Add entries as you create pages -->
<!-- Example: - [OpenClaw](entities/openclaw.md) — flagship AI agent product -->

### Tech / AI
- [Andrej Karpathy](entities/andrej-karpathy.md) — AI researcher, ex-Tesla Director of AI, ex-OpenAI; nanochat / autoresearch
- [LLM Wiki (Self-Growing Knowledge Base)](entities/llm-wiki.md) — Karpathy's 2025 pattern for a self-maintaining, interlinked knowledge base — the pattern this project implements
- [Hermes Agent](entities/hermes-agent.md) — the open-source AI agent framework that can operate a wiki like this one
- [SOUL.md](entities/soul-md.md) — per-agent configuration defining how an assistant collaborates with its human
- [100-Year Projection](entities/100-year-projection.md) — this project: an open-source knowledge infrastructure framework


### Health
<!-- Example: - [Sleep Tracking Apps](concepts/sleep-tracking.md) -->

### Finance
<!-- Example: - [Index Funds](concepts/index-funds.md) -->

### Self-growth
<!-- Example: - [Reading Speed](concepts/reading-speed.md) -->

### Relationships
<!-- Example: - [Long-distance Friendships](concepts/long-distance-friendships.md) -->

### Hobbies
<!-- Example: - [Sourdough Baking](concepts/sourdough-baking.md) -->

### Life Events
<!-- Example: - [Osaka Trip 2026](life-events/milestones/2026-osaka-trip.md) -->

### Meta
<!-- Example: - [Quotes Worth Remembering](meta/quotes.md) -->

## By recency

### Ingested in last 7 days
<!-- Add entries on every manual ingest -->

### To-review (`confidence: low` OR `contested: true`)
<!-- (populated by manual review) -->

### To-archive (stale > 180 days + `importance: low|medium`)
<!-- (populated by `/prune`) -->

## By type

| Type | Count | Notes |
|---|---|---|
| Entities | _n_ | people, orgs, products, places |
| Concepts | _n_ | ideas, techniques, methods |
| Comparisons | _n_ | side-by-side analyses |
| Queries | _n_ | substantial answers |
| Raw sources | _n_ | one per ingest |
| Life events | _n_ | personal milestones |

> Update these counts after each `lint-weekly.sh` run.

## Health (last lint)

_(populated by `.cron/lint-weekly.sh` — see `~/.hermes/logs/wiki-lint.log`)_

## Search hints

When you can't recall a name:
- "I read about X" → check raw/ (transcripts / articles)
- "I met X" → check entities/ + life-events/people/
- "I learned X" → check concepts/

## Related system files
- [index.md](index.md) — auto-populated catalog
- [log.md](log.md) — chronological ingest log
- [SCHEMA.md](SCHEMA.md) — rules and conventions
- [MAINTENANCE.md](MAINTENANCE.md) — daily operations
- [INTAKE_GUIDE.md](INTAKE_GUIDE.md) — how to ingest sources
- [BACKUP.md](BACKUP.md) — OneDrive + git backup
- [OBSIDIAN_SETUP.md](OBSIDIAN_SETUP.md) — Obsidian connection
