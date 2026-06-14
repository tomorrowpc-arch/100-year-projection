---
title: Example — Concept Page
created: 2026-06-14
updated: 2026-06-14
type: concept
tags: [tech, ai, llm, karpathy]
sources: [raw/articles/karpathy-how-i-use-llms.md]
importance: high
confidence: high
encountered_on: 2026-06-14
emotional_context: [curious, mind-blown]
situation: Watching Karpathy's "How I Use LLMs" video
---

# Example — Concept Page

This is an example of a well-formed **concept page**. Use this when you encounter an idea, technique, or method worth remembering.

## Required fields
- `title` — concept name (use a clear, searchable phrase)
- `type: concept`
- `tags` — must include a domain tag
- `sources` — at least 1 source
- `importance` — how central is this concept to your thinking
- `confidence` — how well-supported your claim is

## Recommended fields
- `encountered_on` — when you first learned this
- `emotional_context` — your reaction
- `situation` — context (during a course, after a friend's recommendation, etc.)

## Body structure

```markdown
## What it is
A clear, one-paragraph definition. Avoid jargon. Use an analogy if possible.

## Why it matters
2-3 sentences on the practical or theoretical importance. Why should the reader care?

## How it works
The mechanism, in 2-5 bullet points or a short paragraph. Code or formula if relevant.

## Examples
2-3 concrete examples. Real cases beat abstract explanations.

## Trade-offs / limitations
What's the cost? When does this NOT work?

## How to apply
Concrete steps the reader can take. Actionable.

## Origin / history
Who proposed it, when, what was the original context.

## Related
- [[Concept A]] — builds on this
- [[Concept B]] — alternative to this
- [[Person]] — coined the term
- [[Workflow]] — how to apply in practice
```

## Anti-patterns

- ❌ **Just a definition** — definitions without context are not useful
- ❌ **Wikipedia-style article** — too neutral, no personal point of view
- ❌ **No examples** — abstractions don't stick
- ❌ **No trade-offs** — every concept has limits
- ❌ **One massive page** — keep to <200 lines, link to deep-dives
- ❌ **Missing cross-links** — concepts live in networks, not in isolation

## Real example

See `concepts/llm-as-zip-file.md` in a deployed wiki for a real-world example with 4 cross-links.
