# SCHEMA — 100-Year Projection

[English](SCHEMA.md) | [简体中文](SCHEMA.zh-CN.md) | [繁體中文](SCHEMA.zh-TW.md)

> 自生長 Wiki 的規約、結構與規則。
> 最後修訂：2026-06-14

## 領域

**本 Wiki 是一個覆蓋 9 大生活領域的個人終身知識庫。**

目標是 **recall（回憶）** —— 永遠不再遺失任何知識、影片、想法或人生事件。
每個條目應能在幾秒內通過以下方式檢索到：
1. 直接檔名查找
2. Wikilink 導覽
3. 標籤篩選
4. 全文搜尋
5. （未來）透過本地 LLM 的語意 RAG

## 領域分類法（9 大生活領域）

Wiki 圍繞 9 大生活領域組織。每個頁面 MUST 至少帶一個領域標籤。

| 領域 | 主標籤 | 子標籤 | 內容範圍 |
|---|---|---|---|
| **個人成長** | `self-growth` | learning, philosophy, psychology, habits, productivity | 自我提升、學習方法、心智模型、習慣系統、生產力 |
| **健康** | `health` | fitness, nutrition, sleep, mental-health, medical | 健身、飲食、睡眠、心理健康、醫療紀錄 |
| **財務** | `finance` | investing, tax, real-estate, insurance, crypto | 投資、稅務、房產、保險、加密貨幣 |
| **事業與商業** | `career` | ai-services, sales, mgmt, legal, marketing | 工作、副業、客戶、報價、市場 |
| **人際關係** | `relationships` | family, friends, networking, romance | 家人、朋友、人脈、感情 |
| **嗜好** | `hobbies` | travel, food, music, photography, gaming, reading | 旅行、美食、音樂、攝影、遊戲、閱讀 |
| **科技與 AI** | `tech` | ai, software, hardware, automation, security, web | AI、科技、軟體、硬體、自動化、安全 |
| **人生事件** | `life-events` | milestones, travel-log, decisions, memories | 重要時刻、旅行紀錄、重大決定、回憶 |
| **元** | `meta` | quote, idea, prediction, observation, question, todo | 想法、引言、預測、觀察、待回答問題、待辦 |

**規則**：頁面上的每個標籤必須出現在此分類法中。如需新標籤，請**先**新增到此表，**然後**使用。這可以防止標籤在數十年間蔓延失控。

## Frontmatter 規範

每個 Wiki 頁面 MUST 以 YAML frontmatter 開頭：

```yaml
---
title: 頁面標題
created: YYYY-MM-DD
updated: YYYY-MM-DD
type: entity | concept | comparison | query | summary | life-event
tags: [from taxonomy]
sources: [raw/articles/source-name.md]

# === 終身知識庫特殊欄位 ===
encountered_on: YYYY-MM-DD          # 你第一次知道這件事的時間
last_reflected_on: YYYY-MM-DD       # 你最近一次反思它的時間
emotional_context: [curious, excited, nostalgic, calm, ...]   # 當時的心情
situation: "自由文字 — 何時何地與何人"                          # 回憶上下文
sensitivity: public | private       # private = 備份時加密
importance: low | medium | high     # high = 永不封存
confidence: low | medium | high     # 該主張有多受支持
contested: true                     # 當存在矛盾時設定
contradictions: [other-page-slug]
---
```

**欄位指南**：
- `encountered_on` *最重要* —— 它告訴未來的你，這個知識何時進入你的生命
- `emotional_context` + `situation` —— 保留學習的*體驗*，而非僅內容
- `sensitivity: private` —— 健康/財務/感情類項目，備份時加密
- `importance: high` —— 改變人生的洞見，永不自動封存
- `confidence` —— 你當前的信任度，不是事實查核器
- `contested` —— 誠實標記；未來的你可解決

## 頁面閾值（避免雜訊）

- **建立頁面** 當：
  - 某 entity/concept 在 2+ 來源出現，**或**
  - 在單一來源中是核心主題，**或**
  - 是人生事件/里程碑（始終建立）
- **加入現有頁面** 當：
  - 某來源提及已有頁面的 entity
- **不要建立頁面** 當：
  - 單一來源的順帶提及
  - 瑣事
  - 9 大領域之外的內容
- **拆分頁面** 當超過 ~200 行
- **封存頁面** 當：
  - 內容已被完全取代（移至 `_archive/`）
  - **且** `importance` 為 `low` 或 `medium`
  - `importance: high` 頁面**永不**自動封存

