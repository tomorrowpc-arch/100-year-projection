# 100-Year Projection

[English](README.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md)

**一个由 AI 协助维护、面向未来百年思考的开源知识系统。**

100-Year Projection 是一个开源知识基础设施项目，用于**收集、整理、审查和长期保存**那些可能影响未来 100 年的重要信号。

这个项目探索如何让 **AI 成为开源维护者的长期研究伙伴**——协助信息摄取、内容摘要、分类体系维护、交叉链接、一致性检查和周期性修剪。

本项目的目标**不是准确预言未来**，而是建立一个透明、可扩展、可由社区共同维护的框架，帮助人类更好地思考未来。

> **AI 负责辅助维护系统，人类负责判断、伦理和意义。**

---

## 为什么是 100 年？

大多数软件项目按月或按年设计寿命。大多数知识库会衰减。大多数 AI 演示在一个季度内被遗忘。

100-Year Projection 基于一个不同的前提：**基础设施应该比任何单一工具、供应商、模型或一代人更长寿**。今天编写的知识库，到 2126 年仍然应该可读、可维护、有意义。

我们通过以下方式实现：

- **纯文本永存** —— Markdown + YAML。无私有格式、无数据库、无应用锁定。
- **本地优先** —— 文件存在你的硬盘上，而非他人的云端。
- **AI 辅助，人类主导** —— AI 维护系统，人类拥有判断权。
- **社区可扩展** —— 分类法、规约与工具都是开放可分叉的。
- **长期保存** —— Git、rclone、OneDrive，并每 5 年做格式迁移检查。

## 本仓库包含什么？

这是**框架**——用于构建你自己的百年知识库的入门套件。它包括：

| 文档 | 用途 |
|---|---|
| [docs/SCHEMA](docs/SCHEMA.md) | 9 大领域分类法 · 自生长规则 · 终身知识库特殊字段 |
| [docs/INTAKE_GUIDE](docs/INTAKE_GUIDE.md) | 7 种信息摄取方式（URL、视频、音频、图片、想法...）|
| [CONTRIBUTING](CONTRIBUTING.md) | 如何扩展框架 |
| [MAINTENANCE](MAINTENANCE.md) | 检查与修剪策略 |
| [BACKUP](BACKUP.md) | Git + rclone + OneDrive 策略 |
| [OBSIDIAN_SETUP](OBSIDIAN_SETUP.md) | 连接 Obsidian 作为查看器 |
| [MOC](MOC.md) / [index](index.md) | 导航模板 |
| `entities/` / `concepts/` | 页面类型文件夹（含 frontmatter 模板）|
| `.cron/` | 自动快照 + 自动检查脚本 |
| `scripts/` | 摄取辅助工具（音频 → 语音转写）|

**不包含任何个人内容。** 将其放入一个文件夹，按照 `docs/INTAKE_GUIDE.md` 操作，开始填入你想记住一个世纪的事物。

## 快速开始

```bash
# 1. 克隆
git clone https://github.com/yourname/100-year-projection.git
cd 100-year-projection

# 2. 阅读 docs/SCHEMA.md 了解规则
# 3. 在 docs/INTAKE_GUIDE.md 中选一种摄取方式
# 4. 开始写作——或让你的 AI 代理自动摄取
```

## AI 的角色

100-Year Projection 明确为 **AI 维护、人类策展** 的知识系统而设计。预期工作流：

- **人类** 决定什么重要、什么是真的、什么是合乎伦理的
- **AI** 处理机械性工作：转写、摘要、交叉链接、去重、检查
- **Wiki** 是两者共同工作的共享产物

这种分工是本项目的核心主张：**AI 是开源维护者的长期研究伙伴，而非人类判断的替代品。**

## 贡献

欢迎所有想维护、扩展或批评本框架的贡献者。详见 [CONTRIBUTING.md](CONTRIBUTING.md)。

特别欢迎以下领域的贡献：

- 🌍 将 `docs/SCHEMA.md` 与 `docs/INTAKE_GUIDE.md` **翻译** 为其他语言
- 🧪 **检查规则** —— 为 Wiki 添加更多健康检查
- 🛠 **摄取管道** —— 新的来源类型（PDF、播客、推文串……）
- 📐 **Schema 扩展** —— 新领域、新实体类型、新字段语义

## 路线图

- [x] **v0.1** —— 核心框架：schema、摄取、维护、备份
- [ ] **v0.2** —— 多语言完整覆盖（CN / EN / JA）
- [ ] **v0.3** —— RAG 层：基于本地 LLM 的 Wiki 语义检索
- [ ] **v0.4** —— 联邦式发现：跨 Wiki 链接追踪
- [ ] **v1.0** —— 5 年格式迁移审计 + 首个社区分叉

## 许可

**MIT** —— 见 [LICENSE](LICENSE)。使用它、分叉它、构建你自己的。

## 致谢

灵感来自 [Andrej Karpathy 2025 年的 LLM Wiki gist](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f)，以及更广泛的个人知识管理传统——Zettelkasten、Memex、Second Brain。
