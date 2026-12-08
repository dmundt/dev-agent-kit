---
name: versioning
description: Determine and validate release versions, release readiness, tags and changelog entries using Semantic Versioning 2.0.0.
---
# Versioning and release guidance

Use Semantic Versioning 2.0.0.

Before proposing a version, establish the project's declared public API and current released version.

## Version classification

- MAJOR: incompatible public API change.
- MINOR: backward-compatible functionality addition or change.
- PATCH: backward-compatible bug fix.

Support pre-release identifiers and build metadata when the project uses them.

## Version procedure

1. Identify the current released version from authoritative project metadata or tags.
2. Identify the public API relevant to consumers.
3. Compare notable changes since that release.
4. Separate public compatibility changes from internal-only changes.
5. Determine the highest required SemVer increment.
6. Propose exactly one next version and explain the compatibility reason.
7. Check that version declarations, changelog, release notes and intended tag agree.

## Changelog guidance

Prefer a human-readable changelog organized by release rather than a raw Git log.
Maintain an `Unreleased` section for notable changes not yet released.
Use only relevant categories: Added, Changed, Deprecated, Removed, Fixed, Security.
Describe consumer-visible impact. Omit routine refactors, formatting, test-only churn and implementation detail unless they materially affect consumers.

For a release:
1. Move relevant `Unreleased` entries into the new version section.
2. Record the release version and project-standard release date when dated sections are used.
3. Leave a new empty `Unreleased` section.
4. Make breaking changes, deprecations and removals explicit.
5. Ensure security notes disclose only information appropriate for public release.

## Release readiness

Verify required tests pass; version declarations agree; changelog/release notes describe the release; required generated artifacts or lockfiles are current; unrelated changes are absent; intended tag matches the version; compatibility impact matches the selected SemVer class.

Do not create a tag, publish a release, push artifacts or modify versions unless explicitly requested.

## Output

CURRENT VERSION:
PUBLIC API IMPACT:
SEMVER CLASS: MAJOR | MINOR | PATCH
PROPOSED VERSION:
CHANGELOG ACTIONS:
RELEASE CHECKS:
BLOCKERS:
