# CSS policy

- Prefer normal document flow, Flexbox, and Grid before manual positioning.
- Keep selectors simple and scoped to stable semantics or component classes.
- Minimize specificity escalation and avoid `!important` unless a documented override requires it.
- Preserve responsive behavior across narrow and wide layouts.
- Preserve visible keyboard focus and usable interactive states.
- Respect reduced-motion preferences for non-essential motion.
- Avoid fixed dimensions that cause text clipping or overflow under zoom, localization, or dynamic content.
- Use project design tokens/custom properties where they already exist.
- Do not introduce a new styling system for a local change.
