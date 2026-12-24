---
description: Scaffold a polite, tested spider for a public source
argument-hint: [source name or URL] [fields to collect]
---
Scaffold a new spider for: $ARGUMENTS

Before writing code:
1. Check the source's `robots.txt` and Terms of Service for the paths we need. Report what you found; if crawling isn't allowed, stop and tell me.
2. Look for cheaper, sturdier sources first: sitemap.xml, RSS/Atom, embedded JSON (`__NEXT_DATA__`, JSON-LD), or public JSON/XHR endpoints. Propose which to use.

Then build it following the repo's layout and CLAUDE.md:
- fetch -> parse -> validate (Pydantic v2 model for the requested fields) -> idempotent upsert
- honest User-Agent, timeouts, per-domain rate limit, backoff with jitter, `Retry-After`, ETag / If-Modified-Since where supported
- save raw snapshots for offline re-parsing
- no personal data unless I explicitly say it's licensed

Tests: parser tests from saved snapshots (commit small fixtures, not live fetches), a robots.txt check, a retry/backoff test, and an idempotent-upsert test.

Finish by running `pytest -q` and a dry-run smoke crawl of about 20 pages, and show me both outputs.
