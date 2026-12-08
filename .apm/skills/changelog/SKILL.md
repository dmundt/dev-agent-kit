---
name: changelog
description: Create and maintain CHANGELOG.md using Keep a Changelog 1.1.0 conventions and Semantic Versioning-aware release sections.
---
# Changelog guidance

Use Keep a Changelog 1.1.0 as the primary format guidance.

The changelog is a curated, reverse-chronological record of notable changes for people. Do not substitute a raw Git log.

## Structure

Use:

```markdown
# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://<scrubbed-url-domain>/en/1.1.0/), and this project adheres to [Semantic Versioning](https://<scrubbed-url-domain>/spec/v2.0.0.html).

## [Unreleased]

## [X.Y.Z] - YYYY-MM-DD
```

Keep `Unreleased` first. Put the newest released version immediately below it.

Use only categories that contain notable changes:

- Added: new functionality.
- Changed: changes to existing functionality.
- Deprecated: functionality that will be removed later.
- Removed: functionality removed now.
- Fixed: bug fixes.
- Security: vulnerability/security fixes appropriate for public disclosure.

Do not add empty category headings.

## Writing entries

Each entry should:

- describe a notable user/operator/developer-facing change;
- state the observable effect rather than narrating implementation steps;
- be concise and understandable without reading commits;
- identify breaking changes, removals and deprecations explicitly;
- combine multiple commits that implement one logical change into one entry when appropriate.

Usually omit:

- formatting-only changes;
- routine refactors with no consumer-visible effect;
- merge commits;
- internal test churn;
- implementation details that do not change supported behavior.

Do not omit an important change merely because it is internal if it changes performance, security, compatibility, deployment, operational behavior, or another documented contract that consumers rely on.

## Unreleased workflow

During development:

1. Add notable changes to `Unreleased` as they become known.
2. Place each entry under the correct category.
3. Keep entries curated rather than copying commit messages.

At release time:

1. Determine the release version using the project's versioning policy.
2. Move the relevant `Unreleased` entries into `## [X.Y.Z] - YYYY-MM-DD`.
3. Keep release sections in reverse chronological order.
4. Leave a new `Unreleased` section at the top.
5. Update comparison/reference links when the repository uses them.
6. Verify changelog content matches the artifact being released.

Do not invent the release date, version, tags, issue numbers, CVE identifiers, or compatibility claims. Inspect authoritative project state when available.

## Released history

Do not silently rewrite released history to describe a different artifact. Corrections that make an existing entry more accurate are allowed, but preserve the meaning of what was released.

If a release is yanked, retain it in the changelog and mark it `[YANKED]` rather than deleting its history.

## Relationship to versioning

This skill writes and reviews changelog content. Use the `versioning` skill when the task also requires selecting a Semantic Version, validating release compatibility, or coordinating version/tag consistency.

## Output for review-only requests

CHANGELOG STATUS:
MISSING NOTABLE CHANGES:
MISCLASSIFIED ENTRIES:
BREAKING/DEPRECATED/REMOVED ITEMS:
RECOMMENDED EDITS:
