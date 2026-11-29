---
title: Cross-Model Verification
created: 2026-06-14
updated: 2026-11-29
type: concept
tags: [ai, llm, prompt-engineering, verification, karpathy]
sources: [raw/videos/2026-06-13-mD1EqsV3uiE.md]
importance: medium
confidence: high
encountered_on: 2026-06-14
emotional_context: [practical, slightly-skeptical]
situation: Karpathy tips for LLM usage
---

# Cross-Model Verification

## What it is
Karpathy's practice ([source: mD1EqsV3uiE]): **ask the same question to multiple LLMs** (ChatGPT, Gemma, Claude, etc.) and cross-check the answers. Agreement between models raises confidence in the result.

> "卡巴西也会经常把同一问题抛给多个大模型，比如切换GPT、可有的Gemma等来验证 AI 回答的准确性，希望获得更全面和更可靠的答案。"
> — Achao summarising Karpathy ([source: mD1EqsV3uiE])

## Trade-offs
- ✅ Higher confidence in factual claims
- ✅ Catches single-model hallucinations
- ❌ Time-consuming (asking N models takes N× time)
- ❌ Models may share training data and thus share blind spots
- ❌ Cognitive load — comparing answers takes work

## When to apply
- High-stakes decisions (medical, legal, financial)
- When the answer will be published or shared
- When the topic is contested or evolving
- When the LLM is being used for [[LLM Wiki]] ingestion (e.g. cross-verify a concept's claim before creating a new page)

## Counter-view from Achao
Achao said he used to do this but eventually **stopped** — for his everyday use cases, ChatGPT alone was "good enough." Cross-model verification is powerful but expensive in time and cognitive load. The trade-off depends on stakes.

## Personal note
For [[LLM Wiki]] ingestion, I cross-verify by always keeping [[raw/]] sources — even if the LLM-generated page is wrong, the raw transcript remains as ground truth. This is cheaper than asking N models.

## Related
- [[Andrej Karpathy]]
- [[llm-as-zip-file]]
- [[topic-switching-new-chat]]
- [[LLM Wiki]]
