# dev-agent-kit

Minimal shared engineering toolkit for Microsoft APM.

Languages: Go, C, C++, Rust.  
Web technologies: HTML, HTMX, CSS.  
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
- Harness-neutral behavioral regression cases under `tests/`.

## Consumer install

Until `v0.1.0` is tagged:

```yaml
name: my-project
version: 1.0.0

targets:
  - copilot
  - claude

dependencies:
  apm:
    - dmundt/dev-agent-kit#main
```

After the release tag exists, pin:

```yaml
dependencies:
  apm:
    - dmundt/dev-agent-kit#v0.1.0
```

Then run:

```bash
apm install
```

Commit the consumer project's `apm.yml` and generated `apm.lock.yaml`. For reproducible CI/fresh clones use `apm install --frozen`.

## Generated harness files

`.apm/` is the package source. APM deploys primitives into each selected harness's native locations. Do not maintain generated `.claude/`, `.github/agents`, or `.agents/skills` copies in this repository.

## Development

```bash
bash ./scripts/test-static.sh
```

Behavioral specifications are in `tests/manifest.yaml` and `tests/cases/`.

See `USAGE.md` and `CHEATSHEET.md`.

## License

MIT. See `LICENSE`.
