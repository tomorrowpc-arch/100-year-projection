# 100-Year Projection

> **An AI-assisted open knowledge system for long-horizon thinking.**

🌐 [English](README.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)

---

## What is 100-Year Projection?

**100-Year Projection** is an open-source knowledge infrastructure project designed to **collect, organize, review, and preserve signals that may shape the next 100 years**.

It is a *living, self-growing, machine-assisted knowledge base* — not a static wiki, not a forum, not a personal blog. The project explores a specific question:

> *How can AI help maintain a public, durable knowledge system that remains useful across generations?*

---

## The Vision

The 21st century presents humanity with compounding complexity — climate, AI, biotechnology, geopolitics, energy transitions, civilisational-scale risks. To think responsibly about the next century, we need to think in **signals**, not headlines; in **trajectories**, not events; in **decades**, not news cycles.

**100-Year Projection** is a serious attempt to build the infrastructure for that kind of thinking — a corpus of human knowledge, continuously curated, designed to outlive any one tool, organisation, or generation.

---

## The Role of AI

This project treats AI not as an oracle, but as a **maintenance partner** for a human-curated knowledge system. Specifically, AI assists with:

- **Ingestion** — extracting entities, concepts, and structure from raw sources (articles, videos, papers, interviews)
- **Summarization** — compressing long-form content into navigable summaries
- **Taxonomy management** — suggesting tags, cross-links, and consistency checks against the schema
- **Cross-linking** — building a navigable knowledge graph from isolated facts
- **Consistency checks** — flagging contradictions, stale claims, and outdated context
- **Long-term maintenance** — running scheduled lint, prune, and archival jobs

> **AI helps maintain the system. Humans remain responsible for judgment, ethics, and meaning.**

---

## Architecture

The project ships a **plain-text-first** knowledge graph:

```
100-year-projection/
├── README.md                # this file
├── CONTRIBUTING.md          # how to contribute
├── CODE_OF_CONDUCT.md       # community norms
├── LICENSE                  # MIT
├── docs/
│   ├── SCHEMA.md            # domain taxonomy + 8 self-grow rules
│   ├── INTAKE_GUIDE.md      # 7 ways to ingest sources
│   ├── MAINTENANCE.md       # lint + prune policy
│   ├── BACKUP.md            # git + rclone + OneDrive
│   └── OBSIDIAN_SETUP.md    # connect Obsidian as a viewer
├── MOC.md                   # map of content (auto-populated)
├── index.md                 # page catalog (auto-populated)
├── log.md                   # chronological action log
├── entities/                # people, organisations, products, places
├── concepts/                # ideas, methods, frameworks
├── comparisons/             # side-by-side analyses
├── queries/                 # substantial answers
├── life-events/             # milestones, decisions, memories
│   ├── milestones/
│   └── people/
├── _meta/                   # maps of content
├── _archive/                # archived pages (never deleted)
├── raw/                     # immutable source material
│   ├── articles/
│   ├── papers/
│   ├── transcripts/
│   ├── assets/
│   └── videos/
├── .cron/                   # scheduled maintenance scripts
└── scripts/                 # one-shot tools (ingest, etc.)
```

The whole thing is **plain markdown + YAML frontmatter**. No databases, no proprietary formats, no SaaS lock-in. Readable in `cat`, `vim`, `nano`, or any text editor for the next 100 years.

---

## The Self-Growing Mechanism

Unlike static wikis, every ingested source triggers **5-15 cross-linked pages** automatically. The compounding effect means the knowledge graph grows *denser* with use, not sparser.

The 8 self-grow rules are documented in [docs/SCHEMA.md](docs/SCHEMA.md). The short version:

1. **Ingest trigger** — send any source to the AI agent
2. **Page threshold** — only create pages for entities in 2+ sources
3. **Cross-link** — every new page links to 2+ existing pages
4. **Tag taxonomy** — all tags come from a defined taxonomy
5. **Update policy** — contradictions are flagged, not silently overwritten
6. **Frontmatter** — every page has metadata for search and stale detection
7. **Page size** — pages > 200 lines are split into sub-topics
8. **Lint** — weekly scheduled health checks

---

## Longevity by Design

This is a 100-year project. The architecture reflects that:

- **Plain text forever** — markdown + YAML, readable in 2076 and beyond
- **No vendor lock-in** — git + rclone + any cloud; you can move providers anytime
- **Multi-redundant backup** — local git + OneDrive + (optional) offline HDD
- **Format migration path** — if markdown ever becomes obsolete (extremely unlikely), one script can lift the content
- **Convention drift** — `docs/SCHEMA.md` is the single source of truth for taxonomy and rules

---

## What 100-Year Projection is NOT

- ❌ Not a forecasting tool (we don't claim to predict the future)
- ❌ Not a personal blog or content farm
- ❌ Not a single-author opinion project
- ❌ Not a SaaS product
- ❌ Not a replacement for human judgment

---

## Who is this for?

- **Researchers, futurists, and policy analysts** who need durable reference material
- **Engineers and founders** thinking about long-horizon technology bets
- **Educators** building curricula that span decades
- **Communities and institutions** that need to preserve institutional knowledge
- **Anyone** who has ever lost a brilliant idea, a useful link, or a meaningful insight because the tool they stored it in shut down

---

## Contributing

We welcome contributions of:

- **New domains** — add to the taxonomy in `docs/SCHEMA.md` first, then use them
- **Ingested sources** — articles, papers, videos, interviews (via PR or issue)
- **Tooling** — better ingest scripts, lint rules, viewer integrations
- **Translations** — see [CONTRIBUTING.md](CONTRIBUTING.md) for the i18n workflow
- **Discussion** — open issues to debate taxonomy, scope, or approach

See [CONTRIBUTING.md](CONTRIBUTING.md) for the full guide and [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) for community norms.

---

## License

MIT — see [LICENSE](LICENSE). Use it, fork it, build on it, ship it. Just preserve the attribution.

---

## Acknowledgments

- **Andrej Karpathy** — for the original [LLM Wiki pattern](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f) that this project adapts
- **The open-source knowledge-management community** — Zettelkasten, Evergreen Notes, PARA, Johnny Decimal — for decades of prior art
- **All contributors** — see the contributors tab

---

*This README is in English. For other languages: [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)*

*Last revised: 2026-06-14*
