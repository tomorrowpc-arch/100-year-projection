#!/usr/bin/env python3
"""Build the static site in docs-site/ from the repository's markdown.

Design
------
* No third-party dependencies — this has to run in CI on a bare Python 3.
* Output filenames are the source path with separators replaced by `_`
  (`docs/SCHEMA.md` -> `docs_SCHEMA.html`), which is the scheme the existing
  pages already use.
* Every relative markdown link is rewritten to the matching `.html` file, so
  the generated site has no dead internal links.
* `[[wikilinks]]` are rendered as links to the target page when that page
  exists in the build set, and as plain text otherwise. A wikilink that
  points nowhere is a broken link, not a navigation target.
* The site is rebuilt from scratch every run, so a deleted source page
  disappears from the output instead of lingering as a stale file.

Usage:
    python3 scripts/build-site.py [--check]

`--check` builds into a temporary directory and reports what would change
without writing anything. Exit code is 0 on success, 1 when --check finds
differences, 2 on a build error.
"""

from __future__ import annotations

import argparse
import html
import re
import shutil
import sys
import tempfile
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
OUT = REPO / "docs-site"

# Root documents rendered in full, in this order on the landing page.
ROOT_DOCS = [
    "README.md",
    "README.zh-CN.md",
    "README.zh-TW.md",
    "AGENTS.md",
    "GEMINI.md",
    "MOC.md",
    "index.md",
    "MANIFESTO.md",
    "VISION.md",
    "CONTRIBUTING.md",
    "CONTRIBUTING.zh-CN.md",
    "CONTRIBUTING.zh-TW.md",
]

# Layer-2 pages, walked from these directories.
LAYER2_DIRS = ["entities", "concepts", "comparisons", "queries", "life-events"]

# Framework docs worth publishing.
DOCS_FILES = [
    "SCHEMA.md",
    "SCHEMA.zh-CN.md",
    "SCHEMA.zh-TW.md",
    "INTAKE_GUIDE.md",
    "INTAKE_GUIDE.zh-CN.md",
    "INTAKE_GUIDE.zh-TW.md",
    "MAINTENANCE.md",
    "BACKUP.md",
    "OBSIDIAN_SETUP.md",
]

LANG = {
    "README.md": "en",
    "README.zh-CN.md": "zh-CN",
    "README.zh-TW.md": "zh-Hant",
    "AGENTS.md": "en",
    "GEMINI.md": "en",
    "MOC.md": "en",
    "index.md": "en",
    "MANIFESTO.md": "en",
    "VISION.md": "en",
    "CONTRIBUTING.md": "en",
    "CONTRIBUTING.zh-CN.md": "zh-CN",
    "CONTRIBUTING.zh-TW.md": "zh-Hant",
}


# --------------------------------------------------------------------------
# Source discovery
# --------------------------------------------------------------------------

def discover() -> list[tuple[str, Path]]:
    """Return (source_relpath, absolute_path) for every page to publish."""
    pages: list[tuple[str, Path]] = []

    for name in ROOT_DOCS:
        p = REPO / name
        if p.exists():
            pages.append((name, p))

    for name in DOCS_FILES:
        p = REPO / "docs" / name
        if p.exists():
            pages.append((f"docs/{name}", p))

    for d in LAYER2_DIRS:
        base = REPO / d
        if not base.is_dir():
            continue
        for p in sorted(base.rglob("*.md")):
            if p.name.startswith("_"):
                continue
            pages.append((str(p.relative_to(REPO)).replace("\\", "/"), p))

    return pages


def out_name(src_rel: str) -> str:
    """`docs/SCHEMA.md` -> `docs_SCHEMA.html`."""
    return src_rel.replace("/", "_").replace("\\", "_").rsplit(".", 1)[0] + ".html"


def out_name_map(pages: list[tuple[str, Path]]) -> dict[str, str]:
    """Map source path -> output filename, for link rewriting."""
    return {src: out_name(src) for src, _ in pages}


# --------------------------------------------------------------------------
# Markdown -> HTML
# --------------------------------------------------------------------------

def strip_frontmatter(text: str) -> tuple[str, dict]:
    if not text.startswith("---"):
        return text, {}
    parts = text.split("---", 2)
    if len(parts) < 3:
        return text, {}
    fm = parts[1]
    body = parts[2]
    meta: dict = {}
    for line in fm.splitlines():
        m = re.match(r"^([A-Za-z_][\w-]*):\s*(.*)$", line)
        if m:
            meta[m.group(1)] = m.group(2).strip()
    return body, meta


