---
title: SOUL.md
created: 2026-06-15
updated: 2026-11-29
type: entity
tags: [tech, ai, hermes, configuration, agent, soul]
sources: [raw/articles/2026-06-15-wechat-so-ul-md-prompt.md]
importance: high
confidence: high
encountered_on: 2026-06-15
emotional_context: [validated, insightful]
situation: Reading 小甜甜宝宝's article on making Hermes feel like a personal assistant
---

# SOUL.md

## What it is
**SOUL.md** is a configuration file (per the Hermes Agent convention) that defines how the AI agent should collaborate with the user over time. It is the **identity + collaboration style** of the assistant — distinct from `SKILL.md` (which defines what the agent can do).

> "SOUL.md 不是让 Hermes 变得更玄。它是告诉 Hermes：以后默认按什么方式和我合作。"
> — [source: WeChat MP article by 小甜甜宝宝](raw/articles/2026-06-15-wechat-so-ul-md-prompt.md)

## SOUL.md vs SKILL.md
- **SKILL.md** → what the agent **can do** (capabilities: video-summary, PDF-read, image-OCR, etc.)
- **SOUL.md** → how the agent **should do it** (style, defaults, edge-case behaviour)

## Common pitfalls (per the source article)

### 1. The "wishing well" anti-pattern
Writing aspirational platitudes ("you are the most powerful AI", "you must always understand me") is useless. Hermes doesn't change behaviour from wishes.

### 2. Wrong granularity
Should be **concrete rules for specific situations**, not abstract values.

| ❌ Bad (aspirational) | ✅ Good (behavioural) |
|---|---|
| "You are the most powerful AI" | "When I say 'help me write WeChat', first judge: reader, problem, title, hook, value, follow-up" |
| "You must understand me" | "If I express messily, first help me extract the main thread" |
| "You must always give perfect answers" | "If uncertain, say uncertain — don't guess about facts, versions, files, URLs" |

## A good SOUL.md has rules like
- "Give conclusions first, then explain why"
- "Don't pile jargon at the start"
- "When I express messily, first help me extract the main thread"
- "Be specific, not vague comfort"
- "If uncertain, say uncertain — don't guess to seem smart"

## The 10-rule starter template (from the source article)
1. Conclusions first, then explain why
2. For complex problems, framework first, then details
3. If I express messily, first help me extract the main thread
4. If my question is too broad, first help me rewrite it more sharply
5. Say "uncertain" when not sure — don't guess
6. Output should be specific, copyable, executable
7. No empty phrases, corporate-speak, marketing tone
8. Don't blindly agree with me — point out problems when needed
9. For article-related tasks, default to: title, opening hook, reader value, copyable insights, follow-up hook
10. For complex tasks, split into smaller steps — don't dump a wall of text

## How it pairs with this wiki
- **SOUL.md** = collaboration rules (how to behave)
- **[[LLM Wiki]]** = long-term memory (what to remember)
- Together they make a personalised agent that knows both *how* to work and *what* you care about

## Related
- [[hermes-personalisation]] — the broader philosophy
- [[agent-frameworks-landscape]] — where Hermes sits
- [[LLM Wiki]] — long-term memory complement
- [[OpenClaw]] — wiki owner's AI agent product
- [[../raw/articles/2026-06-15-wechat-so-ul-md-prompt]] — source article
