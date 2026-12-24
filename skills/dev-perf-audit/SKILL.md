---
name: dev-perf-audit
description: Trigger this if the user says 'dev perf audit'.
---

# Dev Perf Audit

Find where agents working in this codebase were short on CPU, RAM, or compute,
and open a PR for every change that makes the same work cheaper. This is about
installs, builds, checks, tests, dev servers, CI, and agent habits, not how fast
the app runs for its users.

You may create branches, push them, and open PRs. Never merge them.

## Steps

1. **Read the history.** Cover every harness that worked here, subagents
   included. Worktrees often live outside the repo, and deleted ones still have
   history, so match sessions by remote or by a folder named exactly like the
   repo, not only by its path.
   - **T3 Code:** `t3_thread_list` (also with `archived` and
     `includeSubagents`), then `t3_thread_read` with `view: "activity"`, but only
     for threads on other providers or older than the logs below. The rest are
     the same sessions, so don't count them twice.
   - **Claude Code:** `~/.claude/projects/**/*.jsonl`. Sessions move between
     repos, so check the `cwd` on each command's row. A command took the time
     between its `tool_use` and `tool_result` rows. A background one returns at
     once and ran until its later `task-notification`.
   - **Codex:** `~/.codex/sessions` and `~/.codex/archived_sessions`. Most files
     are `.jsonl.zst`, so read them with `zstd -dc`. The first row has the `cwd`.
     Take a command's time from its `item_completed` row. Older logs only have
     the wall time in its output, which stops early for long commands.
   - **CI:** `gh run list` and `gh run view`, for slow jobs and time in queue.

   The logs are huge, so filter them with a script. Look for:
   - commands that ran long, timed out, or ran again and again
   - processes killed for memory (exit 137, `heap out of memory`)
   - waits for a lock, a port, a simulator, a CI runner, or a free agent slot
   - parallel agents that each ran the same install, build, or full test suite
   - dev servers and watchers left running
   - the user or an agent saying the machine was slow
2. **Add up the cost.** For each bottleneck, note how often it happened, what it
   cost in total, and when it last happened. A 20-second command that ran 400
   times beats one bad hour.
3. **Measure today's cost.** Reproduce each one on the latest default branch and
   record wall time, CPU time, and the peak memory of all its processes together.
   `/usr/bin/time` only shows the largest process. Run one measurement at a time,
   because parallel ones distort each other. Don't re-create a memory crash or a
   pile-up of agents. Other threads share this machine, so measure one copy.

   If a fix saves runs instead of making them cheaper, multiply the cost of one
   run by the runs it would have saved in the history, and call it an estimate.
   No number, no PR. Skip costs that are gone or that an open PR already fixes.
4. **Fix and prove it.** Take one win at a time, each on its own branch and
   worktree. Measure both versions again, a few times each, with caches in the
   same state. Checks and tests must still catch what they caught before. A
   shorter wait bought with more cores or memory isn't a win. Drop the change if
   the gain is within the noise.
5. **Open the PRs.** Use `file-pr`, one PR per win. Put **COMPUTE WINS** at the
   top of the description, then the size of the win, the risk, and the numbers
   before and after. History holds private details, so quote numbers from it,
   never transcripts, local paths, or other projects' names.

A workflow fix that lives in the repo, such as `AGENTS.md`, a script, or CI
config, gets a PR. Don't change settings outside the repo or stop processes you
didn't start. Recommend both in the report.

## Report

Rank the PRs in one table, biggest win and lowest risk first: PR link, win
(high, medium, or low) with before and after, and risk (high, medium, or low)
with the reason. Below it, list the changes to make outside the repo, the
bottlenecks you couldn't fix or measure, and which harnesses and dates the
history covered.
