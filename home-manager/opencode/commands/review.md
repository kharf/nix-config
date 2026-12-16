---
description: Review changes with read-only reviewer agent in current session
agent: reviewer
subagent: false
---

Review changes for correctness, regressions, security risks, and IaC/infra traps.

Scope: $ARGUMENTS
- If scope is empty, inspect working copy (`jj status` and `jj diff --stat`, then targeted `jj diff` excluding lockfile noise).
- If scope specifies multiple repo paths, inspect each repo via `shell` `workdir` and group findings by repo.
- If scope specifies files or revset, inspect that target (`jj diff -r <rev>` / `jj show <rev>` / `read`).
- Read surrounding code before raising findings.
