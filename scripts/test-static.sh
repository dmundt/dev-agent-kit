#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"

python3 - "$ROOT" <<'PY'
import datetime as dt
import re
import sys
from pathlib import Path

root = Path(sys.argv[1])
errors = []

def fail(message):
    errors.append(message)

def frontmatter(path):
    text = path.read_text(encoding="utf-8")
    lines = text.splitlines()
    if len(lines) < 4 or lines[0] != "---":
        fail(f"missing opening frontmatter delimiter: {path.relative_to(root)}")
        return {}, text
    try:
        end = lines.index("---", 1)
    except ValueError:
        fail(f"missing closing frontmatter delimiter: {path.relative_to(root)}")
        return {}, text
    values = {}
    for line in lines[1:end]:
        if ":" in line:
            key, value = line.split(":", 1)
            values[key.strip()] = value.strip()
    return values, text

# Minimal manifest validation without external YAML dependencies.
apm = (root / "apm.yml").read_text(encoding="utf-8")
for pattern, label in [
    (r"(?m)^name:\s*dev-agent-kit\s*$", "package name"),
    (r"(?m)^version:\s*0\.1\.0\s*$", "package version"),
    (r"(?m)^\s*-\s+copilot\s*$", "copilot target"),
    (r"(?m)^\s*-\s+claude\s*$", "claude target"),
]:
    if not re.search(pattern, apm):
        fail(f"apm.yml missing or invalid {label}")

names = set()
for path in sorted((root / ".apm/agents").glob("*.agent.md")):
    meta, _ = frontmatter(path)
    name = meta.get("name", "")
    description = meta.get("description", "")
    if not name:
        fail(f"missing agent name: {path.relative_to(root)}")
    if not description:
        fail(f"missing agent description: {path.relative_to(root)}")
    if name in names:
        fail(f"duplicate primitive name: {name}")
    names.add(name)

skills = set()
for directory in sorted((root / ".apm/skills").iterdir()):
    if not directory.is_dir():
        continue
    path = directory / "SKILL.md"
    if not path.is_file():
        fail(f"missing SKILL.md: {directory.relative_to(root)}")
        continue
    meta, _ = frontmatter(path)
    name = meta.get("name", "")
    description = meta.get("description", "")
    if name != directory.name:
        fail(f"skill name {name!r} != directory {directory.name!r}")
    if not re.fullmatch(r"[a-z0-9]+(?:-[a-z0-9]+)*", name):
        fail(f"invalid skill name: {name!r}")
    if not description:
        fail(f"missing skill description: {path.relative_to(root)}")
    if name in names:
        fail(f"duplicate primitive name: {name}")
    names.add(name)
    skills.add(name)

for path in sorted((root / ".apm/instructions").glob("*.instructions.md")):
    if not path.read_text(encoding="utf-8").strip():
        fail(f"empty instruction file: {path.relative_to(root)}")

manifest = (root / "tests/manifest.yaml").read_text(encoding="utf-8")
case_rows = re.findall(r"-\s*\{\s*id:\s*([^,]+),\s*target:\s*([^,]+),\s*primitive:\s*([^,]+),\s*prompt:\s*([^,]+),\s*expect:\s*([^}]+)\}", manifest)
if not case_rows:
    fail("tests/manifest.yaml contains no parseable cases")
seen_ids = set()
for case_id, target, primitive, prompt, expect in case_rows:
    case_id, target, primitive = case_id.strip(), target.strip(), primitive.strip()
    prompt, expect = prompt.strip(), expect.strip()
    if case_id in seen_ids:
        fail(f"duplicate test case id: {case_id}")
    seen_ids.add(case_id)
    if target not in {"skill", "agent"}:
        fail(f"invalid target for {case_id}: {target}")
    if primitive not in names:
        fail(f"unknown primitive for {case_id}: {primitive}")
    prompt_path = root / "tests" / prompt
    expect_path = root / expect
    if not prompt_path.is_file():
        fail(f"missing prompt for {case_id}: {prompt_path.relative_to(root)}")
    if not expect_path.is_file():
        fail(f"missing expectation for {case_id}: {expect_path.relative_to(root)}")
    elif not re.search(r"(?m)^MUST(?:_NOT)?:", expect_path.read_text(encoding="utf-8")):
        fail(f"expectation has no MUST/MUST_NOT assertions: {expect_path.relative_to(root)}")