INLINE_CODE = re.compile(r"`([^`]+)`")
BOLD = re.compile(r"\*\*([^*]+)\*\*")
ITALIC = re.compile(r"(?<!\*)\*([^*\n]+)\*(?!\*)")
LINK = re.compile(r"\[([^\]]*)\]\(([^)\s]+)(?:\s+\"[^\"]*\")?\)")
WIKILINK = re.compile(r"\[\[([^\]|]+)(?:\|([^\]]+))?\]\]")
AUTOLINK = re.compile(r"<((?:https?|mailto):[^>\s]+)>")


def inline(text: str, resolver) -> str:
    """Render inline markdown. `resolver` maps a link target to an href or None."""
    # Protect code spans from further processing.
    code_slots: list[str] = []

    def stash(m: re.Match) -> str:
        code_slots.append(m.group(1))
        return f"\x00CODE{len(code_slots) - 1}\x00"

    text = INLINE_CODE.sub(stash, text)
    # Emphasis is applied to the whole string once, after code spans are
    # stashed, so a `**bold**` inside a link label still renders.
    text = _emphasis(text)

    # Wikilinks first: they can contain a display alias with markdown.
    def wiki(m: re.Match) -> str:
        target = m.group(1).strip()
        label = (m.group(2) or target).strip()
        href = resolver.wiki_href(target)
        label_html = _emphasis(label)
        if href:
            return f'<a href="{html.escape(href)}">{label_html}</a>'
        return f'<span class="wikilink-missing">{label_html}</span>'

    text = WIKILINK.sub(wiki, text)

    def link(m: re.Match) -> str:
        label, target = m.group(1), m.group(2)
        href = resolver.md_href(target)
        label_html = _emphasis(label)
        if href:
            return f'<a href="{html.escape(href)}">{label_html}</a>'
        return label_html

    text = LINK.sub(link, text)
    text = AUTOLINK.sub(lambda m: f'<a href="{html.escape(m.group(1))}">{html.escape(m.group(1))}</a>', text)
    for i, c in enumerate(code_slots):
        text = text.replace(f"\x00CODE{i}\x00", f"<code>{html.escape(c)}</code>")
    return text


def _basic_inline(text: str) -> str:
    """Escape plain text. Only for text that contains no markup we handle."""
    text = html.escape(text)
    text = text.replace("\\|", "|")
    return text


def _emphasis(text: str) -> str:
    """Convert **bold** and *italic* to tags on raw text, then escape the rest.

    Order matters: escaping first turns ``**`` into ``&#42;&#42;``, which no
    later regex can match. So emphasis is detected on the raw string and the
    surrounding plain text is escaped segment by segment.
    """
    pattern = re.compile(r"(\*\*[^*]+\*\*|\*[^*\n]+\*)")
    out = []
    for part in pattern.split(text):
        if not part:
            continue
        if part.startswith("**") and part.endswith("**") and len(part) > 4:
            out.append("<strong>" + html.escape(part[2:-2]) + "</strong>")
        elif part.startswith("*") and part.endswith("*") and len(part) > 2:
            out.append("<em>" + html.escape(part[1:-1]) + "</em>")
        else:
            out.append(html.escape(part))
    return "".join(out)


def render_table(rows: list[list[str]], resolver) -> str:
    if not rows:
        return ""
    out = ["<table>"]
    head, body = rows[0], rows[1:]
    out.append("<thead><tr>" + "".join(f"<th>{inline(c, resolver)}</th>" for c in head) + "</tr></thead>")
    out.append("<tbody>")
    for r in body:
        out.append("<tr>" + "".join(f"<td>{inline(c, resolver)}</td>" for c in r) + "</tr>")
    out.append("</tbody></table>")
    return "".join(out)


def split_table_row(line: str) -> list[str]:
    line = line.strip()
    if line.startswith("|"):
        line = line[1:]
    if line.endswith("|"):
        line = line[:-1]
    # Split on pipes that are not escaped.
    cells, buf, esc = [], [], False
    for ch in line:
        if esc:
            buf.append(ch)
            esc = False
        elif ch == "\\":
            esc = True
            buf.append(ch)
        elif ch == "|":
            cells.append("".join(buf).strip())
            buf = []
        else:
            buf.append(ch)
    cells.append("".join(buf).strip())
    return cells


