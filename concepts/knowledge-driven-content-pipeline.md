---
title: Knowledge-Driven Content Pipeline (the 4-Step GEO Recipe)
created: 2026-06-14
updated: 2026-11-29
type: concept
tags: [career, marketing, tech, ai, workflow, geo, automation]
sources: [raw/videos/2026-06-14-douyin-GEO-7643471315740395889.md]
importance: high
confidence: high
encountered_on: 2026-06-14
emotional_context: [pragmatic, repeatable]
situation: Douyin case study formalised a 4-step recipe that produced industry #1 in 2 days
---

# Knowledge-Driven Content Pipeline (4-Step GEO Recipe)

## What it is
The 4-step content production pipeline that the Douyin creator "GEO龙虾养成记" used to take a product to **#1 in their industry on Doubao in 2 days** using [[OpenClaw]] ([source: dy-7643471315740395889]).

## The 4 steps

```
┌─────────────────────────────────────────────┐
│ 1. Minimal official site (1 hour)          │  ← foundation
├─────────────────────────────────────────────┤
│ 2. Product knowledge base (solutions,      │  ← brain
│    case studies, testimonials)              │
├─────────────────────────────────────────────┤
│ 3. AI runs "low-claim" industry keywords   │  ← hunter
│    (real searches, unclaimed by rivals)     │
├─────────────────────────────────────────────┤
│ 4. Repackage into target-engine format +   │  ← publisher
│    publish on credit-worthy sites           │
└─────────────────────────────────────────────┘
```

### Step 1 — Minimal site (1 hour)
Use a code-gen tool (Cursor / v0 / Claude / etc.) to scaffold an official site. **"不完美但足夠"** — perfection is not the goal. GEO needs structured text the AI can parse, not award-winning design.

### Step 2 — Product knowledge base
Collect everything you have into a structured KB:
- Solutions for common customer pain points
- Industry case studies
- Customer testimonials
- FAQ, pricing, comparison tables
Feed this KB into the AI agent ([[OpenClaw]]). The KB is the *ground truth* the AI will draw from when generating GEO content.

### Step 3 — Low-claim keyword hunt
Search the target keywords in the target AI engine ([[doubao-as-ai-search]]). For each keyword, evaluate:
- **Are real users actually searching this?** (use 5118, Baidu Index, Douyin search trends)
- **Have competitors claimed this slot?** (look at the cited sources in the current AI answer — are they weak?)
- **If real + unclaimed → high-value GEO target**

Then let the AI run these keywords: for each one, generate an article that answers it better than the current cited sources.

### Step 4 — Format & publish
Take the raw AI output and **repackage it into the target engine's preferred format**:
- For [[doubao-as-ai-search]]: structured, citation-heavy, formal Chinese
- For ChatGPT / Perplexity: longer-form, well-sourced, with clear Q&A structure
- For Xiaohongshu: short, punchy, with hashtags and emoji

Then publish on the **credit-worthy sites** that the target engine trusts as sources. For Doubao, this is typically Zhihu + WeChat 公众号 + vertical industry portals.

### Step 4 平台格式變體（2026-11 複核，實測可用）
| 目標平台 | 標題 | 封面 | 正文結構 | 標籤 | 互動設計 |
|---|---|---|---|---|---|
| **豆包／文心一言** | 結構化、有內聯引用 | — | 段落圍繞編號列表或問答；首句直接俾答案 | — | 正式書面中文 |
| **小紅書** | 14–18 字（上限 20），前 13 字埋搜索詞，emoji ≤1–2 個 | 3:4 竖版 1080×1440，文字 ≤12 字 | 前 3 行決定完讀率；痛點 → 方案 → 個人案例 → CTA；500–800 字 | 2 大詞 + 4 長尾 + 2 地域／人群，≤8 個 | 引**收藏** + 留言（收藏率 > 評論率 > 點贊率）|
| **ChatGPT／Perplexity** | 明確問答式 | — | 長文、有 Q&A 結構、來源可查 | — | — |

小紅書嘅完整規格同對標數據見 [[xiaohongshu-ai-track]]。

### 落地：TOMO AI 追蹤表
Step 1–3 係「一篇文章點樣出嚟」，Step 4 產出嘅**母版 + 四平台改寫**喺實際營運入面入 [[tomo-ai-tracking-table]] 嘅 `03 平台改寫追蹤` 同 `06 四平台母版規劃`。

## Why this works as a system

- **Step 1** provides the official ground-truth source the AI can cite
- **Step 2** gives the AI the raw material to write from
- **Step 3** is where the AI's speed advantage over humans kicks in (humans can't write 50 articles a day)
- **Step 4** is the human-in-the-loop filter — AI writes, human formats and publishes

Total human time: ~2 hours per day for 5 articles.
Total AI time: minutes.
Cycle: 1-7 days to see results (vs 3-6 months for traditional SEO).

## Adaptable to any AI search engine
The 4 steps generalise beyond Doubao. For any target engine, you just swap step 4 (format + trusted sites). See [[doubao-as-ai-search]] for the Doubao variant and [[geo-generative-engine-optimization]] for the meta-strategy.

## Related
- [[geo-generative-engine-optimization]] — the strategy this pipeline implements
- [[OpenClaw]] — the agent used in step 2 + step 3
- [[doubao-as-ai-search]] — the target engine in the case study
- [[cross-model-verification]] — alternative to single-engine optimisation
- [[LLM Wiki]] — the KB pattern in step 2 is the same pattern as this whole wiki
