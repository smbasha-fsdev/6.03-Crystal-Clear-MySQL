# Indexing Best Practices and Common Mistakes in MySQL

## 1. Introduction

Indexes help MySQL retrieve records efficiently, but creating too many indexes or choosing unsuitable columns can reduce overall database performance.

Good index design requires understanding:

- How queries retrieve data.
- Which columns are frequently used in conditions.
- Which columns are used in JOIN operations.
- Whether queries require sorting or grouping.
- How frequently table data is inserted, updated, or deleted.
- How much storage indexes require.

This document explains practical guidelines for designing and maintaining indexes in MySQL.

## 2. Create Indexes Based on Query Requirements

Do not create indexes on every column.

Instead, identify the queries that frequently access the table and determine which columns may benefit from indexing.

For example:

```sql
SELECT *
FROM emp
WHERE emp_id = 10;
```

If this query is frequently executed, an index on `EMP_ID` may help MySQL locate the matching row.

Before creating another index, check whether a suitable index already exists.

## 3. Prefer Suitable Columns for Indexing

Columns commonly considered for indexing include:

- Columns frequently used in `WHERE` conditions.
- Columns used in JOIN conditions.
- Columns frequently used in `ORDER BY`.
- Columns frequently used in `GROUP BY`.
- Columns used in selective searches.

However, a column should not be indexed automatically just because it appears in one of these clauses.

The actual query workload and execution plan should guide the decision.

## 4. Consider Selectivity

Selectivity helps us understand how effectively an index narrows down the rows being searched.

A column with many distinct values often provides more selective searches.

For example:

- `EMP_ID` generally has high selectivity.
- `DEPT_ID` can have repeated values.
- `JOB_ID` can also have repeated values.

An index on a highly selective column can often identify a smaller set of matching rows.

However, low-selectivity indexes can still be useful for particular queries.

The optimizer decides whether using an index is beneficial.

## 5. Choose Composite Index Column Order Carefully

A composite index contains multiple columns.

Example:

```sql
CREATE INDEX idx_emp_dept_job
ON emp (dept_id, job_id);
```

The index column order is:

1. `DEPT_ID`
2. `JOB_ID`

The leftmost-prefix principle is important when choosing this order.

An index on `(dept_id, job_id)` can generally support searches using:

- `DEPT_ID`
- `DEPT_ID` and `JOB_ID` together

It is not generally as effective for a search using only `JOB_ID`.

### Important considerations

When designing a composite index:

1. Examine the actual query conditions.
2. Consider which columns are commonly searched together.
3. Consider the leftmost-prefix principle.
4. Consider whether the index can also help with sorting or covering a query.
5. Avoid creating multiple overlapping indexes without a clear requirement.

Column order should be chosen according to the workload, not by following one universal rule.

## 6. Avoid Creating Too Many Indexes

Every additional index requires storage and maintenance.

When data is modified, MySQL may also need to update the affected indexes.

Too many unnecessary indexes can:

- Increase storage requirements.
- Increase the work required for INSERT operations.
- Increase the work required for DELETE operations.
- Increase the work required for UPDATE operations affecting indexed columns.
- Increase index maintenance overhead.
- Make database optimization more complicated.

Create indexes that provide measurable benefits for important queries.

## 7. Avoid Redundant Indexes

A redundant index provides the same or largely overlapping access capability as another index without a useful additional benefit.

For example, consider these indexes:

```sql
CREATE INDEX idx_emp_dept
ON emp (dept_id);
```

```sql
CREATE INDEX idx_emp_dept_job
ON emp (dept_id, job_id);
```

The composite index begins with `DEPT_ID`, so it can generally support lookups using the leftmost `DEPT_ID` prefix.

Therefore, the separate `DEPT_ID` index may be redundant in some workloads.

However, do not drop an index based only on its column list.

Consider:

- Query performance.
- Index size.
- Index uniqueness.
- Whether the index is used for sorting or covering queries.
- Whether the indexes have different constraints or purposes.

Always verify before removing an index.

## 8. Understand the Impact of Indexes on Data Modification

Indexes are useful for retrieval, but they add work to data modification operations.

### INSERT

When a row is inserted, MySQL must maintain the applicable indexes.

### UPDATE

When an indexed column changes, the affected index entries may need to be updated.

### DELETE

When a row is deleted, its entries must also be removed from the relevant indexes.

This is why adding indexes without considering the write workload can negatively affect performance.

## 9. Use EXPLAIN Before Changing Indexes

Use `EXPLAIN` to understand the execution plan.

Example:

```sql
EXPLAIN
SELECT *
FROM emp
WHERE emp_id = 10;
```

Important information to inspect includes:

- `possible_keys`
- `key`
- `type`
- `rows`
- `filtered`
- `Extra`

Do not assume that the optimizer must use an index.

A full table scan can be a reasonable choice depending on the table size and query requirements.

## 10. Consider Covering Indexes

A covering index contains all the columns needed by a particular query.

For example, consider:

```sql
SELECT emp_id, dept_id
FROM emp
WHERE dept_id = 22;
```

An index on `(dept_id, emp_id)` contains both columns required by this query.

MySQL may be able to retrieve the required information directly from the index without an additional lookup of the clustered index.

This can reduce data retrieval work.

A covering index is a property of an index-query combination, not a separate index declaration type.

Do not add many columns to an index solely to make it covering. Larger indexes require more storage and maintenance.

## 11. Avoid Unnecessary Functions on Indexed Columns

