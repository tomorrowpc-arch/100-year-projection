# Contributing to 100-year-projection

> *If you are reading this, you have decided to leave something behind. Welcome. We need you.*

## The covenant

By contributing, you agree to four things:

1. **You will keep the source human-readable.** Markdown is the floor; ASCII art is the ceiling; binary blobs are not welcome.
2. **You will cite your sources.** Every claim in a wiki page traces back to a file in `raw/`. If you cannot cite it, mark it `confidence: low`.
3. **You will respect the 100-year frame.** Optimise for readability in 2126, not in 2026. Avoid abbreviations, jargon, and time-bound references without explanation.
4. **You will let AI help, but you will stay accountable.** AI-generated contributions are welcome — and must be marked, reviewed, and edited by a human before merge.

## How to contribute

### 1. Schema extensions

The current schema covers 9 life domains. We welcome additions for:

- **Spirituality** (meditation, religious practice, contemplative life)
- **Civic life** (citizenship, voting, local politics, volunteering)
- **Regional traditions** (festivals, foodways, language, family customs)
- **Creative practice** (writing, art, music — beyond `hobbies`)
- **Embodiment** (movement, sport, sleep — beyond `health`)

To add a domain:
1. Open a PR editing `SCHEMA.md`
2. Add the new domain to the taxonomy table
3. Add 3-5 sub-tags
4. Create 2-3 seed pages demonstrating the new domain

### 2. Ingest pipeline improvements

The current pipeline ingests video URLs (YouTube, Douyin) via:
- `yt-dlp` for download
- `faster-whisper` for STT
- `faster-whisper` runs **locally**, no API cost, no privacy concern

We welcome improvements for:
- **More platforms**: X / Twitter videos, podcasts (RSS feeds), PDFs, books (OCR)
- **Better STT**: fine-tuning Whisper on personal voice, dialect support
- **Better linking**: automatic concept extraction from transcripts (NER + embeddings)
- **Better tools**: TUI for browsing, mobile viewer, web viewer

### 3. Cross-platform viewers

The schema is viewer-agnostic. Obsidian is the recommended viewer, but anything that reads markdown works:
- VS Code + Markdown All in One
- Vim + vimwiki
- Logseq, Foam, The Archive
- Plain `cat` and `less`

We welcome contributions for:
- Mobile-first reader apps
- Terminal UIs (`fzf` + `bat` is a great starting point)
- Voice interfaces ("Hey Siri, what did I write about Karpathy in June 2026?")
- AR / VR spatial readers (yes, really)

### 4. Documentation translations

The framework is currently English-only. Translations into:
- 中文 (繁體 / 简体) — our largest expected user base
- 日本語, 한국어, Español, Français, Deutsch, हिन्दी, العربية

are deeply welcome. Translate the *intent*, not just the words. A good translation is one a native speaker would write from scratch, given the original's goals.

### 5. Case studies

If you use 100-year-projection for your own knowledge base, **write a case study**. Tell us:
- What did you put in?
- What surprised you?
- What did the AI get wrong?
- What will you do differently in 100 years?

We will collect case studies in `case-studies/` and feature them in the README.

## The AI-assisted contribution flow

AI contributions are first-class citizens here. To make an AI-assisted contribution:

1. **Mark it in the commit message**: prefix with `ai-assisted:` or `ai:`
2. **In the PR description**, state which model was used, what prompt was used, and what the human edited
3. **The human takes responsibility** for the final content. The AI is the scribe; the human is the editor.

This is not about gatekeeping AI. It is about making the **provenance** of every contribution clear. In 100 years, a future maintainer will want to know: was this written by a human, by an AI, or by a human using an AI? Let us leave them a clear record.

## Maintainer commitments

The maintainers of this project commit to:

1. **Not break the format.** Once a file is committed, the format remains valid markdown forever.
2. **Not delete your work.** Contributions are archived, not removed. If a page becomes obsolete, it moves to `_archive/`, never to the void.
3. **Be slow to change the schema.** Schema changes are versioned and backward-compatible. Old pages continue to work; new fields are optional.
4. **Keep the project open.** This repository will never be relicensed, taken private, or sold. MIT forever.

## Recognition

We maintain a [CONTRIBUTORS.md](CONTRIBUTORS.md) file (you are welcome to add your name on first PR) and a `case-studies/` directory of personal use cases.

Significant contributions (schema extensions, pipeline improvements, new domain additions) are credited in the README under "Contributors".

## Code of conduct

Be patient. Be kind. Remember that everyone here is volunteering time to build something that may outlast them.

If you disagree with a maintainer decision, open an issue. If you think a maintainer is wrong, open a PR that proves it. We resolve technical disagreements with data, and people disagreements with empathy.

---

*You are not just contributing code. You are contributing to a format that will outlive you. Thank you.*
