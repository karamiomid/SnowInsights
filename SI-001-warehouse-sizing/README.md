<p align="center"><a href="../README.md">SnowInsights</a> · SI-001 · Performance &amp; Cost</p>
<h1 align="center">Can a bigger warehouse cost less?</h1>
<p align="center"><a href="warehouse-sizing.sql">Open SQL</a> · <a href="https://lnkd.in/p/e_ErjTHi">LinkedIn post</a> · <a href="infographic.webp">Full-size infographic</a></p>

A job takes an hour on Small. How fast would Large have to finish to use fewer credits? **Under 15 minutes** with the rates below. At exactly 15 minutes, both sizes consume two credits.

<p align="center"><img src="infographic.webp" width="510" alt="Small and Medium use two credits each. Large uses 1.33 credits at ten minutes."/></p>

## Run the simulation

Open [warehouse-sizing.sql](warehouse-sizing.sql) in a Snowsight worksheet with an active warehouse. Run the single SELECT. It uses inline values and leaves your tables and warehouse settings unchanged. The query itself can incur compute charges.

We assume one standard Gen1 cluster per scenario, continuous operation, no extra idle time and the same workload. The runtimes are hypothetical. Actual scaling depends on the workload.

| Size | Credits/hour | Minutes | Compute credits | Break-even minutes vs Small | Savings vs Small |
| --- | ---: | ---: | ---: | ---: | ---: |
| Small | 2 | 60 | 2.00 | 60 | 0% |
| Medium | 4 | 30 | 2.00 | 30 | 0% |
| Large | 8 | 10 | 1.33 | 15 | 33.3% |

Multiply the hourly rate by runtime in minutes and divide by 60. Compare unrounded credits before rounding the savings percentage. Here Large finishes six times as fast as Small while using one-third fewer compute credits.

## Try changing one input

Replace the Large runtime of 10 with 18 minutes. The estimate rises to 2.40 credits, or **20% more** than Small. The job still finishes sooner. Would that time saving justify the extra cost for your pipeline?

For a real decision, repeat the same workload with comparable cache conditions and concurrency. Measure billed warehouse time, including idle periods and the 60-second minimum each time a warehouse starts or resumes. Scaling out for concurrent queries changes the cluster count and falls outside this model.

## Snowflake documentation

- [Warehouse sizes and credit rates](https://docs.snowflake.com/en/user-guide/warehouses-overview)
- [Warehouse considerations](https://docs.snowflake.com/en/user-guide/warehouses-considerations)
- [Understanding compute cost](https://docs.snowflake.com/en/user-guide/cost-understanding-compute)
