# 贡献指南

> [English](CONTRIBUTING.md) · [简体中文](CONTRIBUTING.zh-CN.md) · [繁體中文](CONTRIBUTING.zh-TW.md)

感谢您有兴趣让 **100-Year Projection** 变得更好。本文档介绍如何提议变更、提交 issue 和 pull request。

## 快速链接

- [行为准则](#行为准则)
- [提交 issue](#提交-issue)
- [提议变更](#提议变更)
- [提交 pull request](#提交-pull-request)
- [翻译贡献](#翻译贡献)
- [风格指南](#风格指南)

## 行为准则

参与本项目即表示您同意保持尊重、建设性的态度。我们欢迎所有背景的贡献者。欢迎分歧；不欢迎人身攻击。

## 提交 issue

在打开 issue 之前：

1. **搜索已有 issue** —— 你的问题可能已有答案。
2. **查看文档** —— [SCHEMA.md](docs/SCHEMA.md) 和 [INTAKE_GUIDE.md](docs/INTAKE_GUIDE.md) 涵盖大多数工作流。

打开 issue 时，请包含：

- **你想做什么**（一句话）
- **发生了什么**（一句话）
- **你期望什么**（一句话）
- **复现步骤**（编号列表，附文件路径和命令）
- **环境** —— 操作系统、shell、Hermes 版本、代理设置

## 提议变更

对于新领域、新检查规则或分类法变更：

1. **先开 issue** —— 用 1-2 段描述提议
2. **等待反馈** —— 维护者会在 ~1 周内回复
3. **起草变更** —— 编辑 `docs/` 中相关的 `.md` 文件
4. **提交 PR** —— 关联到该 issue

## 提交 pull request

```bash
# 1. 在 GitHub 上 fork 仓库

# 2. 克隆你的 fork
git clone https://github.com/yourname/100-year-projection.git
cd 100-year-projection

# 3. 创建特性分支
git checkout -b feat/your-feature-name

# 4. 做出修改
# - 编辑 docs/SCHEMA.md 修改规则/分类法
# - 编辑 README.md / 中文变体添加新章节
# - 添加 examples/ 文件展示新模式

# 5. 本地测试
bash .cron/lint-weekly.sh   # 应报告 0 个新问题

# 6. 提交
git add -A
git commit -m "feat: add new domain 'X' with 7 sub-tags"

# 7. 推送并开 PR
git push origin feat/your-feature-name
gh pr create --title "..." --body "..."
```

PR 标题格式：`<类型>: <简短描述>`

- `feat:` — 新功能
- `fix:` — 错误修复
- `docs:` — 仅文档
- `refactor:` — 重构
- `i18n:` — 翻译
- `chore:` — 工具、构建

## 翻译贡献

我们接受 4 个核心文档的翻译（`README`、`CONTRIBUTING`、`SCHEMA`、`INTAKE_GUIDE`）。其他文档可在社区有明确需求时添加。

步骤：

1. 将英文文件复制到 `<name>.zh-CN.md` 或 `<name>.zh-TW.md`
2. 就地翻译 —— 保持章节标题、命令示例、链接目标完全一致
3. 添加 "Last updated: YYYY-MM-DD" 页脚
4. 提 PR

对于互为翻译的多语言文档，**结构对等**比文笔更重要 —— 译者应该能并排 diff 两个文件，看到相同的标题、相同的代码块、相同的示例输出。

## 风格指南

- **语气**：精确、乐观、不浮夸
- **视角**：第一人称复数（"我们"、"本项目"），不要用第一人称单数
- **格式**：CommonMark markdown，不用 HTML
- **代码块**：总是指定语言（` ```bash `、` ```yaml `、` ```python `）
- **链接**：优先相对链接（`../SCHEMA.md`），少用绝对 URL
- **长度**：单个文档不超过 400 行；超出要拆分
- **前置元数据**：可选，但示例文件建议加上

## 审查流程

- **首次响应**：1 周内
- **审查轮次**：1-2 轮
- **合并标准**：通过 lint、至少一个批准 review、无未解决评论
- **回移植**：错误修复回移植到 `main`；新功能只在 `main` 上线

## 致谢

贡献者将列于 [README.md](README.md) 和我们的 CHANGELOG。重大贡献可获得提交权限。

## 有问题？

开 issue，或发邮件至 **leo@tomopc.com**（项目维护者）。
