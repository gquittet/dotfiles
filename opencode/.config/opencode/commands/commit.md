---
description: Generate a conventional commit message [7c488572|main..HEAD]
---

Output only a concise Conventional Commit message. Never commit.
Max 72 chars/line. Use * bullets for multiple changes.
If branch !`git rev-parse --abbrev-ref HEAD` contains an issue number,
append a blank line and Issue: !`basename "$(git rev-parse --show-toplevel)"`#<number>.

Match style and scope conventions where compatible:
!`git log -100 --no-merges --format=%s 2>/dev/null | grep -E '^[a-z]+(\([^)]+\))?!?: ' | grep -Eiv '\b(release|version)\b|: v?[0-9]+\.[0-9]+' | awk -F'[()]' '!seen[/^[a-z]+\(/ ? $(2) : ""]++' | head -3 | cut -c1-72`

Use session context. For uncertain or partially staged changes only:
`git diff -U1 $ARGUMENTS -- <paths> | head -n 1500` (default --cached).

!`sh -c 'git diff --stat "${1:---cached}"' sh "$ARGUMENTS"`

