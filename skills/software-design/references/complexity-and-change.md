# Complexity and Change

Complexity is what makes a system hard to understand or change. Measure it against a concrete task,
not by file count or lines of code.

- **Change amplification:** Trace a likely change. If the same decision must be made in several
  places, identify which module should own it. Several edits can be necessary when they represent
  genuinely different decisions.
- **Cognitive load:** List what a reader or caller has to know to proceed. Look for incidental
  steps, hidden state, and duplicated rules, not just long functions.
- **Unknown unknowns:** Find what a reasonable maintainer could miss altogether: an undocumented
  ordering rule, an implicit dependency, or an invariant enforced elsewhere. Make the relationship
  explicit or remove it.

Compare the simplest working design with a focused improvement. Prefer an improvement that removes
a concrete recurring burden over speculative flexibility. A local fix is enough if a wider rewrite
would move more complexity than it removes.

**Check:** Walk through the same change before and after. What does the maintainer no longer need
to know or touch?
