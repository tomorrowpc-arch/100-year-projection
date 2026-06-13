# SCHEMA — 100-Year Projection

[English](SCHEMA.md) | [简体中文](SCHEMA.zh-CN.md) | [繁體中文](SCHEMA.zh-TW.md)

> 自生长 Wiki 的规约、结构与规则。
> 最后修订：2026-06-14

## 领域

**本 Wiki 是一个覆盖 9 大生活领域的个人终身知识库。**

目标是 **recall（回忆）** —— 永远不再丢失任何知识、视频、想法或人生事件。
每个条目应能在几秒内通过以下方式检索到：
1. 直接文件名查找
2. Wikilink 导航
3. 标签筛选
4. 全文搜索
5. （未来）通过本地 LLM 的语义 RAG

## 领域分类法（9 大生活领域）

Wiki 围绕 9 大生活领域组织。每个页面 MUST 至少带一个领域标签。

| 领域 | 主标签 | 子标签 | 内容范围 |
|---|---|---|---|
| **个人成长** | `self-growth` | learning, philosophy, psychology, habits, productivity | 自我提升、学习方法、心智模型、习惯系统、生产力 |
| **健康** | `health` | fitness, nutrition, sleep, mental-health, medical | 健身、饮食、睡眠、心理健康、医疗记录 |
| **财务** | `finance` | investing, tax, real-estate, insurance, crypto | 投资、税务、房产、保险、加密货币 |
| **事业与商业** | `career` | ai-services, sales, mgmt, legal, marketing | 工作、副业、客户、报价、市场 |
| **人际关系** | `relationships` | family, friends, networking, romance | 家人、朋友、人脉、感情 |
| **爱好** | `hobbies` | travel, food, music, photography, gaming, reading | 旅行、美食、音乐、摄影、游戏、阅读 |
| **科技与 AI** | `tech` | ai, software, hardware, automation, security, web | AI、科技、软件、硬件、自动化、安全 |
| **人生事件** | `life-events` | milestones, travel-log, decisions, memories | 重要时刻、旅行记录、重大决定、回忆 |
| **元** | `meta` | quote, idea, prediction, observation, question, todo | 想法、引言、预测、观察、待回答问题、待办 |

**规则**：页面上的每个标签必须出现在此分类法中。如需新标签，请**先**添加到此表，**然后**使用。这可以防止标签在数十年间蔓延失控。

## Frontmatter 规范

每个 Wiki 页面 MUST 以 YAML frontmatter 开头：

```yaml
---
title: 页面标题
created: YYYY-MM-DD
updated: YYYY-MM-DD
type: entity | concept | comparison | query | summary | life-event
tags: [from taxonomy]
sources: [raw/articles/source-name.md]

# === 终身知识库特殊字段 ===
encountered_on: YYYY-MM-DD          # 你第一次知道这件事的时间
last_reflected_on: YYYY-MM-DD       # 你最近一次反思它的时间
emotional_context: [curious, excited, nostalgic, calm, ...]   # 当时的心情
situation: "自由文本 — 何时何地与何人"                          # 回忆上下文
sensitivity: public | private       # private = 备份时加密
importance: low | medium | high     # high = 永不归档
confidence: low | medium | high     # 该主张有多受支持
contested: true                     # 当存在矛盾时设置
contradictions: [other-page-slug]
---
```

**字段指南**：
- `encountered_on` *最重要* —— 它告诉未来的你，这个知识何时进入你的生命
- `emotional_context` + `situation` —— 保留学习的*体验*，而非仅内容
- `sensitivity: private` —— 健康/财务/感情类项目，备份时加密
- `importance: high` —— 改变人生的洞见，永不自动归档
- `confidence` —— 你当前的信任度，不是事实核查器
- `contested` —— 诚实标记；未来的你可以解决

## 页面阈值（避免噪音）

- **创建页面** 当：
  - 某 entity/concept 在 2+ 来源中出现，**或**
  - 在单个来源中是核心主题，**或**
  - 是人生事件/里程碑（始终创建）
- **添加到现有页面** 当：
  - 某来源提及已有页面的 entity
- **不要创建页面** 当：
  - 单一来源的顺带提及
  - 琐事
  - 9 大领域之外的内容
- **拆分页面** 当超过 ~200 行
- **归档页面** 当：
  - 内容已被完全取代（移至 `_archive/`）
  - **且** `importance` 为 `low` 或 `medium`
  - `importance: high` 页面**永不**自动归档

