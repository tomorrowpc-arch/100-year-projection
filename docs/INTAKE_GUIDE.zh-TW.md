# 擷取指南 — 如何向 Wiki 輸送知識

> [English](INTAKE_GUIDE.md) · [简体中文](INTAKE_GUIDE.zh-CN.md) · [繁體中文](INTAKE_GUIDE.zh-TW.md)

> 多種向 wiki 保存知識的方式。選擇與你手頭內容匹配的方式。

## 📺 YouTube 影片

**你**：貼上 YouTube 連結（完整 URL 或僅 ID）。
**流程**：
1. 取得中繼資料（標題、頻道、時長、上傳日期）
2. 取得自動生成或人工字幕
3. 儲存到 `raw/videos/YYYY-MM-DD-{video-slug}.md`（中繼資料 + 轉錄稿）
4. 識別關鍵實體和概念
5. 更新或建立實體/概念頁面
6. 加入 2+ wikilink，更新 `index.md`，追加到 `log.md`

## 📄 網頁文章（通用）

**你**：貼上 URL。
**流程**：與 YouTube 流程相同，儲存到 `raw/articles/`。

```bash
# 自動化腳本：任何 HTML 文章皆可（適用於多數部落格、知乎、簡書、Medium 等）
bash scripts/ingest-article.sh "https://example.com/some-article"
PROXY=http://127.0.0.1:10808 bash scripts/ingest-article.sh "https://example.com/article"  # 如果被封鎖
```

**腳本流程**：抓取 HTML → 透過網站特定正則提取（article/main/div[class*="content"]）→ 輸出純文字 + 元資料。複製輸出到 `raw/articles/YYYY-MM-DD-{slug}.md`（含 frontmatter），再讓 agent 提取實體與概念。

## 📱 微信公眾號文章

**你**：貼上微信公眾號 URL（`https://mp.weixin.qq.com/s/...`）。
**流程**：與通用網頁文章相同，儲存到 `raw/articles/`。

```bash
# 微信是最常見場景——使用專用 js_content 提取器
PROXY=http://127.0.0.1:10808 bash scripts/ingest-article.sh "https://mp.weixin.qq.com/s/uQgLUbFNLXmrVyUC89dDRw"
```

**為何微信需要特殊處理**：
- `mp.weixin.qq.com` 屏蔽大多數伺服器 IP 的直接 curl——**必須使用代理**（例如 `127.0.0.1:10808`）。
- 內容在 `<div id="js_content">` 內——腳本自動識別。
- 推薦使用行動端 UA 以避開桌面端反爬。
- 腳本從 `<meta property="og:*">` 標籤提取標題、作者、描述。

**自訂選擇器回退**：如果某網站無法匹配內建提取器，編輯 `scripts/ingest-article.sh` 在回退清單（約第 65 行）新增正則模式。

## 🎙️ 語音備忘錄

**你**：傳送音訊檔案（mp3、m4a、wav、ogg）。
**流程**：語音轉文字 → 儲存轉錄稿 → 提取重點。

## 📸 截圖 / 圖片

**你**：傳送圖片。
**流程**：OCR + 描述 → 儲存到 `raw/assets/` → 建立/更新相關頁面。

## 💡 突發想法

**你**：在聊天中告訴 AI。
**流程**：分類 → 歸檔到 `concepts/`、`meta/` 或 `life-events/`。

## 🔗 僅 URL（無上下文）

**你**：貼上 URL。
**流程**：抓取內容，產生摘要，詢問是否要加入個人上下文。

## 📚 PDF / arXiv 論文

**你**：傳送檔案或貼上 arXiv URL。
**流程**：提取文字 → 摘要 → 關鍵概念 → 交叉連結。

## 🤝 會議 / 訪談轉錄稿

**你**：傳送文字檔案或貼上。
**流程**：識別提到的人物 → 建立/更新 `entities/people/` → 提取決策 → 若重要則標記為 `life-events/milestones/`。

## 🚫 何時不建立頁面

如果你的輸入是：
- 單次順帶提及（「X 公司很小」）
- 純瑣事且無 2+ 來源
- 無召喚價值的一次性問題

直接問問題即可，不要歸檔。

## 🏷️ 標籤規則（自動）

- 領域標籤**必備**（SCHEMA.md 中 9 個之一）
- 子標籤選填但推薦
- 新標籤先加入 SCHEMA.md

## 🔁 重新擷取（漂移偵測）

如果 URL 改變或想重新處理來源：
- 重新計算 `raw/` 內容的 SHA256
- 如果未變 → 跳過（冪等）
- 如果改變 → 標記漂移，詢問如何更新 wiki

## 🎯 優先級規則

擷取時，AI 會：
1. 先更新 `index.md` / `log.md`（導航骨幹）
2. 然後為新人物/組織/產品建立 `entity/` 頁面
3. 然後為新思想建立 `concept/` 頁面
4. 僅在明確比較 2+ 事物時建立 `comparison/` 頁面
5. 僅對值得保留的實質性回答建立 `query/` 頁面
6. 原始想法/引用/觀察歸檔為 `meta/`

如果影響超過 10 個頁面，AI 會**先詢問**再批次更新。

## 🔌 推薦工具

- **yt-dlp** + **faster-whisper** 用於影片 → 轉錄稿
- **pandoc** 用於 PDF → markdown
- **surya-ocr** 或 **tesseract** 用於圖片 → 文字
- **rclone** 用於 OneDrive 備份

備份策略見 [BACKUP.md](BACKUP.md)，Obsidian 連線見 [OBSIDIAN_SETUP.md](OBSIDIAN_SETUP.md)。