# Keep a Changelog structural validation.
changelog_path = root / "CHANGELOG.md"
if not changelog_path.is_file():
    fail("missing CHANGELOG.md")
else:
    text = changelog_path.read_text(encoding="utf-8")
    lines = text.splitlines()
    if not lines or lines[0] != "# Changelog":
        fail("CHANGELOG.md must start with '# Changelog'")
    if "Keep a Changelog" not in text:
        fail("CHANGELOG.md must reference Keep a Changelog")
    if "Semantic Versioning" not in text:
        fail("CHANGELOG.md must reference Semantic Versioning")

    h2 = [(i + 1, m.group(1), m.group(2)) for i, line in enumerate(lines)
          if (m := re.fullmatch(r"## \[([^]]+)\](?: - (\d{4}-\d{2}-\d{2}))?(?: \[YANKED\])?", line))]
    if not h2 or h2[0][1] != "Unreleased":
        fail("CHANGELOG.md must place ## [Unreleased] before released versions")

    allowed = {"Added", "Changed", "Deprecated", "Removed", "Fixed", "Security"}
    version_re = re.compile(r"0|[1-9]\d*")
    seen_versions = set()
    released = []
    references = set(re.findall(r"(?m)^\[([^]]+)\]:\s+\S+\s*$", text))

    for pos, (line_no, version, date) in enumerate(h2):
        end = h2[pos + 1][0] - 1 if pos + 1 < len(h2) else len(lines)
        block = lines[line_no:end]
        categories = []
        for offset, line in enumerate(block, start=line_no + 1):
            if line.startswith("### "):
                category = line[4:]
                categories.append((offset, category))
                if category not in allowed:
                    fail(f"CHANGELOG.md:{offset}: unknown change category {category!r}")
        for idx, (category_line, category) in enumerate(categories):
            next_line = categories[idx + 1][0] - 1 if idx + 1 < len(categories) else end
            content = lines[category_line:next_line]
            if not any(re.match(r"^-\s+\S", line) for line in content):
                fail(f"CHANGELOG.md:{category_line}: empty change category {category!r}")
        if len({c for _, c in categories}) != len(categories):
            fail(f"CHANGELOG.md:{line_no}: duplicate change category")

        if version == "Unreleased":
            if date:
                fail("Unreleased section must not have a date")
            continue
        parts = version.split(".")
        if len(parts) != 3 or not all(version_re.fullmatch(p) for p in parts):
            fail(f"CHANGELOG.md:{line_no}: invalid release version {version!r}")
            continue
        if version in seen_versions:
            fail(f"CHANGELOG.md:{line_no}: duplicate release version {version}")
        seen_versions.add(version)
        if not date:
            fail(f"CHANGELOG.md:{line_no}: released version requires YYYY-MM-DD date")
        else:
            try:
                parsed_date = dt.date.fromisoformat(date)
            except ValueError:
                fail(f"CHANGELOG.md:{line_no}: invalid release date {date}")
                parsed_date = None
        released.append((tuple(map(int, parts)), parsed_date, version, line_no))
        if version not in references:
            fail(f"CHANGELOG.md:{line_no}: missing link reference for [{version}]")

    for previous, current in zip(released, released[1:]):
        if previous[0] <= current[0]:
            fail(f"CHANGELOG.md:{current[3]}: releases must be newest version first")
        if previous[1] and current[1] and previous[1] < current[1]:
            fail(f"CHANGELOG.md:{current[3]}: release dates must be newest first")

    if released and "Unreleased" not in references:
        fail("CHANGELOG.md missing [Unreleased] comparison link")

# Documentation inventory must mention every skill.
docs = "\n".join((root / name).read_text(encoding="utf-8") for name in ["README.md", "USAGE.md", "CHEATSHEET.md"])
for name in sorted(skills):
    if f"`{name}`" not in docs:
        fail(f"skill not documented: {name}")

if errors:
    for error in errors:
        print(f"FAIL: {error}", file=sys.stderr)
    raise SystemExit(1)

print(f"PASS: {len(names)} primitives, {len(case_rows)} behavioral cases")
print("PASS: changelog structure")
print("PASS: toolkit static checks")
PY
