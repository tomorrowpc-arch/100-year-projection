# SCHEMA — 100-Year Projection

[English](SCHEMA.md) | [简体中文](SCHEMA.zh-CN.md) | [繁體中文](SCHEMA.zh-TW.md)

> Conventions, structure, and rules for the self-growing wiki.
> Last revised: 2026-06-14

## Domain

**This wiki is a personal lifetime knowledge base covering 9 life domains.**

The goal is **recall** — never lose a piece of knowledge, video, idea, or life event again.
Every entry should be retrievable in seconds via:
1. Direct filename lookup
2. Wikilink navigation
3. Tag filtering
4. Full-text search
5. (Future) Semantic RAG via local LLM

## Domain Taxonomy (9 life areas)

The wiki is organised around 9 life domains. Every page MUST carry at least one domain tag.

| Domain | Primary Tag | Sub-tags | What goes here |
|---|---|---|---|
| **Personal Growth** | `self-growth` | learning, philosophy, psychology, habits, productivity | Self-improvement, learning methods, mental models, habit systems, productivity |
| **Health** | `health` | fitness, nutrition, sleep, mental-health, medical | Fitness, diet, sleep, mental health, medical records |
| **Finance** | `finance` | investing, tax, real-estate, insurance, crypto | Investing, tax, real estate, insurance, crypto |
| **Career & Business** | `career` | ai-services, sales, mgmt, legal, marketing | Work, side businesses, clients, quotes, marketing |
| **Relationships** | `relationships` | family, friends, networking, romance | Family, friends, network, romance |
| **Hobbies** | `hobbies` | travel, food, music, photography, gaming, reading | Travel, food, music, photography, gaming, reading |
| **Tech & AI** | `tech` | ai, software, hardware, automation, security, web | AI, tech, software, hardware, automation, security |
| **Life Events** | `life-events` | milestones, travel-log, decisions, memories | Important moments, travel logs, major decisions, memories |
| **Meta** | `meta` | quote, idea, prediction, observation, question, todo | Thoughts, quotes, predictions, observations, open questions, todos |

**Rule**: every tag on a page must appear in this taxonomy. If a new tag is needed, add it here FIRST, then use it. This prevents tag sprawl across decades.

## Frontmatter Spec

Every wiki page MUST start with YAML frontmatter:

```yaml
---
title: Page Title
created: YYYY-MM-DD
updated: YYYY-MM-DD
type: entity | concept | comparison | query | summary | life-event
tags: [from taxonomy]
sources: [raw/articles/source-name.md]

# === Lifetime KB special fields ===
encountered_on: YYYY-MM-DD          # when you first learned this
last_reflected_on: YYYY-MM-DD       # when you last thought about it
emotional_context: [curious, excited, nostalgic, calm, ...]   # mood when learned
situation: "free text — where/when/with-whom"                  # recall context
sensitivity: public | private       # private = encrypted in backup
importance: low | medium | high     # high = never archive
confidence: low | medium | high     # how well-supported the claim
contested: true                     # set when contradictions exist
contradictions: [other-page-slug]
---
```

**Field guide**:
- `encountered_on` is the *most important* — it tells future-you when this knowledge entered your life
- `emotional_context` + `situation` — preserve the *experience* of learning, not just the content
- `sensitivity: private` — health/finance/relationship items, encrypted in backup
- `importance: high` — life-defining insights, never auto-archived
- `confidence` — your current trust level, not a fact-checker
- `contested` — flag honestly; future-you can resolve

## Page Thresholds (avoid noise)

- **CREATE a page** when:
  - An entity/concept appears in 2+ sources, OR
  - Is central to a single source, OR
  - Is a life event / milestone (always create)
- **ADD to existing page** when:
  - A source mentions an entity that already has a page
- **DON'T CREATE a page** for:
  - Single passing mentions
  - Trivia
  - Things outside the 9 domains