## 类型定义

| 类型 | 用途 | 示例 |
|---|---|---|
| **entity** | 人物、组织、产品、地点 | `entities/andrej-karpathy.md` |
| **concept** | 概念、技巧、方法 | `concepts/small-brand-positioning.md` |
| **comparison** | 并排对比分析 | `comparisons/obsidian-vs-logseq.md` |
| **query** | 值得保留的实质性回答 | `queries/best-llm-for-coding-2026.md` |
| **summary** | 主题的精炼概述 | `concepts/_summaries/cold-showers-meta-analysis.md` |
| **life-event** | 个人里程碑 | `life-events/milestones/2026-osaka-trip.md` |

## 更新政策

当新信息与现有内容矛盾时：

1. **检查日期** —— 较新的来源通常取代较旧的
2. **如果真正矛盾**，记录**两种**立场及其日期和来源
3. **在 frontmatter 中标记**：
   ```yaml
   contested: true
   contradictions: [other-page-slug]
   ```
4. **在 lint 报告中标记** 待审查 —— 不要静默覆盖
5. **引用你过去的自己** —— 当你改变想法时，保留你之前相信的内容。你的演化就是数据。

## 交叉链接规则

- 每个新页面 MUST 至少有 **2 个出向 `[[wikilinks]]`**
- 更新现有页面以**反向链接**到新页面
- 这是 Wiki 不断增长与一堆孤立文件之间的区别
- Obsidian 的反向链接功能使其可见 —— Wiki 自描述其结构

## Lint 规则（每周通过 cron 运行）

| 检查 | 严重程度 | 动作 |
|---|---|---|
| 孤立页面（无入向链接） | 中 | 建议添加 2+ wikilinks |
| 断链 | 高 | 创建页面或删除链接 |
| 缺失 frontmatter | 高 | 添加必填字段 |
| 标签不在分类法中 | 高 | 添加到 SCHEMA.md 或替换 |
| 内容过时（>180 天未更新） | 低 | 审查并更新或归档 |
| `contested: true` 页面 | 审查 | 人工审查队列 |
| `importance: high` 数量 | 元 | 应 < 总页面的 20% |
| 页面 > 200 行 | 中 | 拆分为子主题 |
| 源漂移（raw/ SHA 不匹配） | 低 | 重新摄取源 |
| Log.md > 500 条 | 元 | 轮换至 `log-YYYY.md` |

## 长期性规则（50-100 年尺度）

本 Wiki 必须在 2076、2126 年及以后仍可读。

- **格式**：纯 markdown + YAML。无私有格式。Wiki 页面中无二进制 blob（视频/PDF 存于 `raw/`，仅元数据在 Wiki 中）。
- **无应用依赖**：可在 `cat`、`vim`、`nano` 或任何基于文本的工具中工作。
- **无私有数据结构**：Obsidian 的 `.obsidian/` 配置**不是**真实源 —— Wiki 文件夹才是。
- **备份**：OneDrive 加密镜像 + git 历史 + （可选）外部 HDD。
- **格式迁移**：如果 markdown 有一天过时（极不可能），一个迁移脚本即可将内容迁移至任何新格式。
- **规约漂移**：本 SCHEMA.md 是单一真实源。先更新它，再更新 Wiki。

## 陷阱（不要做）

- ❌ **绝不修改 `raw/` 中的文件** —— 源不可变。更正放在 Wiki 页面中。
- ❌ **绝不为琐事创建页面** —— 遵守页面阈值。
- ❌ **绝不创建孤立页面** —— 每个页面需要 2+ wikilinks。
- ❌ **绝不使用分类法之外的标签** —— 先添加到 SCHEMA.md。
- ❌ **绝不跳过 `index.md` 和 `log.md` 更新** —— 它们是导航的骨干。
- ❌ **绝不以单一来源支持高重要性主张** —— 设置 `confidence: low/medium` 并寻求佐证。
- ❌ **绝不丢失上下文** —— 始终捕获 `emotional_context` 和 `situation`。这些无可替代。
- ❌ **绝不删除页面** —— 归档到 `_archive/`。即使是错误的页面也是历史。

---

_修订记录：_
- _2026-06-14 — 首次创建。9 大领域分类法。4 条终身知识库特殊规则。_
