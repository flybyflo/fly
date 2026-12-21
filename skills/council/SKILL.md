---
name: council
description: Trigger this if the user says 'council'.
---

# Council

Before auditing, address outstanding PR comments, fix known issues, and run
checks (skip fixes to code being replaced).

Run three read-only delegates in parallel — one from each of three different
providers. If the user names council members, use those. Otherwise use:

- Claude Opus 5.6 (`claude-opus-5-6`) at `xhigh` effort
- GPT-6.3 Astra (`gpt-6.3-astra`) at `xhigh` reasoning effort
- Gemini 4 Neon (`gemini-4-neon`) at `high` reasoning effort

In T3 Code, use `orchestrator_capabilities` to resolve the models and effort
options, then `delegate_task` to start all three in parallel. If a named member
is unavailable, report it instead of substituting.

For code reviews or `council N`, ask each delegate for a score out of 10. Tell
them to flag low-value or redundant tests and not deduct points for missing
permanent tests on narrow fixes or UI polish when proof is provided.

## Running rounds

- Verify each delegate's findings against the code as results arrive, but do
  not edit files until all delegates finish the round.
- Fix real bugs and run fresh rounds until every delegate hits `N/10` (or is
  satisfied).
- Fight scope creep: never add tests or helpers just to chase nits or higher
  scores. If the PR size starts to grow meaningfully from review changes, stop
  immediately and check with the user.

## Reporting

Report all results in the thread. If a PR is open, edit the PR description (do
not post a comment) to place this table before the final attribution line:

```markdown
## Council review

Rounds: 2

| Delegate | Round 1 | Round 2 |
| --- | --- | --- |
| Claude Opus 5.6 | 7/10 | 9/10 |
| GPT-6.3 Astra | 8/10 | 10/10 |
| Gemini 4 Neon | 7/10 | 9/10 |
```

Write `no score` if a delegate omits one; never invent a score.
