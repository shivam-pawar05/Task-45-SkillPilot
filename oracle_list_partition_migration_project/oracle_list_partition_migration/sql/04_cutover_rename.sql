-- Run only after validation, dependency review, backup and maintenance approval.
-- Oracle RENAME is DDL and commits implicitly. Stop writes before cutover.
RENAME customer_orders TO customer_orders_old;
RENAME customer_orders_new TO customer_orders;

-- Post-cutover smoke checks.
SELECT COUNT(*) AS migrated_rows FROM customer_orders;
SELECT region_code, COUNT(*) AS row_count
FROM customer_orders GROUP BY region_code ORDER BY region_code;

-- Verify/recreate grants, indexes, constraints, triggers, synonyms and dependencies.
