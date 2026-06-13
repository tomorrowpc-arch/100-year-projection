# 貢獻 100-Year Projection

[English](CONTRIBUTING.md) | [简体中文](CONTRIBUTING.zh-CN.md) | [繁體中文](CONTRIBUTING.zh-TW.md)

感謝你對改進 100-Year Projection 的關注。本項目是一個由社群共同維護的知識框架，每一份貢獻都重要。

## 行為準則

參與本項目即表示你同意遵守 [Code of Conduct](CODE_OF_CONDUCT.md)。保持友善、耐心、有用。

## 我可以怎樣貢獻？

以下列出幾種貢獻方式（按影響力大致排序）：

### 1. 🌍 翻譯（最需要）

框架最重要的兩份文件 —— `docs/SCHEMA.md` 與 `docs/INTAKE_GUIDE.md` —— 目前提供英文、簡體中文、繁體中文版本。**增加更多語言覆蓋是最有價值的貢獻。**

新增語言步驟：

1. 將 `docs/SCHEMA.md` 複製為 `docs/SCHEMA.{lang}.md`
2. 在文件頂部加上語言切換器：
   ```markdown
   # 100-Year Projection · SCHEMA

   [English](SCHEMA.md) | [简体中文](SCHEMA.zh-CN.md) | [繁體中文](SCHEMA.zh-TW.md) | [{你的語言}](SCHEMA.{lang}.md)
   ```
3. 翻譯正文，所有 YAML 範例保持合法 markdown
4. 提交 PR

### 2. 🧪 檢查規則

`.cron/lint-weekly.sh` 腳本偵測問題（孤立頁面、斷鏈、缺失 frontmatter 等）。歡迎新增檢查類別：

- "我總是忘記把概念 X 連結到實體 Y" → 加入自訂檢查
- "領域 Z 的頁面總是超過 200 行" → 加入大小警告
- "我想偵測當我的 MOOD 欄位為空" → 加入存在性檢查

請先開 issue 描述問題，我們可以在你實作前討論規則設計。

### 3. 🛠 攝取管道

`scripts/` 目錄包含攝取輔助工具。歡迎新增來源類型：

- PDF 論文（arXiv）
- Podcast RSS 訂閱
- Twitter / X 推文串
- 哔哩哔哩 / 小紅書
- Slack / Discord 訊息匯出
- 郵件摘要

每個攝取管道應：
- 接受單一 URL 或檔案路徑作為輸入
- 產生帶 sha256 指紋的 `raw/` 製品
- 印出（或儲存）結構化輸出，待 entity/concept 抽取
- 單腳本自包含（≤ 200 行）

### 4. 📐 Schema 擴展

`docs/SCHEMA.md` 的 9 大領域分類法涵蓋了大多數知識。如果你有不適配的領域（例如 **靈性**、**音樂理論**、**語言學習**），可提議新領域：

1. 開 issue 寫明提議的領域名和 5-10 個子標籤
2. 附 1-2 個你將在該領域下建立的範例頁面
3. 實作前先討論 —— 分類法變更會影響所有人

### 5. 🐛 Bug 報告與小修復

錯別字、斷鏈、缺失翻譯、範例錯誤 —— 開 issue 或 PR。

## Pull Request 流程

1. **Fork** 倉庫
2. **建立特性分支**：`git checkout -b feature/your-feature-name`
3. **進行修改** —— commit 保持原子化、描述清晰
4. **本地測試** —— 如果你的修改在 `.cron/` 或 `scripts/`，執行並確認可用
5. **提交 PR** 時附：
   - 清晰的標題（例如 "新增 SCHEMA.md 的日文翻譯"）
   - 描述改了什麼、為什麼改
   - 如適用附截圖或輸出
6. **等待 review** —— 維護者目標在 7 天內回覆

## 編碼規範

- **Shell 腳本**：bash，頂部 `set -euo pipefail`，不使用 `#!/bin/sh`
- **Python**：標準庫 + 最小依賴；優先 `pathlib` 而非 `os.path`
- **Markdown**：每個檔案一個 H1，標題用句首字母大寫，程式碼區塊帶語言標籤
- **YAML frontmatter**：必填欄位為 `title`、`created`、`updated`、`type`、`tags`、`sources`
- **行寬**：軟上限 100 字元，硬上限 120 字元

## 回報安全問題

**請勿為安全漏洞公開開 issue。** 直接郵件聯絡維護者（見 `MAINTAINERS.md` 或 GitHub 倉庫的 "Security" 標籤）。我們目標在 48 小時內回覆。

## 致謝

貢獻者會列在 GitHub contributors 圖中。重大貢獻（完整翻譯、重要檢查規則、關鍵 schema 擴展）會在發佈說明中特別提及。

## 有問題？

在 GitHub Discussions 開討論，或開標記為 `question` 的 issue。

感謝你協助 100-Year Projection 比我們所有人都長壽。
