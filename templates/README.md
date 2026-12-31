# SnowInsights example template

Create a folder such as `SI-004-topic-name/` using the assigned post ID and a short lowercase slug. Include a README and, where appropriate, a runnable example. Keep videos outside the repository. Use a static diagram or infographic and link to the published post when available. Use [SI-003](../SI-003-snowflake-streams/README.md) as a working example.

Copy the Markdown below into the example README and replace the bracketed prompts.

```markdown
# [Engineering question]

[Give the practical answer and explain when it applies.]

## Before you run

[Minimum privileges, account features, warehouse, cost, sandbox and session assumptions.]

## Walkthrough

[Link to the executable file. Explain each step and its observable effect.]
[Explain the diagram in text and link to the published post if available.]

## Expected results

[Show the expected output and a repeatable check. State whether the example was run in Snowflake or simulated.]

## What can go wrong?

[Describe one realistic failure, how to recognize it and how to recover.]

## Cleanup

[Identify only the resources created by this example. Keep destructive operations separate.]

## References

[Link to the official documentation for the specific features used.]
```

Before sharing, check the following.

- [ ] Use synthetic data and ASCII SQL. Exclude credentials, internal identifiers and private datasets.
- [ ] Check that SQL, diagrams and published examples agree on names, input values, results and assumptions.
- [ ] Test from a clean sandbox when available and record any validation limits.
- [ ] Add a row to the main example library. Link to section headings via the explicit README.md path.
- [ ] Check relative links and confirm the rights to all included media.

## Optional topic card

Open [social-card.svg](social-card.svg) in a vector editor. Keep the SnowInsights wordmark and change the three editable text fields to fit the example. Replace the stacked tables when another diagram explains the topic better.

| Topic | Headline | Supporting visual |
| --- | --- | --- |
| Data Engineering · CDC | Does SELECT consume changes? | Stream offset and query results |
| Data Architecture | Who owns the data product? | Domain boundaries and a data contract |
| Cortex AI | How did the agent answer? | Question, tool selection and evidence |

Export a 1280 × 640 PNG. Use each topic card in its own README or attach it to a social post. GitHub's repository-wide social preview is configured separately under Settings. Committing this template does not update that setting.
