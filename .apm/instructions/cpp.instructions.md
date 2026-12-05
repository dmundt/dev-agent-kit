# C++ policy

- Prefer RAII and explicit ownership/lifetime.
- Prefer value semantics where appropriate; minimize raw ownership.
- Avoid undefined behavior and speculative abstraction.
- Review lifetime, dangling references, iterator invalidation, move/copy semantics, exception safety, bounds, concurrency, and API compatibility.
- Preserve ABI when required.
