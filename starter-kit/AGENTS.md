# AGENTS.md — Scraper & Data Pipeline Rules (Codex)

<!-- Same rules as CLAUDE.md, for Codex and other agents that read AGENTS.md. Keep the two files in sync. Fill every [bracket]. -->

## Project
[One sentence: what this repo collects, from where, and who uses the data.]

## Stack
Python [3.11+], [httpx / Scrapy], [Playwright only when JS is required], Pydantic v2, [SQLite / Postgres / DuckDB], pytest, Ruff.

## Commands
- Tests: `pytest -q`
- Lint: `ruff check .`
- Smoke crawl: `[python -m scraper.run --source <name> --limit 20 --dry-run]`

## How to work
- Read this file before editing. For non-trivial changes, propose a short plan first.
- Keep diffs minimal, typed, and tested. No unrelated edits or reformatting.
- Stages stay separate: fetch -> parse -> validate (Pydantic) -> load (idempotent upsert).
- Prefer embedded JSON, sitemaps, feeds, or public JSON endpoints over fragile CSS selectors.
- Before finishing: run `pytest -q` and `ruff check .`, and report the results plus a summary of the diff.

## Scraping rules
- Respect `robots.txt`, the site's Terms of Service, and published rate limits. Public data only.
- Honest User-Agent with contact. No CAPTCHA solving, bot-detection evasion, or login/paywall bypass.
- Per-domain concurrency limits, timeouts on every request, exponential backoff with jitter, and `Retry-After` handling.
- Use ETag / If-Modified-Since caching; make writes idempotent so retries never duplicate rows.
- No personal data unless explicitly licensed. If a source blocks or changes its rules, stop and ask.

## Data contracts
- Each output has a Pydantic model or JSON Schema. Parser or schema fixes get a regression fixture from a saved snapshot.

## Never
- Commit API keys, cookies, tokens, `.env` files, or private data dumps.
- Disable TLS verification, timeouts, or rate limits.
- Claim success without showing test output.
