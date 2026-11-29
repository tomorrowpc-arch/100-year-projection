# Wiki Schema

> [English](SCHEMA.md) · [简体中文](SCHEMA.zh-CN.md) · [繁體中文](SCHEMA.zh-TW.md)

> Conventions, structure, and rules for the self-growing wiki.
> Last revised: 2026-06-14

## Domain

This wiki is a **personal lifetime knowledge base** covering 9 life domains. Every entry should be retrievable in seconds via:
1. Direct filename lookup
2. Wikilink navigation
3. Tag filtering
4. Full-text search
5. (Future) Semantic RAG via local LLM

## The 9-Domain Taxonomy

| Domain | Primary Tag | Sub-tags | What goes here |
|---|---| `---` |---|
| Personal Growth | `self-growth` | `learning`, `philosophy`, `psychology`, `habits`, `productivity` | 自我成長、學習方法、心法、習慣系統 |
| Health | `health` | `fitness`, `nutrition`, `sleep`, `mental-health`, `medical` | 健身、飲食、睡眠、心理健康、病歷 |
| Finance | `finance` | `investing`, `tax`, `real-estate`, `insurance`, `crypto` | 投資、稅務、買樓、保險、加密貨幣 |
| Career & Business | `career` | `ai-services`, `sales`, `mgmt`, `legal`, `marketing`, `brand`, `company`, `product`, `product-strategy`, `content-creator`, `content-source`, `geo`, `seo`, `acquired` | 事業、業務、客戶、報價、行銷 |
| Relationships | `relationships` | `family`, `friends`, `networking`, `romance` | 家人、朋友、人脈、感情 |
| Hobbies | `hobbies` | `travel`, `food`, `music`, `photography`, `gaming`, `reading` | 旅行、飲食、音樂、攝影、遊戲、閱讀 |
| Tech & AI | `tech` | `ai`, `software`, `hardware`, `automation`, `security`, `web`, `agent`, `ai-agent`, `llm`, `framework`, `architecture`, `configuration`, `prompt-engineering`, `verification`, `knowledge-representation`, `workflow`, `personal-assistant`, `personalisation`, `ux`, `open-source`, `comparison`, `landscape`, `hermes`, `hermes-skill`, `soul`, `knowledge-base`, `chinese`, `china`, `openai`, `tesla`, `person`, `founder`, `ai-researcher`, `karpathy`, `book`, `education` | AI、科技、軟件、硬件、自動化、安全 |
| Life Events | `life-events` | `milestones`, `travel-log`, `decisions`, `memories`, `decision-making` | 重要時刻、旅行記錄、重大決定、回憶 |
| Meta | `meta` | `quote`, `idea`, `prediction`, `observation`, `question`, `todo` | 想法、quote、預測、觀察、待回答問題、待辦 |

**Rule**: every tag on a page must appear in this taxonomy. If a new tag is needed, add it here FIRST, then use it.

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
encountered_on: YYYY-MM-DD
last_reflected_on: YYYY-MM-DD
emotional_context: [curious, excited, nostalgic, calm, ...]
situation: "free text — where/when/with-whom"
sensitivity: public | private
importance: low | medium | high
confidence: low | medium | high
contested: true
contradictions: [other-page-slug]
---
```

**Field guide**:
- `encountered_on` is the **most important** — when this knowledge entered your life
- `emotional_context` + `situation` — preserve the *experience* of learning
- `sensitivity: private` — health/finance/relationship, encrypted in backup
- `importance: high` — life-defining insights, never auto-archived
- `confidence` — your current trust level
- `contested` — flag honestly

## Page Thresholds

- **CREATE a page** when: 2+ sources mention it, OR central to 1 source, OR a life event
- **ADD to existing page** when: a source mentions an existing entity
- **DON'T CREATE** for: passing mentions, trivia, outside 9 domains
- **SPLIT a page** when it exceeds ~200 lines
- **ARCHIVE** when: superseded, AND `importance` is `low`/`medium` (never `high`)

## Type Definitions

| Type | Purpose | `Example` |
|---|---| `---` |
| **entity** | People, orgs, products, places | `entities/person.md` |
| **concept** | Ideas, techniques, methods | `concepts/idea.md` |
| **comparison** | Side-by-side analyses | `comparisons/x-vs-y.md` |
| **query** | Substantial answer worth keeping | `queries/answer.md` |
| **summary** | Distilled overview | `concepts/_summaries/x.md` |
| **life-event** | Personal milestones | `life-events/milestones/2026.md` |

## Update Policy

When new information contradicts existing content:

1. **Check dates** — newer sources generally supersede older
2. **If contradictory**, note BOTH positions with dates and sources
3. **Mark in frontmatter**:
   ```yaml
   contested: true
   contradictions: [other-page-slug]
   ```
4. **Flag for review** in lint report
5. **Quote your past self** — when you changed your mind, preserve what you previously believed

## Cross-link Rules

- Every new page MUST have at least **2 outbound `[[wikilinks]]`**
- Update existing pages to **link back** to the new page
- This is the difference between a growing wiki and a pile of orphan files

## Lint Rules (run weekly)

| Check | Severity | `Action` |
|---|---| `---` |
| Orphan pages (no inbound links) | medium | `Suggest 2+ wikilinks to add` |
| Broken wikilinks | high | `Either create the page or remove the link` |
| Missing frontmatter | high | `Add required fields` |
| Tags not in taxonomy | high | `Add to SCHEMA.md or replace` |
| Stale content (>180 days no update) | low | `Review and update or archive` |
| `contested: true` pages | review | `Human review queue` |
| `importance: high` count | meta | `Should be <20% of total pages` |
| Page size > 200 lines | medium | `Split into sub-topic` |
| Source drift (raw/ SHA mismatch) | low | `Re-ingest the source` |
| Log.md > 500 entries | meta | `Rotate to `log-YYYY.md`` |

## Longevity Rules (50+ year scale)

- **Format**: pure markdown + YAML
- **No app dependency**: works in `cat`, `vim`, `nano`, anything
- **No proprietary data structures**: `.obsidian/` config is NOT source of truth
- **Backup**: git + cloud + offline mirror
- **Format migration**: if markdown ever becomes obsolete, one migration script lifts to next format
- **Convention drift**: this SCHEMA.md is the single source of truth

## Pitfalls (do NOT do)

- ❌ Modify files in `raw/` — sources are immutable
- ❌ Create pages for trivia — follow Page Thresholds
- ❌ Create isolated pages — every page needs 2+ wikilinks
- ❌ Use tags outside taxonomy — add to SCHEMA.md first
- ❌ Skip `index.md` and `log.md` updates — they're the navigational backbone
- ❌ Trust a single source for a high-importance claim
- ❌ Lose context — always capture `emotional_context` and `situation`
- ❌ Delete a page — archive to `_archive/`

---

_Revision log:_
- _2026-06-14 — initial release (3-language version)_