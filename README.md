# Project instructions for Codex/Claude

[AGENTS.md](AGENTS.md) contains the everyday rules for working together, checking results, and communicating clearly. Personal preferences and the Computer Use timeout rule stay in the user's global instructions.

## Start a project

From this directory, run the following command with your project path.

```bash
bash templates/new-task-setup.sh "/path/to/project"
```

This copies `AGENTS.md`. Add `--research` before the path to include the two research skills. Existing files and skill directories are left alone. Edits stay local to the project. The script does not change Git branches, permissions, or tool settings.

Add the project's test commands, data locations, and local conventions to its copy of `AGENTS.md`. For work that spans sessions, leave one brief note with the decisions, evidence, unresolved questions, and next action.

## Research

| When you need to… | Use |
| --- | --- |
| Prepare a methods-focused seminar handout | [paper-summary](.agents/skills/paper-summary/SKILL.md) |
| Test a paper's main claim or a proposal's research design | [research-critique](.agents/skills/research-critique/SKILL.md) |

The [seminar rubric](.agents/skills/paper-summary/references/rubric.md) retains the original six criteria. Use numerical scores only on request. [MEMORY.md](MEMORY.md) holds maintenance notes for this collection.

## Existing Claude projects

Older projects link directly to files under `.claude/commands`, `.claude/agents`, `.claude/hooks`, and `templates`. Those paths remain available for compatibility. Existing projects control their own hook settings. New projects do not inherit them. Leave this directory in place while other projects link to it.
