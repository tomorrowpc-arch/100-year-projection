# 100-Year Projection

[![Pages](https://github.com/tomorrowpc-arch/100-year-projection/actions/workflows/pages.yml/badge.svg)](https://tomorrowpc-arch.github.io/100-year-projection/)
[![Lint](https://github.com/tomorrowpc-arch/100-year-projection/actions/workflows/lint.yml/badge.svg)](https://tomorrowpc-arch/100-year-projection/actions/workflows/lint.yml)

> [English](README.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

---

> ## 一個由 AI 協助維護、面向未來百年思考的開源知識系統。

**100-Year Projection** 是一個開源知識基礎設施項目，用於收集、整理、審查和長期保存那些可能影響未來 100 年的重要訊號。

這個項目探索如何讓 AI 成為開源維護者的長期研究夥伴：協助資訊擷取、內容摘要、分類體系維護、交叉連結、一致性檢查和週期性修剪。

本項目的目標不是準確預言未來，而是建立一個**透明、可擴展、可由社群共同維護的框架**，幫助人類更好地思考未來。

> **AI 負責輔助維護系統，人類負責判斷、倫理和意義。**

---

## 你實際會做咩

你同一個 AI agent 對話，agent 維護個 wiki。三個指令就係全部介面：

| 你講 | agent 做咗乜 |
|---|---|
| `ingest <網址 \| 檔案 \| 逐字稿>` | 來源存入 `raw/`（不可變），再派生值得嘅頁面並交叉連結 |
| `do I know about X?` | 搜 `index.md` → `MOC.md` → 頁面內容，然後回答 —— 除非你要求，否則唔寫任何嘢 |
| `new idea: <想法>` | 將自發想法歸檔到 `concepts/`、`meta/` 或 `life-events/` |

真實對話大概咁：

```
你> ingest https://example.com/urban-forecasting
     ✓ raw/articles/2026-12-11-urban-forecasting.md
     ✓ 新增 3 個 concepts、更新 1 個 entity、加入 7 條交叉連結
     ✓ index.md 同 log.md 已更新

你> do I know about anything on transit-induced city growth?
     ↳ 召回 2 個頁面並作答，零寫入

你> new idea: 一座把 1% 交通預算投放在步行嘅城市
     ✓ concepts/transit-budget-as-growth-lever.md
```

agent 寫嘅全部都係純 markdown —— 用 `vim` 開、改、刪都得。**agent 提案，你決定。**

[為什麼是 100 年？](#為什麼是-100-年) · [你實際會做咩](#你實際會做咩) · [理念](#理念) · [快速開始](#快速開始) · [架構](#架構) · [貢獻](CONTRIBUTING.zh-TW.md) · [授權條款](LICENSE)

---

## 為什麼是 100 年？

大多數軟體的半衰期是 5–10 年。大多數知識工作的半衰期是 20 年。一個設計**持續百年**的知識庫必須滿足：

- **格式穩定** — 純 markdown、純文字，無私有格式
- **廠商無關** — `cat`、`vim`、`nano`，任何文字工具都能讀取
- **自我維護** — AI 代理長期協助人類館長
- **社群可擴展** — 任何人都可以 fork、改進、合併
- **備份冗餘** — git + 雲端 + 離線鏡像，從不依賴單一來源

今天寫下的 wiki 檔案，在 2126 年應該依然可讀、依然有用。

## 理念

### 複利效應
一條優質來源被擷取 → 自動生成 5–15 個 wiki 頁面 → 1+ 新實體、2+ 新概念、3+ 交叉連結、1+ 日誌條目。多年累積，wiki 的增長遠超任何個人能維護的速度。

### 人機分工

| | 人類 | AI |
|---|---|---|
| **策展** | 選擇來源、判斷重要性 | — |
| **方向** | 設定目標、提出問題 | — |
| **擷取** | 審批 | 提取、摘要 |
| **交叉連結** | 審核 | 建議、起草 |
| **分類體系** | 定義 | 維護、標記漂移 |
| **一致性** | 最終裁決 | 檢測衝突 |
| **歸檔** | 最終裁決 | 推薦候選 |

### 8 條自生長規則
完整規則集見 [docs/SCHEMA.zh-TW.md](docs/SCHEMA.zh-TW.md)：

1. **擷取觸發** — 來源 → `raw/`
2. **頁面閾值** — 2+ 來源 OR 1 個來源的核心
3. **交叉連結** — 每個頁面 2+ 出站 `[[wikilinks]]`
4. **標籤分類法** — 在 [docs/SCHEMA.md](docs/SCHEMA.md) 鎖定
5. **更新策略** — 記錄兩種立場，標記 `contested: true`
6. **前置元資料** — 每個頁面必備
7. **頁面長度** — 最多 200 行，超出需拆分
8. **檢查** — 每週健康檢查

## 快速開始

```bash
# 1. 複製框架
git clone https://github.com/tomorrowpc-arch/100-year-projection.git
cd 100-year-projection

# 2. 初始化你的個人 wiki
mkdir -p ~/wiki/{raw/{articles,papers,transcripts,assets,videos},entities,concepts,comparisons,queries,life-events/{milestones,people},_meta,_archive,.cron}
cp -r docs/* ~/wiki/
cp -r templates/* ~/wiki/

# 3. 根據你的領域客製化 ~/wiki/SCHEMA.md
#    （第 2 步已把 docs/* 複製到 ~/wiki/，所以 SCHEMA.md 在 wiki 根目錄）

# 4. 擷取你的第一個來源 — 見 docs/INTAKE_GUIDE.zh-TW.md

# 5. 見證你的 wiki 生長。
```

### 關於 `entities/` 同 `concepts/` 入面嘅頁面

本倉庫係**框架**，但同時附帶咗一個小型**實戰示例**，令你可以直接睇到系統喺度運轉，而唔淨係讀關於佢嘅說明。`entities/` 同 `concepts/` 入面嘅頁面就係呢個示例：真實頁面、真實格式、真實嘅交叉連結。佢哋展示嘅係 `ingest` 嘅產出係咩樣，同一個被維護嘅知識庫點樣自我引用。佢哋係格式嘅示範，而唔係本項目自身嘅研究內容。框架本身係[分類法](docs/SCHEMA.zh-TW.md)、[擷取指南](docs/INTAKE_GUIDE.zh-TW.md)、[檢查與快照任務](.cron/)以及[完整嘅示例 wiki](examples/sample-wiki/)。

## 架構

```
~/wiki/
├── docs/SCHEMA.md       ← 規則、分類法、終身 KB 特殊欄位
├── index.md             ← 分段目錄
├── log.md               ← 時序行動日誌
├── raw/                 ← 第一層：不可變來源
│   ├── articles/
│   ├── papers/
│   ├── transcripts/
│   ├── assets/
│   └── videos/
├── entities/            ← 第二層：人物、組織、產品、地點
├── concepts/            ← 第二層：思想、技術、方法
├── comparisons/         ← 第二層：對比分析
├── queries/             ← 第二層：值得保留的實質性回答
├── life-events/         ← 第二層：個人里程碑
│   ├── milestones/
│   └── people/
├── _meta/               ← MOC、主題地圖
└── _archive/            ← 已取代的頁面
```

完整架構與自生長規則見 [docs/SCHEMA.zh-TW.md](docs/SCHEMA.zh-TW.md)。

## 倉庫結構

本倉庫僅包含**框架** — 不含任何個人內容。

```
100-year-projection/
├── README.md                  ← 本檔案（英文）
├── README.zh-CN.md            ← 简体中文
├── README.zh-TW.md            ← 繁體中文
├── LICENSE                    ← MIT
├── CONTRIBUTING.md
├── CONTRIBUTING.zh-CN.md
├── CONTRIBUTING.zh-TW.md
├── docs/
│   ├── SCHEMA.md
│   ├── SCHEMA.zh-CN.md
│   ├── SCHEMA.zh-TW.md
│   ├── MAINTENANCE.md
│   ├── INTAKE_GUIDE.md
│   ├── INTAKE_GUIDE.zh-CN.md
│   ├── INTAKE_GUIDE.zh-TW.md
│   ├── BACKUP.md
│   └── OBSIDIAN_SETUP.md
├── templates/
│   ├── entities/_TEMPLATE.md
│   └── concepts/_TEMPLATE.md
├── examples/
│   ├── entities/example-person.md
│   ├── entities/example-product.md
│   ├── concepts/example-idea.md
│   └── workflows/example-setup.md
├── .cron/
│   ├── weekly-snapshot.sh
│   └── lint-weekly.sh
└── scripts/
    ├── README.md
    └── ingest-url.sh
```

### 建構靜態站台

`docs-site/` 由 `scripts/build-site.py` 從 markdown 生成。它唔依賴任何第三方庫，
只要有 Python 3 就行得：

```bash
python3 scripts/build-site.py           # 重新建構 docs-site/
python3 scripts/build-site.py --check   # 只報告差異，唔寫入
```

script 會將所有相對 markdown 連結改寫為對應嘅 `.html` 目標，並將 `[[wikilinks]]`
解析為真實連結（當目標頁面存在時）。GitHub Actions 會喺每次 push 時重新建構，
如果已提交嘅 `docs-site/` 同源檔案唔一致，建構會失敗。

## 範例

- [examples/entities/example-person.md](examples/entities/example-person.md) — 規範的實體頁面
- [examples/entities/example-product.md](examples/entities/example-product.md) — 產品實體頁面
- [examples/concepts/example-idea.md](examples/concepts/example-idea.md) — 概念頁面
- [examples/workflows/example-setup.md](examples/workflows/example-setup.md) — 完整的搭建流程

## 貢獻

詳見 [CONTRIBUTING.zh-TW.md](CONTRIBUTING.zh-TW.md)，了解如何：
- 提出新領域
- 建議新檢查規則
- 改進翻譯
- 分享範例頁面
- 報告問題

## 授權條款

MIT — 見 [LICENSE](LICENSE)。

## 致謝

靈感來自 [Andrej Karpathy 的 LLM Wiki 模式](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f)。

---

*為下一個世紀而建。由人類與 AI 共同維護。*
