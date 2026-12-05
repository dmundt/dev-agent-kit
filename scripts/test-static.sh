#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
fail=0
bad() { printf 'FAIL: %s\n' "$*" >&2; fail=1; }
for f in "$ROOT"/.apm/agents/*.agent.md; do
  grep -q '^name:' "$f" || bad "missing agent name: ${f#$ROOT/}"
  grep -q '^description:' "$f" || bad "missing agent description: ${f#$ROOT/}"
done
for d in "$ROOT"/.apm/skills/*; do
  f="$d/SKILL.md"
  [[ -f "$f" ]] || { bad "missing SKILL.md: ${d#$ROOT/}"; continue; }
  expected="$(basename "$d")"
  actual="$(sed -n 's/^name:[[:space:]]*//p' "$f" | head -n1)"
  [[ "$actual" == "$expected" ]] || bad "skill name '$actual' != '$expected'"
  grep -q '^description:' "$f" || bad "missing skill description: ${f#$ROOT/}"
done
if ((fail)); then exit 1; fi
printf 'PASS: toolkit static checks\n'
