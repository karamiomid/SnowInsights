<p align="center">
  <img src="https://upload.wikimedia.org/wikipedia/commons/f/ff/Snowflake_Logo.svg" alt="Snowflake" width="120"/>
</p>

<h1 align="center">SnowInsights</h1>
<p align="center"><b>Practical insights into Snowflake.</b><br/>
SQL examples and short visual walkthroughs by <a href="https://github.com/karamiomid">Omid Karami</a>.</p>

<p align="center">
  <img src="https://img.shields.io/badge/Built%20with-Snowflake-29B5E8?logo=snowflake&logoColor=white" alt="Built with Snowflake"/>
  <img src="https://img.shields.io/badge/Focus-Data%20Engineering-105780" alt="Data Engineering"/>
  <img src="https://img.shields.io/badge/Examples-SQL-168478" alt="SQL examples"/>
  <img src="https://img.shields.io/badge/SQL%20license-MIT-blue" alt="SQL license MIT"/>
</p>

---

## ❄️ Start here

**Can you inspect a Snowflake stream without consuming its changes?**

Yes. In the first walkthrough, three changes to an orders table produce four change records. Read the stream twice, then see what happens when you save the records to a change log.

**[Open the walkthrough](SI-003-snowflake-streams/)** · [View the SQL](SI-003-snowflake-streams/streams.sql) · [Download the 43-second video](SI-003-snowflake-streams/streams.mp4?raw=true)

## Example library

| ID | Engineering question | Topics | Try it |
| --- | --- | --- | --- |
| [SI-003](SI-003-snowflake-streams/) | What advances a stream offset? | CDC, standard streams, transactions | [Main example](SI-003-snowflake-streams/streams.sql) · [Rollback exercise](SI-003-snowflake-streams/rollback.sql) |

The IDs follow the SnowInsights post series. SI-003 is the first example with companion code here.

## Getting started

1. Open a new SQL worksheet in Snowsight. Select a warehouse and an **empty, disposable schema** in a sandbox database.
2. Check the [requirements](SI-003-snowflake-streams/#before-you-run) and run the numbered SQL blocks in order. All sample orders are synthetic.
3. Compare your results with the [expected rows](SI-003-snowflake-streams/#expected-rows). The optional rollback exercise runs **before step 5**.
4. Review the [cleanup instructions](SI-003-snowflake-streams/#cleanup) when finished. Snowflake compute and storage charges may apply.

## More Snowflake projects

- [CoCo Cost Monitoring](https://github.com/karamiomid/coco-cost-monitoring) · Explore Cortex Code usage and credit consumption.
- [Getting Started with Snowflake Cortex](https://github.com/karamiomid/cortex-analyst) · Try Cortex AI SQL functions and Cortex Analyst.

## Contributing

Found a different result? Open an issue with the example ID, the step and a minimal reproduction using synthetic data. Keep credentials, account identifiers and private datasets out of issues and pull requests.

## License & disclaimer

The SQL examples are available under the [MIT License](LICENSE). The accompanying video, portrait and branding are excluded. Snowflake is a trademark of Snowflake Inc. This independent educational project is not affiliated with or endorsed by Snowflake.

Happy querying! ❄️
