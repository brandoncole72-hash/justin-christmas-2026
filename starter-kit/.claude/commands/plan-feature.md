---
description: Plan a feature before any code changes (files, data, edge cases, tests, risks)
argument-hint: [feature description]
---
I want to add: $ARGUMENTS

Don't write or change any code yet.

1. Read CLAUDE.md and the parts of the repo this would touch.
2. Give me a plan:
   - files to add or change, and why
   - data model / schema-contract changes
   - edge cases and failure modes (network errors, rate limits, partial pages, duplicates, reruns)
   - how we'll test it, including fixtures from saved snapshots
   - anything risky, and anything that touches scraping rules (robots.txt, ToS, PII)
3. Ask me up to 3 questions if the spec is unclear.

Wait for my go before implementing. Once approved, work on a branch, add the tests, run `pytest -q`, and show me the diff.
