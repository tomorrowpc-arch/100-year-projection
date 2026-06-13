# Contributing to 100-Year Projection

[English](CONTRIBUTING.md) | [简体中文](CONTRIBUTING.zh-CN.md) | [繁體中文](CONTRIBUTING.zh-TW.md)

Thank you for your interest in making 100-Year Projection better. This project is a community-maintained knowledge framework, and every contribution matters.

## Code of conduct

By participating, you agree to abide by our [Code of Conduct](CODE_OF_CONDUCT.md). Be kind. Be patient. Be useful.

## How can I contribute?

There are several ways to help, listed in approximate order of impact:

### 1. 🌍 Translations (most needed)

The framework's two most important docs — `docs/SCHEMA.md` and `docs/INTAKE_GUIDE.md` — currently ship in English, Simplified Chinese, and Traditional Chinese. **Additional language coverage is the highest-leverage contribution.**

To add a new language:

1. Copy `docs/SCHEMA.md` to `docs/SCHEMA.{lang}.md`
2. Add the language switcher to the top:
   ```markdown
   # 100-Year Projection · SCHEMA

   [English](SCHEMA.md) | [简体中文](SCHEMA.zh-CN.md) | [繁體中文](SCHEMA.zh-TW.md) | [{Your Language}](SCHEMA.{lang}.md)
   ```
3. Translate the body, keeping all YAML examples in valid markdown
4. Submit a PR

### 2. 🧪 Lint rules

The `.cron/lint-weekly.sh` script detects issues (orphan pages, broken links, missing frontmatter, etc.). New check categories are welcome:

- "I always forget to link concept X to entity Y" → add a custom check
- "Pages in domain Z keep growing past 200 lines" → add a size-warning
- "I want to detect when my MOOD field is empty" → add a presence-check

Open an issue describing the problem first; we can discuss the rule's design before you implement.

### 3. 🛠 Ingest pipelines

The `scripts/` folder contains ingest helpers. New source types are welcome:

- PDF papers (arXiv)
- Podcast RSS feeds
- Twitter / X threads
- Bilibili / Xiaohongshu
- Slack / Discord message exports
- Email digests

Each ingest pipeline should:
- Take a single URL or file path as input
- Produce a `raw/` artifact with sha256 fingerprint
- Print (or save) a structured output ready for entity/concept extraction
- Be self-contained in one script (≤ 200 lines)

### 4. 📐 Schema extensions

The 9-domain taxonomy in `docs/SCHEMA.md` covers most knowledge. If you have a domain that doesn't fit (e.g. **spirituality**, **music theory**, **language learning**), propose a new domain:

1. Open an issue with the proposed domain name and 5-10 sub-tags
2. Include 1-2 example pages you would create under it
3. Discuss before implementing — taxonomy changes affect everyone

### 5. 🐛 Bug reports and small fixes

Typos, broken links, missing translations, example errors — open an issue or PR.

## Pull request process

1. **Fork** the repository
2. **Create a feature branch**: `git checkout -b feature/your-feature-name`
3. **Make your changes** — keep commits atomic and well-described
4. **Test locally** — if your change is in `.cron/` or `scripts/`, run it and verify it works
5. **Open a PR** with:
   - Clear title (e.g. "Add Japanese translation of SCHEMA.md")
   - Description of what and why
   - Screenshots or output if relevant
6. **Wait for review** — maintainers aim to respond within 7 days

## Coding conventions

- **Shell scripts**: bash, `set -euo pipefail` at top, no `#!/bin/sh`
- **Python**: standard library + minimal dependencies; prefer `pathlib` over `os.path`
- **Markdown**: one H1 per file, sentence case for headings, code blocks with language tags
- **YAML frontmatter**: required fields are `title`, `created`, `updated`, `type`, `tags`, `sources`
- **Line length**: soft limit 100 chars; hard limit 120 chars

## Reporting security issues

**Please do not open a public issue for security vulnerabilities.** Email the maintainers directly (see `MAINTAINERS.md` if present, or GitHub repo's "Security" tab). We aim to respond within 48 hours.

## Recognition

Contributors are listed in the GitHub contributors graph. Significant contributions (a full translation, a major lint rule, a critical schema extension) are called out in release notes.

## Questions?

Open a discussion on GitHub Discussions, or open an issue tagged `question`.

Thank you for helping 100-Year Projection outlive all of us.
