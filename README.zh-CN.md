[English](README.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md)

# 100-Year Projection

> 一个由 AI 协助维护、面向未来百年思考的开源知识系统。

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Markdown](https://img.shields.io/badge/format-Markdown-blue.svg)]()
[![AI-assisted](https://img.shields.io/badge/maintenance-AI--assisted-purple.svg)]()
[![Lifespan: 100%2B years](https://img.shields.io/badge/lifespan-100%2B_years-green.svg)]()
[![Trilingual](https://img.shields.io/badge/i18n-EN%20%C2%B7%20zh--CN%20%C2%B7%20zh--TW-orange.svg)]()

> *我们不预言未来。我们为思考未来搭建框架。*

---

## 项目概述

**100-Year Projection** 是一个开源知识基础设施项目，用于收集、整理、审查和长期保存那些可能影响未来 100 年的重要信号。

这个项目探索如何让 AI 成为开源维护者的长期研究伙伴：协助信息摄取、内容摘要、分类体系维护、交叉链接、一致性检查和周期性修剪。

本项目的目标不是准确预言未来，而是建立一个透明、可扩展、可由社区共同维护的框架，帮助人类更好地思考未来。

> **AI 负责辅助维护系统，人类负责判断、伦理和意义。**

---

## 为什么是 100 年？

绝大多数知识系统的设计寿命只有一个季度、一个产品周期或一轮融资。**100-Year Projection** 的设计目标是超越其维护者本身的生命周期。

它建立在一个简单的前提之上：**如果你在 50 年后读不懂这个文件，那么这个系统已经失败了。** 因此：

- **纯 Markdown** — 不依赖任何专有格式，不绑定任何数据库
- **版本控制** — 每次改动都永久保存在 git 历史中
- **AI 辅助** — 维护者的长期研究伙伴，而非替代者
- **社区共有** — 开放治理、透明贡献、公开路线图
- **寿命优先** — 设计寿命超越维护者本人、维护者所属的机构，以及底层平台

---

## 核心特性

- **AI 辅助摄取** — 粘贴 URL、音频、图片或文字，系统自动摄取、交叉链接并建立索引
- **复利式知识增长** — 1 个源 → 5–15 个 wiki 页面，自动交叉链接
- **自我维护** — 自动化 lint、剪枝与每周快照
- **寿命优先设计** — 纯文本 + git + OneDrive / 多云备份
- **三语支持** — English · 简体中文 · 繁體中文
- **兼容 Obsidian** — 开箱即用，可直接作为 Obsidian 仓库
- **开放治理** — 公开的 schema、公开的贡献指南、公开的路线图
- **AI Agent 友好** — 设计上既支持人类操作，也支持 Agent 操作（Claude Code、Hermes、OpenClaw 等）

---

## 快速开始

```bash
# 克隆框架
git clone https://github.com/your-org/100-year-projection.git
cd 100-year-projection

# 方案 A：从框架创建一个新的 wiki
mkdir ~/my-wiki
cp -r entities/_TEMPLATE.md entities/
cp -r concepts/_TEMPLATE.md concepts/
cp docs/SCHEMA.md ~/my-wiki/SCHEMA.md
cd ~/my-wiki && git init

# 方案 B：把框架塞进已有的文件夹
cp -r 100-year-projection/{entities,concepts,.cron,scripts} ~/my-wiki/
cp 100-year-projection/docs/SCHEMA.md ~/my-wiki/
```

完整示例请见 [`examples/sample-wiki/`](examples/sample-wiki/)。

---

## 文档

| | English | 简体中文 | 繁體中文 |
|---|---|---|---|
| **Schema 与规则** | [docs/SCHEMA.md](docs/SCHEMA.md) | [docs/SCHEMA.zh-CN.md](docs/SCHEMA.zh-CN.md) | [docs/SCHEMA.zh-TW.md](docs/SCHEMA.zh-TW.md) |
| **如何摄取源** | [docs/INTAKE_GUIDE.md](docs/INTAKE_GUIDE.md) | [docs/INTAKE_GUIDE.zh-CN.md](docs/INTAKE_GUIDE.zh-CN.md) | [docs/INTAKE_GUIDE.zh-TW.md](docs/INTAKE_GUIDE.zh-TW.md) |
| **日常运维** | [MAINTENANCE.md](MAINTENANCE.md) | — | — |
| **备份策略** | [BACKUP.md](BACKUP.md) | — | — |
| **Obsidian 查看器** | [OBSIDIAN_SETUP.md](OBSIDIAN_SETUP.md) | — | — |

---

## 仓库结构

```
100-year-projection/
├── README.md, README.zh-CN.md, README.zh-TW.md
├── CONTRIBUTING.md（三语）
├── LICENSE（MIT）
├── docs/                                # 核心文档
│   ├── SCHEMA.md（三语）                # schema 与规则
│   ├── INTAKE_GUIDE.md（三语）          # 如何摄取
│   ├── MAINTENANCE.md                   # 日常运维
│   ├── BACKUP.md                        # 备份策略
│   └── OBSIDIAN_SETUP.md                # Obsidian 查看器
├── entities/_TEMPLATE.md                # 实体页模板
├── concepts/_TEMPLATE.md                # 概念页模板
├── examples/sample-wiki/                # 完整示例
├── .cron/                               # 自动化维护脚本
└── scripts/                             # 一次性工具脚本
```

---

## 参与贡献

我们欢迎任何形式的贡献：bug 报告、schema 建议、翻译、示例、案例研究。请先阅读 [CONTRIBUTING.md](CONTRIBUTING.md)。

- **行为准则** — 保持善意，假设对方出于好意，先把东西做出来
- **翻译政策** — 维护三语版本（EN / zh-CN / zh-TW）；欢迎社区贡献其他语言版本
- **Schema 变更** — 大规模的分类体系调整请先开 issue 讨论
- **示例** — 欢迎在 `examples/` 中分享你已经填好的 wiki（请勿包含个人数据）

---

## 路线图

- [x] 9 大域分类体系 + 4 项长寿知识库专属字段
- [x] 三语 README 与文档（EN / zh-CN / zh-TW）
- [x] 自动化 lint 与每周快照脚本
- [x] 完整示例（`examples/sample-wiki/`）
- [ ] PR 自动 lint 的 GitHub Action
- [ ] 扩展至 EN / zh-CN / zh-TW 以外的多语言支持
- [ ] 一流的 AI Agent 集成（Claude Code、Hermes、OpenClaw）
- [ ] 公开的 schema 注册中心 / 版本化发布

---

## 维护者

本项目由个人维护，而非公司。维护者将 AI 作为研究伙伴用于脚手架搭建、写作与审阅——但所有面向公众的决策都由人类做出。

我们相信：
- 开放的知识是公共物品
- AI 应**增强**判断力，而非替代判断
- 100 年期的工件应该能被 100 年前的电脑读取（即一个文本编辑器）

---

## 许可证

[MIT](LICENSE) — 任何用途皆可，包括商业用途。如能署名，将不胜感激。

---

## 致谢

本项目站在巨人的肩膀上：

- **Andrej Karpathy** — 2025 年发布的"自生长知识库"gist 启发了本项目的 schema
- **Niklas Luhmann** — 卡片盒笔记法（1920s–1990s），证明了一个普通人类仅靠索引卡和良好的链接系统，产出会超过整个研究所
- **Tiago Forte** — 《Building a Second Brain》（2022），让现代的"第二大脑"理念广为人知
- **维基百科社区** — 跨越世纪的开源知识项目，证明了这个模型在规模上是可行的
- **开源运动** — 提供了许可证、共识与基础设施——我们所有人都站在其上

以耐心铸就，为下一个 100 年。
