# Contributing to 100-Year Projection

> **Help us build a knowledge system that lasts a century.**

🌐 [English](CONTRIBUTING.md) · [简体中文](CONTRIBUTING.zh-CN.md) · [繁體中文](CONTRIBUTING.zh-TW.md)

---

## Welcome

100-Year Projection is an open-source project that depends on **community curation** to stay healthy. We welcome contributions of all kinds — code, content, taxonomy, translation, design, and discussion.

This document is the **canonical guide** for contributing. If something is unclear, open an issue — the answer you seek is probably the answer others seek too.

---

## Code of Conduct

All participants are expected to follow [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md). In short: be respectful, assume good faith, and focus on the work.

---

## How to Contribute

### 1. **Suggest a new domain or tag** (lowest barrier)

If you think a knowledge area is missing from our taxonomy:

1. Open an issue titled `taxonomy: add <name>`.
2. Explain the domain, the kinds of entities it covers, and 3-5 example page names.
3. Tag it `taxonomy`. A maintainer will review within 1 week.

If accepted, edit `docs/SCHEMA.md` in your PR — add the domain to the table and define 5-10 sub-tags. **Never** invent tags inline; always add to the taxonomy first.

### 2. **Submit a source for ingestion** (most common)

If you have an article, paper, video, or interview that fits the project's scope:

1. Open an issue titled `ingest: <short-title>`.
2. Paste the URL and a 1-2 sentence summary of why it matters.
3. Tag it `ingest`. A maintainer or AI agent will process it.

Sources are processed by the same AI-assisted pipeline that powers the project. You'll get a PR with:
- `raw/<type>/<date>-<slug>.md` — the immutable source
- 5-15 new entity / concept / query pages
- Updates to `MOC.md` and `index.md`

### 3. **Improve a page** (medium barrier)

If you spot an error, missing cross-link, or unclear explanation in an existing page:

1. Fork the repo and create a branch: `git checkout -b fix/<page-slug>`.
2. Edit the file. Respect the frontmatter schema.
3. Run `bash .cron/lint-weekly.sh` locally to verify no new lint errors.
4. Open a PR with a clear description of the change.

### 4. **Contribute tooling** (high barrier)

Tooling PRs are welcome and follow the standard fork-branch-PR pattern. Please:
- Match the existing style (bash + python, minimal dependencies).
- Update the relevant doc (`docs/INTAKE_GUIDE.md`, `docs/MAINTENANCE.md`).
- Add a test or example if practical.

### 5. **Translate** (always needed)

The project ships in **English** (primary), **Simplified Chinese**, and **Traditional Chinese**. To add a new language:

1. Open an issue titled `i18n: add <lang-code>`.
2. Translate the source files in this order:
   - `README.md` → `README.<lang-code>.md`
   - `CONTRIBUTING.md` → `CONTRIBUTING.<lang-code>.md`
   - `docs/SCHEMA.md` → `docs/SCHEMA.<lang-code>.md`
   - `docs/INTAKE_GUIDE.md` → `docs/INTAKE_GUIDE.<lang-code>.md`
3. Add the language switcher to all three READMEs:
   ```markdown
   🌐 [English](README.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [<Your Language>](README.<lang-code>.md)
   ```

Don't translate in parallel with other PRs — coordinate in the issue first to avoid conflicts.

---

## The 8 Self-Grow Rules (in short)

Every contribution must respect these rules — see [docs/SCHEMA.md](docs/SCHEMA.md) for the full version:

1. **Ingest trigger** — every source must be linked from `raw/`
2. **Page threshold** — only create pages for entities in 2+ sources
3. **Cross-link** — every new page links to 2+ existing pages
4. **Tag taxonomy** — never invent tags; add to `docs/SCHEMA.md` first
5. **Update policy** — flag contradictions, don't silently overwrite
6. **Frontmatter** — every page needs title, created, updated, type, tags, sources
7. **Page size** — pages > 200 lines should be split
8. **Lint** — `bash .cron/lint-weekly.sh` should pass clean

---

## The Frontmatter Schema (quick reference)

```yaml
---
title: Page Title
created: 2026-06-14
updated: 2026-06-14
type: entity | concept | comparison | query | summary | life-event
tags: [from taxonomy]
sources: [raw/articles/source-name.md]

# Optional lifetime fields:
encountered_on: YYYY-MM-DD          # when you first learned this
emotional_context: [curious, excited, ...]
situation: "free text — where/when/with-whom"
sensitivity: public | private
importance: low | medium | high
confidence: low | medium | high
contested: true
contradictions: [other-page-slug]
---
```

---

## Commit Message Style

```
<type>: <subject>

<body explaining what & why, not how>

<footer with ref>
```

Types: `feat`, `fix`, `docs`, `taxonomy`, `ingest`, `i18n`, `tooling`, `lint`, `prune`, `arch`.

Examples:
- `ingest: Karpathy LLM Wiki pattern (5 new pages)`
- `taxonomy: add 'civilisational-risk' domain`
- `i18n: add French translations of README and SCHEMA`
- `fix: broken [[LLM Wiki]] wikilink in GEO concept page`

---

## Pull Request Process

1. Ensure your branch is up to date with `main`.
2. Run `bash .cron/lint-weekly.sh` — should report 0 critical issues.
3. Fill out the PR template (auto-generated):
   - **What** does this PR do?
   - **Why** is this change needed?
   - **How** did you verify it?
   - **Screenshots** (if UI/viewer change)
4. Wait for review (usually 3-7 days).
5. Address feedback or explain why you're not.

---

## Release Process

We follow a 6-week release cadence:

- **v0.x.y** — schema in flux, expect breaking changes
- **v1.x** — schema stabilised, public API for tooling
- **v2.x+** — multi-vault, federated, multi-lingual schemas

Tags follow semver. We do not delete tags.

---

## Community

- **GitHub Issues** — bug reports, feature requests, taxonomy debates
- **GitHub Discussions** — open-ended questions, sharing uses, meet others
- **Pull Requests** — all code/content contributions

For security issues, see [SECURITY.md](SECURITY.md) (when published).

---

## Recognition

All contributors are listed in the contributors tab and acknowledged in release notes. Significant contributions earn a `co-author` credit in commit history.

---

*This CONTRIBUTING is in English. For other languages: [简体中文](CONTRIBUTING.zh-CN.md) · [繁體中文](CONTRIBUTING.zh-TW.md)*

*Last revised: 2026-06-14*
