---
description: Strict senior review of uncommitted changes, ranked by severity, no fixes
argument-hint: [optional: path or focus area]
---
Review my uncommitted changes (staged and unstaged) like a strict senior data engineer. Focus: $ARGUMENTS

- Look at `git status` and `git diff HEAD` first. Review only what changed, plus code it directly affects.
- Check for: correctness bugs, missed edge cases, broken idempotency or retries, rate-limit/robots/ToS problems, secrets or personal data in code or fixtures, fragile selectors, schema-contract drift, missing or weak tests, and anything that violates CLAUDE.md.
- Rank findings most serious first. For each: file:line, what's wrong, why it matters, the principle behind it, and a suggested direction (not a patch).
- Call out anything good that should stay.

Don't fix anything yet. End with a one-line verdict: ship, ship after fixes, or rethink.
