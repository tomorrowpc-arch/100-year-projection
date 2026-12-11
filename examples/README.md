# Examples

This directory contains a worked example showing what a populated `100-Year Projection` wiki looks like in practice.

## What's inside

- **[`sample-wiki/`](sample-wiki/)** — A small example wiki on the topic of *sustainable cities* demonstrating:
  - 1 raw source article (with frontmatter and SHA-256 placeholder)
  - 1 entity page (a fictional urbanist — Dr. Maya Chen)
  - 1 concept page (the 15-minute city)
  - A MOC and index
  - The same 9-domain taxonomy as the framework schema

## How to use this example

1. **Read `sample-wiki/SCHEMA.md`** to see the recommended structure for a populated wiki.
2. **Open `sample-wiki/entities/example-person.md`** to see a fully fleshed-out entity page.
3. **Compare with the templates** in [`../templates/entities/_TEMPLATE.md`](../templates/entities/_TEMPLATE.md) and [`../templates/concepts/_TEMPLATE.md`](../templates/concepts/_TEMPLATE.md).
4. **Use the example as a reference** when you start your own wiki.

## What it demonstrates

| Feature | Where to find it |
|---|---|
| Raw source with frontmatter + SHA-256 | [`sample-wiki/raw/articles/example-source.md`](sample-wiki/raw/articles/example-source.md) |
| Entity page (person) with cross-links | [`sample-wiki/entities/example-person.md`](sample-wiki/entities/example-person.md) |
| Concept page (idea) with cross-links | [`sample-wiki/concepts/example-concept.md`](sample-wiki/concepts/example-concept.md) |
| Map of Content | [`sample-wiki/MOC.md`](sample-wiki/MOC.md) |
| Page index | [`sample-wiki/index.md`](sample-wiki/index.md) |
| Action log | [`sample-wiki/log.md`](sample-wiki/log.md) |

## Important notes

- All content in `examples/` is **fictional or placeholder**. Do not use it as a factual reference.
- Replace with your own content when forking the framework.
- Do not commit personal data, real PII, or copyrighted material to public examples.
- Example entities use generic names; replace `Dr. Maya Chen` etc. with your own subjects.
