# skills

My agent skills and global instructions for Claude Code and Codex.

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

## Skills and sources

| Skill | Source | License |
| --- | --- | --- |
| `model-map` | Own | MIT |
| `finish-change`, `review-loop`, `council` | Own, adapted from [t3dotgg/tstack](https://github.com/t3dotgg/tstack) | MIT |
| `grilling`, `grill-me`, `grill-with-docs`, `domain-modeling`, `prototype`, `handoff` | [mattpocock/skills](https://github.com/mattpocock/skills) | MIT |
| `create-verification-skill`, `maintain-verification-skill`, `bro`, `unslop`, `technical-writing` | [cursor/plugins pstack](https://github.com/cursor/plugins/tree/main/harness/pstack) | MIT |
| `deslop` | [cursor/plugins cursor-team-kit](https://github.com/cursor/plugins/tree/main/cursor-team-kit) | MIT |
| `frontend-design` | [anthropics/skills](https://github.com/anthropics/skills) | Apache-2.0 |

Third-party skills are copied here so one clone sets up a machine. Their
license texts are in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md). My own
work is under the [MIT license](LICENSE).

These skills are installed separately from their upstream and are ignored by
git here: `find-skills` from
[vercel-labs/skills](https://github.com/vercel-labs/skills), and `aspire` and
`aspireify` from [microsoft/aspire-skills](https://github.com/microsoft/aspire-skills).
Re-run the installer after installing them to link them for Claude.
