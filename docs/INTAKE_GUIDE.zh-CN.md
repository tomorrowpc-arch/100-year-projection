# 摄取指南 — 如何向 Wiki 输送知识

> [English](INTAKE_GUIDE.md) · [简体中文](INTAKE_GUIDE.zh-CN.md) · [繁體中文](INTAKE_GUIDE.zh-TW.md)

> 多种向 wiki 保存知识的方式。选择与你手头内容匹配的方式。

## 📺 YouTube 视频

**你**：粘贴 YouTube 链接（完整 URL 或仅 ID）。
**流程**：
1. 获取元数据（标题、频道、时长、上传日期）
2. 获取自动生成或人工字幕
3. 保存到 `raw/videos/YYYY-MM-DD-{video-slug}.md`（元数据 + 转录稿）
4. 识别关键实体和概念
5. 更新或创建实体/概念页面
6. 添加 2+ wikilink，更新 `index.md`，追加到 `log.md`

## 📄 网页文章（通用）

**你**：粘贴 URL。
**流程**：与 YouTube 流程相同，保存到 `raw/articles/`。

```bash
# 自动化脚本：任何 HTML 文章皆可（适用于多数博客、知乎、简书、Medium 等）
bash scripts/ingest-article.sh "https://example.com/some-article"
PROXY=http://127.0.0.1:10808 bash scripts/ingest-article.sh "https://example.com/article"  # 如果被封锁
```

**脚本流程**：抓取 HTML → 通过站点特定正则提取（article/main/div[class*="content"]）→ 输出纯文本 + 元数据。复制输出到 `raw/articles/YYYY-MM-DD-{slug}.md`（含 frontmatter），再让 agent 提取实体与概念。

## 📱 微信公众号文章

**你**：粘贴微信公众号 URL（`https://mp.weixin.qq.com/s/...`）。
**流程**：与通用网页文章相同，保存到 `raw/articles/`。

```bash
# 微信是最常见场景——使用专用 js_content 提取器
PROXY=http://127.0.0.1:10808 bash scripts/ingest-article.sh "https://mp.weixin.qq.com/s/uQgLUbFNLXmrVyUC89dDRw"
```

**为什么微信需要特殊处理**：
- `mp.weixin.qq.com` 屏蔽大多数服务器 IP 的直接 curl——**必须使用代理**（例如 `127.0.0.1:10808`）。
- 内容在 `<div id="js_content">` 内——脚本自动识别。
- 推荐使用移动端 UA 以避开桌面端反爬。
- 脚本从 `<meta property="og:*">` 标签提取标题、作者、描述。

**自定义选择器回退**：如果某站点无法匹配内置提取器，编辑 `scripts/ingest-article.sh` 在回退列表（约第 65 行）添加新正则模式。

## 🎙️ 语音备忘录

**你**：发送音频文件（mp3、m4a、wav、ogg）。
**流程**：语音转文字 → 保存转录稿 → 提取要点。

## 📸 截图 / 图片

**你**：发送图片。
**流程**：OCR + 描述 → 保存到 `raw/assets/` → 创建/更新相关页面。

## 💡 突发想法

**你**：在聊天中告诉 AI。
**流程**：分类 → 归档到 `concepts/`、`meta/` 或 `life-events/`。

## 🔗 仅 URL（无上下文）

**你**：粘贴 URL。
**流程**：抓取内容，生成摘要，询问是否要添加个人上下文。

## 📚 PDF / arXiv 论文

**你**：发送文件或粘贴 arXiv URL。
**流程**：提取文本 → 摘要 → 关键概念 → 交叉链接。

## 🤝 会议 / 访谈转录稿

**你**：发送文本文件或粘贴。
**流程**：识别提到的人物 → 创建/更新 `entities/people/` → 提取决策 → 若重要则标记为 `life-events/milestones/`。

## 🚫 何时不创建页面

如果你的输入是：
- 单次顺带提及（"X 公司很小"）
- 纯琐事且无 2+ 来源
- 无召回价值的一次性问题

直接问问题即可，不要归档。

## 🏷️ 标签规则（自动）

- 领域标签**必备**（SCHEMA.md 中 9 个之一）
- 子标签可选但推荐
- 新标签先加入 SCHEMA.md

## 🔁 重新摄取（漂移检测）

如果 URL 改变或想重新处理来源：
- 重新计算 `raw/` 内容的 SHA256
- 如果未变 → 跳过（幂等）
- 如果改变 → 标记漂移，询问如何更新 wiki

## 🎯 优先级规则

摄取时，AI 会：
1. 先更新 `index.md` / `log.md`（导航骨干）
2. 然后为新人物/组织/产品创建 `entity/` 页面
3. 然后为新思想创建 `concept/` 页面
4. 仅在显式比较 2+ 事物时创建 `comparison/` 页面
5. 仅对值得保留的实质性回答创建 `query/` 页面
6. 原始想法/引用/观察归档为 `meta/`

如果影响超过 10 个页面，AI 会**先询问**再批量更新。

## 🔌 推荐工具

- **yt-dlp** + **faster-whisper** 用于视频 → 转录稿
- **pandoc** 用于 PDF → markdown
- **surya-ocr** 或 **tesseract** 用于图片 → 文字
- **rclone** 用于 OneDrive 备份

备份策略见 [BACKUP.md](BACKUP.md)，Obsidian 连接见 [OBSIDIAN_SETUP.md](OBSIDIAN_SETUP.md)。
