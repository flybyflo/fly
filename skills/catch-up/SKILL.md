---
name: catch-up
description: Trigger this if the user says 'catch up', 'catch me up', or 'ketchup'.
---

# Catch Up

Get the user back into flow with minimal cognitive load. First check when the
last message in this thread was sent, by you or the user, not counting the one
that asked for this. In T3 Code, `t3_thread_read` shows the time of each message.

- **Active thread** (any message in the last day, or an agent still working):
  follow **Recap**. It changes nothing.
- **Old thread** (neither): follow **Revive**.
- "Ketchup" always means **Recap**. If you can't tell, do **Recap** and offer
  **Revive**.

## Recap an active thread

Stay read-only: don't change code, start jobs, post, or settle the thread.

Cover what changed since the user's last message before this one. Notifications
and subagent results aren't their messages. Assume they remember that message
and nothing after it. Check the live state of every PR, CI run, and agent this
thread touched.

1. **Open** with one sentence that names what waits on the user, or says nothing
   does. If nothing happened either, stop there.
2. **What happened**, in under 100 words. One bullet for each thing they asked
   for: what came of it, and whether it is done, running, failed, not checked,
   or waiting on them (never call that done). Name any bug found and fixed on the
   way. Show screenshots or videos the work already produced, and draw a small
   diagram when that explains a change faster than words.
3. **Work left** that you can do yourself, in one line.
4. **Your calls**, as below.

## Your calls

List everything only the user can do: a product choice, an approval, a step that
can't be undone, or access you lack. Include calls they never answered, however
old. Work you can do yourself isn't a call, and never make one up.

They should be able to decide from the reply alone. For each call, give its link,
your pick, what it changes for users, the evidence, and the risk, even when it is
low. When the call is between options, give what each one gains and costs. Write
"unknown" for a fact you don't have.

Keep each to about 30 words, but never drop one or replace the list with a count.
When several items share a call, state it and your pick once, then give each item
its own bullet, riskiest first. Put anything that must happen first in the pick.

## Revive an old thread

Only here does the request authorize closing this thread's own PRs/issues,
posting the teammate handoff comment, rebasing with `--force-with-lease`,
cleaning up task-started resources, and settling on Drop. Never merge or close a
teammate's PR. Use `leaving-pr-comments` for every GitHub comment.

### 1. Check if the work is still needed

Fetch latest `origin` and verify against live GitHub and the current default
branch:

- Was our PR already merged or closed?
- Does the problem still exist on the default branch (not fixed, removed, or
  obsoleted by newer architecture)?
- Is a core teammate already further along (merged fix or further-along open
  PR)?
- Is it still significant enough to deserve the user's attention?

Choose **DROP** only when the evidence is clear. Choose **CONTINUE** when the
work is still needed or when dropping is a borderline call.

### 2A. DROP — close, notify, clean up, settle

1. **Close:** Close this thread's open PR(s) and obsolete issues we opened,
   with a one-line reason. If closing in favor of a teammate's *open* PR, leave
   the shared bug/feature issue open for their PR to close.
2. **Notify:** If closed in favor of a teammate's open PR, comment on their PR
   saying ours (link it) was closed in favor of theirs and asking them to let
   the user know directly if theirs won't merge.
3. **Clean up:** Stop task-started processes and resources (dev servers,
   watchers, tunnels, preview processes, temp databases/branches) strictly by
   recorded handle (task ID, PID after checking its command line, DB/branch
   name) — never by port, process name, or pattern. Leave shared data,
   unhandled items, and user-owned dirty worktree files untouched and note
   them. In T3 Code, call `unwatch_pull_request` if watching.
4. **Settle:** If every close and comment succeeded, call `t3_thread_organize`
   with `settle` as your last tool call when in T3 Code, then post a brief
   receipt. On any failure, report the blocker and leave the thread unsettled.

### 2B. CONTINUE — modernize and ELI5

1. **Modernize:**
   - Check base-branch changes since divergence for conceptual conflicts
     (changed APIs, invariants, or deleted/moved paths) — a clean rebase does
     not prove the implementation still fits.
   - If the goal still holds but the implementation no longer fits, stop before
     pushing and note the smallest credible rewrite in the ELI5.
   - Otherwise rebase onto the freshly fetched base (use a disposable worktree
     if the active one has uncommitted user edits), verify intent with
     `git range-diff`, run focused checks for the touched area, and push with
     `--force-with-lease` against the pre-rebase head SHA.
   - With no PR yet, rebase a clean local branch onto latest base and leave
     dirty edits untouched.
2. **ELI5:** Leave the thread unsettled and summarize so the user can scan it in
   15 seconds (no commit logs or diff play-by-play):
   - **What this is:** one sentence on the problem and why it still matters.
   - **Where it's at:** PR/issue link, what's built, rebase/rework status, and
     live CI/review state.
   - **What's left:** 1–3 bullets on actual blockers or remaining work.
   - **Next step:** one concrete action or single decision, recommendation
     first. If more waits on the user, add **Your calls** after it.

## Voice

Write the way one person catches up another out loud: plain words, short
sentences. "Search was slow because of a missing index", not "Search review:
done". Leave out hashes, file paths, commands, and test counts unless the user
needs one to act. Call each PR or agent by a name they would know. Say it when
you aren't sure or didn't check.
