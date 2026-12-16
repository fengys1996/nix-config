# Responsibilities and Layers

Place a rule with the module that owns the invariant and has the information to enforce it. Pull
complexity down when that module can handle it once instead of requiring every caller to handle it.
Keep genuinely different caller policies out of shared internals.

- **Give each layer a distinct job.** A layer should translate, enforce a policy, or expose a
  different abstraction. A wrapper that forwards the same parameters, results, and failures usually
  adds navigation without reducing what callers must know.
- **Group code by shared decisions.** Put behavior together when it must change together to preserve
  an invariant. Keep it apart when it can change independently, even if it runs in the same request.
- **Generalize for real commonality.** Reuse an abstraction when multiple use cases share a stable
  contract. Keep domain-specific policy at the appropriate boundary; avoid flags or hooks for
  hypothetical consumers.

**Check:** Name the decision this module owns. If you remove the proposed layer, what concrete
burden returns to callers or other modules?
