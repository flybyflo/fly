---
name: slop-audit
description: Trigger this if the user says 'slop audit'.
---

# Slop Audit

Go deep on the junk LLMs leave in a codebase: read all of it, find the slop, and
prove what can go. Leave no stone unturned.

Don't change any code, not even to fix a bug, and tell every agent the same.

## Agents

Use tons of subagents. In Claude Code, run them with the Workflow tool. Asking
for a slop audit is asking for a workflow, and the repo's size sets the number
of agents, not a default size limit. Without that tool, use the subagents you
have, and have each one write its results to a file outside the repo and reply
with only the path.

## Steps

1. **Build the catalog.** Search the web for real examples of the junk LLMs add
   to codebases. For each type, write down a real example with its link, how to
   spot it, and what looks like it but is needed. Start from these and add what
   the search turns up:
   - tests that can't fail
   - wrappers that do nothing
   - comments that repeat the code
   - "legacy" support nobody needs
   - handling for cases that can't happen
   - the same logic written three times
2. **Read everything.** List the files with
   `git ls-files -co --exclude-standard` and split every source and test file
   into batches of about 3,000 lines, each read in full by one agent. No
   sampling, and no searching in place of reading. Readers do search the rest of
   the repo when a finding depends on its callers. Leave out only generated,
   vendored, and binary files, and say which. Each reader gets the whole catalog
   and returns:
   - its findings: type, file, line range, and why it is slop
   - real bugs it noticed, kept apart from the slop
   - the files it read to the end
   - one line on what each function in them does

   Check the files read against the list and send out what is missing. Give all
   the function lines to one more agent that looks for the same logic in
   different batches. If they don't fit in one agent, split them by what the
   functions do, not by folder.
3. **Defend the code.** Give every finding, in small batches, to a second agent
   whose job is to prove the code is needed. Imports aren't the only callers.
   Check config, entry points, build scripts, CI, dynamic loading, and anything
   other people install or fork. But a caller alone isn't proof: do-nothing
   wrappers, repeated copies, tests that can't fail, and dead code with its own
   test all have one.

   Each finding gets a verdict with evidence: `slop`, `needed`, or `unsure`. No
   verdict means `unsure`. So does likely use the repo can't show, such as old
   stored data or old clients. For `slop`, also give the exact lines to delete,
   with any tests that go with them, and what could break.

   Give every bug to a second agent too, whose job is to prove it isn't real.
4. **Merge duplicates.** Merge `slop` findings that cover the same lines into
   one, under one type, so each line counts once in the total and in the table.
   When logic is repeated, put all findings on it together, pick the one copy
   that stays, and count only the others. Add up the lines to delete with a
   script.

## Report

Lead with how many lines can go, out of how many read. Then:

- **Types of slop:** a table, safest first, with the findings, lines, and risk
  of each group, and what could break if it goes.
- **Where:** every finding as `file:line`, by group. If that is too long for the
  reply, put the full list in a file outside the repo and link it.
- **Real bugs:** `file:line` and how each one fails.
- **Unsure:** what would settle each one.
- **Not covered:** files left out, and agents that failed.
