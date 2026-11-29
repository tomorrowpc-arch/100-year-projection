---
title: LLM Wiki (Self-Growing Knowledge Base)
created: 2026-06-14
updated: 2026-11-29
type: entity
tags: [knowledge-base, ai, karpathy, hermes-skill]
sources: [raw/videos/2026-06-13-mD1EqsV3uiE.md]
importance: high
confidence: high
encountered_on: 2026-05-25
last_reflected_on: 2026-06-14
emotional_context: [excited, eager, ownership]
situation: Setting up ~/wiki/ as lifetime personal knowledge base
---

# LLM Wiki (Self-Growing Knowledge Base)

## Overview
Andrej Karpathy's 2025 pattern for a **self-maintaining knowledge base** — a directory of interlinked markdown files where an AI agent (rather than the human) is responsible for ingestion, cross-linking, and consistency. A reference implementation skill `llm-wiki` ships with Hermes Agent.

> The wiki compiles knowledge once and keeps it current. Cross-references are already there. Contradictions have already been flagged. Synthesis reflects everything ingested.

## Architecture (3 layers)
- **Layer 1: `raw/`** — immutable sources (URLs, articles, transcripts, video metadata)
- **Layer 2: wiki pages** — `entities/`, `concepts/`, `comparisons/`, `queries/`
- **Layer 3: `SCHEMA.md`** — conventions, taxonomy, lifetime rules

## Compounding effect
One source ingested → 5-15 wiki pages updated automatically (new entities, new concepts, cross-links, log entries). This is the "self-growing" magic.

## Why it works
- Files are **plain markdown** → readable in 50+ years (cat, vim, anything)
- **Human curates sources**, agent maintains → clear division of labour
- LLM acts as "summariser and connector" not "primary truth" → see [[llm-as-zip-file]]
- Wikilinks create a navigable knowledge graph → recall beats search

## Implementation in ~/wiki/ (this very wiki)
Set up on 2026-06-13 with:
- 9-domain taxonomy (see [[../SCHEMA]])
- Lifetime-KB special fields: `encountered_on`, `emotional_context`, `situation`, `sensitivity`, `importance`
- Backup: git (version history) + OneDrive via rclone (offsite mirror)
- Weekly auto-commit (Sunday 23:00 snapshot)

## 本 wiki 現況（2026-11-27 複核）

**規模**：60 個 md 檔。Layer 2 = **38 頁** — entities 18 / concepts 19 / comparisons 1 / projects 3 / queries 0 / life-events 0。另 `_meta/team-registry.md` 1 個、`raw/` 10 個（immutable source layer）。

**3 層架構不變**，但實際目錄多咗一層分工：
| 層 | 目錄 | 規則 |
|---|---|---|
| Layer 1 | `raw/`（articles / papers / transcripts / videos / xiaohongshu） | **Immutable** — 唔准改。更正寫入 wiki 頁 |
| Layer 2 | `entities/` `concepts/` `comparisons/` `queries/` `life-events/` | 每頁 frontmatter 齊 9 個必填欄；每頁 ≥2 個 outbound wikilink |
| Layer 3 | `SCHEMA.md` | 規格唯一真相。**唔准隨意改**（改 taxonomy 要先加 tag 再用）|
| 導航層 | `MOC.md`（主導航）`index.md`（內容目錄）`log.md`（時序）| 每個 ingest 都要更新 |
| 協作層 | `_meta/team-registry.md` | agent 分工表 — 跨 profile 唔共享記憶，靠呢張表 + wiki 協作 |

**自動維護機制**
- `.cron/lint-weekly.sh` — 每週日 22:00，檢查 orphan / broken wikilink / frontmatter 缺欄 / unknown tag / stale / 過長頁；結果追加到 `log.md`
- `scripts/weekly-snapshot.sh` — 每週日 23:00 git snapshot commit
- `raw/xiaohongshu/` — 2026-11-27 新增嘅平台數據層（社交平台對標數據）

**維護節奏（2026-06 → 2026-11 教訓）**
- 6 月建站後**停咗 5 個月冇維護**，33 個頁面 updated 卡喺 2026-06-14～19，內容開始過時
- 2026-11-27 執行「**B 案**：增量補新 + 逐個老化審查（KEEP / UPDATE / STALE / ARCHIVE）」— 33 個 6 月檔案逐個複核，唔靠無腦改 updated 欄
- **教訓**：`updated:` 欄只喺**真正複核過內容**之後先改；STALE 唔刪，加 deprecation 註記指向新位置

## Related
- [[100-year-projection]] — an open-source implementation of this pattern
- [[Andrej Karpathy]] — the originator
- [[llm-as-zip-file]] — the metaphor that justifies this approach
- [[cross-model-verification]] — alternative to raw-sources
- [[topic-switching-new-chat]] — applied practice when building the wiki
- [[../SCHEMA]] — rules of this wiki
- [[../MAINTENANCE]] — daily operation
- [[../INTAKE_GUIDE]] — how to feed the wiki
