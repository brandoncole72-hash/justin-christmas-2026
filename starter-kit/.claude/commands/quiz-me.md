---
description: Quiz me on the code we built or changed this session
argument-hint: [optional: topic or file to focus on]
---
Quiz me on the code we wrote or changed this session. Focus: $ARGUMENTS

- Look at the session's changes (`git diff` against where we started, or the recent commits on this branch).
- Ask 5 questions, one at a time: how the code works, why we made the design choices we did, and what would break under a specific edge case (a retry, a layout change, a duplicate run).
- Wait for my answer each time. If I miss one, don't give the answer right away: point me to the exact file and lines to reread, then ask again.
- Mix in one question about scraping rules or data contracts if the change touched them.

At the end, give me a short score and the one area worth reviewing.
