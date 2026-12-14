---
name: review-loop
description: Review a change with an independent agent.
disable-model-invocation: true
license: MIT
---

# Review loop

You own the change. Another agent reviews it. Fix what is right, push back
with evidence, and keep the change small. This works on local changes and PRs.

## Budget

- Default: three rounds. Review the whole change in round one. Later rounds
  cover changed behavior and open findings.
- Extend to five only when the user asks, or an evidenced blocker or should-fix
  remains in security, permissions, data loss, or state and concurrency.
- Use one reviewer per round, unless the user asked for a
  [council](../council/SKILL.md) or model-map names a second reviewer for
  the change. Run both reviewers in parallel with the same brief and merge
  their findings. Reviewers must not start other agents.
- Stop on approval or only nits. Formatting and comment-only fixes, declined
  nits, and deleting or trimming low-value tests need no new round unless they
  change the meaning under review.
- Track each finding by ID, severity, and outcome. Keep this in the conversation
  unless the project already has a suitable place for it.

## 1. Scope the change

Read the request and later corrections. State the acceptance criteria and what
is out of scope. Pick the review focus: code by default, UX or architecture
when requested. Keep one loop and one budget for the agreed unit.

Run `git status --short`. Preserve unrelated work. Separate the owned changes
by path or diff when possible. Ask only if ownership cannot be established.

For uncommitted work, compare against `HEAD` and include owned untracked files.
For a branch or PR, fetch its actual base and use the merge base. Honor a base
the user names. Record that SHA and use one diff command throughout the loop.
For a design without code, record the document or capture being reviewed
instead.

Use `deslop` on the owned diff only, before the first review. If it is unavailable,
remove unnecessary code yourself. Run the relevant checks and state any
failures or missing proof in the review brief. Record
`git diff --shortstat <base>` as the starting size.

## 2. Start the reviewer

Use the model and provider the user names. Otherwise pick the reviewer for
the review focus from [model-map](../model-map/SKILL.md). Keep the same
reviewer model for every round of one loop.

Follow the host's delegation rules. Start a fresh review task each round.
Do not send review work to a top-level thread or start nested reviewers.

The reviewer starts with no history. Fill in the brief below. Keep your
preferred solution and earlier reasoning out of round one so the reviewer can
reach its own conclusion.

```text
Review only. Do not edit, commit, push, post comments, or start other agents.

Repo: <absolute path>
Base: <SHA>
Change: <diff command> (also read owned untracked files: <paths or none>)
Request: <the user's request and corrections>
Acceptance criteria: <list>
Out of scope: <list>
Focus: <code | UX | architecture>
Checks: <commands and results, including failing or missing proof>

Read the change and enough surrounding context to check the acceptance criteria.
Code: check behavior, callers, contracts, and unnecessary implementation.
UX: check the supplied screens or running flow, accessibility, and task completion.
Architecture: check ownership, dependencies, compatibility, and migration costs.
Separate observed failures from hypotheses.

Hold the change to the smallest one that meets the criteria. Flag code,
guards, or tests the criteria do not need, and name the fix (delete, trim,
or fold). Ask for a permanent test only when you can name a realistic future
regression that existing checks miss. Missing tests for rare cases, UI polish,
other paths, small performance costs, and extra compatibility are nits.

blocker = an acceptance criterion fails, or a concrete security or data-loss risk.
should-fix = a demonstrated defect in scope that callers or users will hit.
nit = an optional improvement or work outside the agreed scope.

Reply in this format:
VERDICT: APPROVE or CHANGES
R1 [blocker|should-fix|nit] <file>:<line> <claim>. Evidence: <...>. Fix: <smallest fix>
Keep IDs stable across rounds.
```

Freeze the scoped files during review. Follow the host's completion mechanism.
A timeout, failure, or missing reply is not approval. Cancel a failed or
abandoned task before starting a replacement.

## 3. Answer findings

Check every claim and its severity yourself. A reviewer is allowed to be wrong.
Do not dismiss a concrete security or data-loss risk because it is uncommon.
A request for a test that does not meet the repo's testing bar is a nit,
whatever label it came with.

- Agree: make the smallest fix. Prefer removing or narrowing code to adding
  another helper, flag, or layer. Prove the fix with a reproduction, a
  throwaway test, or a runtime check. Keep a new test only if it meets the
  repo's testing bar.
- Disagree: explain why, with source or observed behavior.
- Nit or unrelated work: decline briefly. Keep useful follow-ups separate.

Update the finding list. Run checks affected by the fix. Reuse earlier evidence
only while its code, dependencies, configuration, and runtime inputs still
match. Run required final checks on the final change.

Compare `git diff --shortstat <base>` with the starting size. If review grew
the change, cut it back before the next round. Do not agree just to end the
loop.

## 4. Review the fix or stop

If behavior changed or a blocker or should-fix is disputed, request another
round while budget remains. Supply the original brief, the current diff, the
changes since the last round, and each finding's outcome with evidence
(`fixed:`, `disagree:`, or `declined:`). Ask the reviewer to mark each old
finding `resolved` or `still open: <reason>`, and to check only open findings
and changed code.

Approval requires APPROVE on the current behavior, no unresolved blocker or
should-fix, and no concern of your own. Only nits may be declined without a new
round. If a disagreement survives two rounds or the budget ends, report
the unresolved findings and both positions. Do not call the change approved.
A behavior fix made after the last permitted round is unreviewed. Say so.

Do not commit, push, or merge just because the loop ended. Follow the user's
requested endpoint. Report the reviewer and round count, verdict, material
fixes, declined findings, diff size before and after review, and remaining
limits. Name models only when verified. If no endpoint was requested, leave
local changes uncommitted.
