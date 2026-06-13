# 贡献 100-Year Projection

[English](CONTRIBUTING.md) | [简体中文](CONTRIBUTING.zh-CN.md) | [繁體中文](CONTRIBUTING.zh-TW.md)

感谢你对改进 100-Year Projection 的关注。本项目是一个由社区共同维护的知识框架，每一份贡献都重要。

## 行为准则

参与本项目即表示你同意遵守 [Code of Conduct](CODE_OF_CONDUCT.md)。保持友善、耐心、有用。

## 我可以怎样贡献？

以下列出几种贡献方式（按影响力大致排序）：

### 1. 🌍 翻译（最需要）

框架最重要的两份文档 —— `docs/SCHEMA.md` 与 `docs/INTAKE_GUIDE.md` —— 目前提供英文、简体中文、繁体中文版本。**增加更多语言覆盖是最有价值的贡献。**

添加新语言步骤：

1. 将 `docs/SCHEMA.md` 复制为 `docs/SCHEMA.{lang}.md`
2. 在文档顶部加上语言切换器：
   ```markdown
   # 100-Year Projection · SCHEMA

   [English](SCHEMA.md) | [简体中文](SCHEMA.zh-CN.md) | [繁體中文](SCHEMA.zh-TW.md) | [{你的语言}](SCHEMA.{lang}.md)
   ```
3. 翻译正文，所有 YAML 示例保持合法 markdown
4. 提交 PR

### 2. 🧪 检查规则

`.cron/lint-weekly.sh` 脚本检测问题（孤立页面、断链、缺失 frontmatter 等）。欢迎新增检查类别：

- "我总是忘记把概念 X 链接到实体 Y" → 添加自定义检查
- "领域 Z 的页面总是超过 200 行" → 添加大小警告
- "我想检测当我的 MOOD 字段为空" → 添加存在性检查

请先开 issue 描述问题，我们可以在你实现前讨论规则设计。

### 3. 🛠 摄取管道

`scripts/` 目录包含摄取辅助工具。欢迎新增来源类型：

- PDF 论文（arXiv）
- 播客 RSS 订阅
- Twitter / X 推文串
- 哔哩哔哩 / 小红书
- Slack / Discord 消息导出
- 邮件摘要

每个摄取管道应：
- 接受单一 URL 或文件路径作为输入
- 生成带 sha256 指纹的 `raw/` 制品
- 打印（或保存）结构化输出，待 entity/concept 抽取
- 单脚本自包含（≤ 200 行）

### 4. 📐 Schema 扩展

`docs/SCHEMA.md` 的 9 大领域分类法覆盖了大多数知识。如果你有不适配的领域（例如 **灵性**、**音乐理论**、**语言学习**），可提议新领域：

1. 开 issue 写明提议的领域名和 5-10 个子标签
2. 附 1-2 个你将在该领域下创建的示例页面
3. 实现前先讨论 —— 分类法变更会影响所有人

### 5. 🐛 Bug 报告与小修复

错别字、断链、缺失翻译、示例错误 —— 开 issue 或 PR。

## Pull Request 流程

1. **Fork** 仓库
2. **创建特性分支**：`git checkout -b feature/your-feature-name`
3. **进行修改** —— commit 保持原子化、描述清晰
4. **本地测试** —— 如果你的修改在 `.cron/` 或 `scripts/`，运行并确认可用
5. **提交 PR** 时附：
   - 清晰的标题（例如 "添加 SCHEMA.md 的日文翻译"）
   - 描述改了什么、为什么改
   - 如适用附截图或输出
6. **等待 review** —— 维护者目标在 7 天内回复

## 编码规范

- **Shell 脚本**：bash，顶部 `set -euo pipefail`，不使用 `#!/bin/sh`
- **Python**：标准库 + 最小依赖；优先 `pathlib` 而非 `os.path`
- **Markdown**：每个文件一个 H1，标题用句首字母大写，代码块带语言标签
- **YAML frontmatter**：必填字段为 `title`、`created`、`updated`、`type`、`tags`、`sources`
- **行宽**：软上限 100 字符，硬上限 120 字符

## 报告安全问题

**请勿为安全漏洞公开开 issue。** 直接邮件联系维护者（见 `MAINTAINERS.md` 或 GitHub 仓库的 "Security" 标签）。我们目标在 48 小时内回复。

## 致谢

贡献者会列在 GitHub contributors 图中。重大贡献（完整翻译、重要检查规则、关键 schema 扩展）会在发布说明中特别提及。

## 有问题？

在 GitHub Discussions 开讨论，或开标记为 `question` 的 issue。

感谢你帮助 100-Year Projection 比我们所有人都长寿。
