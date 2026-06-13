# 为 100-Year Projection 贡献

> **帮助我们构建一个持续百年的知识系统。**

🌐 [English](CONTRIBUTING.md) · [简体中文](CONTRIBUTING.zh-CN.md) · [繁體中文](CONTRIBUTING.zh-TW.md)

---

## 欢迎

100-Year Projection 是一个依赖**社群策展**来保持健康的开源项目。我们欢迎各种形式的贡献——代码、内容、分类体系、翻译、设计与讨论。

本文档是贡献的**权威指南**。如果有不清晰的地方，请开 issue——你想找的答案可能也是别人想找的答案。

---

## 行为准则

所有参与者都应遵守 [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)。简言之：保持尊重，假定善意，专注于工作。

---

## 如何贡献

### 1. **建议新领域或新标签**（门槛最低）

如果你认为我们的分类法缺少某个知识领域：

1. 开一个 issue，标题为 `taxonomy: add <name>`。
2. 解释这个领域、它涵盖的实体类型、给出 3-5 个示例页面名。
3. 打上 `taxonomy` 标签。维护者会在 1 周内审阅。

如果通过，在你的 PR 中编辑 `docs/SCHEMA.md`——把领域加入表格并定义 5-10 个子标签。**永远不要**内联发明标签；总是先加到分类法中。

### 2. **提交资料以供摄取**（最常见）

如果你有适合本项目范围的文章、论文、视频或访谈：

1. 开一个 issue，标题为 `ingest: <short-title>`。
2. 粘贴 URL 和 1-2 句话说明它为什么重要。
3. 打上 `ingest` 标签。维护者或 AI agent 会处理。

资料会由驱动本项目的同一套 AI 辅助 pipeline 处理。你将收到一个 PR，包含：
- `raw/<type>/<date>-<slug>.md`——不可变原始资料
- 5-15 个新的 entity / concept / query 页面
- 更新 `MOC.md` 和 `index.md`

### 3. **改进页面**（中等门槛）

如果你发现现有页面有错误、缺失的交叉链接或解释不清：

1. Fork 仓库并创建分支：`git checkout -b fix/<page-slug>`。
2. 编辑文件，遵守 frontmatter schema。
3. 本地运行 `bash .cron/lint-weekly.sh` 验证没有新 lint 错误。
4. 提交一个 PR，清晰描述修改内容。

### 4. **贡献工具**（高门槛）

工具类 PR 欢迎并遵循标准 fork-branch-PR 流程。请：
- 匹配现有风格（bash + python，最少依赖）。
- 更新相关文档（`docs/INTAKE_GUIDE.md`、`docs/MAINTENANCE.md`）。
- 如果可行，添加测试或示例。

### 5. **翻译**（永远需要）

项目以**英文**（主要）、**简体中文**、**繁體中文**三种语言发布。要新增一种语言：

1. 开一个 issue，标题为 `i18n: add <lang-code>`。
2. 按以下顺序翻译源文件：
   - `README.md` → `README.<lang-code>.md`
   - `CONTRIBUTING.md` → `CONTRIBUTING.<lang-code>.md`
   - `docs/SCHEMA.md` → `docs/SCHEMA.<lang-code>.md`
   - `docs/INTAKE_GUIDE.md` → `docs/INTAKE_GUIDE.<lang-code>.md`
3. 把语言切换器加入所有三个 README：
   ```markdown
   🌐 [English](README.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [<Your Language>](README.<lang-code>.md)
   ```

不要与其他 PR 并行翻译——先在 issue 中协调以避免冲突。

---

## 8 条自生长规则（简版）

每项贡献都必须遵守这些规则——完整版见 [docs/SCHEMA.md](docs/SCHEMA.md)：

1. **摄取触发**——每个资料必须从 `raw/` 链接
2. **页面阈值**——只在 2+ 源出现的实体创建页面
3. **交叉链接**——每个新页面至少链接 2+ 现有页面
4. **标签分类法**——永远不要发明标签；先加到 `docs/SCHEMA.md`
5. **更新策略**——标记矛盾，不要默默覆盖
6. **元数据**——每页都需要 title、created、updated、type、tags、sources
7. **页面大小**——超过 200 行的页面应拆分
8. **Lint**——`bash .cron/lint-weekly.sh` 应通过

---

## 元数据 Schema（速查）

```yaml
---
title: 页面标题
created: 2026-06-14
updated: 2026-06-14
type: entity | concept | comparison | query | summary | life-event
tags: [from taxonomy]
sources: [raw/articles/source-name.md]

# 可选 lifetime 字段：
encountered_on: YYYY-MM-DD          # 第一次了解这个的时间
emotional_context: [curious, excited, ...]
situation: "自由文字 —— 哪里/何时/与谁"
sensitivity: public | private
importance: low | medium | high
confidence: low | medium | high
contested: true
contradictions: [other-page-slug]
---
```

---

## Commit 消息风格

```
<type>: <subject>

<body 说明做什么 & 为什么，不是怎么做>

<footer 含引用>
```

类型：`feat`、`fix`、`docs`、`taxonomy`、`ingest`、`i18n`、`tooling`、`lint`、`prune`、`arch`。

示例：
- `ingest: Karpathy LLM Wiki 模式（5 个新页面）`
- `taxonomy: 增加 'civilisational-risk' 领域`
- `i18n: 增加 README 和 SCHEMA 的法语翻译`
- `fix: 修复 GEO 概念页面中的 [[LLM Wiki]] wikilink`

---

## Pull Request 流程

1. 确保你的分支与 `main` 保持同步。
2. 运行 `bash .cron/lint-weekly.sh`——应报告 0 个严重问题。
3. 填写 PR 模板（自动生成）：
   - **做什么**——这个 PR 做什么？
   - **为什么**——为什么需要这个变更？
   - **怎么验证**——你如何验证它？
   - **截图**（如有 UI/查看器变更）
4. 等待审阅（通常 3-7 天）。
5. 处理反馈，或解释你为什么不处理。

---

## 发布流程

我们采用 6 周发布周期：

- **v0.x.y**——schema 变动中，可能有破坏性变更
- **v1.x**——schema 稳定，工具的公开 API
- **v2.x+**——多 vault、联邦化、多语言 schema

标签遵循 semver。我们不删除标签。

---

## 社群

- **GitHub Issues**——bug 报告、功能请求、分类法讨论
- **GitHub Discussions**——开放式问题、分享使用、认识其他人
- **Pull Requests**——所有代码/内容贡献

如遇安全问题，参见 [SECURITY.md](SECURITY.md)（发布后）。

---

## 致谢

所有贡献者都会列在 contributors 标签中，并在发布说明中致谢。重要贡献会在 commit 历史中获得 `co-author` 署名。

---

*本 CONTRIBUTING 为简体中文。其他语言版本：[English](CONTRIBUTING.md) · [繁體中文](CONTRIBUTING.zh-TW.md)*

*最后更新：2026-06-14*
