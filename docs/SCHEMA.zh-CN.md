# Wiki 模式

> [English](SCHEMA.md) · [简体中文](SCHEMA.zh-CN.md) · [繁體中文](SCHEMA.zh-TW.md)

> 自生长 wiki 的约定、结构和规则。
> 最后修订：2026-06-14

## 领域

本 wiki 是一个覆盖 9 个生活领域的**个人终身知识库**。每个条目应能在几秒内通过以下方式找到：
1. 直接文件名查找
2. Wikilink 导航
3. 标签筛选
4. 全文搜索
5. （未来）通过本地 LLM 的语义 RAG

## 9 领域分类法

| 领域 | 主标签 | 子标签 | 内容 |
|---|---| `---` |---|
| 个人成长 | `self-growth` | `learning`, `philosophy`, `psychology`, `habits`, `productivity` | 自我成长、学习方法、心法、习惯系统 |
| 健康 | `health` | `fitness`, `nutrition`, `sleep`, `mental-health`, `medical` | 健身、饮食、睡眠、心理健康、病历 |
| 财务 | `finance` | `investing`, `tax`, `real-estate`, `insurance`, `crypto` | 投资、税务、买房、保险、加密货币 |
| 职业与事业 | `career` | `ai-services`, `sales`, `mgmt`, `legal`, `marketing`, `brand`, `company`, `product`, `product-strategy`, `content-creator`, `content-source`, `geo`, `seo`, `acquired` | 事业、业务、客户、报价、营销 |
| 人际关系 | `relationships` | `family`, `friends`, `networking`, `romance` | 家人、朋友、人脉、感情 |
| 爱好 | `hobbies` | `travel`, `food`, `music`, `photography`, `gaming`, `reading` | 旅行、饮食、音乐、摄影、游戏、阅读 |
| 科技与 AI | `tech` | `ai`, `software`, `hardware`, `automation`, `security`, `web`, `agent`, `ai-agent`, `llm`, `framework`, `architecture`, `configuration`, `prompt-engineering`, `verification`, `knowledge-representation`, `workflow`, `personal-assistant`, `personalisation`, `ux`, `open-source`, `comparison`, `landscape`, `hermes`, `hermes-skill`, `soul`, `knowledge-base`, `chinese`, `china`, `openai`, `tesla`, `person`, `founder`, `ai-researcher`, `karpathy`, `book`, `education` | AI、科技、软件、硬件、自动化、安全 |
| 人生事件 | `life-events` | `milestones`, `travel-log`, `decisions`, `memories`, `decision-making` | 重要时刻、旅行记录、重大决定、回忆 |
| 元 | `meta` | `quote`, `idea`, `prediction`, `observation`, `question`, `todo` | 想法、quote、预测、观察、待回答问题、待办 |

**规则**：页面上的每个标签都必须出现在此分类法中。需要新标签时，先在此添加，然后使用。

## 前置元数据规范

每个 wiki 页面必须以 YAML 前置元数据开头：

```yaml
---
title: 页面标题
created: YYYY-MM-DD
updated: YYYY-MM-DD
type: entity | concept | comparison | query | summary | life-event
tags: [from taxonomy]
sources: [raw/articles/source-name.md]

# === 终身 KB 特殊字段 ===
encountered_on: YYYY-MM-DD          # 第一次知道这个的时间
last_reflected_on: YYYY-MM-DD       # 上次思考这个的时间
emotional_context: [curious, excited, nostalgic, calm, ...]
situation: "自由文本 — 在哪里/何时/与谁"
sensitivity: public | private       # private 在备份中加密
importance: low | medium | high     # high 永不归档
confidence: low | medium | high     # 你目前的信任度
contested: true                     # 存在矛盾时设置
contradictions: [other-page-slug]
---
```

**字段指南**：
- `encountered_on` **最重要** — 何时进入你的人生
- `emotional_context` + `situation` — 保留学习的**体验**
- `sensitivity: private` — 健康/财务/感情，备份时加密
- `importance: high` — 改变人生的洞察，永不自动归档
- `confidence` — 你目前的信任水平

## 页面阈值

- **创建页面**：2+ 来源提及 OR 1 个来源的核心 OR 人生事件
- **添加到现有页面**：来源提及已有实体
- **不创建**：顺带提及、琐事、9 领域外
- **拆分**：超过 ~200 行
- **归档**：被取代 AND `importance` 为 `low`/`medium`（永不 `high`）

## 类型定义

| 类型 | 用途 | `示例` |
|---|---| `---` |
| **entity** | 人物、组织、产品、地点 | `entities/person.md` |
| **concept** | 思想、技术、方法 | `concepts/idea.md` |
| **comparison** | 对比分析 | `comparisons/x-vs-y.md` |
| **query** | 值得保留的实质性回答 | `queries/answer.md` |
| **summary** | 主题提炼 | `concepts/_summaries/x.md` |
| **life-event** | 个人里程碑 | `life-events/milestones/2026.md` |

## 更新策略

新信息与现有内容矛盾时：

1. **检查日期** — 较新的来源通常取代较旧的
2. **如果矛盾**，记录两种立场及日期、来源
3. **在前置元数据中标记**：
   ```yaml
   contested: true
   contradictions: [other-page-slug]
   ```
4. **在 lint 报告中标记**供审查
5. **引用过去的自己** — 改变主意时，保留你之前相信的内容

## 交叉链接规则

- 每个新页面必须有至少 **2 个出站 `[[wikilinks]]`**
- 更新现有页面以**反向链接**到新页面
- 这是成长中的 wiki 与孤立文件堆的区别

## Lint 规则（每周运行）

| 检查 | 严重度 | `动作` |
|---|---| `---` |
| 孤立页面（无入站链接） | 中 | `建议添加 2+ wikilink` |
| 失效 wikilink | 高 | `创建页面或删除链接` |
| 缺失前置元数据 | 高 | `添加必填字段` |
| 标签不在分类法中 | 高 | `加入 SCHEMA.md 或替换` |
| 内容陈旧（>180 天未更新） | 低 | `审查、更新或归档` |
| `contested: true` 页面 | 审查 | `人工审查队列` |
| `importance: high` 计数 | 元 | `应 < 总页面的 20%` |
| 页面 > 200 行 | 中 | `拆分为子主题` |
| 来源漂移（raw/ SHA 不匹配） | 低 | `重新摄取来源` |
| Log.md > 500 条 | 元 | `轮换为 `log-YYYY.md`` |

## 长期规则（50+ 年）

- **格式**：纯 markdown + YAML
- **无应用依赖**：`cat`、`vim`、`nano`、任何文本工具都能读取
- **无私有数据结构**：`.obsidian/` 配置不是真理之源
- **备份**：git + 云端 + 离线镜像
- **格式迁移**：如果 markdown 失效，一个迁移脚本提升到下一格式
- **约定漂移**：本 SCHEMA.md 是唯一真理之源

## 陷阱（不要做）

- ❌ 修改 `raw/` 下的文件 — 源不可变
- ❌ 为琐事创建页面 — 遵守页面阈值
- ❌ 创建孤立页面 — 每个页面需要 2+ wikilink
- ❌ 使用分类法外的标签 — 先加入 SCHEMA.md
- ❌ 跳过 `index.md` 和 `log.md` 更新 — 它们是导航骨干
- ❌ 单个来源的高重要性主张就采信
- ❌ 丢失上下文 — 始终记录 `emotional_context` 和 `situation`
- ❌ 删除页面 — 归档到 `_archive/`

---

_修订记录：_
- _2026-06-14 — 首次发布（三语版）_