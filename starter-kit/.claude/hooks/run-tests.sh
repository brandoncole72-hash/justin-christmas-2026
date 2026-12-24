#!/usr/bin/env bash
# PostToolUse hook: run the project's tests after Claude edits a file.
# Change TEST_CMD to match the repo (for example: "uv run pytest -q" or "python -m pytest -q").
TEST_CMD="pytest -q"

cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0

# Skip quietly if the test runner isn't installed or there are no tests yet.
command -v "${TEST_CMD%% *}" >/dev/null 2>&1 || exit 0

output=$(bash -c "$TEST_CMD" 2>&1)
status=$?

# pytest exit code 5 means "no tests collected": nothing to report.
if [ "$status" -eq 0 ] || [ "$status" -eq 5 ]; then
  exit 0
fi

# Exit 2 makes Claude see stderr from a PostToolUse hook, so it can fix the failure.
{
  echo "Tests failed after this edit ($TEST_CMD):"
  echo "$output" | tail -n 40
} >&2
exit 2
