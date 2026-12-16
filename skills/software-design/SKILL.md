---
name: software-design
description: >-
  Design or review software modules, APIs, and architecture using principles from A Philosophy of
  Software Design. Use for interface design, module boundaries, or refactoring proposals where
  reducing complexity is the goal.
---

# Software Design

Start with a concrete use case or likely change. Inspect the callers and the implementation before
judging an abstraction. Locate the complexity before proposing a place to move it.

Read only the references relevant to the decision:

- Why is this hard to understand or change, and is it worth fixing?
  [Complexity and change](references/complexity-and-change.md)
- What must callers know, and what can the module hide?
  [Interfaces and boundaries](references/interfaces-and-boundaries.md)
- Who should own this behavior, and does another layer help?
  [Responsibilities and layers](references/responsibilities-and-layers.md)
- What should this comment explain that the code does not?
  [Comments and documentation](references/comments-and-documentation.md)

- **Design:** Start with the simplest viable option. Compare alternatives when they change a real
  trade-off. Recommend one and say which caller or future change benefits, what cost remains, and
  how to verify it.
- **Review:** For each material finding, cite the code, explain the consequence for a caller or a
  change, and suggest the smallest useful fix. Separate evidence from speculation. If there is no
  material issue, say so.