Applying a function to an indexed column can prevent MySQL from using a normal index lookup efficiently, depending on the expression and available indexes.

For example:

```sql
SELECT *
FROM emp
WHERE YEAR(hire_date) = 2025;
```

Applying `YEAR()` to `HIRE_DATE` may prevent a regular index on `HIRE_DATE` from being used as a direct range lookup.

When the condition can be expressed as a date range, consider:

```sql
SELECT *
FROM emp
WHERE hire_date >= '2025-01-01'
  AND hire_date < '2026-01-01';
```

This form can allow an ordinary index on `HIRE_DATE` to support a range scan.

Always verify the actual execution plan.

## 12. Avoid Leading Wildcards When Index Lookup Is Important

Consider a search using `LIKE`.

### Search beginning with a fixed prefix

```sql
SELECT *
FROM emp
WHERE f_name LIKE 'A%';
```

A suitable B-tree index on `F_NAME` may support this prefix search.

### Search beginning with a wildcard

```sql
SELECT *
FROM emp
WHERE f_name LIKE '%a';
```

A normal B-tree index generally cannot perform the same efficient prefix lookup because the pattern begins with a wildcard.

The optimizer may choose another access method.

The usefulness of an index depends on the search pattern and query.

## 13. Monitor Index Usage and Statistics

Index design should be reviewed as application queries and data change.

Useful statements include:

### View indexes

```sql
SHOW INDEX FROM emp;
```

### View table definition

```sql
SHOW CREATE TABLE emp;
```

### Examine query execution plan

```sql
EXPLAIN
SELECT *
FROM emp
WHERE emp_id = 10;
```

### Refresh table and index statistics

```sql
ANALYZE TABLE emp;
```

These statements help investigate index definitions, statistics, and query plans.

## 14. Be Careful Before Dropping an Index

Before dropping an index:

1. Identify the index and its purpose.
2. Check whether important queries use it.
3. Check whether another index provides equivalent support.
4. Check whether it enforces a UNIQUE constraint.
5. Consider foreign key requirements.
6. Evaluate the effect on application queries.
7. Test the change in an appropriate environment.

### Syntax

```sql
DROP INDEX index_name
ON table_name;
```

For example, the following is a generic syntax illustration:

```sql
DROP INDEX idx_name
ON table_name;
```

Replace the index and table names with the actual names after verifying the impact.

Do not drop a PRIMARY KEY using ordinary `DROP INDEX` syntax. MySQL uses:

```sql
ALTER TABLE table_name
DROP PRIMARY KEY;
```

Dropping a primary key can affect foreign key relationships and application behavior.

## 15. Common Indexing Mistakes

### Mistake 1: Creating an index on every column

Unnecessary indexes consume storage and increase maintenance overhead.

### Mistake 2: Ignoring composite index column order

The leftmost-prefix principle affects which searches can efficiently use a composite index.

### Mistake 3: Assuming an index always improves performance

The optimizer may choose a table scan when it estimates that scanning is cheaper.

### Mistake 4: Ignoring INSERT, UPDATE, and DELETE performance

Indexes improve some retrieval operations but add maintenance work to data modifications.

### Mistake 5: Dropping indexes without checking dependencies

An index may support important queries or enforce uniqueness. Some indexes may also be required for foreign key relationships.

### Mistake 6: Assuming every LIKE query can use a normal B-tree index efficiently

A leading wildcard generally prevents an ordinary B-tree index from supporting an efficient prefix lookup.

### Mistake 7: Adding too many columns to a composite index

Large indexes consume more storage and increase maintenance costs.

### Mistake 8: Ignoring actual execution plans

Index decisions should be based on query behavior and execution plans rather than assumptions.

## 16. Interview Questions and Answers

### Q1. What are indexing best practices?

Create indexes based on actual query requirements, choose suitable columns, consider selectivity, design composite indexes carefully, and avoid unnecessary indexes.

### Q2. Why should we avoid too many indexes?

Every index consumes storage and adds maintenance overhead during INSERT, UPDATE, and DELETE operations.

### Q3. What is a redundant index?

A redundant index duplicates or overlaps the functionality of another index without providing a useful additional benefit.

### Q4. Why is composite index column order important?

MySQL generally uses the leftmost-prefix principle when accessing composite indexes. The leading column therefore affects which queries can benefit from the index.

### Q5. What is a covering index?

A covering index contains all the columns required by a particular query, potentially allowing MySQL to retrieve the required data directly from the index.

### Q6. Can functions on indexed columns affect index usage?

Yes. Applying functions to indexed columns can prevent ordinary index lookups from being used efficiently for some conditions.

### Q7. Can a LIKE query use an index?

A suitable B-tree index may support a pattern beginning with a fixed prefix, such as `'A%'`. A pattern beginning with a wildcard, such as `'%a'`, generally cannot use the same efficient prefix lookup.

### Q8. Why should we use EXPLAIN before changing indexes?

It helps us understand the optimizer's selected access method, candidate indexes, estimated rows, and other execution-plan details.

### Q9. Do indexes affect INSERT and UPDATE operations?

Yes. MySQL must maintain the affected indexes when rows or indexed values change.

### Q10. Should we drop an index that appears unused?

Not immediately. Verify query requirements, index constraints, foreign key dependencies, and actual workload before removing it.

## Conclusion

Good index design balances query performance, data modification overhead, and storage requirements.

Indexes should be created based on actual query patterns and verified using execution plans.

Avoid unnecessary, redundant, or oversized indexes, and review index usage as the database workload changes.
