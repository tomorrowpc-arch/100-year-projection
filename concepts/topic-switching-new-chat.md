---
title: Topic Switching — Open a New Chat
created: 2026-06-14
updated: 2026-11-29
type: concept
tags: [ai, llm, prompt-engineering, workflow, karpathy]
sources: [raw/videos/2026-06-13-mD1EqsV3uiE.md]
importance: medium
confidence: high
encountered_on: 2026-06-14
emotional_context: [pragmatic, useful]
situation: Karpathy tips for LLM usage
---

# Topic Switching — Open a New Chat

## What it is
Karpathy's advice ([source: mD1EqsV3uiE]): **when you switch topics, start a fresh chat** rather than continuing the old one. This avoids polluting the new topic with irrelevant context from the old.

> "切换话题的时候，就要新开一个话题，这样就能避免无关信息干扰 AI 的回答，也可以去提高 AI 的准确率和回答的速度。"
> — Achao summarising Karpathy ([source: mD1EqsV3uiE])

## Why it matters
- Reduces context window bloat (cheaper tokens, faster responses)
- Increases accuracy (less noise for the model to attend to)
- Forces a clean, focused prompt (you re-state your goal fresh)
- Avoids "AI starts replying in the style of the previous topic"

## When to apply
- Switching from work to personal
- Starting a new project
- New day / new session
- Whenever the chat has gone "off the rails"

## Personal note
I (the wiki owner) already follow this practice — every Feishu conversation restart begins with a fresh `~/wiki` orientation read. This is what made the [[LLM Wiki]] setup self-consistent across days.

## Related
- [[Andrej Karpathy]]
- [[llm-as-zip-file]]
- [[cross-model-verification]]
