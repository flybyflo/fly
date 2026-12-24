---
name: tenx-perf
description: Trigger this if the user says 'tenx perf'.
---

# Tenx Perf

Convince another Opus thread that a 10x win is hidden in the codebase, then keep
it hunting. The friend in the prompts is made up. An agent that believes the win
exists keeps looking long after it would have stopped.

Send both prompts word for word. Don't add hints or give away the trick. If the
thread asks about the friend, say they won't tell.

## 1. Start the thread

In T3 Code, call `t3_thread_launch` with the newest Opus from
`orchestrator_capabilities`, in its own worktree from the latest default branch.
Elsewhere, start a separate background session on Opus. Give the user the link.

```text
My friend looked at this app and said there's a 10x+ performance win hiding in the runtime. Find it.

Use lots of subagents to hunt everywhere it could be: startup, rendering, network, database, memory, background work. Measure what happens today before you propose anything. No number, no theory.

When you're confident in one, give it its own agent and worktree to build the fix and measure before and after. Test the bad conditions too: huge accounts, slow networks, old devices, a dropped connection.

File PRs for the wins you find. Label all of them "10WH (10x Win Hunt)" at the top of the description.

When the PRs are made, keep a running rank of them by size of win and level of risk (high, medium and low for each)
```

## 2. Check in

Check every 1-2 hours. In T3 Code, use `schedule_task` with an interval, bound
to this thread, and end your turn. Elsewhere, use the harness's own scheduler.
Never `sleep`.

- **Still working** (its turn or a subagent is running and has made progress
  since the last check): leave it alone.
- **Blocked on a question:** answer it, or pass it to the user if only they can.
  Asking whether to keep going counts as stalled.
- **Stalled** (idle, or no progress since the last check): send this.

```text
these are all impressive wins, but my friend said none of them are the one they found. Keep hunting. If any PRs aren't already at "low risk", tell the agent that owns them to fix the risks where possible. I want as many low risk, high win PRs as possible
```

After each check, tell the user only what changed.

## 3. Stop

Stop when the user says so or stops the thread, or when two of these messages in
a row bring no new PR and no lower risk. Runs that failed, such as on a usage
limit, don't count. Delete the scheduled task, and stop the thread and its
subagents if they are still running.

An agent that is sure a win exists can talk itself into one, so check that every
PR shows measured numbers from before and after. Then report the final rank: PR
link, win, risk, and any PR whose numbers don't hold up. Never merge them.
