# 100-Year Projection — Intake Guide

> All the ways you can save knowledge into your wiki. Pick the one that
> matches what you have.

## 📺 YouTube / video URL

**You**: paste the URL.
**Your LLM agent will**:
1. Download the audio (`yt-dlp` + faster-whisper STT for sites without captions)
2. Save metadata + transcript to `raw/videos/YYYY-MM-DD-{slug}.md`
3. Identify key entities and concepts
4. Create or update pages with 2+ outbound `[[wikilinks]]`
5. Update `index.md`, `log.md`, commit to git

**One-liner alternative** (for technical users):
```bash
bash scripts/ingest-url.sh "https://youtu.be/xxxxx"
```

## 📄 Web article

**You**: paste the URL.
**Agent**: same flow as YouTube, saves to `raw/articles/`.

## 📸 Screenshot / image

**You**: send the image.
**Agent**: OCR + describe → save to `raw/assets/` + create/update related page.

## 🎙️ Voice memo

**You**: send an audio file (mp3, m4a, wav, ogg).
**Agent**: speech-to-text → save transcript → extract takeaways.

## 💡 Spontaneous thought

**You**: tell the agent in chat.
**Agent**: classify → file to `concepts/`, `meta/`, or `life-events/`.

Examples:
- "new idea: cold shower at the end of a hot shower, not the start"
- "reflection: two years ago I thought ChatGPT would replace programmers;
   now I think it's just a pair-programmer"
- "milestone: today TOMO AI website went live"

## 🔗 Just a URL (no context)

**You**: paste URL.
**Agent**: fetch the content, summarise, ask if you want to add personal
context. If you reply with your take, it gets merged.

## 📚 PDF / arXiv paper

**You**: send the file or paste the arXiv URL.
**Agent**: extract text → summarise → key concepts → cross-link.

## 🤝 Meeting / interview transcript

**You**: send a text file or paste.
**Agent**: identify people mentioned → create/update `entities/` → extract
decisions → flag as `life-events/milestones/` if significant.

## 🚫 When NOT to create a page

If your input is:
- A single passing mention ("X 公司好細") → not enough
- Pure trivia without 2+ sources → don't bloat
- A one-time question with no value to recall → just ask, don't file

You can always ask the agent: "is this worth a page?" before ingesting.

## 🔁 Re-ingest (drift detection)

If a URL changes or you want to re-process a source:
- Agent recomputes SHA256 of `raw/` content
- If unchanged → skip (idempotent)
- If changed → flag drift, ask how to update wiki

## 🏷️ Tagging rules (agent follows automatically)

- Domain tag is **required** (one of 9 from SCHEMA.md)
- Sub-tag optional but encouraged
- Agent will never invent a tag — if needed, adds to SCHEMA.md first

## 🎯 Priority rules when many things compete

When ingesting, agent will:
1. First update `index.md` / `log.md` (navigational backbone)
2. Create `entity/` pages for new people/orgs/products
3. Create `concept/` pages for new ideas
4. Create `comparison/` pages only if 2+ things are explicitly compared
5. Create `query/` pages only for substantial answers
6. File as `meta/` for raw ideas/quotes/observations

If more than 10 pages would be touched, agent will **ask first** before
bulk-updating.
