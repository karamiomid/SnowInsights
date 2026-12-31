<p align="center">
  <img src="https://upload.wikimedia.org/wikipedia/commons/f/ff/Snowflake_Logo.svg" alt="Snowflake" width="120"/>
</p>

<h1 align="center">SnowInsights</h1>
<p align="center"><b>Practical insights into Snowflake.</b><br/>
SQL examples and short visual walkthroughs by <a href="https://www.linkedin.com/in/omidkarami/">Omid Karami</a>.</p>

<p align="center">
  <img src="https://img.shields.io/badge/Built%20with-Snowflake-29B5E8?logo=snowflake&logoColor=white" alt="Built with Snowflake"/>
  <img src="https://img.shields.io/badge/Focus-Data%20%26%20AI-105780" alt="Data and AI"/>
  <img src="https://img.shields.io/badge/Examples-SQL-168478" alt="SQL examples"/>
  <img src="https://img.shields.io/badge/SQL%20license-MIT-blue" alt="SQL license MIT"/>
</p>

---

## SnowInsights library

| Guide | Engineering question | Resources |
| --- | --- | --- |
| [SI-001 · FinOps](SI-001-warehouse-sizing/README.md) | When can a bigger warehouse cost less? | [SQL simulation](SI-001-warehouse-sizing/warehouse-sizing.sql) · [Infographic](SI-001-warehouse-sizing/infographic.webp) |
| [SI-002 · AI & Healthcare](SI-002-cortex-agent-evaluation/README.md) | How can a correct answer hide an unnecessary tool call? | [Evaluation guide](SI-002-cortex-agent-evaluation/README.md) · [Infographic](SI-002-cortex-agent-evaluation/infographic.webp) |
| [SI-003 · Data Engineering](SI-003-snowflake-streams/README.md) | Does reading a stream consume its changes? | [SQL example](SI-003-snowflake-streams/streams.sql) · [Rollback exercise](SI-003-snowflake-streams/rollback.sql) |

## Where to start

**Compare compute costs** · Change one runtime in [the sizing model](SI-001-warehouse-sizing/warehouse-sizing.sql) and find the point where a faster warehouse becomes more expensive.

**Evaluate an agent** · Use the [guardrail test](SI-002-cortex-agent-evaluation/README.md#try-a-guardrail-test) to examine whether an agent contacted a tool before refusing a request. No Snowflake account is needed to work through the example.

**Try change data capture** · Follow [the orders walkthrough](SI-003-snowflake-streams/README.md#before-you-run) in a fresh sandbox. Compare the [four expected records](SI-003-snowflake-streams/README.md#expected-rows) before and after a rollback, then follow the [cleanup instructions](SI-003-snowflake-streams/README.md#cleanup).

The SQL examples use synthetic data. Snowflake compute and storage charges may apply. The examples have not been executed against a live Snowflake account as part of this release.

## More Snowflake projects

- [CoCo Cost Monitoring](https://github.com/karamiomid/coco-cost-monitoring) · Explore Cortex Code usage and credit consumption.
- [Getting Started with Snowflake Cortex](https://github.com/karamiomid/cortex-analyst) · Try Cortex AI SQL functions and Cortex Analyst.

## About the author

**Omid Karami** · Data Engineer · SnowPro Core Certified · Snowflake Squad Member

I use small, reproducible examples to explain the Snowflake behavior that matters when building and troubleshooting pipelines.

[LinkedIn](https://www.linkedin.com/in/omidkarami/) · [Medium](https://medium.com/@omid-karami) · [GitHub](https://github.com/karamiomid)

## Contributing

For a new walkthrough, start with the [example template](templates/README.md).

Found a different result? Open an issue with the example ID, the step and a minimal reproduction using synthetic data. Keep credentials, account identifiers and private datasets out of issues and pull requests.

## License & disclaimer

The SQL examples are available under the [MIT License](LICENSE). The infographics, illustrations and branding are excluded. Snowflake is a trademark of Snowflake Inc. This independent educational project is not affiliated with or endorsed by Snowflake.

Happy querying! ❄️
