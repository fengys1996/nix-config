# Comments and Documentation

A good comment gives the reader information they need but cannot readily infer from the code.
Before writing one, ask what the reader would otherwise have to guess.

- **At an interface, write the contract first.** Explain what the caller must supply, what the
  operation guarantees, and any relevant side effects or failure states. Include details such as
  units, bounds, or ownership only when getting them wrong would matter. A caller should not have to
  read the implementation to use it correctly.
- **Inside the implementation, explain decisions and constraints.** Record why the ordering
  matters, what invariant a block preserves, or why the obvious alternative fails. Put a shared
  rule where it is enforced; refer to it rather than copying it elsewhere.
- **Fix the code before adding a workaround in prose.** If a better name, type, or simpler control
  flow makes the point clear, prefer that. Remove comments that merely narrate the code, and update
  or delete comments when their contract or rationale changes.

For `drop(state); callback(event);`, `// Release the lock.` repeats the code.
`// Callbacks may re-enter the registry, so release the lock before invoking them.` explains why the
order must not change.

**Check:** Can a reader use the interface without reading its body? Does each implementation
comment explain something that would still be hard to infer from well-written code?
