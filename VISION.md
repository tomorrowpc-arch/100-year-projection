# VISION.md — the 100-year roadmap

> *We are not building this for next quarter. We are building this for the next century.*

## North star

**In 2126, a human opens this repository, runs `cat SCHEMA.md`, and understands how to use it — without any documentation other than what is in the repo.**

That is the bar. Everything else is in service of it.

## The five horizons

### 🌱 Horizon 1 — Seeds (2026 — 2030)

**Goal**: prove the framework. Reach 1,000 pages across 100+ users.

- [x] 2026: framework, schema, ingest pipeline, Obsidian viewer
- [ ] 2027: semantic search via local LLM, first 10 user case studies
- [ ] 2028: mobile viewer, multi-language support (中文, 日本語, Español)
- [ ] 2029: format migration v1 (verify all 2026 files still readable)
- [ ] 2030: 1,000 pages, 100+ users, 1,000+ commits

**Success metric**: 100 humans in 2030 can each answer "where did I first learn X?" with a single `grep -r` command against their personal fork.

### 🌿 Horizon 2 — Growth (2030 — 2040)

**Goal**: prove the longevity. Reach 10,000 pages. Survive 1 "platform death" event.

- [ ] 2031: AI agents contribute independently, with human audit
- [ ] 2032: "decade-in-review" auto-generated from log.md entries
- [ ] 2033: integration with personal LLM agents (Hermes, Open Interpreter, etc.)
- [ ] 2034: first 100,000 total commits across all forks
- [ ] 2035: **the first platform dies** — Notion, Evernote, or Roam is acquired and shut down. We document the migration stories.
- [ ] 2036 — 2040: 10,000 pages per active user, 1,000+ active users

**Success metric**: when a major note-taking platform dies in this decade, our users barely notice. They already have a backup of 5 years.

### 🌳 Horizon 3 — Maturity (2040 — 2060)

**Goal**: prove the format. Reach 100,000 pages. Survive a generational handoff.

- [ ] 2040: 100,000 total pages across all forks
- [ ] 2042: AI contributors outnumber human contributors
- [ ] 2045: first **second-generation user** — someone who inherited their parent's 100-year-projection as a child, and is now maintaining it as an adult
- [ ] 2050: 25-year retrospective. What worked, what didn't, what's next.
- [ ] 2055: format migration v2 (markdown → whatever's next, or markdown forever)
- [ ] 2060: 100,000 pages, 10,000+ users

**Success metric**: at least one second-generation maintainer is publicly using the framework, with no changes to the schema, and contributing improvements back.

### 🌲 Horizon 4 — Legacy (2060 — 2100)

**Goal**: prove the philosophy. Survive 50+ years. Become the default format for personal long-term knowledge.

- [ ] 2060 — 2070: the framework is taught in schools as "how to take notes for life"
- [ ] 2070: a university archives 100-year-projection repositories as primary sources for a sociology study of "how humans remembered in the 21st century"
- [ ] 2075: the 50-year retrospective. Lessons from half a century of open-source personal knowledge management.
- [ ] 2080: format migration v3. If markdown still exists, we celebrate. If it doesn't, the migration is uneventful.
- [ ] 2090: 1,000,000+ total pages, 100,000+ users
- [ ] 2100: **the century ends**. We write a letter to the 2126 maintainers, in plain text, archived forever.

**Success metric**: by 2100, "having a 100-year-projection" is a normal thing that educated people do, like having a passport or a will.

### 🌌 Horizon 5 — Beyond (2100 — 2126+)

**Goal**: pass the baton.

We do not plan this horizon in detail. The maintainer of 2026 will not be the maintainer of 2126. The AI of 2026 will not be the AI of 2126. The schema may evolve. The README may be rewritten in a language we do not speak.

What we commit to:
- **The project will still exist.** Either as this repo, or as a fork, or as a descendant.
- **The schema will still be readable.** The 2026 schema is documented; future schemas will be backward-compatible.
- **The philosophy will still hold.** Plain text. Human curator. Schema as constitution. Open forever.
- **The next maintainer will be welcomed.** When the 2126 maintainer takes over, they will inherit a healthy project, a clear README, and a community of users.

That is the only thing we can promise.

---

## Risk register

What could go wrong, and how we mitigate:

| Risk | Mitigation |
|---|---|
| **Markdown is replaced by a new format** | 5-year format migration tests; the schema is portable |
| **Git is no longer the dominant VCS** | Plain text + filesystem is the actual source of truth; git is optional |
| **AI becomes too expensive** | Local LLMs (Llama, Qwen, Mistral) are open-source; the project does not require any specific API |
| **The maintainer dies or becomes unable to continue** | 3-deep maintainer succession plan; archive policy; public handoff document |
| **A government or corporation tries to suppress the project** | MIT license is irrevocable; mirrors in multiple jurisdictions; encryption for sensitive content |
| **The project fragments into incompatible forks** | `SCHEMA.md` is the constitution; forks must remain backward-compatible to be called "100-year-projection" |
| **The repository becomes so large it is unmanageable** | Archive policy, importance-based TTL, per-user forks (not one shared repo) |

---

## What you can do today

You are reading this in 2026. The horizons are aspirational. Here is what is actionable:

1. **Use the framework.** Set up `~/wiki/` in 10 minutes. Start capturing what you learn.
2. **Find one AI workflow that helps you.** Ingest pipeline, semantic search, auto-lint — pick one.
3. **Back up your wiki.** Git + cloud + external. Triple-layer, as the manifesto says.
4. **Tell one other human.** A friend, a colleague, a stranger on the internet. If they find it useful, great. If not, that's fine too.
5. **Write a case study.** What did you put in? What surprised you? What will you do differently?

That's it. The 100-year frame doesn't require you to do anything dramatic. It requires you to do the small things, consistently, for a long time.

Welcome to the project.
