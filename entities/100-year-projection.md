---
title: 100-Year Projection
created: 2026-11-03
updated: 2026-11-29
type: entity
tags: [tech, open-source, knowledge-base, framework, llm]
sources: [https://github.com/tomorrowpc-arch/100-year-projection]
encountered_on: 2026-06-14
importance: high
---

# 100-Year Projection

**100-Year Projection** is an open-source knowledge infrastructure project — the framework extracted from a working personal wiki, published for public use. This page is part of the project's own worked example: it demonstrates the entity format rather than documenting a separate subject.

## What it is

> An AI-assisted open knowledge system for long-horizon thinking.

It collects, organises, reviews and preserves signals that may shape the next 100 years. The project explores how AI can help maintain public knowledge systems: ingestion, summarisation, taxonomy management, cross-linking, consistency checks and long-term maintenance.

**The goal is not to predict the future with certainty.** The goal is a transparent, extensible, community-maintained framework that helps humans think better about the future.

> AI helps maintain the system. Humans remain responsible for judgment, ethics, and meaning.

## Design constraints (why 100 years?)

Most software has a half-life of 5–10 years; most knowledge work, 20. A century-scale knowledge base must therefore be:

- **Format-stable** — pure markdown, plain text, no proprietary formats
- **Vendor-agnostic** — works in `cat`, `vim`, `nano`, anything text-based
- **Self-maintaining** — AI agents assist the human curator over time
- **Community-extensible** — anyone can fork, improve, merge back
- **Backup-redundant** — git + cloud + offline mirror, never one source of truth

## Location

`~/projects/100-year-projection/` — public repo, MIT-style LICENSE, contributing guides in EN / 简体中文 / 繁體中文.

## Related

- [[llm-wiki]] — the pattern this wiki follows; this project is its public form
- [[hermes-agent]] — the agent framework that extracted and maintains it
- `knowledge-base`
