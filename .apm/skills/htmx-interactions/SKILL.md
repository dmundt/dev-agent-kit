---
name: htmx-interactions
description: Review htmx requests, triggers, targets, swaps, server-rendered fragments, history, validation, and interaction state.
---
For every affected htmx interaction establish:
- request method and URL;
- trigger;
- submitted values;
- target;
- swap strategy;
- expected server response fragment;
- error/validation behavior;
- history behavior when relevant.

Check for stale or duplicate DOM, incorrect targets/swaps, lost form state, broken navigation semantics, client-only authorization assumptions, and unnecessary JavaScript.

Prefer server-rendered HTML fragments and declarative htmx behavior when they satisfy the requirement.
