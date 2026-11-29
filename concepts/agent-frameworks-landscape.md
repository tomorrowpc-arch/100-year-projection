---
title: Agent Frameworks Landscape (AI Native vs Software Engineering Agents)
created: 2026-06-15
updated: 2026-11-29
type: concept
tags: [tech, ai, agent, framework, landscape]
sources: [raw/articles/2026-06-15-github-hello-agents-readme.md]
importance: high
confidence: high
encountered_on: 2026-06-15
emotional_context: [clarified, validated]
situation: Hello-Agents book crystallised the two-camps framing
---

# Agent Frameworks Landscape (AI Native vs Software Engineering Agents)

## The two camps (per [Hello-Agents (Datawhale Agent Book)](../entities/hello-agents.md))

| | **Software Engineering Agents** | **AI Native Agents** |
|---|---|---|
| **Examples** | Dify, Coze, n8n, Flowise | AutoGen, AgentScope, LangGraph, custom |
| **Paradigm** | Flow-driven development, LLM as backend | Truly AI-driven, agent as first-class citizen |
| **Strength** | Visual workflows, low-code, easy to start | Flexible, novel-situation handling, emergent behaviour |
| **Weakness** | Limited to predefined flows | Harder to debug, more complex, higher cost |
| **Best for** | Standard business workflows, automation | Research, creative, complex multi-step tasks |
| **Build effort** | Low (drag-and-drop) | High (custom code) |

The Hello-Agents book **explicitly focuses on AI Native Agents** (not flow-driven).

## The full landscape (per the book + the wiki owner's view)

### Tier 1: Low-code platforms (Software Engineering Agents)
- **Dify** — open-source LLM app platform, visual workflows
- **Coze** — ByteDance's agent platform
- **n8n** — workflow automation with AI integrations
- **Flowise** — Dify-like but JS-based

### Tier 2: Code frameworks (AI Native Agents)
- **AutoGen** (Microsoft) — multi-agent conversation framework
- **AgentScope** (Alibaba) — production-grade agent framework
- **LangGraph** (LangChain) — graph-based agent workflows
- **CrewAI** — role-based multi-agent
- **HelloAgents** (jjyaoao) — OpenAI-native minimal agent framework (companion to Hello-Agents book)

### Tier 3: Open-ended agents
- **Hermes Agent** — general-purpose AI agent with skills, MCP, kanban
- **Open Interpreter** — code execution for any LLM
- **Devin** — autonomous SWE agent
- **OpenClaw** — wiki owner's flagship product (local-first AI agent)

### Tier 3.5: Agent-as-Researcher（2026 新增一類）
- **karpathy/autoresearch**（2026-03-06）— AI agents 自動跑單 GPU 訓練實驗
- **karpathy/nanochat**（2025-10）— 最小可駁 LLM 訓練 harness，agent 個 harness

呢類唔係「畀 agent 幫你做任務」，而係**畀 agent 幫你做研究**。同 [[andrej-karpathy]] 同 [[llm-wiki]] 嘅 self-growing 思路同源，但推力高咗一個層級。

### Tier 4: Conversational AI (not really "agents" but related)
- **ChatGPT, Claude, Gemini** — chat-based, no persistent agency
- **Cursor, Copilot** — IDE-bound agent variants

## How to choose

| Need | Choose |
|---|---|
| Build a customer service chatbot quickly | Tier 1 (Dify/Coze) |
| Build a custom agent with novel behaviour | Tier 2 (AutoGen/HelloAgents) |
| Build a personal AI assistant that knows your workflow | Tier 3 (Hermes/OpenClaw) |
| Just want to chat better with AI | Tier 4 |

## Wiki owner's stance
- [[OpenClaw]] is in Tier 3 — local-first, persistent, knows the user's workflow
- This wiki ([[LLM Wiki]]) is the long-term memory complement to OpenClaw's agent loop
- Cross-link: see [[hermes-personalisation]] for the SOUL.md pattern

## 2026-11-27 複核：Hermes 已經係 multi-agent runtime
書裡嘅分類仍然係最好嘅框架，但要加一句現況：**Hermes 唔再係 Tier 3 嘅單一 agent，而係一個 multi-agent runtime** — 每個 profile 有獨立 SOUL.md / Skills / memory / cron / Feishu bot，同 profile 之間靠共享知識層（wiki）協作。呢個「一個框架 × 多個身份」嘅架構係書裡冇講嘅延伸。詳見 [[hermes-agent]]。

## Related
- [[hello-agents]] — the reference textbook
- [[OpenClaw]] — wiki owner's product
- [[hermes-personalisation]] — how to make any agent feel personal
- [[hermes-agent]] — Hermes 本身（multi-profile runtime）
- [[andrej-karpathy]] — nanochat / autoresearch（Tier 3.5 嘅源頭）
- [[LLM Wiki]] — the memory pattern
