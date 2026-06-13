# 100-Year Projection — Obsidian Setup

> How to connect Obsidian (your existing note app) to `~/wiki/` so you get
> graph view, backlinks, and search over the wiki.

## Option A: Obsidian opens `~/wiki/` directly as a vault (recommended)

Best when you can access the server filesystem from your Mac, OR you sync
`~/wiki/` to a local folder via OneDrive.

**Setup**:
1. On your Mac, install [Obsidian](https://obsidian.md)
2. Make sure your Mac has `~/wiki/` synced (via OneDrive — see BACKUP.md)
3. Open Obsidian → "Open folder as vault" → navigate to your local `~/wiki/`
4. Obsidian indexes the wiki. You now have:
   - Graph view (network of wikilinks)
   - Backlinks (every page shows what links to it)
   - Full-text search
   - Dataview queries (with plugin)

**Pros**: simple, no extra software.
**Cons**: your wiki must be on the local Mac (which it is, via OneDrive sync).

## Option B: Mount `~/wiki/` from server to Mac (real-time)

Best when you want every agent edit to appear instantly in Obsidian without
waiting for OneDrive sync.

**Setup** (using SSHFS over local network):
```bash
# On your Mac
brew install macfuse sshfs
mkdir -p ~/mnt/wiki
sshfs user@your-server:/home/user/wiki ~/mnt/wiki -o reconnect,defer_permissions
# Then Obsidian → "Open folder as vault" → ~/mnt/wiki
```

**Pros**: zero-lag, every agent change immediately visible.
**Cons**: requires the server to be online; only works on local network (or via
Tailscale).

## Recommended setup for you

**Go with Option A (OneDrive sync + Obsidian on Mac)**:
1. Set up `rclone` on server to sync to OneDrive (BACKUP.md has steps)
2. Install [Microsoft OneDrive app](https://www.microsoft.com/en-us/microsoft-365/onedrive/download) on Mac
3. OneDrive syncs `~/wiki/` to `~/OneDrive/100-year-projection/` (or similar) on Mac
4. Obsidian on Mac → "Open folder as vault" → `~/OneDrive/100-year-projection/`
5. Done. Every 6 hours, wiki updates appear in Obsidian.

For iPhone:
- Install Obsidian iOS
- Set up Obsidian Sync (paid, ~$4/mo) OR open the same folder via Files app
- Obsidian iOS will index it for reading on the go

## Once Obsidian is connected, recommended plugins

### Dataview (must-have)
Lets you query the wiki like a database. Frontmatter becomes filterable columns.

**Useful queries** (paste into Dataview blocks):

```dataview
TABLE encountered_on, importance
FROM "entities" OR "concepts"
WHERE importance = "high"
SORT encountered_on DESC
```
> All `importance: high` pages, sorted by when you first learned them.

```dataview
TABLE type, tags, updated
FROM ""
WHERE type = "life-event"
SORT created DESC
LIMIT 20
```
> Last 20 life events.

```dataview
LIST
FROM "raw/articles"
SORT file.name DESC
LIMIT 10
```
> Recently ingested raw sources.

```dataview
TABLE sensitivity, importance
FROM ""
WHERE sensitivity = "private"
SORT updated DESC
```
> All private (encrypted in backup) pages.

### Graph Analysis (optional)
Enhances the built-in graph view — shows clusters, filters, colors by tag.

### Templater (optional)
Auto-fill frontmatter when creating a new page. Use the docs/SCHEMA.md spec as
a template.

## Troubleshooting

| Problem | Solution |
|---|---|
| Obsidian doesn't see the wiki | Make sure you opened it as a vault, not just a folder |
| Wikilinks don't render | Settings → Files & Links → "Detect all file extensions" + "Use [[Wikilinks]]" |
| Graph view is empty | Force a re-index: Settings → Files & Links → "Rebuild graph" |
| OneDrive sync conflicts | Wiki writes should be one-direction (agent only) most of the time. If conflict, prefer the version with newer `updated:` frontmatter. |
| iPhone doesn't sync | Use Obsidian Sync subscription, or set up iCloud Drive mirroring |

## What's intentionally NOT used

- **No `.obsidian/` config in the wiki folder**. Obsidian creates
  `.obsidian/` automatically — that is fine, but it stays LOCAL on your
  Mac. Do NOT put it in git. (`.gitignore` excludes it.)
- **No Templater scripts committed**. Keep automation in `_meta/` if needed.
- **No proprietary Obsidian plugins that lock data into non-markdown
  formats**.

The wiki is the source of truth. Obsidian is a viewer. If you switch
viewers in 20 years, you can.

---

_Setup date: 2026-06-14_
