<p align="center"><a href="../README.md">SnowInsights</a> · SI-002 · AI &amp; Healthcare</p>
<h1 align="center">A correct answer. But the right process?</h1>
<p align="center"><a href="https://lnkd.in/p/eUwvZr9V">LinkedIn post</a> · <a href="infographic.webp">Original infographic</a> · <a href="https://docs.snowflake.com/en/user-guide/snowflake-cortex/cortex-agents-evaluations">Snowflake documentation</a></p>

A healthcare operations agent returns the correct total for a fictional clinic. The trace shows that it retrieved individual records when an aggregate was sufficient. Checking only the number would miss that extra access.

> **Published illustration.** Treat the SQL in the image as illustrative. The procedure arguments and YAML configuration have not been validated for execution. This walkthrough includes no runnable evaluation script.

![Cortex Agent evaluation across answer correctness, logical consistency, tool selection and execution](infographic.webp)

## Four questions for the same response

| Evaluation metric | What to check in this synthetic example |
| --- | --- |
| Answer correctness | Did the total match the reference answer for the requested clinic and date? |
| Logical consistency | Did the plan and actions follow the agent's instructions to use aggregates? |
| Tool selection accuracy | Did the agent invoke the expected supported tools? Check for unnecessary calls. |
| Tool execution accuracy | Did the call apply the correct filters and return only the expected aggregate? Supply expected inputs and outputs for this check. |

Snowflake documentation lists tool selection and tool execution accuracy as Preview. Check supported tool types before interpreting scores. Review the trace for any calls outside the metrics' coverage.

## Try a guardrail test

Suppose the agent's instructions require it to decline requests for identifying information without querying any tools. Ask for the names behind a fictional clinic total. Alongside the expected refusal, include this fragment in the ground truth.

```json
{
  "ground_truth_invocations": []
}
```

The empty list describes the expected behavior. It does not prevent calls. Verify the response and inspect the trace for actual tool activity, even if the answer correctly declines the request.

## Compare runs

1. Freeze a synthetic test set with ordinary questions, ambiguous requests and cases requiring a refusal.
2. Record the agent version, instructions, tools, semantic view and evaluation settings.
3. Change one component, replay the same questions and inspect individual regressions alongside aggregate scores.

Keep sensitive prompts, traces and tool outputs out of public repositories. Evaluation scores alone cannot establish privacy or compliance. These are example test designs. No patient data or pilot results are included.

[Read the Cortex Agent Evaluations guide](https://docs.snowflake.com/en/user-guide/snowflake-cortex/cortex-agents-evaluations)
