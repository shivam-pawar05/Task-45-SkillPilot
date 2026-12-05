-- Analyze current table distribution by region.
SET PAGESIZE 100
SET LINESIZE 160

SELECT NVL(region_code, '(NULL)') AS region_code,
       COUNT(*) AS row_count,
       ROUND(COUNT(*) * 100 / NULLIF(SUM(COUNT(*)) OVER (), 0), 2) AS pct_total
FROM customer_orders
GROUP BY region_code
ORDER BY row_count DESC;

SELECT COUNT(*) AS total_source_rows FROM customer_orders;

-- Review values not covered by the named partitions.
SELECT DISTINCT region_code
FROM customer_orders
WHERE region_code NOT IN ('NORTH', 'SOUTH', 'EAST', 'WEST')
   OR region_code IS NULL
ORDER BY region_code;
