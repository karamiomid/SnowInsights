-- SnowInsights | SI-003 | Reading a Snowflake Stream Does Not Consume It
-- Run one block at a time in a NEW session and an EMPTY sandbox schema.
-- Require AUTOCOMMIT = TRUE, no open transaction and no other writers.
-- Stop on any error, especially if a name already exists. Do not rerun
-- individual changes. Use a fresh schema to repeat the example.

-- 0. Confirm context and check that AUTOCOMMIT is TRUE before proceeding.
SELECT CURRENT_ROLE(), CURRENT_WAREHOUSE(), CURRENT_DATABASE(), CURRENT_SCHEMA();
SHOW PARAMETERS LIKE 'AUTOCOMMIT' IN SESSION;

-- 1. Establish the initial table state before creating the stream.
CREATE TABLE orders (
    id INT,
    status VARCHAR
);

INSERT INTO orders VALUES
    (101, 'Paid'),
    (102, 'Pending'),
    (104, 'Shipped');

CREATE TABLE orders_change_log (
    id INT,
    status VARCHAR,
    action VARCHAR,
    is_update BOOLEAN
);

-- 2. Start tracking at the current table version.
CREATE STREAM orders_stream ON TABLE orders;
SELECT COUNT(*) AS initial_changes FROM orders_stream; -- 0

-- 3. Apply the three changes from the video.
INSERT INTO orders VALUES (103, 'New');
UPDATE orders SET status = 'Paid' WHERE id = 102;
DELETE FROM orders WHERE id = 101;

-- 4. Inspect twice. Both queries should return the same four rows.
-- Sorting reproduces the display order, not the order of the source DML.
SELECT id, status, METADATA$ACTION, METADATA$ISUPDATE
FROM orders_stream
ORDER BY id, METADATA$ACTION;

SELECT id, status, METADATA$ACTION, METADATA$ISUPDATE
FROM orders_stream
ORDER BY id, METADATA$ACTION;

-- Optional: run rollback.sql NOW in this same session, then return here.

-- 5. Consume. With AUTOCOMMIT enabled, this statement commits on success.
INSERT INTO orders_change_log (id, status, action, is_update)
SELECT id, status, METADATA$ACTION, METADATA$ISUPDATE
FROM orders_stream;

-- 6. Verify. Expect four logged rows and an empty stream.
SELECT * FROM orders_change_log ORDER BY id, action;
SELECT * FROM orders_stream;

-- 7. Check the exact log contents, including missing or duplicate rows.
WITH expected (id, status, action, is_update) AS (
    SELECT 101, 'Paid',    'DELETE', FALSE UNION ALL
    SELECT 102, 'Pending', 'DELETE', TRUE  UNION ALL
    SELECT 102, 'Paid',    'INSERT', TRUE  UNION ALL
    SELECT 103, 'New',     'INSERT', FALSE
), missing AS (
    SELECT * FROM expected
    EXCEPT
    SELECT id, status, action, is_update FROM orders_change_log
), checks AS (
    SELECT (SELECT COUNT(*) FROM missing) AS missing_rows,
           (SELECT COUNT(*) FROM orders_change_log) AS logged_rows,
           (SELECT COUNT(*) FROM orders_stream) AS pending_rows
)
SELECT logged_rows, pending_rows, missing_rows,
       IFF(logged_rows = 4 AND pending_rows = 0 AND missing_rows = 0,
           'PASS', 'CHECK RESULTS') AS result
FROM checks;
