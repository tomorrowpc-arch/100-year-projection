# Sample Wiki — Schema Reference

> This sample wiki follows the canonical schema in [`../../../docs/SCHEMA.md`](../../../docs/SCHEMA.md).
>
> Read that file for the full schema reference. Below is a quick reference of the rules this sample respects.

## 9-domain taxonomy (used in this sample)

| Domain | Primary tag | Sample pages |
|---|---|---|
| **Career** | `career` | [Dr. Maya Chen](entities/example-person.md), [15-Minute City](concepts/example-concept.md) |
| Self-growth | `self-growth` | _unused in sample_ |
| Health | `health` | _unused in sample_ |
| Finance | `finance` | _unused in sample_ |
| Relationships | `relationships` | _unused in sample_ |
| Hobbies | `hobbies` | _unused in sample_ |
| Tech & AI | `tech` | _unused in sample_ |
| Life Events | `life-events` | _unused in sample_ |
| Meta | `meta` | _unused in sample_ |

## Lifetime-KB special fields (used in this sample)

| Field | Used here? | Example value |
|---|---|---|
| `encountered_on` | ✅ | `2026-06-14` |
| `emotional_context` | ✅ | `[curious, optimistic]` |
| `situation` | ✅ | `"Setting up a sample wiki for the 100-Year Projection framework"` |
| `importance` | ✅ | `medium` / `high` |
| `confidence` | ✅ | `high` |
| `sensitivity` | ❌ | _(public by default)_ |
| `contested` | ❌ | _(only when needed)_ |

## Page thresholds (in this sample)

- ✅ Dr. Maya Chen: 1 source, central to that source → page created
- ✅ 15-minute city: 1 source, central to that source → page created
- ✅ Each page has 2+ outbound `[[wikilinks]]` (per SCHEMA rule)

## Update policy

This sample has no contradictions. In a real wiki:
- Mark with `contested: true` and link `contradictions: [other-page-slug]`
- Quote your past self before changing your mind

## Related

- [`../../../docs/SCHEMA.md`](../../../docs/SCHEMA.md) — full schema
- [`../../../docs/INTAKE_GUIDE.md`](../../../docs/INTAKE_GUIDE.md) — how to ingest
- [`../README.md`](../README.md) — back to examples index
