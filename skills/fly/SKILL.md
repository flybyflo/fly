---
name: fly
description: Trigger this if the user says 'fly' or '/fly' to run a task, not when 'fly' names a repo or product. If they say 'fly auto', use fly-auto instead.
---

# Fly

If the request starts with `auto`, as in `/fly auto <task>`, stop here and follow
`../fly-auto/SKILL.md` instead. Nothing below applies.

Complete the task end-to-end until the PR is ready for the user to merge. Never
merge it.

## Permissions and guardrails

- You may commit, push, rebase, and `--force-with-lease` on this task's branch.
- You may run direct proof and tests without asking first (browser, device,
  app, dev server), overriding ask-first test rules.
- **Never merge**, enable auto-merge, enter a merge queue, push to the default
  branch, or delegate merging. Disable existing auto-merge and remove the PR
  from any merge queue before starting and before each push.

## Steps

1. **Finish the change:** Create a branch if on the default branch. Make the
   smallest change that solves the goal. If **Tests** calls for an end-to-end
   test, write it first.
2. **Prove it:** Verify every change directly (repro before/after, repo checks,
   or running the app for UI/runtime work). Delete temporary repro tests unless
   **Tests** says to keep them.
3. **Open the PR:** Rebase onto the latest default branch and open a real PR
   (not a draft) with a short problem/fix summary, a Verification note
   (`Tests kept: none` is fine), and your model/harness blurb. Attach
   screenshots when they help and you have a way to upload them.
4. **Babysit to ready:** Once the PR is filed, use `babysit-pr`
   (`watch_pull_request` in T3 Code) to monitor CI and review bots. Prove any
   fixes before pushing.
5. **Stop at the gate:** Confirm on live GitHub that the PR is open, up to date
   with the base branch, mergeable, not draft/`WIP:`, auto-merge is off,
   required checks are green, and review bots/human requests are resolved. Stop
   watching and hand off.

## Tests

This is the testing bar for the task, including where `babysit-pr` or `council`
mention one. The repo's own test rules win where they differ.

- End-to-end tests are the ones that count. They take the real path a user or
  caller takes.
- When a mistake would be costly or hard to undo, such as a database migration,
  write the end-to-end test before the change. Watch it fail for the right
  reason, make the change, then watch it pass. Run a migration test against a
  copy of realistic data and check what ends up stored. Keep this test.
- For any other change, keep a new test only if the user asked for one.
- Never write a unit test unless the user asked for one.
- Never weaken an existing test to make a change pass.

## Decision log

Keep a log when the task has several phases, runs long, or the user steps away.
Skip it for a small change.

```bash
scripts/log.sh .audit/<task-slug>/decisions.tsv <phase> <decision> <why> <evidence> <result>
```

The script path is relative to this file, and the log path to the repo root.
Always use the script, because rows written by hand break the columns. Keep the
log out of git: add `.audit/` to the file that
`git rev-parse --git-path info/exclude` prints.

- Add a row when you pick between options, finish a unit of work and check it,
  revert or change course, or hit a blocker. Don't log every action.
- Use plain words. Evidence points to proof, such as a commit, PR, `file:line`,
  or screenshot path.
- Never edit or delete a row. Correct a wrong one with a new row.
- If the log already has rows from another thread, read the last ones, then add a
  `start` row that names this thread.
- Before you report, check your rows against what really happened. Add what is
  missing and correct what is wrong.

## WIP on pushback

If the PR is open and the user pushes back in any way (disagrees, asks for
changes, or questions the diff), mark it WIP immediately before investigating or
editing:

1. Convert to draft (`gh pr ready --undo`) and prefix the title with `WIP:`.
2. Confirm auto-merge is off and not in a merge queue. (If already merged or
   closed, stop and report immediately.)
3. Keep draft + `WIP:` while iterating or if handing back unresolved. Once
   resolved and pushed, remove `WIP:` and mark ready (`gh pr ready`) so CI and
   bots run before stopping at the gate.

## Handoff and blockers

Report: PR link, head SHA, readiness state (ready / waiting on human approval /
blocked), proof, tests kept, review outcome, risks, the decision log path with the
rows worth a look (if you kept one), and explicit confirmation that the PR
is open, unmerged, and whether it is draft/WIP. If blocked (cannot prove,
ambiguous goal, obsolete PR, or out-of-scope action), stop watching and ask the
user with the question tool (recommendation first).