- **SPLIT a page** when it exceeds ~200 lines
- **ARCHIVE a page** when:
  - Content is fully superseded (move to `_archive/`)
  - AND `importance` is `low` or `medium`
  - `importance: high` pages are **NEVER** auto-archived

## Type Definitions

| Type | Purpose | Example |
|---|---|---|
| **entity** | People, orgs, products, places | `entities/andrej-karpathy.md` |
| **concept** | Ideas, techniques, methods | `concepts/small-brand-positioning.md` |
| **comparison** | Side-by-side analyses | `comparisons/obsidian-vs-logseq.md` |
| **query** | Substantial answer worth keeping | `queries/best-llm-for-coding-2026.md` |
| **summary** | Distilled overview of a topic | `concepts/_summaries/cold-showers-meta-analysis.md` |
| **life-event** | Personal milestones | `life-events/milestones/2026-osaka-trip.md` |

## Update Policy

When new information contradicts existing content:

1. **Check dates** — newer sources generally supersede older ones
2. **If genuinely contradictory**, note BOTH positions with dates and sources
3. **Mark in frontmatter**:
   ```yaml
   contested: true
   contradictions: [other-page-slug]
   ```
4. **Flag for review** in lint report — don't silently overwrite
5. **Quote your past self** — when you changed your mind, preserve what you previously believed. Your evolution is data.

## Cross-link Rules

- Every new page MUST have at least **2 outbound `[[wikilinks]]`**
- Update existing pages to **link back** to the new page
- This is the difference between a growing wiki and a pile of orphan files
- Obsidian's backlink feature makes this visible — the wiki self-documents its structure

## Lint Rules (run weekly via cron)

| Check | Severity | Action |
|---|---|---|
| Orphan pages (no inbound links) | medium | Suggest 2+ wikilinks to add |
| Broken wikilinks | high | Either create the page or remove the link |
| Missing frontmatter | high | Add required fields |
| Tags not in taxonomy | high | Add to SCHEMA.md or replace |
| Stale content (>180 days no update) | low | Review and update or archive |
| `contested: true` pages | review | Human review queue |
| `importance: high` count | meta | Should be <20% of total pages |
| Page size > 200 lines | medium | Split into sub-topic |
| Source drift (raw/ SHA mismatch) | low | Re-ingest the source |
| Log.md > 500 entries | meta | Rotate to `log-YYYY.md` |

## Longevity Rules (50-100 year scale)

This wiki must remain readable in 2076, 2126, and beyond.

- **Format**: pure markdown + YAML. No proprietary formats. No binary blobs in wiki pages (videos/pdfs live in `raw/` with sha256, only metadata in wiki).
- **No app dependency**: works in `cat`, `vim`, `nano`, any text-based tool.
- **No proprietary data structures**: Obsidian's `.obsidian/` config is NOT source of truth — the wiki folder is.
- **Backup**: OneDrive encrypted mirror + git history + (optional) external HDD.
- **Format migration**: if markdown ever becomes obsolete (extremely unlikely), one migration script can lift the content to whatever the next format is.
- **Convention drift**: this SCHEMA.md is the single source of truth. Update it first, then update the wiki.

## Pitfalls (do NOT do)

- ❌ **Never modify files in `raw/`** — sources are immutable. Corrections go in wiki pages.
- ❌ **Never create pages for trivia** — follow Page Thresholds.
- ❌ **Never create isolated pages** — every page needs 2+ wikilinks.
- ❌ **Never use tags outside taxonomy** — add to SCHEMA.md first.
- ❌ **Never skip `index.md` and `log.md` updates** — they are the navigational backbone.
- ❌ **Never trust a single source for a high-importance claim** — set `confidence: low/medium` and seek corroboration.
- ❌ **Never lose context** — always capture `emotional_context` and `situation`. These are irreplaceable.
- ❌ **Never delete a page** — archive to `_archive/`. Even wrong pages are history.

---

_Revision log:_
- _2026-06-14 — initial creation. 9 domain taxonomy. 4 lifetime-KB special rules._