def is_table_sep(line: str) -> bool:
    s = line.strip()
    if not s.startswith("|"):
        return False
    return bool(re.match(r"^\|[\s:\-|]+\|?$", s))


def markdown_to_html(text: str, resolver, lang: str = "en") -> str:
    body, meta = strip_frontmatter(text)
    lines = body.split("\n")
    out: list[str] = []
    i = 0
    n = len(lines)

    while i < n:
        line = lines[i]
        stripped = line.strip()

        # fenced code
        if stripped.startswith("```"):
            lang_hint = stripped[3:].strip()
            i += 1
            buf = []
            while i < n and not lines[i].strip().startswith("```"):
                buf.append(lines[i])
                i += 1
            i += 1
            cls = f' class="language-{html.escape(lang_hint)}"' if lang_hint else ""
            out.append(f"<pre><code{cls}>{html.escape(chr(10).join(buf))}</code></pre>")
            continue

        # table
        if stripped.startswith("|") and i + 1 < n and is_table_sep(lines[i + 1]):
            rows = [split_table_row(lines[i])]
            i += 2
            while i < n and lines[i].strip().startswith("|"):
                rows.append(split_table_row(lines[i]))
                i += 1
            out.append(render_table(rows, resolver))
            continue

        # heading
        m = re.match(r"^(#{1,6})\s+(.*)$", stripped)
        if m:
            level = len(m.group(1))
            out.append(f"<h{level}>{inline(m.group(2), resolver)}</h{level}>")
            i += 1
            continue

        # hr
        if re.match(r"^(-{3,}|\*{3,}|_{3,})$", stripped):
            out.append("<hr>")
            i += 1
            continue

        # blockquote
        if stripped.startswith(">"):
            buf = []
            while i < n and lines[i].strip().startswith(">"):
                buf.append(re.sub(r"^\s*>\s?", "", lines[i]))
                i += 1
            inner = "\n".join(buf)
            out.append(f"<blockquote>{markdown_to_html(inner, resolver, lang)}</blockquote>")
            continue

        # list
        if re.match(r"^\s*([-*+]|\d+\.)\s+", line):
            buf = []
            while i < n and (re.match(r"^\s*([-*+]|\d+\.)\s+", lines[i]) or (buf and lines[i].startswith("  ") and lines[i].strip())):
                buf.append(lines[i])
                i += 1
            out.append(_render_list(buf, resolver))
            continue

        # blank
        if not stripped:
            i += 1
            continue

        # paragraph
        buf = []
        while i < n and lines[i].strip() and not re.match(r"^\s*(#{1,6}\s|>|\||```|([-*+]|\d+\.)\s)", lines[i]):
            buf.append(lines[i].strip())
            i += 1
        if buf:
            out.append(f"<p>{inline(' '.join(buf), resolver)}</p>")
        else:
            i += 1

    return "\n".join(out)


def _render_list(lines: list[str], resolver) -> str:
    ordered = bool(re.match(r"^\s*\d+\.\s", lines[0])) if lines else False
    items: list[str] = []
    cur: list[str] = []
    for ln in lines:
        m = re.match(r"^\s*([-*+]|\d+\.)\s+(.*)$", ln)
        if m:
            if cur:
                items.append(" ".join(cur))
            cur = [m.group(2)]
        elif cur:
            cur.append(ln.strip())
    if cur:
        items.append(" ".join(cur))
    tag = "ol" if ordered else "ul"
    body = "".join(f"<li>{markdown_to_html(it, resolver)}</li>" for it in items)
    return f"<{tag}>{body}</{tag}>"


# --------------------------------------------------------------------------
# Link resolution
# --------------------------------------------------------------------------

class Resolver:
    def __init__(self, src_rel: str, out_map: dict[str, str], stems: dict[str, str]):
        self.src_rel = src_rel
        self.out_map = out_map
        self.stems = stems  # lowercase stem -> source path

    def md_href(self, target: str) -> str | None:
        if target.startswith(("http://", "https://", "mailto:")):
            return target
        if target.startswith("#"):
            return None
        target = target.split("#", 1)[0]
        if not target:
            return None

        base = Path(self.src_rel).parent
        # Resolve against the linking file's directory, then the repo root.
        for candidate in (base / target, Path(target)):
            key = str(candidate).replace("\\", "/")
            # Normalise "./" and "../" segments.
            key = _normalise(key)
            if key in self.out_map:
                return self.out_map[key]
            # Try with and without a .md suffix.
            if not key.endswith(".md"):
                if key + ".md" in self.out_map:
                    return self.out_map[key + ".md"]
        return None

    def wiki_href(self, target: str) -> str | None:
        key = target.strip().lower()
        src = self.stems.get(key)
        if src and src in self.out_map:
            return self.out_map[src]
        return None