## 類型定義

| 類型 | 用途 | 範例 |
|---|---|---|
| **entity** | 人物、組織、產品、地點 | `entities/andrej-karpathy.md` |
| **concept** | 概念、技巧、方法 | `concepts/small-brand-positioning.md` |
| **comparison** | 並排對比分析 | `comparisons/obsidian-vs-logseq.md` |
| **query** | 值得保留的實質性回答 | `queries/best-llm-for-coding-2026.md` |
| **summary** | 主題的精煉概述 | `concepts/_summaries/cold-showers-meta-analysis.md` |
| **life-event** | 個人里程碑 | `life-events/milestones/2026-osaka-trip.md` |

## 更新政策

當新資訊與現有內容矛盾時：

1. **檢查日期** —— 較新的來源通常取代較舊的
2. **如果真正矛盾**，記錄**兩種**立場及其日期和來源
3. **在 frontmatter 中標記**：
   ```yaml
   contested: true
   contradictions: [other-page-slug]
   ```
4. **在 lint 報告中標記** 待審查 —— 不要靜默覆寫
5. **引用你過去的自己** —— 當你改變想法時，保留你之前相信的內容。你的演化就是資料。

## 交叉連結規則

- 每個新頁面 MUST 至少有 **2 個出向 `[[wikilinks]]`**
- 更新現有頁面以**反向連結**到新頁面
- 這是 Wiki 不斷增長與一堆孤立檔案之間的區別
- Obsidian 的反向連結功能使其可見 —— Wiki 自描述其結構

## Lint 規則（每週透過 cron 執行）

| 檢查 | 嚴重程度 | 動作 |
|---|---|---|
| 孤立頁面（無入向連結） | 中 | 建議加入 2+ wikilinks |
| 斷鏈 | 高 | 建立頁面或刪除連結 |
| 缺失 frontmatter | 高 | 加入必填欄位 |
| 標籤不在分類法中 | 高 | 加入到 SCHEMA.md 或替換 |
| 內容過時（>180 天未更新） | 低 | 審查並更新或封存 |
| `contested: true` 頁面 | 審查 | 人工審查佇列 |
| `importance: high` 數量 | 中繼資料 | 應 < 總頁面的 20% |
| 頁面 > 200 行 | 中 | 拆分為子主題 |
| 來源漂移（raw/ SHA 不符） | 低 | 重新擷取來源 |
| Log.md > 500 條 | 中繼資料 | 輪換至 `log-YYYY.md` |

## 長期性規則（50-100 年尺度）

本 Wiki 必須在 2076、2126 年及以後仍可讀。

- **格式**：純 markdown + YAML。無私有格式。Wiki 頁面中無二進位 blob（影片/PDF 存於 `raw/`，僅中繼資料在 Wiki 中）。
- **無應用相依性**：可在 `cat`、`vim`、`nano` 或任何基於文字的工具中工作。
- **無私有資料結構**：Obsidian 的 `.obsidian/` 配置**不是**真實來源 —— Wiki 資料夾才是。
- **備份**：OneDrive 加密鏡像 + git 歷史 + （可選）外部 HDD。
- **格式遷移**：如果 markdown 有一天過時（極不可能），一個遷移腳本即可將內容遷移至任何新格式。
- **規約漂移**：本 SCHEMA.md 是單一真實來源。先更新它，再更新 Wiki。

## 陷阱（不要做）

- ❌ **絕對不修改 `raw/` 中的檔案** —— 來源不可變。更正放在 Wiki 頁面中。
- ❌ **絕對不為瑣事建立頁面** —— 遵守頁面閾值。
- ❌ **絕對不建立孤立頁面** —— 每個頁面需要 2+ wikilinks。
- ❌ **絕對不使用分類法之外的標籤** —— 先加入到 SCHEMA.md。
- ❌ **絕對不略過 `index.md` 和 `log.md` 更新** —— 它們是導覽的骨幹。
- ❌ **絕對不以單一來源支援高重要性主張** —— 設定 `confidence: low/medium` 並尋求佐證。
- ❌ **絕對不遺失上下文** —— 始終擷取 `emotional_context` 和 `situation`。這些無可替代。
- ❌ **絕對不刪除頁面** —— 封存到 `_archive/`。即使是錯誤的頁面也是歷史。

---

_修訂記錄：_
- _2026-06-14 — 首次建立。9 大領域分類法。4 條終身知識庫特殊規則。_
