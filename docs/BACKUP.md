# 100-Year Projection — Backup Strategy

> This wiki must survive hardware failure, cloud disasters, and format
> obsolescence. Multi-layer backup. Cost: $0 (uses your existing OneDrive).

## Layer 1: Git (version history) — Local

**What**: every change is committed to a local git repo.
**Why**: complete history, atomic snapshots, free, local.
**Cost**: $0
**Frequency**: on every significant change (auto via cron) + manual for big
edits.

```bash
cd ~/wiki
git init
git add -A
git commit -m "auto: weekly snapshot $(date +%Y-%m-%d)"
```

**Cron** (set up via your LLM agent's cron interface): every Sunday 23:00.

## Layer 2: OneDrive (offsite cloud) — Primary offsite

**What**: `~/wiki/` is mirrored to OneDrive via `rclone`.
**Why**: hardware loss, ransomware, local disk failure → recoverable.
**Cost**: $0 (uses your existing OneDrive subscription).
**Frequency**: every 6 hours (configurable).

### Setup

1. Install rclone: `sudo apt install rclone` (Linux) /
   `brew install rclone` (Mac)
2. Configure OneDrive remote:
   ```bash
   rclone config
   # → New remote
   # → name: onedrive
   # → type: onedrive
   # → follow OAuth flow in browser
   ```
3. Test:
   ```bash
   rclone ls onedrive: --max-depth 1
   ```
4. Mirror (one-direction):
   ```bash
   rclone sync ~/wiki onedrive:100-year-projection --exclude ".git/**" -v
   ```
   > Exclude `.git/` to keep OneDrive clean — git handles version history.

### Cron (every 6 hours)

```cron
0 */6 * * * rclone sync ~/wiki onedrive:100-year-projection --exclude ".git/**" -v >> ~/.hermes/logs/onedrive-sync.log 2>&1
```

## Layer 3: External HDD (offline, cold storage) — Disaster recovery

**What**: yearly copy to an external HDD kept offline.
**Why**: ransomware, cloud account compromise → only the offline copy survives.
**Cost**: $0 (one-time HDD purchase).
**Frequency**: every 6 months or yearly.

```bash
rsync -avh --delete ~/wiki /media/BACKUP-HDD/wiki-$(date +%Y-%m-%d)/
# Disconnect and store in safe / drawer / 安全地方
```

## Layer 4: Encrypted sensitive sub-folder

**What**: pages marked `sensitivity: private` get extra encryption.
**Why**: health / finance / relationships shouldn't leak if OneDrive is
compromised.
**Implementation**: split sensitive pages into `~/wiki/_sensitive/` and
encrypt that folder.

```bash
# Encrypt before sync
tar czf - ~/wiki/_sensitive/ | gpg --symmetric --cipher-algo AES256 > ~/wiki/_sensitive.tar.gz.gpg
rm -rf ~/wiki/_sensitive/

# Decrypt when needed
gpg -d ~/wiki/_sensitive.tar.gz.gpg | tar xzf - -C ~/
```

**Alternative** (simpler): use `rclone crypt` overlay.

## Recovery procedures

| Scenario | Recovery |
|---|---|
| Local disk dies | `rclone sync onedrive:100-year-projection ~/wiki` |
| OneDrive account locked | Pull from git history or external HDD |
| Ransomware encrypts `~/wiki` | Pull from OneDrive mirror (OneDrive has version history) |
| Accidentally delete a page | `git checkout HEAD -- path/to/file.md` (if git intact) |
| Want to roll back entire wiki to a date | `git log --until="2026-01-01"` → find commit → `git reset --hard` |
| All digital copies lost | External HDD in 安全地方 |

## Verification (do quarterly)

```bash
# 1. Check OneDrive is current
rclone ls onedrive:100-year-projection --max-depth 1 | wc -l
ls ~/wiki/ | wc -l
# Should be roughly equal

# 2. Check git history is healthy
cd ~/wiki && git log --oneline | head -20

# 3. Check files are readable
for f in ~/wiki/entities/*.md; do head -1 "$f" > /dev/null || echo "CORRUPT: $f"; done
```

## Century longevity notes

- **Markdown + YAML** is the safest text format ever invented. Readable in
  2126.
- **Git** is the de-facto version control standard. Will exist as long as
  software engineering does.
- **rclone** is a stable, well-maintained open-source project.
- **OneDrive** has been continuously operating since 2007.

The combination: **plain text + git + rclone + OneDrive** = robust to vendor
death, format death, hardware death.
