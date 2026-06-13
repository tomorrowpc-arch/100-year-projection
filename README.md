# 100-Year Projection

[English](README.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md)

**An AI-assisted open knowledge system for long-horizon thinking.**

100-Year Projection is an open-source knowledge infrastructure project designed to **collect, organize, review, and preserve** signals that may shape the next 100 years.

This project explores how **AI can serve as a long-term research partner for the open-source maintainer** — assisting with ingestion, summarization, taxonomy management, cross-linking, consistency checks, and periodic pruning.

The goal is **not to predict the future with certainty**. The goal is to build a transparent, extensible, and community-maintained framework that helps humans think better about the future.

> **AI helps maintain the system. Humans remain responsible for judgment, ethics, and meaning.**

---

## Why 100 years?

Most software projects are designed for months or years. Most knowledge bases decay. Most AI demos are forgotten in a season.

100-Year Projection is built on a different premise: **the infrastructure should outlive any single tool, vendor, model, or generation**. A knowledge base written today should still be readable, maintainable, and meaningful in 2126.

We achieve this by:

- **Plain text forever** — Markdown + YAML. No proprietary formats, no databases, no app lock-in.
- **Local-first** — Files live on your disk, not in someone else's cloud.
- **AI-assisted, human-owned** — AI maintains the system; humans own the judgment.
- **Community-extensible** — Taxonomy, conventions, and tooling are open and forkable.
- **Long-term preserved** — Git, rclone, OneDrive, and 5-year format-migration checks.

## What's in this repository?

This is the **framework** — a starter kit for building your own 100-year knowledge base. It includes:

| Document | Purpose |
|---|---|
| [docs/SCHEMA](docs/SCHEMA.md) | 9-domain taxonomy · self-grow rules · lifetime-KB special fields |
| [docs/INTAKE_GUIDE](docs/INTAKE_GUIDE.md) | 7 ways to ingest sources (URL, video, audio, image, idea, ...) |
| [CONTRIBUTING](CONTRIBUTING.md) | How to extend the framework |
| [MAINTENANCE](MAINTENANCE.md) | Lint and prune policy |
| [BACKUP](BACKUP.md) | Git + rclone + OneDrive strategy |
| [OBSIDIAN_SETUP](OBSIDIAN_SETUP.md) | Connect Obsidian as a viewer |
| [MOC](MOC.md) / [index](index.md) | Navigation templates |
| `entities/` / `concepts/` | Page-type folders with frontmatter templates |
| `.cron/` | Auto-snapshot + auto-lint scripts |
| `scripts/` | Ingest helpers (audio → STT) |

**No personal content is included.** Drop this into a folder, follow `docs/INTAKE_GUIDE.md`, and start filling it with the things you want to remember for the next century.

## Quick start

```bash
# 1. Clone
git clone https://github.com/yourname/100-year-projection.git
cd 100-year-projection

# 2. Open docs/SCHEMA.md to understand the rules
# 3. Pick one of the 7 ingest methods in docs/INTAKE_GUIDE.md
# 4. Start writing — or let your AI agent ingest for you
```

## The role of AI

100-Year Projection is explicitly designed for **AI-maintained, human-curated** knowledge systems. The intended workflow:

- **Humans** decide what matters, what is true, what is ethical
- **AI** handles the mechanical work: transcription, summarization, cross-linking, de-duplication, lint
- **The wiki** is the shared artifact both work on

This division of labour is the project's core thesis: **AI is a long-term research partner for the open-source maintainer, not a replacement for human judgment.**

## Contributing

We welcome contributors who want to help maintain, extend, or critique this framework. See [CONTRIBUTING.md](CONTRIBUTING.md) for the full guide.

Areas where contributions are especially welcome:

- 🌍 **Translations** of `docs/SCHEMA.md` and `docs/INTAKE_GUIDE.md` into additional languages
- 🧪 **Lint rules** — additional health checks for the wiki
- 🛠 **Ingest pipelines** — new source types (PDF, podcast, Twitter thread, etc.)
- 📐 **Schema extensions** — new domains, new entity types, new field semantics

## Roadmap

- [x] **v0.1** — Core framework: schema, ingest, maintenance, backup
- [ ] **v0.2** — Multi-language full coverage (CN / EN / JA)
- [ ] **v0.3** — RAG layer: local LLM semantic search over the wiki
- [ ] **v0.4** — Federated discovery: cross-wiki link following
- [ ] **v1.0** — 5-year format-migration audit + first community fork

## License

**MIT** — see [LICENSE](LICENSE). Use it, fork it, build your own.

## Acknowledgements

Inspired by [Andrej Karpathy's 2025 LLM Wiki gist](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f) and the broader tradition of personal knowledge management — Zettelkasten, Memex, Second Brain.
