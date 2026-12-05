# dev-agent-kit

Minimal shared engineering toolkit for Microsoft APM.

Languages/technologies: Go, C, C++, Rust, HTML, HTMX, CSS.
Targets: GitHub Copilot, Claude Code.

## Model

- Instructions: persistent engineering policy.
- Skills: focused repeatable procedures.
- Agents: focused reasoning roles.
- Project `AGENTS.md`: project-specific architecture and commands.
- Hooks/CI: deterministic enforcement when required.

## Contents

- Common and technology-specific instruction policies.
- 4 agents: planner, reviewer, debugger, security-reviewer.
- Focused skills for verification, debugging, APIs, memory/lifetime, concurrency, unsafe code, HTML semantics, HTMX interactions, and CSS layout.

## Consumer install

Add this package to the consuming project's `apm.yml`, then run:

```bash
apm install
```

Commit the consumer project's `apm.yml` and generated `apm.lock.yaml`.
For CI and reproducible fresh clones:

```bash
apm install --frozen
```

See `USAGE.md` and `CHEATSHEET.md`.
