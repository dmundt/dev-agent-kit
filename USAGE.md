# dev-agent-kit: Usage Guide

## Core rule

**Use an agent to delegate a reasoning role. Use a skill to apply a focused procedure.**

The main coding agent implements. Toolkit agents are specialists.

## Default workflow

```text
planner? -> main agent -> verify-change -> reviewer -> fix? -> precommit
```

Exceptional paths:

```text
failing behavior -> debugger
security-sensitive change -> security-reviewer
```

## Agents

- `planner`: architecture, API, ownership, cross-component plans.
- `reviewer`: finished diff, actionable findings only.
- `debugger`: reproduce, collect evidence, establish root cause, minimal fix.
- `security-reviewer`: auth, secrets, boundaries, crypto, persistence.

## Skills

- Common: `verify-change`, `debug-failure`, `precommit`.
- Release: `versioning`, `changelog`.
- Go: `go-concurrency`, `go-api`.
- C: `c-memory`, `c-api`.
- C++: `cpp-lifetime`, `cpp-api`.
- Rust: `rust-unsafe`, `rust-api`.
- HTML: `html-semantics`.
- HTMX: `htmx-interactions`.
- CSS: `css-layout`.

Use technology skills only when the changed code touches that concern.

Claude explicit selection examples:

```text
/changelog review CHANGELOG.md
/versioning determine the next release version
/html-semantics review the changed templates
/htmx-interactions review this interaction
/css-layout review the changed styles
/verify-change
/precommit
```

Keep project architecture, invariants, build commands, and test commands in the consumer project's `AGENTS.md`.
