#!/usr/bin/env python3
"""Configure the GitHub repository after the site is published.

Sets the repository description, topics, homepage, enables GitHub Pages with
the built site as the source, and opens the starter issues.

Everything here needs a token with `repo`, `pages` and `workflow` scopes.
The token is read from ~/.hermes/state/gh_token and never printed.

Usage:
    python3 scripts/configure-repo.py [--dry-run]
"""

from __future__ import annotations

import argparse
import json
import os
import sys
import urllib.error
import urllib.request

REPO = "tomorrowpc-arch/100-year-projection"
API = f"https://api.github.com/repos/{REPO}"
PAGES_URL = f"https://{REPO.split('/')[0]}.github.io/{REPO.split('/')[1]}/"
TOKEN_PATH = os.path.expanduser("~/.hermes/state/gh_token")

DESCRIPTION = (
    "An AI-assisted open knowledge system for long-horizon thinking. "
    "A markdown wiki maintained by an AI agent through three commands: "
    "ingest, do I know about X, and new idea."
)

TOPICS = [
    "knowledge-base",
    "wiki",
    "ai-agent",
    "markdown",
    "self-growing",
    "knowledge-management",
    "open-source",
    "digital-garden",
]

ISSUES = [
    {
        "title": "Which agent runtime should this ship adapters for?",
        "body": (
            "The framework is agent-agnostic: an agent reads `AGENTS.md` and "
            "operates the wiki through three commands. `GEMINI.md` is included "
            "as a companion entry point today.\n\n"
            "Which runtime should get a companion file next — Claude Code, "
            "Cursor, Codex, Aider, or something else?\n\n"
            "A companion file is a short pointer to `AGENTS.md` for runtimes "
            "that look for a differently-named file. If you use one of these "
            "runtimes and would rather not paste the rules by hand, say so "
            "here and it will be added.\n\n"
            "(If you would rather just point your runtime at `AGENTS.md` "
            "directly, that works too and needs no change here.)"
        ),
    },
    {
        "title": "How do you run the lint on a personal wiki?",
        "body": (
            "`.cron/lint-weekly.sh` reports orphan pages, broken wikilinks, "
            "missing frontmatter, tags outside the taxonomy, stale pages and "
            "oversized pages.\n\n"
            "It currently reads `WIKI_PATH` (defaulting to `~/wiki`) and "
            "writes its report to `~/.hermes/logs/wiki-lint.log`.\n\n"
            "**Question for people running this outside Hermes:** where do "
            "your lint reports live, and which checks would you want added?\n\n"
            "The script is plain bash plus a Python block, so porting it to "
            "cron, systemd, launchd or a GitHub Action should be easy. "
            "Pull requests with a working setup for your platform are welcome."
        ),
    },
    {
        "title": "Which knowledge domain should the schema cover next?",
        "body": (
            "`docs/SCHEMA.md` defines nine domains (personal growth, health, "
            "finance, career, relationships, hobbies, tech, life events, meta) "
            "and locks the tag vocabulary.\n\n"
            "**Question:** which domain is missing for your use, and what "
            "sub-tags would it need?\n\n"
            "Adding a domain means editing the taxonomy table in "
            "`docs/SCHEMA.md` first — tags are locked, and a tag that is not "
            "in the table is reported by lint. See `CONTRIBUTING.md` for the "
            "proposal format.\n\n"
            "A worked example of a domain in use helps more than a proposal "
            "alone, so if you have one, please include it."
        ),
    },
    {
        "title": "First impressions of the README",
        "body": (
            "This is a documentation issue, not a bug.\n\n"
            "**If you just arrived:** what was unclear?\n\n"
            "**If you have set it up:** what surprised you — a missing step, a "
            "command that did not do what the docs implied, a rule that was "
            "not enforced?\n\n"
            "The three commands are `ingest <url|file|transcript>`, "
            "`do I know about X?` and `new idea: <thought>`. Everything else "
            "is plumbing the agent handles. If any part of that is unclear "
            "in practice, that is a documentation bug worth reporting."
        ),
    },
]


