# fly

A personal agent skill stack for T3 Code. One copy of each skill serves both Claude Code and Codex threads.

> [!WARNING]
> fly lets the agent commit, push, and open PRs without asking you, and `/fly auto` also lets it merge and deploy. The Autonomy section of `skills/fly/SKILL.md` holds the exact gates and overrides the playbooks. If you want different ones, edit that section and the matching Approval gates section of `CONVENTIONS.md` together before you install.

## Install

```bash
./install.sh              # link skills into ~/.agents/skills and ~/.claude/skills, agents into ~/.claude/agents
./install.sh --uninstall  # remove only the links this repo created
```

Existing entries that don't point at this repo are skipped and reported. Start a new thread, then run `/setup-fly` to pick models per role. The choices land in `fly-models.md` in this repo, which `install.sh` links to `~/.agents/fly-models.md`.

## Start here

- `/fly <task>`: the working style. Uses Build for code changes and the authoring, eval, babysit, shipping, and opening-a-PR playbooks for their tasks. Applies the principles. It opens PRs and waits for you before it merges or deploys.
- `/fly auto <task>`: the same working style in auto mode. It also merges and deploys without asking.
- `/fly-help <question>`: which skill, playbook or principle fits a task.
- `docs/guide/`: the long-form guide.

## Skills

| Group | Skills |
|---|---|
| Mode and setup | `fly`, `fly-help`, `setup-fly`, `automate-me` |
| Understand | `how`, `why`, `teach`, `recall`, `blast-radius`, `bro` |
| Review and cleanup | `no-comments`, `deslop`, `unslop-ui`, `react-doctor`, `benchmark-checklist`, `council` |
| Verify | `control-ui`, `control-cli`, `create-verification-skill`, `maintain-verification-skill`, `tdd` |
| Long-running work | `show-me-your-work`, `correct`, `reflect` |
| Writing | `unslop`, `technical-writing`, `typescript-best-practices` |
| CLI workflows | `gh-stack`, `cf-cli` |
| Devices | `ipad` |
| Principles | `principle-*` (17), plus 5 short ones inline in the `fly` skill's index |

Agents: `fly-agent` (routing target for fly subagents) and `comment-sicko` (used by `no-comments`).

## Rules

`CONVENTIONS.md` is the spec every skill follows: host tool mapping for Claude Code, Codex and T3, the model config format and defaults, the approval gates, and the test rule. The agent reads the gates and the test rule from the Autonomy section of `skills/fly/SKILL.md`. No other file restates them.

## Credits

Both agents, the principles, and most skills come from Lauren Tan's [pstack](https://github.com/cursor/plugins/tree/main/pstack). `deslop`, `control-ui`, and `control-cli` come from Cursor's [cursor-team-kit](https://github.com/cursor/plugins/tree/main/cursor-team-kit). `react-doctor` comes from Million Software's [react-doctor](https://github.com/millionco/react-doctor). fly adapts them for Claude Code and Codex in T3 Code. `council` comes from Theo Browne's [tstack](https://github.com/t3dotgg/tstack), with its default members set to Claude Opus, GPT-6.3 Astra and Gemini 4 Neon.

`gh-stack` comes from GitHub's official skill. fly adapts the submission examples to open PRs ready for review. [Upstream skill in gh-stack v0.3.0](https://github.com/github/gh-stack/tree/v0.3.0/skills/gh-stack)

## License

fly is MIT licensed. The exception is `skills/react-doctor`, which keeps Million Software's modified MIT license. That license requires written permission to use the skill as AI training or evaluation data, or to sell it as a hosted product. `LICENSE` has the full text of every notice.
