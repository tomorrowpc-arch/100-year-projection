# 為 100-Year Projection 貢獻

> **幫助我們構建一個持續百年的知識系統。**

🌐 [English](CONTRIBUTING.md) · [简体中文](CONTRIBUTING.zh-CN.md) · [繁體中文](CONTRIBUTING.zh-TW.md)

---

## 歡迎

100-Year Projection 是一個依賴**社群策展**來保持健康的開源項目。我們歡迎各種形式的貢獻——代碼、內容、分類體系、翻譯、設計與討論。

本文檔是貢獻的**權威指南**。如果有不清晰的地方，請開 issue——你想找的答案可能也是別人想找的答案。

---

## 行為準則

所有參與者都應遵守 [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)。簡言之：保持尊重，假定善意，專注於工作。

---

## 如何貢獻

### 1. **建議新領域或新標籤**（門檻最低）

如果你認為我們的分類法缺少某個知識領域：

1. 開一個 issue，標題為 `taxonomy: add <name>`。
2. 解釋這個領域、它涵蓋的實體類型、給出 3-5 個示例頁面名。
3. 標上 `taxonomy` 標籤。維護者會在 1 週內審閱。

如果通過，在你的 PR 中編輯 `docs/SCHEMA.md`——把領域加入表格並定義 5-10 個子標籤。**永遠不要**內聯發明標籤；總是先加到分類法中。

### 2. **提交資料以供攝取**（最常見）

如果你有適合本項目範圍的文章、論文、影片或訪談：

1. 開一個 issue，標題為 `ingest: <short-title>`。
2. 貼上 URL 和 1-2 句話說明它為什麼重要。
3. 標上 `ingest` 標籤。維護者或 AI agent 會處理。

資料會由驅動本項目的同一套 AI 輔助 pipeline 處理。你將收到一個 PR，包含：
- `raw/<type>/<date>-<slug>.md`——不可變原始資料
- 5-15 個新的 entity / concept / query 頁面
- 更新 `MOC.md` 和 `index.md`

### 3. **改進頁面**（中等門檻）

如果你發現現有頁面有錯誤、缺失的交叉連結或解釋不清：

1. Fork 倉庫並創建分支：`git checkout -b fix/<page-slug>`。
2. 編輯文件，遵守 frontmatter schema。
3. 本地執行 `bash .cron/lint-weekly.sh` 驗證沒有新 lint 錯誤。
4. 提交一個 PR，清晰描述修改內容。

### 4. **貢獻工具**（高門檻）

工具類 PR 歡迎並遵循標準 fork-branch-PR 流程。請：
- 匹配現有風格（bash + python，最少依賴）。
- 更新相關文檔（`docs/INTAKE_GUIDE.md`、`docs/MAINTENANCE.md`）。
- 如果可行，加入測試或示例。

### 5. **翻譯**（永遠需要）

項目以**英文**（主要）、**简体中文**、**繁體中文**三種語言發佈。要新增一種語言：

1. 開一個 issue，標題為 `i18n: add <lang-code>`。
2. 按以下順序翻譯源文件：
   - `README.md` → `README.<lang-code>.md`
   - `CONTRIBUTING.md` → `CONTRIBUTING.<lang-code>.md`
   - `docs/SCHEMA.md` → `docs/SCHEMA.<lang-code>.md`
   - `docs/INTAKE_GUIDE.md` → `docs/INTAKE_GUIDE.<lang-code>.md`
3. 把語言切換器加入所有三個 README：
   ```markdown
   🌐 [English](README.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [<Your Language>](README.<lang-code>.md)
   ```

不要與其他 PR 平行翻譯——先在 issue 中協調以避免衝突。

---

## 8 條自生長規則（簡版）

每項貢獻都必須遵守這些規則——完整版見 [docs/SCHEMA.md](docs/SCHEMA.md)：

1. **攝取觸發**——每個資料必須從 `raw/` 連結
2. **頁面閾值**——只在 2+ 源出現的實體建立頁面
3. **交叉連結**——每個新頁面至少連結 2+ 現有頁面
4. **標籤分類法**——永遠不要發明標籤；先加到 `docs/SCHEMA.md`
5. **更新策略**——標記矛盾，不要默默覆蓋
6. **元資料**——每頁都需要 title、created、updated、type、tags、sources
7. **頁面大小**——超過 200 行的頁面應拆分
8. **Lint**——`bash .cron/lint-weekly.sh` 應通過

---

## 元資料 Schema（速查）

```yaml
---
title: 頁面標題
created: 2026-06-14
updated: 2026-06-14
type: entity | concept | comparison | query | summary | life-event
tags: [from taxonomy]
sources: [raw/articles/source-name.md]

# 可選 lifetime 字段：
encountered_on: YYYY-MM-DD          # 第一次了解這個的時間
emotional_context: [curious, excited, ...]
situation: "自由文字 —— 哪裡/何時/與誰"
sensitivity: public | private
importance: low | medium | high
confidence: low | medium | high
contested: true
contradictions: [other-page-slug]
---
```

---

## Commit 訊息風格

```
<type>: <subject>

<body 說明做什麼 & 為什麼，不是怎麼做>

<footer 含引用>
```

類型：`feat`、`fix`、`docs`、`taxonomy`、`ingest`、`i18n`、`tooling`、`lint`、`prune`、`arch`。

示例：
- `ingest: Karpathy LLM Wiki 模式（5 個新頁面）`
- `taxonomy: 增加 'civilisational-risk' 領域`
- `i18n: 增加 README 和 SCHEMA 的法語翻譯`
- `fix: 修復 GEO 概念頁面中的 [[LLM Wiki]] wikilink`

---

## Pull Request 流程

1. 確保你的分支與 `main` 保持同步。
2. 執行 `bash .cron/lint-weekly.sh`——應報告 0 個嚴重問題。
3. 填寫 PR 範本（自動生成）：
   - **做什麼**——這個 PR 做什麼？
   - **為什麼**——為什麼需要這個變更？
   - **怎麼驗證**——你如何驗證它？
   - **截圖**（如有 UI/檢視器變更）
4. 等待審閱（通常 3-7 天）。
5. 處理反饋，或解釋你為什麼不處理。

---

## 發佈流程

我們採用 6 週發佈週期：

- **v0.x.y**——schema 變動中，可能有破壞性變更
- **v1.x**——schema 穩定，工具的公開 API
- **v2.x+**——多 vault、聯邦化、多語言 schema

標籤遵循 semver。我們不刪除標籤。

---

## 社群

- **GitHub Issues**——bug 報告、功能請求、分類法討論
- **GitHub Discussions**——開放式問題、分享使用、認識其他人
- **Pull Requests**——所有代碼/內容貢獻

如遇安全問題，參見 [SECURITY.md](SECURITY.md)（發佈後）。

---

## 致謝

所有貢獻者都會列在 contributors 標籤中，並在發佈說明中致謝。重要貢獻會在 commit 歷史中獲得 `co-author` 署名。

---

*本 CONTRIBUTING 為繁體中文。其他語言版本：[English](CONTRIBUTING.md) · [简体中文](CONTRIBUTING.zh-CN.md)*

*最後更新：2026-06-14*
