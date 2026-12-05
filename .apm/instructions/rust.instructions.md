# Rust policy

- Prefer safe Rust and explicit ownership.
- Avoid unnecessary cloning and interior mutability.
- Preserve public API contracts.
- Treat unsafe code as a trust boundary.
- Establish safety, lifetime, aliasing, initialization, and synchronization invariants.
- Use repository verification; where appropriate run `cargo fmt --check`, `cargo check`, `cargo test`, and `cargo clippy --all-targets --all-features`.
