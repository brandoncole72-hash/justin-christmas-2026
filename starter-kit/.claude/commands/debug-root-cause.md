---
description: Find the root cause before changing anything, prove it with a failing test, then fix
argument-hint: [what happens vs what should happen, plus steps to reproduce]
---
Here's the bug: $ARGUMENTS

1. Reproduce it. If you can't, tell me exactly what you need (input, snapshot, log, command).
2. Find the root cause before changing anything. Trace it to the specific line or data condition, and explain how you found it so I learn the method. Rule out the obvious alternatives.
3. Write a test that fails because of this root cause, and show me the failure.
4. Make the smallest fix that addresses the cause, not the symptom.
5. Run `pytest -q` and `ruff check .`, show the output, and summarize the diff.

If the bug comes from a site changing its layout, also say how to make that parser less fragile next time.
