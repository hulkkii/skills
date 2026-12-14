---
name: model-map
description: Use before choosing a model or reasoning effort for a subagent, delegate, or reviewer when the user has not named one.
---

# Model map

Pick a model and reasoning effort for delegated work. The user's choice of
model, effort, provider, or workspace always wins over this map.

## Defaults by role

| Role | Model family | Effort |
| --- | --- | --- |
| Routine implementation, coordination, project memory, test-run triage | GPT Astra | medium |
| Root-cause analysis, demanding backend change, version compatibility | GPT Astra | high |
| New view or UI workflow, design and implementation | Claude Opus | high (bounded work: medium) |
| Graphics as code and 3D: SVG, icons, illustrations, WebGL/Three.js, shaders, game engines and prototypes | GPT Astra | high |
| Code review | GPT Astra, or Claude Opus if Astra wrote the change | high |
| Architecture, migration planning, design review | GPT Astra | high |
| Critical review: auth, permissions, customer data, payments, hard-to-undo migrations | GPT Astra, plus Claude Opus as a second reviewer | xhigh (Opus: high) |
| Coordinating broad work across several projects | Claude Opus | high |
| Bulk mechanical edits, wide read-only searches | Claude Sonnet or Claude Opus | low |

For a council review, use one seat each: Claude Opus high, GPT Astra xhigh,
GPT Sol high. Sol keeps the third seat for a different model family.

GPT Astra replaced GPT Sol on 2026-12-14. On the Artificial Analysis Index,
GPT-6.3 Astra medium matched GPT-6.2 Sol's best score at about half the cost
per task. Its usage numbers were still preliminary. If Astra exhausts
subscription limits, move routine work back to GPT Sol or to Claude Opus
medium.

GPT Astra tends to report findings that sound plausible but are not true or
not worth acting on, especially when it reviews another model's work. Check
each of its findings against the code before acting on it.

## Resolve the family to a model

The table names families, not versions. Always use the newest version of the
family in the host's current catalog (in River: `orchestrator_capabilities`).
For example, if the catalog lists `gpt-6.2-sol` and `gpt-6.1-sol`, GPT Sol
means `gpt-6.2-sol`. When a `gpt-6.3-sol` appears, use that instead. Do not
hardcode version IDs or pick an older version unless the user names it.

## Fast mode for GPT models

Until 2026-12-31, set the fast service tier (in River: `serviceTier:
priority`) for GPT models. It has no extra cost in December 2026. From
2027-01-01 on, use the default tier unless the user asks for fast.

## Rules

- Prefer a reviewer from a different model family than the implementer.
- If the named family or effort is unavailable, say so. Do not substitute
  silently.
- Use Claude Fable only when the user names it for the task.
- Do not raise effort above the table for difficulty alone. Raise it one step
  when a run at the listed effort failed the task's check.
- Report the model and effort used only when the host confirmed them.

When a newer model in a listed family appears, or a new family fits a role
better, suggest updating this map to the user with a short reason. Change the
map only with the user's decision.
