---
title: Andrej Karpathy
created: 2026-06-14
updated: 2026-11-29
type: entity
tags: [person, ai-researcher, openai, tesla]
sources: [raw/videos/2026-06-13-mD1EqsV3uiE.md]
importance: high
confidence: high
encountered_on: 2026-06-14
emotional_context: [curious, mind-blown, excited]
situation: Watching Achao's commentary on Karpathy's "How I Use LLMs"
---

# Andrej Karpathy

## Overview
Andrej Karpathy (安德烈·卡帕西) — prominent AI researcher, founding team member of OpenAI, former Director of AI at Tesla. Known for deeply technical yet accessible explanations of large language models and neural networks. His YouTube channel (especially "Neural Networks: Zero to Hero" and "How I Use LLMs") is foundational for self-taught LLM practitioners.

## 2026 新動態（2026-11-27 查證）

| 項目 | 內容 | 來源 |
|---|---|---|
| **`nanochat`** | 2025-10-13 起嘅「最小可駁 LLM 訓練 harness」，MIT 授權，~60.8k stars。單一 GPU 節點跑完整 pipeline（tokenize → pretrain → finetune → eval → inference）。8×H100 約 2 小時／US$48 訓練出 GPT-2 級模型（2019 年同級要 US$43,000）。 | [github.com/karpathy/nanochat](https://github.com/karpathy/nanochat) |
| **nanochat 2026 節點** | 2026-01-07 miniseries v1（d10–d20 一個「複雜度旋鈕」出一整族模型）；2026-01-31／02-01 發表 *Beating GPT-2 for <<$100*；GPT-2 speedrun leaderboard 有 2026 年 1–3 月多個本人 commit。 | nanochat Discussions / Leaderboard |
| **`autoresearch`** | 2026-03-06 建 repo — **AI agents 自動跑單 GPU nanochat 訓練研究**，~100k stars，Jupyter + Python。 | [github.com/karpathy/autoresearch](http://github.com/karpathy/autoresearch) |

**對本 wiki 嘅意義**：`autoresearch` 係「用 agent 維護 agent」嘅極端版 — 同 [[LLM Wiki]] 嘅 self-growing 思路同源（人揀源、agent 做維護），但層級高咗好多。留意呢個趨勢：**自維持嘅邊界由「知識層」向「訓練層」推**。

## Key contributions
- Co-founded OpenAI (2015)
- Led Tesla Autopilot vision team (2017-2022)
- Created "Neural Networks: Zero to Hero" YouTube series
- Designed minimalist open-source tools: `nanoGPT`, `minbpe`, `llm.c`
- Wrote the influential 2025 gist on self-growing [[LLM Wiki]] knowledge bases

## Karpathy's LLM philosophy

Karpathy is famous for the metaphor that **LLMs are a "compressed view of the internet"** — a ZIP file of all human text, where inference is decompression. This single framing ([source: mD1EqsV3uiE]) explains both the power and the hallucination problem.

His other pragmatic practices:
- **Multi-model verification** — ask the same question to multiple LLMs to cross-check
- **Fresh chats per topic** — avoid context window pollution
- **Read the model directly** — understand transformer internals to predict when it will/won't follow instructions (the "I know how you run" moment in the mD1EqsV3uiE source)

## Related
- [[LLM Wiki]] — his 2025 self-growing markdown knowledge base pattern (this very wiki)
- [[llm-as-zip-file]] — the compression metaphor
- [[topic-switching-new-chat]] — context window hygiene
- [[cross-model-verification]] — multi-LLM consensus
