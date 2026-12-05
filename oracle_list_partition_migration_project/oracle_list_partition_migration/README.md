# Oracle LIST Partitioning Migration

A sample Oracle SQL project to migrate `CUSTOMER_ORDERS` to LIST partitioning by `REGION_CODE`.

## Example source columns
`ORDER_ID NUMBER`, `CUSTOMER_NAME VARCHAR2(100)`, `REGION_CODE VARCHAR2(10)`, `ORDER_DATE DATE`, `ORDER_AMOUNT NUMBER(12,2)`.

Adjust all names, datatypes, partitions, constraints, indexes, grants and triggers to match your actual table.

## Run order
1. `sql/01_analyze_regions.sql` — inspect row distribution.
2. `sql/02_create_partitioned_table.sql` — create replacement table.
3. `sql/03_copy_and_validate.sql` — copy and compare data.
4. `sql/04_cutover_rename.sql` — perform controlled cutover only after checks.
5. `sql/05_rollback_reference.sql` — rollback guidance.

The example creates partitions for NORTH, SOUTH, EAST and WEST, plus a DEFAULT partition for other values (including NULL).

## Requirements
Oracle Database, SQL*Plus/SQLcl/SQL Developer, and appropriate table/DDL privileges.

## Important production cautions
The simple INSERT-SELECT assumes writes to the source table are paused during the copy. For a live system, use an approved online migration or change-capture strategy. Oracle DDL commits implicitly. Test on a non-production copy, back up first, review dependencies, and retain the old table until the rollback window closes.

After copying, compare total and per-region counts, key aggregates and sample rows. Recreate or verify indexes, constraints, grants, triggers, synonyms and dependent objects. Gather optimizer statistics and inspect the execution plan to confirm partition pruning. `RESTORE`/backup procedures and rollback need to be tested in your environment.
