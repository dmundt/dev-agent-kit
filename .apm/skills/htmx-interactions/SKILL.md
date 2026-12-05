---
name: htmx-interactions
description: Review htmx requests, triggers, targets, swaps, server-rendered fragments, history, validation, request state, and security boundaries.
---
For each affected interaction establish request method/URL, trigger, submitted values, target, swap strategy, expected response fragment, validation/error behavior, and history behavior when relevant.

Check stale/duplicate DOM, incorrect targets/swaps, lost form state, duplicate submission, focus after swaps, out-of-band swap ownership, request indicators/disabled state, CSRF handling where applicable, fallback behavior where progressive enhancement is required, client-only authorization assumptions, and unnecessary JavaScript.

Prefer server-rendered HTML fragments and declarative htmx behavior when they satisfy the requirement.
