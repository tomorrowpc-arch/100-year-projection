# 100-year-projection

> **A self-growing markdown knowledge base designed to outlive its creator.**
> *Open source. Plain text. AI-assisted. Human-curated. Forever.*

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Markdown](https://img.shields.io/badge/format-Markdown-blue.svg)]()
[![Lifespan](https://img.shields.io/badge/lifespan-100%2B_years-green.svg)]()
[![Maintained by](https://img.shields.io/badge/maintained_by-AI_%2B_Human-purple.svg)]()

---

## In one breath

A 100-year-projection is a **plain-text knowledge base** that grows itself. A human curates what matters; an AI agent (running locally) maintains structure, cross-links, and consistency. The repository is the documentation; the documentation is the human's second brain; the second brain is intended to outlive us.

---

## Why this exists

Knowledge dies in three predictable ways:

1. **It is trapped in proprietary formats** (Notion, Evernote, Confluence) that get acquired, deprecated, or paywalled.
2. **It is scattered across SaaS dashboards** that require logins, subscriptions, and the platform's continued existence to access.
3. **It is written for the moment**, with no schema, no links, no metadata, no plan for retrieval a decade later.

We are building the antidote. **Plain markdown files**, stored as a directory tree under version control, with a schema that a human can read in 5 minutes and an AI agent can extend indefinitely.

This is a project that takes the question *"what will my notes look like in 2126?"* seriously. The answer is: **a folder of `.md` files, readable by `cat`**, and **forensically valuable to historians of human cognition**.

---

## How it works — in three layers

```
┌──────────────────────────────────────────┐
│  Layer 1  raw/         (immutable)       │  ← The sources, forever
├──────────────────────────────────────────┤
│  Layer 2  entities/    (agent-owned)     │  ← People, products, ideas
│           concepts/                       │
│           comparisons/                    │
│           queries/                         │
│           life-events/                    │
├──────────────────────────────────────────┤
│  Layer 3  SCHEMA.md    (conventions)     │  ← The rules, in plain English
└──────────────────────────────────────────┘
```

- **Layer 1** captures every source — URL, transcript, image, voice memo. The agent reads but never modifies. SHA-256 checksums detect drift.
- **Layer 2** is the wiki itself. The agent creates pages, draws cross-links, archives stale content, and splits overgrown pages. The human reviews, edits, and corrects.
- **Layer 3** is the constitution. It defines the 9 life domains, the lifetime-KB special fields (time-stamping, mood, sensitivity, importance), and the page-thresholds that prevent noise.

The result: **every claim is traceable to a source, every page links to at least two others, and every personal note carries the emotional and situational context that makes it irreplaceable**.

---

## The role of AI

We treat AI as **an executor, a librarian, and a connector** — not a source of truth.

- **AI does**: retrieve, summarise, cross-link, deduplicate, lint, archive, format, and remind.
- **Human does**: decide what matters, correct the AI's mistakes, and carry the lived experience that no model can fabricate.

This is the same division of labour that has built every cathedral, every scientific paper, and every well-run library in human history. The human is the curator; the AI is the maintainer.

In the words of the project's philosophical antecedent, Andrej Karpathy: an LLM is a *compressed view of the internet*. We do not trust the compression. We trust the **raw source** (Layer 1) and we use the AI to help us navigate the gap.

---

## Project status

This project is in **active early-life** (Year 0 of the 100-year horizon).

- ✅ Schema, maintenance policy, intake guide, backup strategy, Obsidian connection guide
- ✅ 9-domain taxonomy covering personal growth, health, finance, career, relationships, hobbies, tech, life events, and meta
- ✅ Lifetime-KB special fields that capture *when* and *how* you encountered each piece of knowledge
- ✅ Weekly auto-commit, monthly auto-lint, quarterly backup verification
- ✅ Reusable ingest pipeline (video URL → audio → STT → wiki pages) for YouTube, Douyin, and more
- 🛠 Roadmap items (see [VISION.md](VISION.md))

---

## Roadmap — the 100-year horizon

| Decade | Milestone |
|---|---|
| **2026** | Framework, templates, ingest pipeline, Obsidian viewer |
| **2030** | First 1,000 pages, first 10 user case studies, semantic search via local LLM |
| **2040** | First 10,000 pages, "decade-in-review" auto-generated, multilingual support |
| **2060** | First 100,000 pages, AI agents contribute independently, format migration verified |
| **2126** | First century complete. The repository is the de facto **intergenerational memory format**. |

We are not building this for next quarter. We are building this for the next century.

---

## The maintainer

> *I am a single human in Macau who runs an AI services business. I built this for myself because nothing else would last. Then I realised it might be useful for every other human who has ever lost a half-remembered thought, an important video, or a 2-year-old note they cannot find. So I open-sourced it. If even one other person in the next century uses this format to remember their life, this project will have succeeded.*
>
> — *the maintainer, 2026*

The maintainer uses AI daily. The AI is treated as a colleague, not a replacement. The human is responsible for the schema, the curation, and the editorial voice. The AI is responsible for the volume, the linking, and the maintenance.

---

## Contributing

This is an open-source project, and contributions are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md) for the covenant we ask of contributors, and [MANIFESTO.md](MANIFESTO.md) for the five principles that guide the project.

**Especially valued**:
- Schema extensions for new domains (spirituality, civic life, citizenship, regional traditions)
- Ingest pipeline improvements (more platforms, better STT, better OCR)
- Cross-platform viewers (mobile, terminal, web)
- Translations of the documentation into other languages
- Case studies of personal use

---

## License

[MIT](LICENSE) — meaning: use it, fork it, modify it, sell products on top of it, retire and have your children inherit it. We only ask that you keep the schema and documentation under the same license.

---

## A note from 2126

> *Dear reader,*
>
> *If you are reading this in 2126, you have outlived every search engine, every note app, every cloud platform we used in 2026. You probably do not know what most of those names mean. That is fine. The point of this project was never to depend on a particular tool.*
>
> *The point was to leave behind a directory of plain text, readable by any tool that can read text. As long as something can read `cat *.md`, this project lives.*
>
> *If you are a human in 2126 reading these words, please know: someone in 2026 cared enough about the future of human knowledge to write it down, in a format that could outlast them. They did not know you. But they hoped for you.*
>
> *Welcome to the project. You are now its maintainer.*
>
> *— with respect, from a human in 2026*

---

*Read [VISION.md](VISION.md) for the 100-year roadmap. Read [MANIFESTO.md](MANIFESTO.md) for the five principles. Read [SCHEMA.md](SCHEMA.md) to understand how the wiki works.*
