# Contributing to 100-Year Projection

The framework is intentionally small. The "framework" is the SCHEMA, the
scripts, and the template pages — **not your personal content**. The
framework is what gets shared; the personal content stays in your local
clone.

## Adding a new domain or tag

1. Open [SCHEMA.md](SCHEMA.md)
2. Add a row to the "Domain Taxonomy" table
3. Add any new sub-tags to the relevant domain
4. Submit a PR

## Adding a new template

1. Create the file in the appropriate directory
   (e.g. `comparisons/_TEMPLATE.md`)
2. Match the frontmatter spec in SCHEMA.md
3. Add a link in [MOC.md](MOC.md) under the relevant section
4. Submit a PR

## Adding a new self-grow rule

1. Open [SCHEMA.md](SCHEMA.md)
2. Add the rule to the "Self-Grow Rules" section
3. Update [MAINTENANCE.md](MAINTENANCE.md) if it changes operational cadence
4. Submit a PR

## Adding a new cron job or script

1. Drop it in `.cron/` (for scheduled) or `scripts/` (for one-shot)
2. Make it executable (`chmod +x`)
3. Update [README.md](README.md) "What's in the box" table
4. For cron jobs, set up via your LLM agent's cron interface
5. Submit a PR

## What NOT to contribute

- Personal entity/concept pages (those go in your local clone)
- Raw sources with copyright concerns
- Anything that depends on a specific LLM vendor
- Config files with API keys or secrets

## Style

- Plain markdown, no proprietary extensions
- 2-space indents
- File names: lowercase, hyphens
- Frontmatter: see [SCHEMA.md](SCHEMA.md) for the spec
- Wikilinks use `[[this-format]]`

## Versioning

We use [SemVer](https://semver.org/). Major version bumps only on
backward-incompatible schema changes.

## Code of conduct

Be kind. This is a tool for thinking — treat it that way.
