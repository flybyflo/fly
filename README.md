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
| `modernize` | "modernize" | Rebases an old PR and decides if it should still exist. |
| `catch-up` | "catch up" | Gets you back into an old thread: drops and cleans up obsolete work, or modernizes it and summarizes where it stands. |
| `leaving-pr-comments` | (automatic) | Formats comments that an agent posts on your behalf. |
| `cf-cli` | (automatic) | Uses Cloudflare's `cf` CLI for Cloudflare resources and Workers projects with `cloudflare.config.ts`. |

`fly` and `fly-auto` are tstack's `full-stop` and `full-send`, renamed. Both also carry my
test rules and a decision log for longer runs, adapted from Lauren Tan's
[pstack](https://github.com/cursor/plugins/tree/main/pstack).

Some skills call others. Install the ones they need too:

- `fly` and `fly-auto` use `babysit-pr`. `fly` hands `/fly auto` to `fly-auto`, and `fly-auto` uses
  the log script in `fly`.
- `file-pr`, `babysit-pr`, `modernize`, and `catch-up` use `leaving-pr-comments`.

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
- `council` needs subagents on other providers' models. T3 Code does this with
  `delegate_task`. Otherwise you need a harness that can run those models.

## License

[MIT](LICENSE), copyright Theo Browne and Lauren Tan.
