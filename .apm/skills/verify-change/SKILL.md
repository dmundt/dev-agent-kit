---
name: verify-change
description: Verify a completed code change using project-defined build, test and analysis commands.
---
1. Identify changed files and affected components.
2. Determine repository-defined verification commands.
3. Run focused tests first.
4. Run applicable full tests and static analysis.
5. Run relevant language-specific verification.
6. Inspect the final diff.

Report exact commands and results. Never claim success for an unexecuted command or weaken verification to obtain PASS.
