# 100-Year Projection — Schema

> Personal second brain. Century scale (100+ years).
> Conventions, structure, and rules for the self-growing wiki.

## Domain

**This wiki is a personal lifetime knowledge base covering 9 life domains.**

The goal is **recall** — never lose a piece of knowledge, video, idea, or life
event again. Every entry should be retrievable in seconds via:

1. Direct filename lookup
2. Wikilink navigation
3. Tag filtering
4. Full-text search
5. (Future) Semantic RAG via local LLM

The 100-year framing forces constraints: only formats, tools, and conventions
that will still be readable in 2126 make it in.

## Domain Taxonomy (9 life areas)

Every page MUST carry at least one domain tag. Sub-tags are optional.

| Domain | Primary tag | Sub-tags | What goes here |
|---|---|---|---|
| **Personal Growth** | `self-growth` | learning, philosophy, psychology, habits, productivity | 自我成長、學習方法、心法、習慣系統 |
| **Health** | `health` | fitness, nutrition, sleep, mental-health, medical | 健身、飲食、睡眠、心理健康、病歷 |
| **Finance** | `finance` | investing, tax, real-estate, insurance, crypto | 投資、稅務、買樓、保險、加密貨幣 |
| **Career & Business** | `career` | ai-services, sales, mgmt, legal, marketing | 事業、業務、客戶、報價 |
| **Relationships** | `relationships` | family, friends, networking, romance | 家人、朋友、人脈、感情 |
| **Hobbies** | `hobbies` | travel, food, music, photography, gaming, reading | 旅行、飲食、音樂、攝影、遊戲 |
| **Tech & AI** | `tech` | ai, software, hardware, automation, security, web | AI、科技、軟件、硬件、自動化、安全 |
| **Life Events** | `life-events` | milestones, travel-log, decisions, memories | 重要時刻、旅行記錄、重大決定 |
| **Meta** | `meta` | quote, idea, prediction, observation, question, todo | 想法、quote、預測、觀察、待回答 |

**Rule**: every tag on a page must appear in this taxonomy. Add new tags to
SCHEMA.md FIRST, then use them.

## Frontmatter spec

```yaml
---
title: Page Title
created: YYYY-MM-DD
updated: YYYY-MM-DD
type: entity | concept | comparison | query | summary | life-event
tags: [from taxonomy]
sources: [raw/articles/source-name.md]

# === Century-KB special fields ===
encountered_on: YYYY-MM-DD          # when you first learned this
last_reflected_on: YYYY-MM-DD       # when you last thought about it
emotional_context: [curious, excited, nostalgic, ...]
situation: "where/when/with-whom"   # recall context
sensitivity: public | private       # private = encrypted in backup
importance: low | medium | high     # high = never archive
confidence: low | medium | high     # how well-supported the claim
contested: true                     # flag contradictions
contradictions: [other-page-slug]
---
```

## Page thresholds (avoid noise)

- **CREATE** when an entity appears in 2+ sources OR is central to 1 source
- **ADD to existing** when a source mentions an entity that already has a page
- **DON'T CREATE** for passing mentions or things outside the 9 domains
- **SPLIT** when a page exceeds 200 lines
- **ARCHIVE** when content is superseded AND `importance: low|medium`
  (NEVER archive `importance: high`)

## Type definitions

| Type | Purpose |
|---|---|
| `entity` | People, orgs, products, places |
| `concept` | Ideas, techniques, methods |
| `comparison` | Side-by-side analyses |
| `query` | Substantial answer worth keeping |
| `summary` | Distilled overview of a topic |
| `life-event` | Personal milestones |

## Update policy (for contradictions)

1. Check dates — newer sources generally supersede older ones
2. If genuinely contradictory, note BOTH positions
3. Mark in frontmatter: `contested: true`, `contradictions: [other-page]`
4. Flag for human review in lint report
5. **Quote your past self** — preserve what you previously believed

## Self-grow rules (8)

1. **Ingest trigger** — any source becomes wiki content automatically
2. **Page threshold** — don't bloat with passing mentions
3. **Cross-link** — every page needs 2+ outbound `[[wikilinks]]`
4. **Tag taxonomy** — add to SCHEMA.md first, then use
5. **Update policy** — handle contradictions explicitly
6. **Frontmatter** — required for every page
7. **Page size** — split at 200 lines
8. **Lint** — weekly health check (orphan / broken / stale / frontmatter)

## Century longevity rules

- **Format**: pure markdown + YAML. No proprietary formats.
- **No app dependency**: works in `cat`, `vim`, `nano`, anything text-based
- **Backup**: git history + rclone to cloud + external HDD (offline cold)
- **Format migration**: if markdown ever becomes obsolete (extremely
  unlikely), one migration script lifts the content to whatever's next
- **Convention drift**: this SCHEMA.md is the single source of truth

## Pitfalls (do NOT)

- ❌ Never modify files in `raw/` — sources are immutable
- ❌ Never create pages without 2+ outbound wikilinks
- ❌ Never use tags outside this taxonomy
- ❌ Never skip `index.md` and `log.md` updates
- ❌ Never trust a single source for a high-importance claim
- ❌ Never lose context — always capture `emotional_context` and `situation`
- ❌ Never delete a page — archive to `_archive/`
