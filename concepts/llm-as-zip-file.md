---
title: LLMs as ZIP Files
created: 2026-06-14
updated: 2026-11-29
type: concept
tags: [ai, llm, knowledge-representation, philosophy, karpathy]
sources: [raw/videos/2026-06-13-mD1EqsV3uiE.md]
importance: high
confidence: high
encountered_on: 2026-06-14
emotional_context: [curious, mind-blown]
situation: Watching Achao's commentary on Karpathy's "How I Use LLMs"
---

# LLMs as ZIP Files

## What it is
Andrej Karpathy's metaphor ([source: mD1EqsV3uiE]): **an LLM is essentially a compressed view of the entire internet's text**. The model is a lossy compression of all human knowledge it was trained on, and inference is decompression.

> "他们会通过预训练海量的互联网数据，所以 AI 的信息是之后的，而且可能存在幻覺。"
> — Achao summarising Karpathy ([source: mD1EqsV3uiE])

## Why it matters
This single metaphor explains three things at once:
- **Why LLMs know what they know** — they've seen it during pre-training
- **Why hallucinations happen** — the compression is lossy; the model fills in plausible but wrong details when the decompression is uncertain
- **Why you should verify facts** — the model is a ZIP file, not a database; you can't query it perfectly

## Practical implications
- Treat LLM output as **imprecise recall**, not lookup
- Cross-verify important claims — see [[cross-model-verification]]
- For personal knowledge bases ([[LLM Wiki]]): use the LLM as a *summariser and connector*, not a primary source of truth — always keep [[raw/]] sources

## Origin
Karpathy himself explained this in his 2-hour "How I Use LLMs" video, referenced by Chinese commentator Achao in mD1EqsV3uiE.

## Related
- [[Andrej Karpathy]]
- [[LLM Wiki]]
- [[cross-model-verification]]
- [[topic-switching-new-chat]]
