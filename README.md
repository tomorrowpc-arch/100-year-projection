# 100-Year Projection

[![Pages](https://github.com/tomorrowpc-arch/100-year-projection/actions/workflows/pages.yml/badge.svg)](https://tomorrowpc-arch.github.io/100-year-projection/)
[![Lint](https://github.com/tomorrowpc-arch/100-year-projection/actions/workflows/lint.yml/badge.svg)](https://github.com/tomorrowpc-arch/100-year-projection/actions/workflows/lint.yml)

> [English](README.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

---

> ## An AI-assisted open knowledge system for long-horizon thinking.

**100-Year Projection** is an open-source knowledge infrastructure project designed to collect, organize, review, and preserve signals that may shape the next 100 years.

This project explores how AI can help maintain public knowledge systems: assisting with ingestion, summarization, taxonomy management, cross-linking, consistency checks, and long-term maintenance.

The goal is not to predict the future with certainty. The goal is to build a **transparent, extensible, and community-maintained framework** that helps humans think better about the future.

> **AI helps maintain the system. Humans remain responsible for judgment, ethics, and meaning.**

---

## What you actually do

You talk to an AI agent. The agent maintains the wiki. Three commands are the entire interface:

| You say | The agent does |
|---|---|
| `ingest <url \| file \| transcript>` | Saves the source to `raw/` (immutable), then derives the pages it deserves and cross-links them |
| `do I know about X?` | Searches `index.md` → `MOC.md` → page content, then answers — writing nothing unless asked |
| `new idea: <thought>` | Files a spontaneous thought into `concepts/`, `meta/` or `life-events/` |

A real session looks like this:

```
you> ingest https://example.com/urban-forecasting
     ✓ raw/articles/2026-12-11-urban-forecasting.md
     ✓ 3 concepts created, 1 entity updated, 7 cross-links added
     ✓ index.md and log.md updated

you> do I know about anything on transit-induced city growth?
     ↳ recalls 2 pages, answers from them, writes nothing

you> new idea: a city that spends 1% of its transport budget on walking
     ✓ concepts/transit-budget-as-growth-lever.md
```

Everything the agent writes is plain markdown — open it in `vim`, edit it, delete it. The agent proposes; you decide.

[Why 100 years?](#why-100-years) · [What you actually do](#what-you-actually-do) · [Philosophy](#philosophy) · [Quick Start](#quick-start) · [Architecture](#architecture) · [Contributing](CONTRIBUTING.md) · [License](LICENSE)

---

## Why 100 years?

Most software has a half-life of 5–10 years. Most knowledge work has a half-life of 20. A knowledge base designed to **last a century** must therefore be:

- **Format-stable** — pure markdown, plain text, no proprietary formats
- **Vendor-agnostic** — works in `cat`, `vim`, `nano`, anything text-based
- **Self-maintaining** — AI agents assist the human curator over time
- **Community-extensible** — anyone can fork, improve, and merge back
- **Backup-redundant** — git + cloud + offline mirror, never one source of truth

A wiki file written today should still be readable — and useful — in **2126**.

## Philosophy

### The Compounding Effect
One well-ingested source → 5–15 wiki pages auto-generated → 1+ new entities, 2+ new concepts, 3+ cross-links, 1+ log entry. Over years, the wiki grows faster than any single human could maintain.

### The Division of Labor

| | Human | AI |
|---|---|---|
| **Curation** | Selects sources, judges importance | — |
| **Direction** | Sets goals, asks questions | — |
| **Ingestion** | Approves | Extracts, summarises |
| **Cross-linking** | Reviews | Suggests, drafts |
| **Taxonomy** | Defines | Maintains, flags drift |
| **Consistency** | Final arbiter | Detects conflicts |
| **Archival** | Final arbiter | Suggests candidates |

### The 8 Self-Grow Rules
See [docs/SCHEMA.md](docs/SCHEMA.md) for the full ruleset:

1. **Ingest trigger** — sources → `raw/`
2. **Page threshold** — 2+ sources OR central to 1
3. **Cross-link** — every page needs 2+ outbound `[[wikilinks]]`
4. **Tag taxonomy** — locked in [docs/SCHEMA.md](docs/SCHEMA.md)
5. **Update policy** — note both positions, mark `contested: true`
6. **Frontmatter** — required for every page
7. **Page size** — 200 lines max, split if longer
8. **Lint** — weekly health check

## Quick Start

```bash
# 1. Clone the framework
git clone https://github.com/tomorrowpc-arch/100-year-projection.git
cd 100-year-projection

# 2. Initialize your personal wiki
mkdir -p ~/wiki/{raw/{articles,papers,transcripts,assets,videos},entities,concepts,comparisons,queries,life-events/{milestones,people},_meta,_archive,.cron}
cp -r docs/* ~/wiki/
cp -r templates/* ~/wiki/

# 3. Customise ~/wiki/SCHEMA.md for your domain
#    (step 2 copies docs/* into ~/wiki/, so SCHEMA.md lands at the wiki root)

# 4. Ingest your first source — see docs/INTAKE_GUIDE.md

# 5. Watch your wiki grow.
```

### About the pages in `entities/` and `concepts/`

This repository is the **framework**, but it also ships a small **worked example**
so you can see the system running rather than only reading about it. The pages in
`entities/` and `concepts/` are that example: real pages, in the real format,
with real cross-links. They show what the output of `ingest` looks like and how a
maintained wiki references itself. They are a demonstration of the format, not
the project's own research. The framework itself is the [schema](docs/SCHEMA.md),
the [intake guide](docs/INTAKE_GUIDE.md), the [lint and snapshot jobs](.cron/),
and the [worked sample wiki](examples/sample-wiki/).

## Architecture

```
~/wiki/
├── docs/SCHEMA.md       ← rules, taxonomy, lifetime-KB special fields
├── index.md             ← sectioned catalog
├── log.md               ← chronological action log
├── raw/                 ← Layer 1: immutable sources
│   ├── articles/
│   ├── papers/
│   ├── transcripts/
│   ├── assets/
│   └── videos/
├── entities/            ← Layer 2: people, orgs, products, places
├── concepts/            ← Layer 2: ideas, techniques, methods
├── comparisons/         ← Layer 2: side-by-side analyses
├── queries/             ← Layer 2: substantial answers
├── life-events/         ← Layer 2: personal milestones
│   ├── milestones/
│   └── people/
├── _meta/               ← MOCs, topic maps
└── _archive/            ← superseded pages
```

See [docs/SCHEMA.md](docs/SCHEMA.md) for the full architecture and self-grow rules.

## Repository Structure

This repository contains the **framework only** — no personal content.

```
100-year-projection/
├── README.md                  ← this file (English)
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

### Building the static site

`docs-site/` is generated from the markdown by `scripts/build-site.py`. It has no
third-party dependencies, so it runs anywhere Python 3 does:

```bash
python3 scripts/build-site.py           # rebuild docs-site/
python3 scripts/build-site.py --check   # report drift without writing
```

The script rewrites every relative markdown link to its `.html` target and
resolves `[[wikilinks]]` to real links when the target page exists. GitHub
Actions rebuilds the site on every push and fails the build if the committed
`docs-site/` no longer matches the sources.

## Examples

- [examples/entities/example-person.md](examples/entities/example-person.md) — a well-formed entity page
- [examples/entities/example-product.md](examples/entities/example-product.md) — a product entity page
- [examples/concepts/example-idea.md](examples/concepts/example-idea.md) — a concept page
- [examples/workflows/example-setup.md](examples/workflows/example-setup.md) — a real setup walk-through

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for how to:
- Propose a new domain
- Suggest new lint rules
- Improve translations
- Share example pages
- Report issues

## License

MIT — see [LICENSE](LICENSE).

## Acknowledgments

Inspired by [Andrej Karpathy's LLM Wiki pattern](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f).

---

*Built for the next century. Maintained by humans and AI together.*
