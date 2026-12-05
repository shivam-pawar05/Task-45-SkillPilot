# Migration checklist

## Before
- [ ] Confirm source schema, datatypes, keys, indexes, triggers and grants.
- [ ] Analyze region values and row distribution.
- [ ] Decide named partitions and DEFAULT behavior.
- [ ] Check tablespace, redo/undo and backup capacity.
- [ ] Test on a non-production copy.
- [ ] Plan write freeze or online synchronization and rollback.

## During
- [ ] Create replacement LIST-partitioned table.
- [ ] Copy source data.
- [ ] Compare total counts, per-region counts and key aggregates.
- [ ] Validate representative records and constraints.
- [ ] Gather optimizer statistics.
- [ ] Review execution plan for partition pruning.

## Cutover / after
- [ ] Pause writes and review dependencies.
- [ ] Rename source to retained backup name; rename replacement.
- [ ] Run application smoke tests and monitor errors.
- [ ] Keep old table through the agreed rollback period.
- [ ] Drop old table only after formal approval.
