---
title: Example — Product Entity
created: 2026-06-14
updated: 2026-06-14
type: entity
tags: [career, product, ai-services, tomopc]
sources: [raw/articles/openclaw-launch-2025.md]
importance: high
confidence: high
encountered_on: 2025-09-01
last_reflected_on: 2026-06-14
emotional_context: [proud, ownership]
situation: Reflecting on product performance in 2026
---

# Example — Product Entity

This is an example of a well-formed **entity page** for a product. Use this when you encounter a tool, service, or product you use or care about.

## Required fields
- `title` — product name
- `type: entity`
- `tags` — must include `product` plus a domain tag
- `sources` — at least 1 source
- `importance` — how central is this product to your work/life
- `confidence` — how well-supported your claims are

## Recommended fields
- `encountered_on` — when you first learned about the product
- `last_reflected_on` — when you last thought about it
- `emotional_context` — your feeling about it (skeptical, excited, mixed)
- `situation` — context (in production, in trial, abandoned)

## Body structure

```markdown
## Overview
1-2 paragraph summary. What is it, who makes it, what problem it solves, why it matters.

## Core value proposition
What's the unique value? In 1-2 sentences. Compare to alternatives.

## Key features
- Feature 1
- Feature 2
- Feature 3

## Use cases
- Use case 1
- Use case 2

## Pricing / business model
- Tier 1: $X
- Tier 2: $Y
- Free option?

## Alternatives / competitors
- [[Product A]] — pros/cons
- [[Product B]] — pros/cons

## My usage history
- 2025-09: Started using for X
- 2025-12: Upgraded to Y
- 2026-03: Switched to Z for ...

## Personal notes
What you actually like / dislike. Be honest.

## Related
- [[Parent company]]
- [[Concept related to the product]]
- [[Use case workflows]]
```

## Anti-patterns

- ❌ **Marketing copy** — that's what the official site is for
- ❌ **No personal usage history** — a wiki entry is for *you*, not for everyone
- ❌ **Missing alternatives** — every product lives in a market
- ❌ **Stale pricing** — update at least yearly
- ❌ **Hype words** ("revolutionary", "game-changing") — your wiki is for clarity, not marketing

## Real example

See `entities/openclaw.md` in a deployed wiki for a real-world example with case study cross-links.
