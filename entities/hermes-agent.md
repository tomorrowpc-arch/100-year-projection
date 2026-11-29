---
title: Hermes Agent
created: 2026-06-14
updated: 2026-11-29
type: entity
tags: [tech, ai, agent, framework, hermes]
sources: [raw/articles/2026-06-14-wechat-hermes-template.md]
importance: high
confidence: high
encountered_on: 2026-05-25
last_reflected_on: 2026-06-14
emotional_context: [familiar, daily-tool]
situation: Daily-driver AI agent for the wiki owner; runs the entire personal assistant stack
---

# Hermes Agent

## What it is
**Hermes Agent** is the AI agent framework that runs the wiki owner's personal assistant stack. Built by [Nous Research](https://nousresearch.com).

- **Current version (2026-11-27)**: `v0.22.5+3370.g717447e.dirty` (build 2026.9.24, git install, commit `717447e`)
- **GitHub**: https://github.com/NousResearch/hermes-agent
- **Docs**: https://hermes-agent.nousresearch.com/docs
- **License**: MIT
- **CLI entry point**: `hermes`
- **Local repo**: `~/.hermes/hermes-agent/`

## Multi-profile topology

Hermes supports **multiple profiles**, each an isolated agent with its own
`memories/` (MEMORY.md + USER.md), `SOUL.md`, `skills/`, `cron/`, and `config.yaml`.
Profiles do **not** share memory with each other. A team of agents therefore
coordinates through shared knowledge — a wiki like this one — plus a registry
document that states who owns what.

This is the same mechanism described in [[hermes-personalisation]]: identity
(persona + collaboration rules) and durable knowledge are deliberately kept in
different places, so neither is lost when one is rewritten.

## What it does for a wiki operator

- **Chat surface**: a messaging gateway (e.g. Feishu, Telegram, Discord, Slack)
- **Cron jobs**: scheduled agent tasks — digests, reminders, periodic lint and snapshots
- **Browser tools**: navigate / snapshot / vision / console
- **Terminal**: full shell access
- **Skills ecosystem**: a large packaged skill library, loaded on demand
- **Memory**: persistent memory across sessions, injected as `MEMORY` and `USER PROFILE` blocks at session start
- **Web dashboard**: full admin panel

## Related
- [[knowledge-driven-content-pipeline]] — a content pipeline built on an agent + KB loop

## Model providers

Hermes is provider-agnostic: any OpenAI-compatible API can serve as the inference
backend, and a backup provider can be configured so a scheduled job survives a
rate limit or outage on the primary one.

