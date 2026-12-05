# HTMX policy

- Keep HTTP and server-rendered HTML as the primary interaction model.
- Return HTML or HTML fragments for htmx requests rather than introducing JSON APIs without a concrete need.
- Make request trigger, target, swap behavior, and resulting DOM structure explicit.
- Preserve semantic HTML and normal form/link behavior where practical.
- Use `hx-boost` when progressive enhancement of existing links/forms is the intended behavior.
- Keep validation and authorization authoritative on the server.
- Review history behavior when URL changes are user-visible or navigable.
- Avoid unnecessary custom JavaScript when htmx attributes or server responses express the interaction clearly.
