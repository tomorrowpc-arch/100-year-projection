# Manifesto — the five principles of 100-year-projection

> *If a project is to last 100 years, it must rest on principles that do not depend on any particular technology, market, or generation.*

We hold these truths to be self-evident:

---

## 1. Plain text is forever

In 2126, no one will remember what "Notion" was. But plain text will still be readable.

We commit to:
- **Markdown, always.** `.md` files in a directory tree. No databases, no proprietary formats, no binary blobs.
- **UTF-8, always.** When the project ages past 2126, every character will still render.
- **Git, when possible.** Version control is the closest thing to a time machine we have.

If a tool cannot export to plain text, it is not welcome in this project.

## 2. The human is the curator; the AI is the librarian

This is not a project where AI replaces the human. It is a project where the human is freed from mechanical work (linking, formatting, retrieval) and empowered to do the work that only humans can do: deciding what matters.

We commit to:
- **The human always has the last word.** No AI contribution merges without a human's review.
- **The AI does the volume work.** Indexing, cross-linking, summarising, linting, archiving.
- **The human does the curation work.** Deciding what to capture, correcting the AI, carrying context.

The AI is a powerful tool. The human is the maintainer. The library is the result.

## 3. The schema is the constitution

A 100-year project cannot be re-litigated every year. The schema — defined in `SCHEMA.md` — is the constitution.

We commit to:
- **The schema is the single source of truth.** When in doubt, read `SCHEMA.md`. When the AI is confused, point it at `SCHEMA.md`.
- **The schema changes slowly, with versioning.** Schema bumps are major versions. Backward compatibility is preserved.
- **The schema is written for humans, not for AI.** If a human cannot understand the schema in 5 minutes, the schema is wrong.

## 4. Backup is a feature, not an afterthought

A 100-year project must survive:
- Hardware failure (disk dies)
- Vendor death (the cloud company goes bankrupt)
- Account loss (you forget the password)
- Format death (markdown is replaced by something)
- War, flood, fire, regime change

We commit to:
- **Triple-layer backup as default**: local git + offsite cloud (e.g. OneDrive) + cold external storage.
- **Encryption for sensitive content.** Health, finance, relationships — anything marked `sensitivity: private` — is encrypted before sync.
- **Format migration tests every 5 years.** We verify that all current files can still be read.
- **A public, redundant archive.** A copy of the schema, the templates, and the linting code lives in a public repo that does not depend on any individual.

If your knowledge base cannot survive a house fire, it is not yet a 100-year knowledge base.

## 5. Open means the source outlives the source

"Open source" in 2026 usually means "free to use". In 2126, we want it to mean **"the source continues to be readable, forkable, and remixable by anyone, regardless of the original author's circumstances, location, or survival"**.

We commit to:
- **MIT license, in perpetuity.** This project will never be relicensed. The license file is a promise.
- **No vendor lock-in.** No SaaS dependency, no API key requirement, no proprietary plugin.
- **Public, free, archived mirrors.** The project will be archived in at least 3 independent long-term archives (Internet Archive, Software Heritage, GitHub Arctic Vault).
- **Documentation as a public good.** The schema, the philosophy, the rationale — all public, all free, all archived.

We do not believe that knowledge should have a copyright. We do believe that *attribution* matters: every contributor is credited, every source is cited, every AI tool is named.

---

## What this manifesto is not

- **It is not anti-AI.** AI is essential to this project's survival. We just believe in the right division of labour.
- **It is not anti-cloud.** Cloud backup is part of our default strategy. We just believe in not depending on any single cloud.
- **It is not anti-modern.** We use git, markdown, modern LLM APIs, modern editors. We just believe in not depending on any of them being around in 2126.

## The covenant

If you fork this project, you inherit these five principles. You may add to them. You may adapt them to your own domain. But the core — plain text, human curator, schema as constitution, redundant backup, open forever — must remain.

If you find yourself wanting to break one of these principles, please open an issue first. Let's talk about it. There may be a good reason; there may be a better way.

---

*Signed, 2026. To be re-signed in 2050, 2100, 2150.*
