# Wiki 模式

> [English](SCHEMA.md) · [简体中文](SCHEMA.zh-CN.md) · [繁體中文](SCHEMA.zh-TW.md)

> 自生長 wiki 的約定、結構和規則。
> 最後修訂：2026-06-14

## 領域

本 wiki 是一個覆蓋 9 個生活領域的**個人終身知識庫**。每個條目應能在幾秒內通過以下方式找到：
1. 直接檔名查找
2. Wikilink 導航
3. 標籤篩選
4. 全文搜尋
5. （未來）透過本地 LLM 的語意 RAG

## 9 領域分類體系

| 領域 | 主標籤 | 子標籤 | 內容 |
|---|---| `---` |---|
| 個人成長 | `self-growth` | `learning`, `philosophy`, `psychology`, `habits`, `productivity` | 自我成長、學習方法、心法、習慣系統 |
| 健康 | `health` | `fitness`, `nutrition`, `sleep`, `mental-health`, `medical` | 健身、飲食、睡眠、心理健康、病歷 |
| 財務 | `finance` | `investing`, `tax`, `real-estate`, `insurance`, `crypto` | 投資、稅務、買房、保險、加密貨幣 |
| 職業與事業 | `career` | `ai-services`, `sales`, `mgmt`, `legal`, `marketing`, `brand`, `company`, `product`, `product-strategy`, `content-creator`, `content-source`, `geo`, `seo`, `acquired` | 事業、業務、客戶、報價、行銷 |
| 人際關係 | `relationships` | `family`, `friends`, `networking`, `romance` | 家人、朋友、人脈、感情 |
| 嗜好 | `hobbies` | `travel`, `food`, `music`, `photography`, `gaming`, `reading` | 旅行、飲食、音樂、攝影、遊戲、閱讀 |
| 科技與 AI | `tech` | `ai`, `software`, `hardware`, `automation`, `security`, `web`, `agent`, `ai-agent`, `llm`, `framework`, `architecture`, `configuration`, `prompt-engineering`, `verification`, `knowledge-representation`, `workflow`, `personal-assistant`, `personalisation`, `ux`, `open-source`, `comparison`, `landscape`, `hermes`, `hermes-skill`, `soul`, `knowledge-base`, `chinese`, `china`, `openai`, `tesla`, `person`, `founder`, `ai-researcher`, `karpathy`, `book`, `education` | AI、科技、軟體、硬體、自動化、安全 |
| 人生事件 | `life-events` | `milestones`, `travel-log`, `decisions`, `memories`, `decision-making` | 重要時刻、旅行記錄、重大決定、回憶 |
| 元 | `meta` | `quote`, `idea`, `prediction`, `observation`, `question`, `todo` | 想法、quote、預測、觀察、待回答問題、待辦 |

**規則**：頁面上的每個標籤都必須出現在此分類體系中。需要新標籤時，先在此新增，然後使用。

## 前置元資料規範

每個 wiki 頁面必須以 YAML 前置元資料開頭：

```yaml
---
title: 頁面標題
created: YYYY-MM-DD
updated: YYYY-MM-DD
type: entity | concept | comparison | query | summary | life-event
tags: [from taxonomy]
sources: [raw/articles/source-name.md]

# === 終身 KB 特殊欄位 ===
encountered_on: YYYY-MM-DD          # 第一次知道這個的時間
last_reflected_on: YYYY-MM-DD       # 上次思考這個的時間
emotional_context: [curious, excited, nostalgic, calm, ...]
situation: "自由文字 — 在哪裡/何時/與誰"
sensitivity: public | private       # private 在備份中加密
importance: low | medium | high     # high 永不歸檔
confidence: low | medium | high     # 你目前的信任度
contested: true                     # 存在矛盾時設置
contradictions: [other-page-slug]
---
```

