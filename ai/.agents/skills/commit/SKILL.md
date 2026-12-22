---
name: commit
description: Generate a Conventional Commit message for local changes or a Git revision or range. Never commit.
disable-model-invocation: true
---

Output only a concise Conventional Commit message. Never stage, commit or push.
Max 72 characters per line. Use `*` bullets for multiple changes.

1. Choose the first applicable source:
   * Explicit revision or range: run `git diff --stat '<ref>'` only.
     Reject options. Never fall back to local changes for an explicit ref.
   * Otherwise run `git diff --stat --cached`. If nonempty, use only staged changes.
   * If the index has no changes, run `git diff --stat` and `git status
     --short -uall`. Generate the message from unstaged changes and relevant
     untracked files. Use session context to exclude unrelated work.
2. If unsure or changes are partially staged, inspect
   `git diff -U1 [--cached | '<ref>'] -- <paths> | head -n 1500` using
   the same source. Omit the option for unstaged changes.
3. Match compatible style and scope conventions from:
   ```sh
   git log -100 --no-merges --format=%s | grep -E '^[a-z]+(\([^)]+\))?!?: ' | grep -Eiv '\b(release|version)\b|: v?[0-9]+\.[0-9]+' | awk -F'[()]' '!seen[/^[a-z]+\(/ ? $(2) : ""]++' | head -3 | cut -c1-72
   ```
4. If `git rev-parse --abbrev-ref HEAD` contains an issue number, append a
   blank line and `Issue: <repo>#<number>`. Get the repository name with
   `basename "$(git rev-parse --show-toplevel)"`.
