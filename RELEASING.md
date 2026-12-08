# Releasing

Use the `versioning` skill to determine the release class and perform the release-readiness review.

## Release preparation

1. Establish the current released version and public API.
2. Review changes since that release.
3. Classify the highest required Semantic Versioning increment.
4. Update version declarations consistently.
5. Move notable `CHANGELOG.md` entries from `Unreleased` into the release section.
6. Run repository-defined validation.
7. Verify the intended tag exactly matches the release version.
8. Review the final diff for unrelated changes.

## Semantic Versioning

- MAJOR: incompatible public API change.
- MINOR: backward-compatible functionality addition/change.
- PATCH: backward-compatible bug fix.

## Changelog

Keep `Unreleased` at the top. Use only categories containing notable consumer-facing changes: Added, Changed, Deprecated, Removed, Fixed, Security.

Do not generate the changelog by dumping Git history. Summarize consumer-visible changes.

## Publish

Tagging, pushing, publishing releases, and uploading artifacts are explicit release actions. Perform them only when requested and only after release checks pass.
