---
description: Define or tighten a data contract for an output and test it against saved samples
argument-hint: [output table/file or model name]
---
Target output: $ARGUMENTS

1. Find the model, schema, or writer that produces this output, and inspect recent saved samples or snapshots.
2. Propose the contract: required vs optional fields, types, formats (dates, URLs, currency), allowed values, uniqueness keys, and sensible ranges. Base it on what the data actually looks like, and flag fields that are inconsistent.
3. Show me the proposed contract before changing code.
4. After I approve: implement it with Pydantic v2 (strict where it matters), and add tests that
   - pass on valid saved samples,
   - fail on each broken case (missing required field, wrong type, bad format, duplicate key),
   - check null-rate and row-count drift against a baseline if the project tracks one.
5. Run `pytest -q`, report how many existing records would fail the new contract, and don't silently drop or coerce bad rows without telling me.
