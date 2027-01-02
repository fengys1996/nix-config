---
name: code-review
description: Review local changes, files, or GitHub PRs for design, correctness, and complexity.
---

# Code Review

First decide whether the approach is worth pursuing. Then check correctness and look for
complexity the change could avoid.

Treat the review target as read-only by default. Do not edit code, switch the user's branch,
or post to GitHub.

## 1. Define the review scope

Follow the user's request. If no scope is specified, review uncommitted changes first. If the
working tree is clean, review the current branch against the default branch.

For a GitHub PR, read the description, commit history, linked issues, design documents, and
existing feedback as needed to understand the intent and prior discussion. On a follow-up review,
focus on changes since the last review.

Prefer the local repository, but verify that the code matches the target revision. If isolation
is necessary, create a temporary worktree or clone. Clean up only the temporary workspaces you
created. Do not switch the user's branch or disturb local changes.

Read the applicable project guidelines. Follow callers and callees beyond the diff.

### Independent review

For complex or high-risk changes, ask the `reviewer` subagent to review independently in parallel
with you. Base this decision on complexity and risk, not diff size.

Give `reviewer` the scope, intent, and necessary context without sharing your conclusions.

As the primary agent, cross-check both sets of findings and merge duplicates. Resolve disagreements
using the code, tests, and design contracts. You are responsible for the final verdict.

## 2. Assess the design direction

- Whose problem does this solve? What real use cases or measurements support it?
- How does the project solve similar problems? Does this responsibility belong at this layer?
- Do the benefits justify the added dependencies, configuration, and maintenance costs?
  Do repeated special cases point to a common root cause?

If the approach is flawed, explain the alternative and what complexity it removes. Still report
concrete correctness issues and regression risks in the current implementation. Avoid polishing
details that the alternative would replace.

## 3. Review the implementation

- Correctness: Which inputs now behave differently? Trace them through the old and new paths.
  Check boundary conditions and key invariants.
- Interfaces and resources: Does the code honor existing contracts? Are resources released and
  state left consistent on failure, cancellation, and concurrent execution?
- Compatibility: Check changes to public APIs, configuration, stored data, protocols, observable
  behavior, and upgrade and rollback guarantees.
- Performance and security: Where relevant, check hot paths, benchmark comparability, input
  validation, and permission boundaries.
- Tests: Do they cover key state transitions and failure paths? Would they catch a broken
  implementation?

## 4. Look for unnecessary complexity

What would be lost if you removed a new abstraction, option, special case, comment, or test?
If you cannot name an affected requirement, caller, constraint, or regression scenario, consider
recommending removal or simplification.

## 5. Verify findings

Try to disprove each finding before reporting it. Check whether actual call paths, upstream
validation, existing constraints, or design contracts rule out the failure.

For each defect, identify the code location, trigger, and concrete consequence. Distinguish issues
introduced or worsened by this change from unrelated pre-existing issues. Investigate uncertainties
before asking for human input. Omit unsupported speculation.

An author's acknowledgment establishes intent, not approval. Check known risks against existing
contracts, compatibility policies, and approved designs. Report contract violations as defects
unless an approved exception applies.

### Keep verification costs low

Start with source analysis and existing results. For GitHub PRs, verify that CI ran against the
reviewed revision and that the relevant checks actually ran and covered the scenario. Reuse passing
results instead of repeating equivalent checks locally. Green CI says nothing about untested paths.

When local verification is necessary, run the smallest check that can settle the question. Avoid
unnecessary full builds and test suites. For Rust, prefer `mbx` to reuse compilation work and
limit checks to the relevant crates or individual tests.

## 6. Write the review report

By default, write the full report in Simplified Chinese as a Markdown file under `code-review/`
in the system temporary directory. Choose a filename that identifies the target without overwriting
an existing report. Keep reports outside the repository unless the user requests otherwise.

Start with the review target, date and time, and actual revision reviewed. For a PR, include the
URL, target branch, and base and head commit SHAs. For local changes, record the base commit and
whether the review included uncommitted changes.

In chat, briefly state the verdict, main findings, and absolute path to the report.

Use the structure below and omit empty sections. For simple changes, fold the overview and design
assessment into the verdict. Order blockers and non-blocking suggestions separately by decreasing
severity. Use one or two sentences for simple findings. For GitHub PRs, place each English comment
draft under its finding rather than repeating the drafts at the end.

### Verdict

State whether you recommend merging, whether the design direction is sound, and why. If you found
no issues, say so directly. Independently of the merge recommendation, always state whether
additional human review is needed. If none is needed, say so explicitly.

### Human review

List only decisions or uncertainties that require human judgment, such as unclear requirements,
undocumented constraints, or critical behavior you could not verify. For each, explain what needs
to be decided, why the evidence is insufficient, and where to look in the code. Distinguish open
questions from confirmed defects.

### Change overview

Explain the original problem, the approach, what behaves differently, and who or what is affected.
Show how the modules work together around the main logic. Cite key code locations rather than
reciting the diff file by file. For complex changes, use tables, Mermaid flowcharts, or sequence
diagrams where helpful to explain execution paths, interactions, or state transitions.

### Suggested reading order (optional)

For large or cross-module changes, list key locations (`path:line`) in the order that best explains
the core logic. Say what to look for at each stop and how it connects to the next.

### Design assessment

Explain the key trade-offs in light of actual requirements. Do the benefits justify the added
complexity? If a better approach exists, compare its strengths and weaknesses with the current one.

### Known risks and compatibility

Report material compatibility changes, limitations, and operational risks even if the PR description
already mentions them or the design explicitly accepts them. Explain who is affected, what changes
for them, and any available mitigations or migration paths. Distinguish intentional trade-offs from
regressions and cite relevant approvals or design decisions where available.

### Blocking issues

Give each issue a short title, location (`path:line`), trigger, concrete impact, and suggested fix.

### Non-blocking suggestions

Cite the code, describe the improvement, and explain its benefit. Omit personal preferences.

### Verification

Distinguish reused CI results from checks run locally during this review. Report the outcomes and
identify any critical paths that remain unverified.

## 7. Draft GitHub PR comments

For PRs only, draft comments in concise, professional English. Address one issue per comment.
State the trigger, consequence, and suggested fix directly. Skip pleasantries, restatements of the
code, and unnecessary explanations.

Follow the project's commenting conventions. Otherwise, use these prefixes:

- No prefix: an issue that must be resolved before merging.
- `suggestion:`: a non-blocking improvement.
- `nit:`: a minor, non-blocking detail such as naming or wording.
- `question:`: a request for clarification, non-blocking by default. Do not disguise a required
  change as a question.

Do not block a merge over personal preferences or look for nits to fill a review.

Anchor inline comments to relevant changed lines. Put cross-file design concerns in the review
body. Avoid repeating existing feedback and group similar findings where practical. Keep documented
risks in the report, but comment on them only if you have new evidence, a concern, or a question.

Check the PR revision before creating or submitting a review. If it has changed, verify that each
finding still applies and its line anchor is correct. Do not post stale comments. Ask the user to
reconfirm any materially revised drafts.

Create a pending review only with explicit user authorization and only from approved drafts.
Submitting the review requires separate explicit authorization.