def _normalise(path: str) -> str:
    parts: list[str] = []
    for seg in path.split("/"):
        if seg in ("", "."):
            continue
        if seg == "..":
            if parts:
                parts.pop()
            continue
        parts.append(seg)
    return "/".join(parts)


# --------------------------------------------------------------------------
# Page rendering
# --------------------------------------------------------------------------

def render_page(src_rel: str, md: str, resolver: Resolver) -> str:
    title = src_rel.rsplit("/", 1)[-1]
    body, meta = strip_frontmatter(md)
    m = re.search(r"^#\s+(.*)$", body, re.MULTILINE)
    if m:
        title = m.group(1).strip()
    lang = LANG.get(src_rel, "en")

    content = markdown_to_html(md, resolver, lang)
    return (
        "<!DOCTYPE html>\n"
        f'<html lang="{html.escape(lang)}">\n<head>\n<meta charset="utf-8">\n'
        '<meta name="viewport" content="width=device-width,initial-scale=1">\n'
        f"<title>{html.escape(title)} — 100-Year Projection</title>\n"
        '<link rel="stylesheet" href="style.css">\n'
        "</head>\n<body>\n"
        '<div class="wrap">\n'
        f'<p class="crumbs"><a href="index.html">100-Year Projection</a> / {html.escape(src_rel)}</p>\n'
        f"{content}\n"
        "</div>\n</body>\n</html>\n"
    )


CSS = """* { box-sizing:border-box; margin:0; padding:0; }
body { font-family:-apple-system,"Segoe UI","Noto Sans TC",sans-serif; line-height:1.75;
  color:#1e293b; background:#f8fafc; }
.wrap { max-width:900px; margin:0 auto; padding:40px 24px 80px; }
h1 { font-size:34px; margin:0 0 6px; letter-spacing:-.02em; }
h2 { font-size:26px; margin:40px 0 12px; padding-bottom:8px; border-bottom:2px solid #e2e8f0; }
h3 { font-size:20px; margin:28px 0 10px; }
code { background:#e2e8f0; padding:2px 6px; border-radius:4px; font-size:.9em;
  font-family:ui-monospace,Menlo,Consolas,monospace; }
pre { background:#0f172a; color:#e2e8f0; padding:16px; border-radius:10px; overflow-x:auto;
  margin:16px 0; font-size:14px; }
pre code { background:none; padding:0; color:inherit; }
a { color:#2563eb; }
blockquote { border-left:4px solid #cbd5e1; padding:8px 16px; margin:14px 0; color:#475569;
  background:#fff; border-radius:0 8px 8px 0; }
hr { border:none; border-top:1px solid #e2e8f0; margin:28px 0; }
table { border-collapse:collapse; width:100%; margin:16px 0; font-size:15px; }
td,th { border:1px solid #e2e8f0; padding:8px 12px; text-align:left; }
tr:nth-child(even) td { background:#fff; }
li { margin:6px 0 6px 24px; }
.nav { background:#fff; border:1.5px solid #e2e8f0; border-radius:12px; padding:16px 20px; margin:24px 0; }
.nav a { display:block; margin:4px 0; font-size:15px; }
.meta { color:#64748b; font-size:14px; margin-bottom:24px; }
.crumbs { font-size:13.5px; color:#94a3b8; margin-bottom:18px; }
.crumbs a { color:#64748b; text-decoration:none; }
.wikilink-missing { color:#94a3b8; border-bottom:1px dotted #cbd5e1; }
ul li p, ol li p { margin:0; }
"""


