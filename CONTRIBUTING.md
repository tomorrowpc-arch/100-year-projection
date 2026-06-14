# Contributing

> [English](CONTRIBUTING.md) · [简体中文](CONTRIBUTING.zh-CN.md) · [繁體中文](CONTRIBUTING.zh-TW.md)

Thank you for your interest in making **100-Year Projection** better. This document covers how to propose changes, file issues, and submit pull requests.

## Quick links

- [Code of Conduct](#code-of-conduct)
- [Filing an issue](#filing-an-issue)
- [Proposing changes](#proposing-changes)
- [Submitting a pull request](#submitting-a-pull-request)
- [Translation contributions](#translation-contributions)
- [Style guide](#style-guide)

## Code of Conduct

By participating, you agree to maintain a respectful, constructive tone. We welcome contributors of all backgrounds. Disagreement is welcome; personal attacks are not.

## Filing an issue

Before opening an issue:

1. **Search existing issues** — your question may already be answered.
2. **Check the docs** — [SCHEMA.md](docs/SCHEMA.md) and [INTAKE_GUIDE.md](docs/INTAKE_GUIDE.md) cover most workflows.

When opening an issue, include:

- **What you were trying to do** (one sentence)
- **What happened** (one sentence)
- **What you expected** (one sentence)
- **Reproduction steps** (numbered list, with file paths and commands)
- **Environment** — OS, shell, Hermes version, proxy setup

## Proposing changes

For new domains, new lint rules, or taxonomy changes:

1. **Open an issue first** — describe the proposal in 1-2 paragraphs.
2. **Wait for feedback** — maintainers will respond within ~1 week.
3. **Draft the change** — edit the relevant `.md` file in `docs/`.
4. **Submit a PR** — link to the issue.

## Submitting a pull request

```bash
# 1. Fork the repo on GitHub

# 2. Clone your fork
git clone https://github.com/yourname/100-year-projection.git
cd 100-year-projection

# 3. Create a feature branch
git checkout -b feat/your-feature-name

# 4. Make your changes
# - Edit docs/SCHEMA.md for rules/taxonomy
# - Edit README.md / .zhs variants for new sections
# - Add examples/ files for new patterns

# 5. Test locally
bash .cron/lint-weekly.sh   # should report 0 NEW issues

# 6. Commit
git add -A
git commit -m "feat: add new domain 'X' with 7 sub-tags"

# 7. Push and open PR
git push origin feat/your-feature-name
gh pr create --title "..." --body "..."
```

PR title format: `<type>: <short description>`

- `feat:` — new feature
- `fix:` — bug fix
- `docs:` — documentation only
- `refactor:` — restructuring
- `i18n:` — translation
- `chore:` — tooling, build

## Translation contributions

We accept translations of the 4 core docs (`README`, `CONTRIBUTING`, `SCHEMA`, `INTAKE_GUIDE`). Other docs can be added when there's a clear community need.

Steps:

1. Copy the English file to `<name>.zh-CN.md` or `<name>.zh-TW.md`
2. Translate in place — keep section headings, command examples, and link targets identical
3. Add a "Last updated: YYYY-MM-DD" footer
4. PR

For multi-language docs that are translations of each other, the structural parity matters more than the prose — a translator should be able to diff the two side by side and see the same headings, same code blocks, same example outputs.

## Style guide

- **Tone**: precise, optimistic, free of hype
- **Voice**: first-person plural ("we", "the project"), never first-person singular
- **Format**: CommonMark markdown, no HTML
- **Code blocks**: always specify language (` ```bash `, ` ```yaml `, ` ```python `)
- **Links**: prefer relative links (`../SCHEMA.md`) over absolute URLs
- **Length**: keep individual docs under 400 lines; split when longer
- **Frontmatter**: optional, but recommended for example files

## Review process

- **First response**: within 1 week
- **Review cycle**: 1-2 rounds
- **Merge criteria**: passes lint, has at least one approving review, no unresolved comments
- **Backports**: bug fixes backported to `main`; new features only land on `main`

## Recognition

Contributors are listed in [README.md](README.md) and released in our CHANGELOG. Substantial contributions may earn commit rights.

## Questions?

Open an issue, or email **leo@tomopc.com** (project maintainer).
