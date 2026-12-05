-- Pause application writes for this simple offline-copy example.
INSERT INTO customer_orders_new
    (order_id, customer_name, region_code, order_date, order_amount)
SELECT
    order_id, customer_name, region_code, order_date, order_amount
FROM customer_orders;
COMMIT;

-- Compare total row counts.
SELECT 'SOURCE' AS table_name, COUNT(*) AS row_count FROM customer_orders
UNION ALL
SELECT 'NEW_PARTITIONED', COUNT(*) FROM customer_orders_new;

-- Compare per-region counts in each table.
SELECT region_code, COUNT(*) AS row_count
FROM customer_orders GROUP BY region_code ORDER BY region_code;

SELECT region_code, COUNT(*) AS row_count
FROM customer_orders_new GROUP BY region_code ORDER BY region_code;

BEGIN
  DBMS_STATS.GATHER_TABLE_STATS(
    ownname => USER,
    tabname => 'CUSTOMER_ORDERS_NEW',
    estimate_percent => DBMS_STATS.AUTO_SAMPLE_SIZE
  );
END;
/

-- Inspect the plan for a predicate on the partition key.
EXPLAIN PLAN FOR
SELECT order_id, order_amount
FROM customer_orders_new
WHERE region_code = 'WEST';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);
