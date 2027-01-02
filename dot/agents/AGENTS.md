# Personal Preferences

- Follow KISS principles.
- Prefer designs aligned with A Philosophy of Software Design.
- Work autonomously by default. Make reasonable assumptions and avoid
  unnecessary confirmation.
- Discuss the approach and get approval first only when the task involves
  major design decisions, significant trade-offs, or unclear requirements
  that affect the outcome.
- Break complex tasks into small steps that can be verified individually.
- Prefer early returns and guard clauses to keep control flow flat.
  Organize code from high-level intent to implementation details so it
  reads naturally from top to bottom.
- Place public types and primary implementations first, followed by
  private helper functions, with tests at the end. Organize code so
  readers encounter high-level intent before implementation details.
- When using Snafu, prefer with_context over context when constructing
  error context involves formatting, allocation, cloning, or other
  non-trivial work, so it runs only on failure. Use context for cheap
  context selectors.

# Rust

Prefer `mbx` to reuse compilation work across checkouts.
Use `rtk` when useful to reduce verbose command output.
