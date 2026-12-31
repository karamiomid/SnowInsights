-- SI-003 | Optional exercise between steps 4 and 5 of streams.sql.
-- Run in the SAME session with no open transaction. No DDL in this block.
-- If interrupted after BEGIN, issue ROLLBACK before continuing.
SELECT COUNT(*) AS before_rollback_test FROM orders_stream; -- 4

BEGIN TRANSACTION;

INSERT INTO orders_change_log (id, status, action, is_update)
SELECT id, status, METADATA$ACTION, METADATA$ISUPDATE
FROM orders_stream;

-- The current transaction sees its own pending writes.
SELECT COUNT(*) AS pending_target_rows FROM orders_change_log; -- 4

ROLLBACK;

SELECT COUNT(*) AS committed_target_rows FROM orders_change_log; -- 0
SELECT COUNT(*) AS available_changes FROM orders_stream; -- 4

-- Resume at step 5 of streams.sql to commit the same four changes.