**欄位指南**：
- `encountered_on` **最重要** — 何時進入你的人生
- `emotional_context` + `situation` — 保留學習的**體驗**
- `sensitivity: private` — 健康/財務/感情，備份時加密
- `importance: high` — 改變人生的洞察，永不自動歸檔
- `confidence` — 你目前的信任水準

## 頁面閾值

- **建立頁面**：2+ 來源提及 OR 1 個來源的核心 OR 人生事件
- **加入現有頁面**：來源提及已有實體
- **不建立**：順帶提及、瑣事、9 領域外
- **拆分**：超過 ~200 行
- **歸檔**：被取代 AND `importance` 為 `low`/`medium`（永不 `high`）

## 類型定義

| 類型 | 用途 | `範例` |
|---|---| `---` |
| **entity** | 人物、組織、產品、地點 | `entities/person.md` |
| **concept** | 思想、技術、方法 | `concepts/idea.md` |
| **comparison** | 對比分析 | `comparisons/x-vs-y.md` |
| **query** | 值得保留的實質性回答 | `queries/answer.md` |
| **summary** | 主題提煉 | `concepts/_summaries/x.md` |
| **life-event** | 個人里程碑 | `life-events/milestones/2026.md` |

## 更新策略

新資訊與現有內容矛盾時：

1. **檢查日期** — 較新的來源通常取代較舊的
2. **如果矛盾**，記錄兩種立場及日期、來源
3. **在前置元資料中標記**：
   ```yaml
   contested: true
   contradictions: [other-page-slug]
   ```
4. **在 lint 報告中標記**供審查
5. **引用過去的自己** — 改變主意時，保留你之前相信的內容

## 交叉連結規則

- 每個新頁面必須有至少 **2 個出站 `[[wikilinks]]`**
- 更新現有頁面以**反向連結**到新頁面
- 這是成長中的 wiki 與孤立檔案堆的區別

## Lint 規則（每週執行）

| 檢查 | 嚴重度 | `動作` |
|---|---| `---` |
| 孤立頁面（無入站連結） | 中 | `建議新增 2+ wikilink` |
| 失效 wikilink | 高 | `建立頁面或刪除連結` |
| 缺失前置元資料 | 高 | `加入必填欄位` |
| 標籤不在分類體系中 | 高 | `加入 SCHEMA.md 或替換` |
| 內容陳舊（>180 天未更新） | 低 | `審查、更新或歸檔` |
| `contested: true` 頁面 | 審查 | `人工審查佇列` |
| `importance: high` 計數 | 元 | `應 < 總頁面的 20%` |
| 頁面 > 200 行 | 中 | `拆分為子主題` |
| 來源漂移（raw/ SHA 不一致） | 低 | `重新擷取來源` |
| Log.md > 500 條 | 元 | `輪換為 `log-YYYY.md`` |

## 長期規則（50+ 年）

- **格式**：純 markdown + YAML
- **無應用相依**：`cat`、`vim`、`nano`、任何文字工具都能讀取
- **無私有資料結構**：`.obsidian/` 設定不是真理之源
- **備份**：git + 雲端 + 離線鏡像
- **格式遷移**：如果 markdown 失效，一個遷移腳本提升到下一格式
- **約定漂移**：本 SCHEMA.md 是唯一真理之源

## 陷阱（不要做）

- ❌ 修改 `raw/` 下的檔案 — 來源不可變
- ❌ 為瑣事建立頁面 — 遵守頁面閾值
- ❌ 建立孤立頁面 — 每個頁面需要 2+ wikilink
- ❌ 使用分類體系外的標籤 — 先加入 SCHEMA.md
- ❌ 跳過 `index.md` 和 `log.md` 更新 — 它們是導航骨幹
- ❌ 單個來源的高重要性主張就採信
- ❌ 遺失上下文 — 始終記錄 `emotional_context` 和 `situation`
- ❌ 刪除頁面 — 歸檔到 `_archive/`

---

_修訂記錄：_
- _2026-06-14 — 首次發佈（三語版）_