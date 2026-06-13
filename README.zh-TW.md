[English](README.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md)

# 100-Year Projection

> 一個由 AI 協助維護、面向未來百年思考的開源知識系統。

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Markdown](https://img.shields.io/badge/format-Markdown-blue.svg)]()
[![AI-assisted](https://img.shields.io/badge/maintenance-AI--assisted-purple.svg)]()
[![Lifespan: 100%2B years](https://img.shields.io/badge/lifespan-100%2B_years-green.svg)]()
[![Trilingual](https://img.shields.io/badge/i18n-EN%20%C2%B7%20zh--CN%20%C2%B7%20zh--TW-orange.svg)]()

> *我們不預言未來。我們為思考未來搭建框架。*

---

## 項目概述

**100-Year Projection** 是一個開源知識基礎設施項目，用於收集、整理、審查和長期保存那些可能影響未來 100 年的重要訊號。

這個項目探索如何讓 AI 成為開源維護者的長期研究夥伴：協助資訊攝取、內容摘要、分類體系維護、交叉連結、一致性檢查和週期性修剪。

本項目的目標不是準確預言未來，而是建立一個透明、可擴展、可由社群共同維護的框架，幫助人類更好地思考未來。

> **AI 負責輔助維護系統，人類負責判斷、倫理和意義。**

---

## 為什麼是 100 年？

絕大多數知識系統的設計壽命都只有一個季度、一個產品週期或一輪融資。**100-Year Projection** 的設計目標是超越其維護者本身的生命週期。

它建立在一個簡單的前提之上：**如果你在 50 年後讀不懂這個檔案，那麼這個系統已經失敗了。** 因此：

- **純 Markdown** — 不依賴任何專有格式，不綁定任何資料庫
- **版本控制** — 每次改動都永久保存在 git 歷史中
- **AI 輔助** — 維護者的長期研究夥伴，而非替代者
- **社群共有** — 開放治理、透明貢獻、公開路線圖
- **壽命優先** — 設計壽命超越維護者本人、維護者所屬的機構，以及底層平台

---

## 核心特性

- **AI 輔助擷取** — 貼上 URL、音訊、圖片或文字，系統自動擷取、交叉連結並建立索引
- **複利式知識增長** — 1 個來源 → 5–15 個 wiki 頁面，自動交叉連結
- **自我維護** — 自動化 lint、剪枝與每週快照
- **壽命優先設計** — 純文字 + git + OneDrive / 多雲端備份
- **三語支援** — English · 简体中文 · 繁體中文
- **相容 Obsidian** — 開箱即用，可直接作為 Obsidian vault
- **開放治理** — 公開的 schema、公開的貢獻指南、公開的路線圖
- **AI Agent 友善** — 設計上既支援人類操作，也支援 Agent 操作（Claude Code、Hermes、OpenClaw 等）

---

## 快速開始

```bash
# 複製框架
git clone https://github.com/your-org/100-year-projection.git
cd 100-year-projection

# 方案 A：從框架建立一個新的 wiki
mkdir ~/my-wiki
cp -r entities/_TEMPLATE.md entities/
cp -r concepts/_TEMPLATE.md concepts/
cp docs/SCHEMA.md ~/my-wiki/SCHEMA.md
cd ~/my-wiki && git init

# 方案 B：把框架塞進已有的資料夾
cp -r 100-year-projection/{entities,concepts,.cron,scripts} ~/my-wiki/
cp 100-year-projection/docs/SCHEMA.md ~/my-wiki/
```

完整範例請見 [`examples/sample-wiki/`](examples/sample-wiki/)。

---

## 文件

| | English | 简体中文 | 繁體中文 |
|---|---|---|---|
| **Schema 與規則** | [docs/SCHEMA.md](docs/SCHEMA.md) | [docs/SCHEMA.zh-CN.md](docs/SCHEMA.zh-CN.md) | [docs/SCHEMA.zh-TW.md](docs/SCHEMA.zh-TW.md) |
| **如何擷取來源** | [docs/INTAKE_GUIDE.md](docs/INTAKE_GUIDE.md) | [docs/INTAKE_GUIDE.zh-CN.md](docs/INTAKE_GUIDE.zh-CN.md) | [docs/INTAKE_GUIDE.zh-TW.md](docs/INTAKE_GUIDE.zh-TW.md) |
| **日常維運** | [MAINTENANCE.md](MAINTENANCE.md) | — | — |
| **備份策略** | [BACKUP.md](BACKUP.md) | — | — |
| **Obsidian 檢視器** | [OBSIDIAN_SETUP.md](OBSIDIAN_SETUP.md) | — | — |

---

## 倉庫結構

```
100-year-projection/
├── README.md, README.zh-CN.md, README.zh-TW.md
├── CONTRIBUTING.md（三語）
├── LICENSE（MIT）
├── docs/                                # 核心文件
│   ├── SCHEMA.md（三語）                # schema 與規則
│   ├── INTAKE_GUIDE.md（三語）          # 如何擷取
│   ├── MAINTENANCE.md                   # 日常維運
│   ├── BACKUP.md                        # 備份策略
│   └── OBSIDIAN_SETUP.md                # Obsidian 檢視器
├── entities/_TEMPLATE.md                # 實體頁模板
├── concepts/_TEMPLATE.md                # 概念頁模板
├── examples/sample-wiki/                # 完整範例
├── .cron/                               # 自動化維護腳本
└── scripts/                             # 一次性工具腳本
```

---

## 參與貢獻

我們歡迎任何形式的貢獻：bug 報告、schema 建議、翻譯、範例、案例研究。請先閱讀 [CONTRIBUTING.md](CONTRIBUTING.md)。

- **行為準則** — 保持善意，假設對方出於好意，先把東西做出來
- **翻譯政策** — 維護三語版本（EN / zh-CN / zh-TW）；歡迎社群貢獻其他語言版本
- **Schema 變更** — 大規模的分類體系調整請先開 issue 討論
- **範例** — 歡迎在 `examples/` 中分享你已填好的 wiki（請勿包含個人資料）

---

## 路線圖

- [x] 9 大域分類體系 + 4 項長壽知識庫專屬欄位
- [x] 三語 README 與文件（EN / zh-CN / zh-TW）
- [x] 自動化 lint 與每週快照腳本
- [x] 完整範例（`examples/sample-wiki/`）
- [ ] PR 自動 lint 的 GitHub Action
- [ ] 擴展至 EN / zh-CN / zh-TW 以外的多語言支援
- [ ] 一流的 AI Agent 整合（Claude Code、Hermes、OpenClaw）
- [ ] 公開的 schema 註冊中心 / 版本化發布

---

## 維護者

本項目由個人維護，而非公司。維護者將 AI 作為研究夥伴用於鷹架搭建、寫作與審閱——但所有對外決策都由人類做出。

我們相信：
- 開放的知識是公共物品
- AI 應**增強**判斷力，而非替代判斷
- 100 年期的工件應該能被 100 年前的電腦讀取（即一個文字編輯器）

---

## 授權條款

[MIT](LICENSE) — 任何用途皆可，包括商業用途。如能署名，將不勝感激。

---

## 致謝

本項目站在巨人的肩膀上：

- **Andrej Karpathy** — 2025 年發布的「自生長知識庫」gist 啟發了本項目的 schema
- **Niklas Luhmann** — 卡片盒筆記法（1920s–1990s），證明了一個普通人類僅靠索引卡和良好的連結系統，產出會超過整個研究所
- **Tiago Forte** — 《Building a Second Brain》（2022），讓現代的「第二大腦」理念廣為人知
- **維基百科社群** — 跨越世紀的開源知識項目，證明了這個模型在規模上是可行的
- **開源運動** — 提供了授權條款、規範與基礎設施——我們所有人都站在其上

以耐心鑄就，為下一個 100 年。