def build_landing(pages: list[tuple[str, Path]], out_map: dict[str, str]) -> str:
    groups = {
        "Start here": ["README.md", "README.zh-CN.md", "README.zh-TW.md"],
        "Agent entry points": ["AGENTS.md", "GEMINI.md", "MOC.md", "index.md"],
        "Framework documents": [
            f"docs/{n}" for n in DOCS_FILES if f"docs/{n}" in out_map
        ],
        "Manifesto and vision": ["MANIFESTO.md", "VISION.md"],
        "Contributing": ["CONTRIBUTING.md", "CONTRIBUTING.zh-CN.md", "CONTRIBUTING.zh-TW.md"],
    }
    layer2 = [src for src, _ in pages if src.split("/")[0] in LAYER2_DIRS]

    nav: list[str] = []
    for title, items in groups.items():
        rows = [f'<p class="meta">{html.escape(title)}</p>']
        for src in items:
            if src in out_map:
                rows.append(f'<a href="{html.escape(out_map[src])}">{html.escape(src)}</a>')
        if len(rows) > 1:
            nav.append('<div class="nav">' + "\n".join(rows) + "</div>")

    if layer2:
        rows = ['<p class="meta">Worked example pages</p>']
        for src in sorted(layer2):
            rows.append(f'<a href="{html.escape(out_map[src])}">{html.escape(src)}</a>')
        nav.append('<div class="nav">' + "\n".join(rows) + "</div>")

    return (
        "<!DOCTYPE html>\n"
        '<html lang="en">\n<head>\n<meta charset="utf-8">\n'
        '<meta name="viewport" content="width=device-width,initial-scale=1">\n'
        "<title>100-Year Projection</title>\n"
        '<link rel="stylesheet" href="style.css">\n'
        "</head>\n<body>\n"
        '<div class="wrap">\n'
        "<h1>100-Year Projection</h1>\n"
        '<p class="meta">An AI-assisted open knowledge system for long-horizon thinking. '
        f'{len(pages)} pages.</p>\n'
        + "\n".join(nav)
        + "\n</div>\n</body>\n</html>\n"
    )


# --------------------------------------------------------------------------
# Main
# --------------------------------------------------------------------------

def write_site(dest: Path) -> list[Path]:
    pages = discover()
    out_map = out_name_map(pages)

    stems: dict[str, str] = {}
    for src, _ in pages:
        stem = Path(src).stem.lower()
        stems.setdefault(stem, src)
        # Also index by filename without extension, case-insensitively.
        stems.setdefault(Path(src).name.lower(), src)

    dest.mkdir(parents=True, exist_ok=True)
    written: list[Path] = []

    for src, path in pages:
        resolver = Resolver(src, out_map, stems)
        md = path.read_text(encoding="utf-8", errors="replace")
        html_text = render_page(src, md, resolver)
        f = dest / out_map[src]
        f.write_text(html_text, encoding="utf-8")
        written.append(f)

    landing = build_landing(pages, out_map)
    (dest / "index.html").write_text(landing, encoding="utf-8")
    written.append(dest / "index.html")

    (dest / "style.css").write_text(CSS, encoding="utf-8")
    written.append(dest / "style.css")

    # GitHub Pages runs Jekyll by default, which would try to process the
    # site and drop files starting with underscore. This marker turns it off.
    nojekyll = dest / ".nojekyll"
    if not nojekyll.exists():
        nojekyll.write_text("", encoding="utf-8")
    written.append(nojekyll)

    return written


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--check", action="store_true",
                    help="build into a temp dir and report differences without writing")
    args = ap.parse_args()

    try:
        if args.check:
            with tempfile.TemporaryDirectory() as td:
                tmp = Path(td) / "docs-site"
                write_site(tmp)
                changed = []
                for f in sorted(tmp.rglob("*")):
                    if not f.is_file():
                        continue
                    rel = f.relative_to(tmp)
                    target = OUT / rel
                    if not target.exists() or target.read_bytes() != f.read_bytes():
                        changed.append(str(rel))
                # Files that the build itself produces are never stale.
                GENERATED = {".nojekyll"}
                stale = [
                    str(p.relative_to(OUT))
                    for p in sorted(OUT.rglob("*"))
                    if p.is_file()
                    and p.name not in GENERATED
                    and not (tmp / p.relative_to(OUT)).exists()
                ] if OUT.exists() else []
                if changed or stale:
                    print("docs-site is out of date:")
                    for c in changed:
                        print(f"  changed: {c}")
                    for s in stale:
                        print(f"  stale:   {s}")
                    return 1
                print("docs-site is up to date")
                return 0

        written = write_site(OUT)
        print(f"built {len(written)} files into {OUT.relative_to(REPO)}/")
        return 0
    except Exception as exc:  # noqa: BLE001
        print(f"build failed: {type(exc).__name__}: {exc}", file=sys.stderr)
        return 2


if __name__ == "__main__":
    sys.exit(main())
