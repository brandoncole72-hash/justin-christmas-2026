# CLAUDE.md — Scraper & Data Pipeline Rules

<!-- Starter template from Dad's Christmas 2026 kit. Fill every [bracket], delete what doesn't apply, keep it under ~150 lines. Claude reads this every session. -->

## Project
[One sentence: what this repo collects, from where, and who uses the data.]

## Stack
- Python [3.11+], package manager: [uv / pip / poetry]
- Fetch: [httpx (HTTP/2) / Scrapy]; browser: [Playwright, only when the page needs JS]
- Parse/validate: [BeautifulSoup / selectolax], Pydantic v2
- Storage: [SQLite / Postgres / DuckDB / Parquet]
- Quality: pytest, Ruff[, mypy]

## Commands
- Install: `[uv sync]`
- Tests: `pytest -q`
- Lint/format: `ruff check . && ruff format --check .`
- Run crawler: `[python -m scraper.run --source <name>]`
- Small smoke crawl (few pages, no writes): `[python -m scraper.run --source <name> --limit 20 --dry-run]`

## Architecture
- Keep stages separate: fetch -> parse -> validate (Pydantic) -> load (idempotent upsert).
- Prefer embedded JSON (`__NEXT_DATA__`, JSON-LD), sitemap.xml, feeds, or public XHR/JSON endpoints over fragile CSS selectors.
- Save raw responses (HTML/JSON snapshots) so parsers can be re-run and tested offline.
- Every record carries `source_url` and `fetched_at`; dedupe on a canonical key.

## Scraping rules (non-negotiable)
- Check `robots.txt` and the site's Terms of Service before adding any source; record the decision in the source's config.
- Identify honestly with a descriptive User-Agent and contact. Never evade bot detection, solve CAPTCHAs, or get around logins or paywalls.
- Rate limit per domain (concurrency cap + delay), honor `Retry-After`, and back off exponentially with jitter on 429/5xx.
- Use conditional requests (ETag / If-Modified-Since) and caching so unchanged pages aren't re-fetched.
- Retries must be safe: writes are idempotent upserts keyed on the record's natural key.
- Collect public facts only. No personal data (names, emails, phones, profiles) unless it is explicitly licensed for this use.
- If a source changes its rules or starts blocking, stop and ask me rather than working around it.

## Data contracts
- Every output table/file has a Pydantic model (or JSON Schema) that defines required fields, types, and allowed values.
- A parser or schema change needs a fixture test built from a saved snapshot.
- Alert on schema drift: null-rate spikes, missing fields, or row counts far off the recent baseline.

## Never do
- Commit secrets, cookies, tokens, `.env` files, or raw dumps of private data. Read secrets from environment variables.
- Disable TLS verification, timeouts, or rate limits to "make it faster".
- Rewrite working code or reformat unrelated files in a feature change.
- Mark a task done without running the tests.

## Workflow
- Before changing more than 2 files, propose a short plan and wait for my go.
- One feature per branch. Every fixed bug gets a regression test that failed before the fix.
- Verify before done: run `pytest -q` and `ruff check .`, show the output, and summarize the diff. I read every diff.
- When unsure about a library version or API, check the current docs instead of guessing.
