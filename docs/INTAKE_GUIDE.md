# INTAKE_GUIDE — 100-Year Projection

[English](INTAKE_GUIDE.md) | [简体中文](INTAKE_GUIDE.zh-CN.md) | [繁體中文](INTAKE_GUIDE.zh-TW.md)

> All the ways you can save knowledge into your wiki. Pick the one that matches what you have.

## 📺 YouTube video

**You**: paste the YouTube URL.
**Your AI agent will**:
1. Fetch metadata (title, channel, duration, upload date)
2. Get auto-generated or human transcript
3. Save to `raw/articles/{video-slug}.md` (metadata + transcript)
4. Identify key entities and concepts
5. Update or create entity/concept pages
6. Add 2+ wikilinks, bump `index.md`, append to `log.md`

**Example**:
> "ingest https://youtu.be/xxxxx"
>
> "this video is about X, the main idea is Y"

## 📄 Web article

**You**: paste the URL.
**Your AI agent will**: same as YouTube flow, save to `raw/articles/`.

**Example**:
> "ingest https://blog.example.com/llm-wiki"
>
> "I read this and think Karpathy's LLM Wiki concept fits me"

## 🎙️ Voice memo

**You**: send an audio file (mp3, m4a, wav, ogg).
**Your AI agent will**: speech-to-text → save transcript → extract takeaways.

**Example**:
> "transcribe this morning's running thoughts" + audio file

**Note**: real-time voice sessions are also supported if your AI agent supports them.

## 📸 Screenshot / image

**You**: send the image.
**Your AI agent will**: OCR + describe → save to `raw/assets/` + create/update related page.

**Example**:
> "save this — it's a menu from a Tokyo cafe" + image

## 💡 Spontaneous thought

**You**: tell your AI agent in chat.
**Your AI agent will**: classify → file to `concepts/`, `meta/`, or `life-events/`.

**Example**:
> "new idea: cold shower for the last 30 seconds of a shower, not from the start"
> "reflection: I used to think X, now I think Y"
> "milestone: today the TOMO AI site went live"

## 🔗 Just a URL (no context)

**You**: paste URL.
**Your AI agent will**: fetch the content, summarise, ask if you want to add personal context. If you reply with your take, it gets merged.

**Example**:
> "https://arxiv.org/abs/2503.12345"
> [Agent: "This paper is about RAG. Key points: X, Y, Z. Ingest?"]
> "Yes, ingest — focus on method Z"

## 📚 PDF / arXiv paper

**You**: send the file or paste the arXiv URL.
**Your AI agent will**: extract text → summarise → key concepts → cross-link.

**Example**:
> "ingest https://arxiv.org/abs/2503.12345" + send PDF

## 🤝 Meeting / interview transcript

**You**: send a text file or paste.
**Your AI agent will**: identify people mentioned → create/update `entities/people/` → extract decisions → flag as `life-events/milestones/` if significant.

## 🚫 When NOT to create a page

If your input is:
- A single passing mention ("X company is small") → not enough
- Pure trivia without 2+ sources → don't bloat
- A one-time question with no value to recall → just ask, don't file

You can always ask your AI agent: "is this worth a page?" before ingesting.

## 🔁 Re-ingest (drift detection)

If a URL changes or you want to re-process a source:
- Your AI agent recomputes SHA256 of `raw/` content
- If unchanged → skip (idempotent)
- If changed → flag drift, ask you how to update wiki

## 🏷️ Tagging rules (AI agent follows these automatically)

- Domain tag is **required** (one of 9 from SCHEMA.md)
- Sub-tag optional but encouraged
- AI agent will never invent a tag — if needed, adds to SCHEMA.md first

## 🎯 Priority rules when many things compete

When ingesting, your AI agent will:
1. First update `index.md` / `log.md` (navigational backbone)
2. Then create `entity/` pages for new people/orgs/products
3. Then create `concept/` pages for new ideas
4. Then create `comparison/` pages only if 2+ things are explicitly compared
5. Create `query/` pages only for substantial answers
6. File as `meta/` for raw ideas/quotes/observations

If more than 10 pages would be touched, your AI agent will **ask first** before bulk-updating.
