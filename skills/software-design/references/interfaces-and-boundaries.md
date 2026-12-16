# Interfaces and Boundaries

A deep module provides useful behavior through an interface that is simpler than its implementation.
Judge depth by what callers need to know, not by how much code is hidden behind a method.

- **Hide decisions, not just code.** Keep representation, storage, sequencing, and other internal
  choices behind the boundary unless callers actually need to control them. Information leaks when a
  choice made inside one module must also be understood or repeated elsewhere.
- **Make the contract visible.** Inspect a normal call and a failing one. State preconditions,
  effects, and recovery behavior where callers can find them. Prefer a type or API that prevents
  misuse to documentation that merely warns about it.
- **Remove avoidable errors through semantics.** If a contract can safely make a case ordinary,
  do so. For example, deleting an already-absent item can succeed when the contract is to ensure
  absence. Do not hide authorization failures, corruption, or ambiguous outcomes.

**Check:** Could the implementation change without forcing callers to change? Can callers use and
recover from the operation without reading its internals?