# api.github.com is not reachable directly from this host; the chain proxy on
# 10808 provides a US exit, which also keeps the request inside GitHub's
# supported region list. Override with GITHUB_API_PROXY if the port differs.
PROXY = os.environ.get("GITHUB_API_PROXY", "http://127.0.0.1:10808")
_OPENER = urllib.request.build_opener(
    urllib.request.ProxyHandler({"http": PROXY, "https": PROXY})
)


def request(method: str, url: str, token: str, payload: dict | None = None) -> tuple[int, str]:
    data = json.dumps(payload).encode() if payload is not None else None
    req = urllib.request.Request(
        url,
        data=data,
        method=method,
        headers={
            "Authorization": f"Bearer {token}",
            "Accept": "application/vnd.github+json",
            "X-GitHub-Api-Version": "2022-11-28",
            "User-Agent": "100yp-configure",
            **({"Content-Type": "application/json"} if data else {}),
        },
    )
    try:
        with _OPENER.open(req, timeout=30) as r:
            return r.status, r.read().decode("utf-8", "replace")
    except urllib.error.HTTPError as e:
        return e.code, e.read().decode("utf-8", "replace")
    except Exception as e:  # noqa: BLE001
        return 0, f"{type(e).__name__}: {e}"


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--dry-run", action="store_true", help="show what would change")
    args = ap.parse_args()

    if not os.path.exists(TOKEN_PATH):
        print(f"No token at {TOKEN_PATH}", file=sys.stderr)
        return 2
    token = open(TOKEN_PATH, encoding="utf-8").read().strip()
    if not token:
        print("Token file is empty", file=sys.stderr)
        return 2

    failures = 0

    if args.dry_run:
        print("Would set:")
        print(f"  description: {DESCRIPTION}")
        print(f"  homepage:    {PAGES_URL}")
        print(f"  topics:      {', '.join(TOPICS)}")
        print(f"  pages:       build_type=workflow, source=GitHub Actions")
        print(f"  issues:      {len(ISSUES)} starter issues")
        return 0

    # 1. Repository metadata
    status, body = request("PATCH", API, token, {
        "description": DESCRIPTION,
        "homepage": PAGES_URL,
        "topics": TOPICS,
    })
    if status in (200, 201):
        print("OK  repository metadata (description, homepage, topics)")
    else:
        failures += 1
        print(f"ERR repository metadata: HTTP {status} {body[:200]}")

    # 2. Enable GitHub Pages with the Actions workflow as the source.
    status, body = request("POST", f"{API}/pages", token, {
        "build_type": "workflow",
    })
    if status in (201, 409):
        # 409 means it already exists; try updating instead.
        if status == 409:
            status2, body2 = request("PUT", f"{API}/pages", token, {"build_type": "workflow"})
            if status2 in (200, 204):
                print("OK  GitHub Pages source set to GitHub Actions (updated)")
            else:
                failures += 1
                print(f"ERR Pages update: HTTP {status2} {body2[:200]}")
        else:
            print("OK  GitHub Pages created with the Actions workflow as source")
    elif status == 422:
        # Already enabled — not a failure.
        print("OK  GitHub Pages already enabled")
    else:
        failures += 1
        print(f"ERR GitHub Pages: HTTP {status} {body[:200]}")

    # 3. Starter issues
    for issue in ISSUES:
        status, body = request("POST", f"{API}/issues", token, issue)
        if status == 201:
            try:
                num = json.loads(body).get("number")
            except Exception:
                num = "?"
            print(f"OK  issue #{num}: {issue['title']}")
        else:
            failures += 1
            print(f"ERR issue '{issue['title'][:40]}': HTTP {status} {body[:160]}")

    print()
    if failures:
        print(f"{failures} operation(s) failed")
        return 1
    print("All operations succeeded")
    return 0


if __name__ == "__main__":
    sys.exit(main())
