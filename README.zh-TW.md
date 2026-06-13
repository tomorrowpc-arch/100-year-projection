# 100-Year Projection

[English](README.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md)

**一個由 AI 協助維護、面向未來百年思考的開源知識系統。**

100-Year Projection 是一個開源知識基礎設施項目，用於**收集、整理、審查和長期保存**那些可能影響未來 100 年的重要訊號。

這個項目探索如何讓 **AI 成為開源維護者的長期研究夥伴**——協助資訊攝取、內容摘要、分類體系維護、交叉連結、一致性檢查和週期性修剪。

本項目的目標**不是準確預言未來**，而是建立一個透明、可擴展、可由社群共同維護的框架，幫助人類更好地思考未來。

> **AI 負責輔助維護系統，人類負責判斷、倫理和意義。**

---

## 為什麼是 100 年？

大多數軟件項目按月或按年設計壽命。大多數知識庫會衰減。大多數 AI 演示在一個季度內被遺忘。

100-Year Projection 基於一個不同的前提：**基礎設施應該比任何單一工具、供應商、模型或一代人更長壽**。今天編寫的知識庫，到 2126 年仍然應該可讀、可維護、有意義。

我們通過以下方式實現：

- **純文字永存** —— Markdown + YAML。無私有格式、無資料庫、無應用鎖定。
- **本地優先** —— 檔案存在你的硬碟上，而非他人的雲端。
- **AI 輔助，人類主導** —— AI 維護系統，人類擁有判斷權。
- **社群可擴展** —— 分類法、規約與工具都是開放可分叉的。
- **長期保存** —— Git、rclone、OneDrive，並每 5 年做格式遷移檢查。

## 本倉庫包含什麼？

這是**框架**——用於建構你自己的百年知識庫的入門套件。它包括：

| 文件 | 用途 |
|---|---|
| [docs/SCHEMA](docs/SCHEMA.md) | 9 大領域分類法 · 自生長規則 · 終身知識庫特殊欄位 |
| [docs/INTAKE_GUIDE](docs/INTAKE_GUIDE.md) | 7 種資訊攝取方式（URL、影片、音訊、圖片、想法……）|
| [CONTRIBUTING](CONTRIBUTING.md) | 如何擴展框架 |
| [MAINTENANCE](MAINTENANCE.md) | 檢查與修剪策略 |
| [BACKUP](BACKUP.md) | Git + rclone + OneDrive 策略 |
| [OBSIDIAN_SETUP](OBSIDIAN_SETUP.md) | 連接 Obsidian 作為檢視器 |
| [MOC](MOC.md) / [index](index.md) | 導覽範本 |
| `entities/` / `concepts/` | 頁面類型資料夾（含 frontmatter 範本）|
| `.cron/` | 自動快照 + 自動檢查腳本 |
| `scripts/` | 攝取輔助工具（音訊 → 語音轉寫）|

**不包含任何個人內容。** 將其放入一個資料夾，按照 `docs/INTAKE_GUIDE.md` 操作，開始填入你想記住一個世紀的事物。

## 快速開始

```bash
# 1. 複製
git clone https://github.com/yourname/100-year-projection.git
cd 100-year-projection

# 2. 閱讀 docs/SCHEMA.md 了解規則
# 3. 在 docs/INTAKE_GUIDE.md 中選一種攝取方式
# 4. 開始寫作——或讓你的 AI 代理自動攝取
```

## AI 的角色

100-Year Projection 明確為 **AI 維護、人類策展** 的知識系統而設計。預期工作流：

- **人類** 決定什麼重要、什麼是真的、什麼是合乎倫理的
- **AI** 處理機械性工作：轉寫、摘要、交叉連結、去重、檢查
- **Wiki** 是兩者共同工作的共享產物

這種分工是本項目的核心主張：**AI 是開源維護者的長期研究夥伴，而非人類判斷的替代品。**

## 貢獻

歡迎所有想維護、擴展或批評本框架的貢獻者。詳見 [CONTRIBUTING.md](CONTRIBUTING.md)。

特別歡迎以下領域的貢獻：

- 🌍 將 `docs/SCHEMA.md` 與 `docs/INTAKE_GUIDE.md` **翻譯** 為其他語言
- 🧪 **檢查規則** —— 為 Wiki 加入更多健康檢查
- 🛠 **攝取管道** —— 新的來源類型（PDF、播客、推文串……）
- 📐 **Schema 擴展** —— 新領域、新實體類型、新欄位語義

## 路線圖

- [x] **v0.1** —— 核心框架：schema、攝取、維護、備份
- [ ] **v0.2** —— 多語言完整覆蓋（CN / EN / JA）
- [ ] **v0.3** —— RAG 層：基於本地 LLM 的 Wiki 語意檢索
- [ ] **v0.4** —— 聯邦式發現：跨 Wiki 連結追蹤
- [ ] **v1.0** —— 5 年格式遷移稽核 + 首個社群分叉

## 授權

**MIT** —— 見 [LICENSE](LICENSE)。使用它、分叉它、建構你自己的。

## 致謝

靈感來自 [Andrej Karpathy 2025 年的 LLM Wiki gist](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f)，以及更廣泛的個人知識管理傳統——Zettelkasten、Memex、Second Brain。
