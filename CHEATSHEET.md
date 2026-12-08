# dev-agent-kit cheat sheet

## Rule

- Agent = reasoning role.
- Skill = focused procedure.
- Main agent = implementation.

## Workflow

```text
planner? -> main agent -> verify-change -> reviewer -> fix? -> precommit
```

## Agents

- `planner`: plan complex change.
- `reviewer`: review completed diff.
- `debugger`: investigate failure from evidence.
- `security-reviewer`: review security-sensitive changes.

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

## APM

```bash
apm install
apm install --frozen
```

Commit `apm.yml` and generated `apm.lock.yaml` together.
