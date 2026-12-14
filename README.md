# skills

My agent skills and global instructions for Claude Code and Codex. Private.

## Install on a new machine

```sh
git clone https://github.com/hulkkii/skills ~/.agents/skills
```

Then run the installer from the clone:

- Windows: `pwsh ~/.agents/skills/install.ps1`. Needs Developer Mode or an
  administrator shell for symlinks. Do not use `install.sh` from Git Bash: its
  `ln -s` copies instead of linking.
- macOS, Linux, WSL: `sh ~/.agents/skills/install.sh`

The installer:

- links each skill folder into `~/.claude/skills/` (Codex reads
  `~/.agents/skills` directly),
- links `~/.codex/AGENTS.md` to `global/AGENTS.md`,
- creates `~/.claude/CLAUDE.md` that imports it.

It never overwrites an existing file. It warns and skips instead. Re-running it
is safe, and needed after adding a skill. To update: `git pull`.

## Layout

- `<skill>/SKILL.md`: one folder per skill.
- `global/AGENTS.md`: global instructions shared by Codex and Claude.
- `skills-cheat-sheet.html`: overview of the skills.

## Skills and sources

| Skill | Source | License |
| --- | --- | --- |
| `finish-change`, `review-loop`, `council` | Own, adapted from [t3dotgg/tstack](https://github.com/t3dotgg/tstack) | MIT, Theo Browne |
| `model-map` | Own | |
| `grilling`, `grill-me`, `grill-with-docs`, `domain-modeling`, `prototype`, `handoff` | [mattpocock/skills](https://github.com/mattpocock/skills) | MIT |
| `create-verification-skill`, `maintain-verification-skill`, `bro`, `unslop`, `technical-writing` | [cursor/plugins pstack](https://github.com/cursor/plugins/tree/main/harness/pstack) | See upstream |
| `frontend-design` | [anthropics/skills](https://github.com/anthropics/skills) | See upstream |
| `find-skills` | [vercel-labs/skills](https://github.com/vercel-labs/skills) | See upstream |
| `aspire`, `aspireify` | Aspire | See upstream |
| `deslop` | Unknown | Check before publishing |

Third-party skills are copied here so one clone sets up a machine. Check their
licenses before making this repo public.
