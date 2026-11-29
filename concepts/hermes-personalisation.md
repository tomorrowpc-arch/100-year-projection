---
title: Hermes Personalisation (Making Hermes Feel Like a Personal Assistant)
created: 2026-06-15
updated: 2026-11-29
type: concept
tags: [tech, ai, hermes, configuration, agent, ux, personalisation]
sources: [raw/articles/2026-06-15-wechat-so-ul-md-prompt.md]
importance: high
confidence: high
encountered_on: 2026-06-15
emotional_context: [frustrated, then validated]
situation: The "Hermes 总像普通聊天" problem is universal; SOUL.md is the answer
---

# Hermes Personalisation (Making Hermes Feel Like a Personal Assistant)

## The problem (per the source article)
New Hermes users' common complaint: **"Hermes 总像普通聊天"**. Symptoms:
- Ask one thing, it answers one thing
- Next session, "re-introduce" yourself
- Have to re-explain preferences every time ("I don't like AI-sounding text", "I want concise", "先给结论", etc.)
- Feels like a temp customer service agent, not a personal assistant

## The solution
**Write a `[[soul-md|SOUL.md]]`** that tells Hermes how to collaborate with you by default.

> "很多时候，不是 Hermes 不够聪明。而是你还没有告诉它：你希望它长期怎么和你配合。"
> — [source: WeChat MP article](raw/articles/2026-06-15-wechat-so-ul-md-prompt.md)

## Key insights (per the article)

### 1. SOUL.md is **not** a "wishing well"
Avoid platitudes like "you are the most powerful AI", "you must always understand me". Hermes doesn't change behaviour from wishes.

### 2. SOUL.md is **concrete rules for specific situations**

| ❌ Bad (aspirational) | ✅ Good (behavioural) |
|---|---|
| "You are the most powerful AI" | "When I say 'help me write WeChat', first judge: reader, problem, title, hook, value, follow-up" |
| "You must understand me" | "If I express messily, first help me extract the main thread" |
| "You must always give perfect answers" | "If uncertain, say uncertain — don't guess about facts, versions, files, URLs" |

### 3. The 10-rule starter template (verbatim from the article)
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

## Personal take
- This article validates the wiki owner's experience: pushing back ("你必需有能力...") is partly because Hermes wasn't told how to collaborate long-term
- The wiki pattern ([[LLM Wiki]]) is essentially the **long-term memory** that complements SOUL.md's collaboration rules
- Future iterations: pair SOUL.md with this wiki to give Hermes **identity (SOUL.md) + persistent memory (this wiki)**

## 2026-11-27 複核：呢套嘢實際點落地
文章講嘅「寫一份 SOUL.md」喺 Hermes 上**唔夠用** — 真正 personalisation 要四層：

| 層 | 檔案 | 載入時機 | 承載 |
|---|---|---|---|
| 人格 + 協作規則 | `SOUL.md` | 每個 session 開始 | 點做事、語氣、邊界 |
| 用戶偏好 + 授權規則 | `memories/USER.md` | 每個 session 開始 | 語言、風格、授權紅線 |
| 事實性記憶 | `memories/MEMORY.md` | 每個 session 開始 | 具體事實（低頻但要準）|
| 長期知識 | 本 wiki `~/wiki/` | 按需（skill / 手動讀）| 終身知識、決策記錄 |

**最重要嘅新教訓（多 profile）**：Hermes v0.22 起，SOUL.md、Skills、memory **全部 per-profile**。一個 profile 嘅 personality 唔會漏到另一個。所以「寫一次 SOUL.md 就全公司通用」係錯覺 — 每個 agent 都要自己一份，而且每個 agent 都需要自己嘅 shared-knowledge layer 同 registry，否則重啟之後協作規則就會斷。

另外，原文「用 `[[soul-md|SOUL.md]]` 定義人設」而家要加一句：**SOUL.md 唔應該塞事實**（因為 memory 預算同 wiki 先係事實嘅位置）。SOUL.md 只放「遇到 X 情況時做 Y」。

## Related
- [[soul-md]] — the config file itself
- [[LLM Wiki]] — the long-term memory complement
- [[agent-frameworks-landscape]] — Hermes in the broader landscape
