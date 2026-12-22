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
| Root-cause analysis, demanding backend change, version compatibility | GPT Astra, or Claude Opus | high (Opus: medium) |
| New view or UI workflow, design and implementation | Claude Opus | medium (high if needed) |
| Graphics as code and 3D: SVG, icons, illustrations, WebGL/Three.js, shaders, game engines and prototypes | GPT Astra | high |
| Code review | GPT Astra, or Claude Opus if Astra wrote the change | high |
| Architecture, migration planning, design review | GPT Astra | high |
| Critical review: auth, permissions, customer data, payments, hard-to-undo migrations | GPT Astra, plus Claude Opus as a second reviewer | xhigh (Opus: high) |
| Coordinating broad work across several projects | Claude Opus | high |
| Bulk mechanical edits, wide read-only searches | Claude Sonnet or Claude Opus | low |

For a council review, use two seats: Claude Opus high and GPT Astra xhigh.

## Resolve the family to a model

The table names families, not versions. Always use the newest version of the
family in the host's current catalog (in River: `orchestrator_capabilities`).
For example, if the catalog lists `gpt-6.3-astra` and `gpt-6.2-astra`, GPT
Astra means `gpt-6.3-astra`. When a newer Astra appears, use that instead. Do not
hardcode version IDs or pick an older version unless the user names it.

## Fast mode for GPT models

Until 2026-12-31, set the fast service tier (in River: `serviceTier:
priority`) for GPT models. From 2027-01-01 on, use the default tier unless
the user asks for fast.

## Rules

- Prefer a reviewer from a different model family than the implementer.
- If the named family or effort is unavailable, say so. Do not substitute
  silently.
- If Claude hits its usage limit, use GPT Astra high instead and tell the
  user. Astra may review Astra's work when the reviewer starts in a fresh
  thread without the implementer's history.
- Do not use GPT Sol unless the user names it.
- Use Claude Fable only when the user names it for the task.
- Do not raise effort above the table for difficulty alone. Raise it one step
  when a run at the listed effort failed the task's check.
- Report the model and effort used only when the host confirmed them.

When a newer model in a listed family appears, or a new family fits a role
better, suggest updating this map to the user with a short reason. Change the
map only with the user's decision, and record the reason and sources in
[NOTES.md](NOTES.md).
