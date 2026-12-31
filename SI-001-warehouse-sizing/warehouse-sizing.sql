-- SnowInsights | SI-001 | One workload, three hypothetical runtimes
-- Standard Gen1, single cluster, one continuous run per size.
-- Assume no additional idle time. Use runtimes of at least one minute.
-- This SELECT models credits only. It does not resize a warehouse.
WITH scenarios AS (
    SELECT 'Small' AS warehouse_size, 2 AS credits_per_hour, 60 AS runtime_minutes
    UNION ALL SELECT 'Medium', 4, 30
    UNION ALL SELECT 'Large', 8, 10
), estimates AS (
    SELECT warehouse_size, credits_per_hour, runtime_minutes,
           credits_per_hour * runtime_minutes / 60.0 AS credits
    FROM scenarios
), baseline AS (
    SELECT credits AS small_credits FROM estimates WHERE warehouse_size = 'Small'
)
SELECT warehouse_size, credits_per_hour, runtime_minutes,
       ROUND(credits, 2) AS compute_credits,
       ROUND(60.0 * small_credits / credits_per_hour, 2) AS break_even_minutes,
       ROUND(100.0 * (small_credits - credits) / small_credits, 1) AS savings_pct
FROM estimates CROSS JOIN baseline
ORDER BY credits_per_hour;
