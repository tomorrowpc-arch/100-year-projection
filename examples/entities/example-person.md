---
title: Example — Person Entity
created: 2026-06-14
updated: 2026-06-14
type: entity
tags: [career, ai-researcher, person]
sources: [raw/articles/karpathy-interview-2026.md]
importance: medium
confidence: high
encountered_on: 2026-06-14
emotional_context: [curious, mind-blown]
situation: Reading Karpathy's 2026 interview
---

# Example — Person Entity

This is an example of a well-formed **entity page** for a person. Use this template as a reference when you encounter a notable person in a source.

## Required fields
- `title` — full name
- `type: entity`
- `tags` — must include a domain tag (e.g. `career`, `tech`, `relationships`)
- `sources` — at least 1 source from `raw/`
- `importance` — how central is this person to your life
- `confidence` — how well-supported your claims are

## Recommended fields
- `encountered_on` — when you first learned about this person
- `emotional_context` — mood when you learned
- `situation` — context (where/when/with-whom)

## Optional but useful
- `last_reflected_on` — when you last thought about this person

## Body structure

The body should follow this structure:

```markdown
## Overview
1-2 paragraph biography. Who they are, why they matter, in what context.

## Key contributions
Bullet list of the things you know them for. Each claim should be cross-linkable.

## Key facts and dates
- Born: YYYY-MM-DD
- Field: ...
- Affiliation: ...
- Notable works: ...

## Relationships to other entities
- [[OpenAI]] — co-founder
- [[Tesla]] — former Director of AI
- [[nanoGPT]] — open-source project

## Quotes
Notable quotes, with attribution. Mark if from a specific source.

## Open questions
What you'd like to learn more about. Helps future you find this page when relevant.

## Related
- [[Concept X]] — their theory
- [[Other Person]] — collaborator
- [[Event Y]] — the moment you learned about them
```

## Why this structure

- **Overview + contributions** — answers "who is this person?" in 30 seconds
- **Key facts** — scannable
- **Relationships** — turns the page into a graph node
- **Quotes** — captures their voice
- **Open questions** — gives you a reason to come back

## Anti-patterns

- ❌ **Just a list of facts** — boring, no narrative
- ❌ **No cross-links** — orphan, won't appear in graph view
- ❌ **Huge block of biography copy-pasted from Wikipedia** — original sources belong in `raw/`
- ❌ **Stale** — `importance: medium` + `last_reflected_on: 2024-01-01` means you forgot about them
- ❌ **Missing sources** — every claim should be traceable

## Real example

See `entities/andrej-karpathy.md` in a deployed wiki for a full example with all fields filled in.
