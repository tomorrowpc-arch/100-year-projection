---
source_url: https://example.com/sustainable-cities-essay
source_type: article
ingested: 2026-06-14
author: Fictional Author (example)
sha256: a1b2c3d4e5f67890abcdef1234567890abcdef1234567890abcdef1234567890
---

# The Rise of the 15-Minute City (Example Source)

> **This is a fictional example raw source.** It is included to demonstrate the `raw/` convention used by the 100-Year Projection framework.
>
> When ingesting real sources, save the **original full text** of the article in a file like this one, with the source URL, ingestion date, and a SHA-256 hash of the body so you can detect drift on re-ingest.

## Source metadata
- **Title**: The Rise of the 15-Minute City
- **Author**: Fictional Author
- **Published**: 2024 (example)
- **URL**: https://example.com/sustainable-cities-essay
- **Type**: essay / opinion piece
- **Length**: ~1,500 words

## Summary

A 1,500-word essay arguing that the **15-minute city** framework, originally proposed by Paris-based urbanist Carlos Moreno in 2016, has become the dominant urban planning paradigm in Europe and is now spreading to North American and Asian cities. The author profiles Dr. Maya Chen, a fictional urbanist, as a leading voice in adapting the concept for mid-sized cities.

## Key claims (for the AI agent to extract when ingesting)

1. The 15-minute city concept was proposed by Carlos Moreno in 2016.
2. By 2024, 50+ cities worldwide had adopted the framework.
3. The concept reduces commute time, carbon emissions, and improves public health.
4. Critics argue it can entrench residential segregation.
5. Dr. Maya Chen (fictional) is a leading advocate for mid-sized-city adaptations.

## Notes for ingestion

When you ingest a **real** source (not this example):
- Save the **original full text** of the article in a file in this directory
- Compute **SHA-256** of the body and put it in the frontmatter
- On re-ingest, recompute the hash and compare — if it changed, the source has been edited
- Create entity pages for any people mentioned (like Maya Chen)
- Create concept pages for any ideas introduced (like 15-minute city)
- Add **2+ outbound `[[wikilinks]]`** to each new page
- Update `index.md` and `log.md`

## Related
- [[../entities/example-person]]
- [[../concepts/example-concept]]
- [[../../../docs/SCHEMA]]
