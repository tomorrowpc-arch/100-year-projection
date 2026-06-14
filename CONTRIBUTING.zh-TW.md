# 貢獻指南

> [English](CONTRIBUTING.md) · [简体中文](CONTRIBUTING.zh-CN.md) · [繁體中文](CONTRIBUTING.zh-TW.md)

感謝您有興趣讓 **100-Year Projection** 變得更好。本文件介紹如何提議變更、提交 issue 和 pull request。

## 快速連結

- [行為準則](#行為準則)
- [提交 issue](#提交-issue)
- [提議變更](#提議變更)
- [提交 pull request](#提交-pull-request)
- [翻譯貢獻](#翻譯貢獻)
- [風格指南](#風格指南)

## 行為準則

參與本專案即表示您同意保持尊重、建設性的態度。我們歡迎所有背景的貢獻者。歡迎分歧；不歡迎人身攻擊。

## 提交 issue

在開啟 issue 之前：

1. **搜尋已有 issue** —— 你的問題可能已有答案。
2. **查看文件** —— [SCHEMA.md](docs/SCHEMA.md) 和 [INTAKE_GUIDE.md](docs/INTAKE_GUIDE.md) 涵蓋大多數工作流程。

開啟 issue 時，請包含：

- **你想做什麼**（一句話）
- **發生了什麼**（一句話）
- **你期望什麼**（一句話）
- **重現步驟**（編號列表，附檔案路徑和指令）
- **環境** —— 作業系統、shell、Hermes 版本、代理設定

## 提議變更

對於新領域、新檢查規則或分類體系變更：

1. **先開 issue** —— 用 1-2 段描述提議
2. **等待回饋** —— 維護者會在 ~1 週內回覆
3. **起草變更** —— 編輯 `docs/` 中相關的 `.md` 檔案
4. **提交 PR** —— 關聯到該 issue

## 提交 pull request

```bash
# 1. 在 GitHub 上 fork 倉庫

# 2. 複製你的 fork
git clone https://github.com/yourname/100-year-projection.git
cd 100-year-projection

# 3. 建立特性分支
git checkout -b feat/your-feature-name

# 4. 做出修改
# - 編輯 docs/SCHEMA.md 修改規則/分類體系
# - 編輯 README.md / 中文變體新增章節
# - 新增 examples/ 檔案展示新模式

# 5. 本地測試
bash .cron/lint-weekly.sh   # 應回報 0 個新問題

# 6. 提交
git add -A
git commit -m "feat: add new domain 'X' with 7 sub-tags"

# 7. 推送並開 PR
git push origin feat/your-feature-name
gh pr create --title "..." --body "..."
```

PR 標題格式：`<類型>: <簡短描述>`

- `feat:` — 新功能
- `fix:` — 錯誤修復
- `docs:` — 僅文件
- `refactor:` — 重構
- `i18n:` — 翻譯
- `chore:` — 工具、建置

## 翻譯貢獻

我們接受 4 個核心文件的翻譯（`README`、`CONTRIBUTING`、`SCHEMA`、`INTAKE_GUIDE`）。其他文件可在社群有明確需求時新增。

步驟：

1. 將英文檔案複製到 `<name>.zh-CN.md` 或 `<name>.zh-TW.md`
2. **就地翻譯** —— 保持章節標題、指令範例、連結目標完全一致
3. 加入 "Last updated: YYYY-MM-DD" 頁尾
4. 提 PR

對於互為翻譯的多語系文件，**結構對等**比文筆更重要 —— 譯者應該能並排 diff 兩個檔案，看到相同的標題、相同的程式碼區塊、相同的範例輸出。

## 風格指南

- **語氣**：精確、樂觀、不浮誇
- **視角**：第一人稱複數（「我們」、「本專案」），不用第一人稱單數
- **格式**：CommonMark markdown，不用 HTML
- **程式碼區塊**：總是指定語言（` ```bash `、` ```yaml `、` ```python `）
- **連結**：優先相對連結（`../SCHEMA.md`），少用絕對 URL
- **長度**：單一文件不超過 400 行；超出要拆分
- **前置元資料**：選填，但範例檔案建議加上

## 審查流程

- **首次回應**：1 週內
- **審查輪次**：1-2 輪
- **合併標準**：通過 lint、至少一個批准 review、無未解決留言
- **回移植**：錯誤修復回移植到 `main`；新功能只在 `main` 上線

## 致謝

貢獻者將列於 [README.md](README.md) 和我們的 CHANGELOG。重大貢獻可獲得提交權限。

## 有問題？

開 issue，或寄信至 **leo@tomopc.com**（專案維護者）。
