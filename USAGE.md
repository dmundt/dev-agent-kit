# dev-agent-kit: Usage Guide

## Core rule

**Use an agent to delegate a reasoning role. Use a skill to apply a focused procedure.**

The main coding agent implements. Toolkit agents are specialists.

## Default workflow

```text
planner? -> main agent -> verify-change -> reviewer -> fix? -> precommit
```

- `planner?`: non-trivial changes only.
- `verify-change`: technical verification.
- `reviewer`: independent finished-diff review.
- `precommit`: final repository gate; never commits automatically.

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
- Go: `go-concurrency`, `go-api`.
- C: `c-memory`, `c-api`.
- C++: `cpp-lifetime`, `cpp-api`.
- Rust: `rust-unsafe`, `rust-api`.

Claude explicit selection:

```text
/go-concurrency review the current diff
/verify-change
/precommit
```

Keep project architecture, invariants, build commands, and test commands in the consumer project's `AGENTS.md`.
