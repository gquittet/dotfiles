---
description: Generate a conventional commit message [7c488572|main..HEAD]
---

Output only a concise Conventional Commit message. Never commit.
Max 72 chars/line. Use * bullets for multiple changes.
If branch !`git rev-parse --abbrev-ref HEAD` contains an issue number,
append a blank line and Issue: !`basename "$(git rev-parse --show-toplevel)"`#<number>.

Use session context. For uncertain or partially staged changes only:
`git diff -U1 $ARGUMENTS -- <paths> | head -n 1500` (default --cached).

!`sh -c 'git diff --stat "${1:---cached}"' sh "$ARGUMENTS"`

