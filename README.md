[English](README.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md)

# 100-Year Projection

> An AI-assisted open knowledge system for long-horizon thinking.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Markdown](https://img.shields.io/badge/format-Markdown-blue.svg)]()
[![AI-assisted](https://img.shields.io/badge/maintenance-AI--assisted-purple.svg)]()
[![Lifespan: 100%2B years](https://img.shields.io/badge/lifespan-100%2B_years-green.svg)]()
[![Trilingual](https://img.shields.io/badge/i18n-EN%20%C2%B7%20zh--CN%20%C2%B7%20zh--TW-orange.svg)]()

> *We do not predict the future. We build the framework for thinking about it.*

---

## Overview

**100-Year Projection** is an open-source knowledge infrastructure project designed to collect, organize, review, and preserve signals that may shape the next 100 years.

This project explores how AI can help maintain public knowledge systems: assisting with ingestion, summarization, taxonomy management, cross-linking, consistency checks, and long-term maintenance.

The goal is not to predict the future with certainty. The goal is to build a transparent, extensible, and community-maintained framework that helps humans think better about the future.

> **AI helps maintain the system. Humans remain responsible for judgment, ethics, and meaning.**

---

## Why 100 years?

Most knowledge systems are designed for the next quarter, the next product cycle, or the next funding round. **100-Year Projection** is designed to outlast its maintainers.

It is built on a simple premise: **if you cannot read the file in 50 years, the system has already failed.** Therefore:

- **Plain Markdown** — no proprietary formats, no database lock-in
- **Version-controlled** — every change is in git history, forever
- **AI-assisted** — the maintainer's long-term research partner, not a replacement
- **Community-owned** — open governance, transparent contribution, public roadmap
- **Lifespan-first** — designed to outlast the maintainers, the maintainers' institutions, and the underlying platforms

---

## Features

- **AI-assisted ingestion** — paste a URL, audio, image, or text; the system ingests, cross-links, and indexes
- **Compounding knowledge** — 1 source → 5-15 wiki pages, automatically cross-linked
- **Self-maintaining** — automated lint, prune, and weekly snapshots
- **Lifespan-first design** — plain text + git + OneDrive / multi-cloud backup
- **Trilingual** — English · 简体中文 · 繁體中文
- **Obsidian-compatible** — works as an Obsidian vault out of the box
- **Open governance** — public schema, public contribution guidelines, public roadmap
- **AI-agent friendly** — designed to be operated by humans *and* agents (Claude Code, Hermes, OpenClaw, etc.)

---

## Quick Start

```bash
# Clone the framework
git clone https://github.com/your-org/100-year-projection.git
cd 100-year-projection

# Option A: Start a fresh wiki from the framework
mkdir ~/my-wiki
cp -r entities/_TEMPLATE.md entities/
cp -r concepts/_TEMPLATE.md concepts/
cp docs/SCHEMA.md ~/my-wiki/SCHEMA.md
cd ~/my-wiki && git init

# Option B: Drop into an existing folder
cp -r 100-year-projection/{entities,concepts,.cron,scripts} ~/my-wiki/
cp 100-year-projection/docs/SCHEMA.md ~/my-wiki/
```

For a worked example, see [`examples/sample-wiki/`](examples/sample-wiki/).

---

## Documentation

| | English | 简体中文 | 繁體中文 |
|---|---|---|---|
| **Schema & rules** | [docs/SCHEMA.md](docs/SCHEMA.md) | [docs/SCHEMA.zh-CN.md](docs/SCHEMA.zh-CN.md) | [docs/SCHEMA.zh-TW.md](docs/SCHEMA.zh-TW.md) |
| **How to ingest sources** | [docs/INTAKE_GUIDE.md](docs/INTAKE_GUIDE.md) | [docs/INTAKE_GUIDE.zh-CN.md](docs/INTAKE_GUIDE.zh-CN.md) | [docs/INTAKE_GUIDE.zh-TW.md](docs/INTAKE_GUIDE.zh-TW.md) |
| **Daily operations** | [MAINTENANCE.md](MAINTENANCE.md) | — | — |
| **Backup strategy** | [BACKUP.md](BACKUP.md) | — | — |
| **Obsidian viewer** | [OBSIDIAN_SETUP.md](OBSIDIAN_SETUP.md) | — | — |

---

## Repository Structure

```
100-year-projection/
├── README.md, README.zh-CN.md, README.zh-TW.md
├── CONTRIBUTING.md (trilingual)
├── LICENSE (MIT)
├── docs/                                # canonical documentation
│   ├── SCHEMA.md (trilingual)           # the schema & rules
│   ├── INTAKE_GUIDE.md (trilingual)     # how to ingest
│   ├── MAINTENANCE.md                   # daily operations
│   ├── BACKUP.md                        # backup strategy
│   └── OBSIDIAN_SETUP.md                # Obsidian viewer
├── entities/_TEMPLATE.md                # entity page template
├── concepts/_TEMPLATE.md                # concept page template
├── examples/sample-wiki/                # worked example
├── .cron/                               # automated maintenance scripts
└── scripts/                             # one-shot utility scripts
```

---

## Contributing

We welcome contributions in all forms: bug reports, schema proposals, translations, examples, and case studies. Please read [CONTRIBUTING.md](CONTRIBUTING.md) first.

- **Code of conduct** — be kind, assume good faith, and ship
- **Translation policy** — trilingual (EN/zh-CN/zh-TW) maintained; community translations into other languages welcome
- **Schema changes** — please open an issue first for major taxonomy changes
- **Examples** — share your populated wikis in `examples/` (no personal data)

---

## Roadmap

- [x] Schema with 9-domain taxonomy + 4 lifetime-KB special fields
- [x] Trilingual README + docs (EN / zh-CN / zh-TW)
- [x] Automated lint + weekly snapshot scripts
- [x] Worked example (`examples/sample-wiki/`)
- [ ] GitHub Action for auto-lint on PR
- [ ] Multi-language support beyond EN / zh-CN / zh-TW
- [ ] First-class AI-agent integration (Claude Code, Hermes, OpenClaw)
- [ ] Public schema registry / versioned releases

---

## Maintainers

This project is maintained by an individual, not a company. The maintainer uses AI as a research partner to scaffold, write, and review contributions — but every public-facing decision is human.

We believe:
- Open knowledge is a public good
- AI should *augment* judgment, not replace it
- A 100-year artifact should be readable by a 100-year-old computer (i.e., a text editor)

---

## License

[MIT](LICENSE) — free for any use, including commercial. Attribution appreciated.

---

## Acknowledgments

This project stands on the shoulders of:

- **Andrej Karpathy** — the original 2025 "self-growing knowledge base" gist that inspired this schema
- **Niklas Luhmann** — the Zettelkasten method (1920s–1990s) that proved a single human could out-produce a research institute using only index cards and a good linking system
- **Tiago Forte** — *Building a Second Brain* (2022), for popularising the modern second-brain framing
- **The Wikipedia community** — a century-spanning open knowledge project that proved the model works at scale
- **The open-source movement** — for the licences, the norms, and the infrastructure we all stand on

Built with patience, for the next 100 years.
