# fly

My agent skills for Claude Code and Codex. Based on Theo Browne's
[tstack](https://github.com/t3dotgg/tstack) at commit
[`b4260d8`](https://github.com/t3dotgg/tstack/commit/b4260d887cf22bd26617cdf86847138577d46414).

## Skills

| Skill | Say | What it does |
|---|---|---|
| `fly` | "fly", `/fly <task>` | Takes a change to a PR that is ready for you to merge: proves it, files it, babysits it. Never merges. |
| `fly-auto` | "fly auto", `/fly auto <task>` | Same as `fly`, but merges the PR too, with nobody watching. |
| `council` | "council" | Gets review from three models from different providers, and loops until they agree. |
| `file-pr` | "file a PR" | Files a short PR that leads with the problem, not an inventory of changes. |
| `babysit-pr` | "babysit" | Watches a PR through CI and review bots, and fixes the real findings. |
| `slop-audit` | "slop audit" | Reads every source and test file for the junk LLMs leave, has a second agent defend each finding, and reports what can go. Changes no code. |
| `dev-perf-audit` | "dev perf audit" | Finds where your agents ran short on CPU, RAM, or compute in past sessions, and opens a ranked PR for each measured win. |
| `tenx-perf` | "tenx perf" | Tells another Opus thread that a friend found a 10x win, checks in every 1-2 hours, and keeps it hunting. |
| `modernize` | "modernize" | Rebases an old PR and decides if it should still exist. |
| `catch-up` | "catch up", "ketchup" | In an active thread, recaps what changed and lists the calls waiting on you, without changing anything. In an old one, drops and cleans up obsolete work, or modernizes it and summarizes where it stands. |
| `reframe` | "reframe" | Teaches you the expert words for what you are building, then rewrites your description with them. |
| `leaving-pr-comments` | (automatic) | Formats comments that an agent posts on your behalf. |
| `cf-cli` | (automatic) | Uses Cloudflare's `cf` CLI for Cloudflare resources and Workers projects with `cloudflare.config.ts`. |

`fly` and `fly-auto` are tstack's `full-stop` and `full-send`, renamed. Both also carry my
test rules and a decision log for longer runs, adapted from Lauren Tan's
[pstack](https://github.com/cursor/plugins/tree/main/pstack). `reframe` and the recap in
`catch-up` (her `ketchup`) come from there too.

Some skills call others. Install the ones they need too:

- `fly` and `fly-auto` use `babysit-pr`. `fly` hands `/fly auto` to `fly-auto`, and `fly-auto` uses
  the log script in `fly`.
- `file-pr`, `babysit-pr`, `modernize`, and `catch-up` use `leaving-pr-comments`.
- `dev-perf-audit` uses `file-pr`.

## Install

```bash
./install.sh              # link the skills into ~/.agents/skills and ~/.claude/skills
./install.sh --uninstall  # remove only the links this repo created
```

The installer skips entries that don't point at this repo and reports them. It also removes
links that an earlier version of this repo left behind.

## Requirements

- An authenticated [GitHub CLI](https://cli.github.com) (`gh`).
- `python3` for `babysit-pr`'s `pr-wait` script.
- `slop-audit` needs web search and a harness that can run many subagents.
- `dev-perf-audit` reads the local session logs of Claude Code and Codex, and needs `zstd` for Codex.
- `tenx-perf` works best in T3 Code, which can start the thread and schedule the check-ins.
- `council` needs subagents on other providers' models. T3 Code does this with
  `delegate_task`. Otherwise you need a harness that can run those models.

## License

[MIT](LICENSE), copyright Theo Browne and Lauren Tan.
