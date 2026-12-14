---
name: council
description: Review a change or plan with three independent reviewers on different models, and loop until they agree.
disable-model-invocation: true
license: MIT
---

# Council

Run [review-loop](../review-loop/SKILL.md) with three reviewers per round
instead of one. Its scope, budget, brief, finding rules, and stop conditions
all apply. This file only lists what changes.

Use a council when the user asks for one. For critical changes (auth,
permissions, customer data, payments, hard-to-undo migrations), suggest it
to the user rather than starting it unasked.

## Before the first round

Fix known issues, answer outstanding PR comments, and run the relevant checks.
Give the council the current implementation, not one with known defects.

## Seats

Use the members the user names. Otherwise use the council seats in
[model-map](../model-map/SKILL.md). Use different model families. Prefer
different providers when the host offers more than one. If a seat's model is
unavailable, report it and run with the remaining seats. Do not substitute.

Start all seats in parallel with the same review-loop brief. Add this line:

```text
Also give a score out of 10. Do not deduct points for missing permanent tests
on narrow fixes, UI polish, or rare cases when the brief includes proof.
```

## Each round

- Do not edit scoped files while any seat still reviews them. Check each
  result against the code as it arrives, and decide the fixes while the
  other seats finish.
- Merge findings across seats. Treat duplicates as one finding and note which
  seats raised it. Agreement across seats raises confidence, not severity.
- A round ends when every seat replied or failed. A failed seat is not
  approval. Report it.
- Each fresh review after fixes is a new round and uses the shared budget.

Stop when every remaining seat gives APPROVE on the current behavior, with no
open blocker or should-fix. Never add tests or helpers just to raise a score
once the real defects are fixed.

## Report

Put the results in the PR description when the work ends in a PR. Edit the
description rather than posting a comment. Otherwise put them in the final
reply.

```markdown
## Council review

Rounds: 2

| Seat | Round 1 | Round 2 |
| --- | --- | --- |
| <model> | 7/10 | 9/10 |
```

Write `no score` when a seat gave none. Name a model only when the host
confirmed it.
