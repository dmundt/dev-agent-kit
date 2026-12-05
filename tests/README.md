# Behavioral tests

`manifest.yaml` maps each case to a skill or agent. Each `.md` file is a prompt; the matching `.expect` file contains `MUST:` and `MUST_NOT:` behavioral assertions.

Run static integrity checks:

```bash
bash ./scripts/test-static.sh
```

For behavioral evaluation, run each prompt in a fresh harness session with the named primitive. PASS requires all `MUST` expectations and no `MUST_NOT` behavior.

Keep these cases harness-neutral. APM installation validates packaging/deployment, not semantic model behavior.
