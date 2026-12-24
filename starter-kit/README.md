# Justin's Claude Code Starter Kit

The working setup behind the playbook: project memory, slash commands, two review subagents, and a hook that runs your tests after every edit. Tuned for scraper and data-pipeline repos, Claude Code first, with `AGENTS.md` so Codex follows the same rules.

## What's inside

| File | What it does |
| --- | --- |
| `CLAUDE.md` | Project memory for Claude Code: stack, commands, scraping rules (robots/ToS, rate limits, retries, idempotency, no secrets, no personal data), data contracts, never-do list, verify-before-done. |
| `AGENTS.md` | The same rules for Codex. Keep the two in sync. |
| `.claude/commands/plan-feature.md` | `/plan-feature [feature]`: plan files, data changes, edge cases, tests, and risks before any code changes. |
| `.claude/commands/review-changes.md` | `/review-changes`: strict senior review of uncommitted changes, ranked by severity, no fixes. (Named so it does not clash with the built-in `/review`.) |
| `.claude/commands/debug-root-cause.md` | `/debug-root-cause [bug]`: reproduce, find the root cause, write a failing test, then fix. |
| `.claude/commands/new-spider.md` | `/new-spider [source] [fields]`: check robots/ToS, prefer JSON/sitemaps, scaffold a polite spider with tests. |
| `.claude/commands/data-contract-test.md` | `/data-contract-test [output]`: propose a contract, then test it against saved samples. |
| `.claude/commands/quiz-me.md` | `/quiz-me`: five questions on what we built this session, with hints instead of answers. |
| `.claude/agents/code-reviewer.md` | Subagent that reviews diffs for bugs, idempotency, secrets, and missing tests. Read-only. |
| `.claude/agents/scraper-auditor.md` | Subagent that audits robots/ToS compliance, rate limiting, retries, selector fragility, and personal-data handling. Read-only. |
| `.claude/settings.json` | PostToolUse hook: after Claude edits or writes a file, run the tests. |
| `.claude/hooks/run-tests.sh` | The hook script. Change `TEST_CMD` (default `pytest -q`) to your test command. Failures are fed back to Claude so it fixes them. |

## 5-minute setup

1. Copy the kit into your repo root (see below).
2. Open `CLAUDE.md` and `AGENTS.md` and fill in every `[bracket]`: stack, commands, storage.
3. Set your test command in `.claude/hooks/run-tests.sh` if it isn't `pytest -q`, and make the script executable: `chmod +x .claude/hooks/run-tests.sh`.
4. Start Claude Code in the repo. Run `/hooks` to confirm the PostToolUse hook is loaded. If you copied `.claude/settings.json` while Claude Code was already running, restart it.
5. Try `/plan-feature add ETag caching to the fetcher`, then ask Claude to "use the scraper-auditor subagent on this repo".

## Copy into a repo

From a clone or download of this folder:

```bash
# macOS / Linux (the dot keeps the hidden .claude folder)
cp -R starter-kit/. /path/to/your-repo/
```

```powershell
# Windows PowerShell
Copy-Item -Recurse -Force .\starter-kit\* C:\path\to\your-repo\
Copy-Item -Recurse -Force .\starter-kit\.claude C:\path\to\your-repo\
```

If the repo already has a `CLAUDE.md`, `AGENTS.md`, or `.claude/settings.json`, merge instead of overwriting: keep your project's specifics and add the rules, commands, and hook you want.

## Notes

- Custom commands in `.claude/commands/` still work; Claude Code now treats them like skills, so you can also move one to `.claude/skills/<name>/SKILL.md`.
- The hook skips quietly when pytest isn't installed or no tests exist yet.
- Commit `.claude/` so the setup travels with the repo. Never commit secrets or `.env` files.

Love, Dad
