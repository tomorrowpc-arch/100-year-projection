# 100-Year Projection

> [English](README.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

---

> ## 一个由 AI 协助维护、面向未来百年思考的开源知识系统。

**100-Year Projection** 是一个开源知识基础设施项目，用于收集、整理、审查和长期保存那些可能影响未来 100 年的重要信号。

这个项目探索如何让 AI 成为开源维护者的长期研究伙伴：协助信息摄取、内容摘要、分类体系维护、交叉链接、一致性检查和周期性修剪。

本项目的目标不是准确预言未来，而是建立一个**透明、可扩展、可由社区共同维护的框架**，帮助人类更好地思考未来。

> **AI 负责辅助维护系统，人类负责判断、伦理和意义。**

[为什么是 100 年？](#为什么是-100-年) · [理念](#理念) · [快速开始](#快速开始) · [架构](#架构) · [贡献](CONTRIBUTING.zh-CN.md) · [许可证](LICENSE)

---

## 为什么是 100 年？

大多数软件的半衰期是 5–10 年。大多数知识工作的半衰期是 20 年。一个设计**持续百年**的知识库必须满足：

- **格式稳定** — 纯 markdown、纯文本，无私有格式
- **厂商无关** — `cat`、`vim`、`nano`，任何文本工具都能读取
- **自我维护** — AI 代理长期协助人类馆长
- **社区可扩展** — 任何人都可以 fork、改进、合并
- **备份冗余** — git + 云端 + 离线镜像，从不依赖单一来源

今天写下的 wiki 文件，在 2126 年应该依然可读、依然有用。

## 理念

### 复利效应
一条优质源信息被摄取 → 自动生成 5–15 个 wiki 页面 → 1+ 新实体、2+ 新概念、3+ 交叉链接、1+ 日志条目。多年累积，wiki 的增长远超任何个人能维护的速度。

### 人机分工

| | 人类 | AI |
|---|---|---|
| **策展** | 选择源、判断重要性 | — |
| **方向** | 设定目标、提出问题 | — |
| **摄取** | 审批 | 提取、摘要 |
| **交叉链接** | 审核 | 建议、起草 |
| **分类体系** | 定义 | 维护、标记漂移 |
| **一致性** | 最终裁决 | 检测冲突 |
| **归档** | 最终裁决 | 推荐候选 |

### 8 条自生长规则
完整规则集见 [docs/SCHEMA.zh-CN.md](docs/SCHEMA.zh-CN.md)：

1. **摄取触发** — 源信息 → `raw/`
2. **页面阈值** — 2+ 源信息 OR 1 个源的核心
3. **交叉链接** — 每个页面 2+ 出站 `[[wikilinks]]`
4. **标签分类法** — 在 [docs/SCHEMA.md](docs/SCHEMA.md) 锁定
5. **更新策略** — 记录两种立场，标记 `contested: true`
6. **前置元数据** — 每个页面必备
7. **页面长度** — 最多 200 行，超出需拆分
8. **检查** — 每周健康检查

## 快速开始

```bash
# 1. 克隆框架
git clone https://github.com/tomorrowpc-arch/100-year-projection.git
cd 100-year-projection

# 2. 初始化你的个人 wiki
mkdir -p ~/wiki/{raw/{articles,papers,transcripts,assets,videos},entities,concepts,comparisons,queries,life-events/{milestones,people},_meta,_archive,.cron}
cp -r docs/* ~/wiki/
cp -r templates/* ~/wiki/

# 3. 根据你的领域定制 ~/wiki/docs/SCHEMA.md

# 4. 摄取你的第一个源 — 见 docs/INTAKE_GUIDE.zh-CN.md

# 5. 见证你的 wiki 生长。
```

## 架构

```
~/wiki/
├── docs/SCHEMA.md       ← 规则、分类法、终身 KB 特殊字段
├── index.md             ← 分段目录
├── log.md               ← 时序行动日志
├── raw/                 ← 第一层：不可变源
│   ├── articles/
│   ├── papers/
│   ├── transcripts/
│   ├── assets/
│   └── videos/
├── entities/            ← 第二层：人物、组织、产品、地点
├── concepts/            ← 第二层：思想、技术、方法
├── comparisons/         ← 第二层：对比分析
├── queries/             ← 第二层：值得保留的实质性回答
├── life-events/         ← 第二层：个人里程碑
│   ├── milestones/
│   └── people/
├── _meta/               ← MOC、主题地图
└── _archive/            ← 已取代的页面
```

完整架构与自生长规则见 [docs/SCHEMA.zh-CN.md](docs/SCHEMA.zh-CN.md)。

## 仓库结构

本仓库仅包含**框架** — 不含任何个人内容。

```
100-year-projection/
├── README.md                  ← 本文件（英文）
├── README.zh-CN.md            ← 简体中文
├── README.zh-TW.md            ← 繁體中文
├── LICENSE                    ← MIT
├── CONTRIBUTING.md
├── CONTRIBUTING.zh-CN.md
├── CONTRIBUTING.zh-TW.md
├── docs/
│   ├── SCHEMA.md
│   ├── SCHEMA.zh-CN.md
│   ├── SCHEMA.zh-TW.md
│   ├── MAINTENANCE.md
│   ├── INTAKE_GUIDE.md
│   ├── INTAKE_GUIDE.zh-CN.md
│   ├── INTAKE_GUIDE.zh-TW.md
│   ├── BACKUP.md
│   └── OBSIDIAN_SETUP.md
├── templates/
│   ├── entities/_TEMPLATE.md
│   └── concepts/_TEMPLATE.md
├── examples/
│   ├── entities/example-person.md
│   ├── entities/example-product.md
│   ├── concepts/example-idea.md
│   └── workflows/example-setup.md
├── .cron/
│   ├── weekly-snapshot.sh
│   └── lint-weekly.sh
└── scripts/
    ├── README.md
    └── ingest-url.sh
```

## 贡献

详见 [CONTRIBUTING.zh-CN.md](CONTRIBUTING.zh-CN.md)，了解如何：
- 提出新领域
- 建议新检查规则
- 改进翻译
- 分享示例页面
- 报告问题

## 许可证

MIT — 见 [LICENSE](LICENSE)。

## 致谢

灵感来自 [Andrej Karpathy 的 LLM Wiki 模式](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f)。

---

*为下一个世纪而建。由人类与 AI 共同维护。*
