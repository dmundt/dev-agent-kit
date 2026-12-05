# Go policy

- Prefer simple idiomatic Go and the standard library when practical.
- Keep packages cohesive; define interfaces near consumers.
- Avoid unnecessary interfaces and global mutable state.
- Preserve `errors.Is` and `errors.As` behavior.
- Propagate `context.Context` through blocking and I/O operations.
- Establish goroutine, channel, state, cancellation, shutdown, and resource ownership.
- Use repository-defined verification; where appropriate run `go test ./...`, `go vet ./...`, and `go test -race ./...`.
