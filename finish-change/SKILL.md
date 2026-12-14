---
name: finish-change
description: Take an agreed change through implementation, proof, cleanup, and independent review to the requested local, commit, or PR endpoint.
disable-model-invocation: true
license: MIT
---

# Finish change

Own the agreed unit until it is ready. Finish the work, prove it, and get an
independent review before handing it back. Keep routine decisions moving.

## Set the endpoint

Use the endpoint the user requested: verified local changes, a local commit,
or a PR ready for review or merge. If none was specified, leave verified local
changes. A requested commit authorizes committing the owned changes. A requested
PR includes committing owned changes, pushing the task's branch, and opening
or updating that PR. Use authorization already given in the task. This skill
alone adds no permission to push, merge, deploy, delete data, or rewrite history.

## Testing permission

Invoking this skill is permission to use the test methods that proof needs:
running the app or a dev server, browser automation, screenshots, simulators,
and devices. This replaces a project rule that says to ask first or leave
testing to the user, for this task only. Rules about how to test still apply.
It does not cover production systems, real customer data, or data deletion,
and it does not bypass a host approval prompt.

## Finish the unit

1. Read the request and corrections. Establish the acceptance criteria, owned
   paths, and intended endpoint. Preserve unrelated work.
2. Finish one coherent feature or fix. Keep one implementation owner for each
   path. Delegate independent work when useful, with clear boundaries, and
   pick each delegate's model from [model-map](../model-map/SKILL.md). Avoid
   splitting one behavior into tiny assignments with repeated approval gates.
3. Prove the behavior. Use the project's existing verification skill or run
   procedure. Reproduce the failure when possible, exercise the corrected
   path, and check the resulting state. A mocked test alone does not prove a
   UI or runtime flow. A throwaway test that fails before the fix and passes
   after is valid proof. Delete it unless it meets the repo's testing bar.
   If the repo has no bar, keep a test only when it guards a realistic
   regression that types, lint, and existing tests miss.
4. Clean up what this task created. Keep evidence and preserve the user's
   processes and data. Read [review-loop](../review-loop/SKILL.md) and follow
   its workflow, including code cleanup before the first independent review.
   Pass any requested agent model, provider, or council to that loop.
5. After review fixes, refresh the affected proof and required final checks.
   Update the existing progress document if the task uses one. Link evidence
   rather than copying the same status into several documents.
6. Reach the authorized endpoint. Commit only the owned changes when asked.
   For a requested PR, inspect the final diff, reuse an existing PR when
   appropriate, and report its actual checks and review state.

## PR description

Lead with the problem and why the change fixes it, not an inventory of files.
Keep it short. End with a Verification note: how the change was proved, and
which tests were kept (`Tests kept: none` is fine). Add the review-loop result
(rounds, verdict, and the reviewer model only when verified).

## Ready gate

A PR is ready only when all of these hold on the latest commit:

- Proof covers every behavior change in the diff.
- Required checks are green.
- Review bots have finished. Each finding is fixed or answered with a reason.
- No human review still requests changes.
- The branch is up to date with its base, and the host reports it mergeable.

Use the host's PR linking and watch tools when available. If the endpoint is
a PR ready to merge, handle CI and review findings until the ready gate passes.
Use the host's PR watch tool while waiting. Do not poll. Apply review-loop's
finding rules to PR feedback. Agent review passes after PR fixes use the same
round budget. If it is exhausted, report behavior fixes as unreviewed.
Do not merge or enable auto-merge unless the user authorized it. Unwatch before
handing back a ready or blocked PR.

## Ask only when needed

Continue through implementation choices within the agreed scope. Ask when a
business rule, compatibility promise, or consequential data policy needs the
user's decision, or when missing access or proof prevents completion.
Continue independent work while the question is pending.

Use the host's question tool when available. Give the concrete issue, what you
tried, and your recommended choice. No answer is not permission. Take the safe
path: leave the PR open and unmerged, and start the final message with the
question. If the review budget ends, hand back its unresolved findings rather
than restarting the loop.

Report what changed, how it was proved, the review verdict, and the endpoint
reached. Include the commit or PR link when applicable, the decisions you made
without asking, and any remaining limit. Do not call the unit done while
required proof or findings remain unresolved.
