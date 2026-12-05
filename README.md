# dev-agent-kit

Minimal shared engineering toolkit for Microsoft APM.

Languages: Go, C, C++, Rust.
Targets: GitHub Copilot, Claude Code.

## Model

- Instructions: persistent engineering policy.
- Skills: focused repeatable procedures.
- Agents: focused reasoning roles.
- Project `AGENTS.md`: project-specific architecture and commands.
- Hooks/CI: deterministic enforcement when required.

## Contents

- 5 instruction policies: common + Go/C/C++/Rust.
- 4 agents: planner, reviewer, debugger, security-reviewer.
- 11 focused skills.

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
