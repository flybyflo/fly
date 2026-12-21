---
name: fly-auto
description: Trigger this if the user says 'fly auto' or '/fly auto'.
---

# Fly Auto

Complete the task end-to-end unattended, from current state to a merged PR.
Only assume this autonomy when the user explicitly says "fly auto".

## Permissions granted

- Merge the PR once the merge gate passes.
- Force-push this task's branch with `--force-with-lease` after a rebase.
- Run whatever direct proof or tests the change needs without asking first
  (including browser, simulator/device, app, or dev-server checks). This
  overrides ask-first test rules, not repo rules on *how* to test or what
  permanent CI tests to keep.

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
4. **Babysit to green:** Once the PR is filed, use `babysit-pr`
   (`watch_pull_request` in T3 Code) to stay active through CI and review bots.
   Prove any fixes before pushing.
5. **Merge:** When the merge gate passes, merge via the repo's normal method
   (never `--admin`). If a merge queue or auto-merge is used, wait until GitHub
   shows the PR as merged.
6. **Report:** Share the PR link, merge commit, proof, tests kept, decisions made,
   and the decision log path with the rows worth a look (if you kept one).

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

Nobody is watching, so keep a log. Skip it only for a single small change.

```bash
../fly/scripts/log.sh .audit/<task-slug>/decisions.tsv <phase> <decision> <why> <evidence> <result>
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

## Merge gate

All true on the latest commit:

- Proof covers every change in the diff.
- Required checks are green and review bots finished (each finding fixed or
  dismissed with a reason; ignore bot "needs human review" stamps if confident).
- No human review still requests changes.
- Branch is up to date with the default branch and mergeable (`BEHIND` or
  `DIRTY` means rebase and re-verify).

## Asking the user

If blocked (cannot prove the change, merge gate cannot pass, ambiguous goal,
obsolete PR, or out-of-scope action like prod/data deletion), stop watching the
PR and use the harness question tool with the PR link, blocker, and options
(recommendation first). Decide everything else yourself and list those calls in
the final report.
