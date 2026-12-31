<p align="center"><a href="../README.md">SnowInsights</a> · SI-003 · Data Engineering &amp; CDC</p>
<h1 align="center">Reading a Snowflake Stream Does Not Consume It</h1>
<p align="center"><a href="streams.sql">Open SQL</a> · <a href="streams.mp4?raw=true">Download video (43s)</a> · <a href="rollback.sql">Try a rollback</a></p>

Imagine a pipeline has stopped after an order changed from Pending to Paid. Can you inspect the pending changes without causing the next pipeline run to miss that update?

**Yes.** A standalone `SELECT` leaves the offset in place. In this example, committing an `INSERT ... SELECT` that reads the stream advances it.

## Before you run

Use a fresh Snowsight session with an active warehouse, an empty sandbox schema and no open transaction. Check that `AUTOCOMMIT` is `TRUE`. Use the same role throughout, with warehouse, database and schema usage plus `CREATE TABLE` and `CREATE STREAM` on the schema. The role creates and owns the source table, so it can enable change tracking when it creates the first stream.

Run [streams.sql](streams.sql) one numbered block at a time. Stop if a statement fails. The script creates persistent objects and assumes no concurrent changes or other consumers. The video illustrates expected behavior. The SQL has not been run against a live Snowflake account as part of this release.

## Follow the changes

```mermaid
flowchart TD
    A["orders · 101, 102, 104"] --> B["Create orders_stream at the current version"]
    B --> C["Insert 103 · Update 102 · Delete 101"]
    C --> D["SELECT twice · 4 records each time"]
    D --> E["INSERT into orders_change_log from the stream"]
    E -->|Commit| F["4 logged · 0 pending"]
    E -->|Rollback instead| G["0 logged · 4 pending"]
```

| Video | Worksheet | What to watch |
| --- | --- | --- |
| 00:00–00:12 | Steps 1–2 | The stream begins after the initial three orders exist. |
| 00:12–00:21 | Step 3 | Order 103 arrives, 102 is paid and 101 is removed. |
| 00:21–00:30 | Step 4 | Inspect the four records. The worksheet repeats the read to verify the offset stays put. |
| 00:30–00:36 | Step 5 | The consuming insert commits automatically. |
| 00:36–00:43 | Steps 6–7 | Check the log and the remaining change count. |

## Expected rows

| ID | STATUS | METADATA$ACTION | METADATA$ISUPDATE |
| ---: | --- | --- | --- |
| 101 | Paid | DELETE | FALSE |
| 102 | Pending | DELETE | TRUE |
| 102 | Paid | INSERT | TRUE |
| 103 | New | INSERT | FALSE |

**Why four?** Order 102 already existed at the offset. Its old Pending value appears as a DELETE and its new Paid value as an INSERT. Both records have the update flag. Order 104 stayed Shipped, so it contributes no change.

A standard stream exposes net changes between table versions. For example, a row inserted and deleted entirely within the interval can disappear from the delta. The sorted rows above do not establish event chronology.

## Try a failed write

Pause after step 4 and run [rollback.sql](rollback.sql) in the same session. The transaction sees four pending log entries. After rollback, the log is empty and the stream still returns four records. Return to step 5 to commit them.

The main example uses autocommit. The optional exercise makes the transaction boundary explicit. On successful consumption, commit advances the offset to the **start** of the consuming transaction. Later source changes remain available for the next run. Give independent consumers separate streams and monitor staleness.

## Verify the result

Step 7 checks the four expected log entries and the remaining stream count.

| LOGGED_ROWS | PENDING_ROWS | MISSING_ROWS | RESULT |
| ---: | ---: | ---: | --- |
| 4 | 0 | 0 | PASS |

If you get zero rows at step 4, check whether you already ran step 5 or created the stream after the changes. If you see unexpected rows, check the selected schema and concurrent writes. Start over in a fresh schema.

## Cleanup

Only after confirming the database and schema, remove the three objects **you created for this exercise**. Skip cleanup if setup failed on a name collision. Run this separately after the transaction ends.

```sql
SELECT CURRENT_DATABASE(), CURRENT_SCHEMA();
-- Verify the context above before running the following statements.
DROP STREAM orders_stream;
DROP TABLE orders_change_log;
DROP TABLE orders;
```

## Snowflake documentation

- [Introduction to streams](https://docs.snowflake.com/en/user-guide/streams-intro)
- [CREATE STREAM and required privileges](https://docs.snowflake.com/en/sql-reference/sql/create-stream)
- [Transactions and AUTOCOMMIT](https://docs.snowflake.com/en/sql-reference/transactions)
