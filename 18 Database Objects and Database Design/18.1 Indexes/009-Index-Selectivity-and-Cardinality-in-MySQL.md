# Index Selectivity and Cardinality in MySQL

## 1. Introduction

When MySQL decides whether to use an index, it considers how effectively that index can narrow down the number of rows that must be examined.

Two important concepts help us understand index effectiveness:

1. Index Selectivity
2. Index Cardinality

They are related, but they do not mean the same thing.

## 2. What Is Index Selectivity?

**Index Selectivity** describes how effectively an indexed column distinguishes one row from another.

A column with many distinct values and few duplicates generally has high selectivity.

A column with only a few distinct values and many repeated values generally has low selectivity.

### Example

Consider the following columns in the existing `EMP` table:

- `EMP_ID`
- `DEPT_ID`
- `JOB_ID`

`EMP_ID` identifies individual employee records, so it has high selectivity.

`DEPT_ID` can repeat because multiple employees can belong to the same department. It generally has lower selectivity than `EMP_ID`.

`JOB_ID` can also repeat when employees share the same job.

### Important point

An index on a highly selective column can often narrow down the search more effectively.

However, selectivity alone does not determine whether MySQL uses an index. The optimizer also considers the query, available indexes, estimated costs, and other factors.

## 3. What Is Index Cardinality?

**Index Cardinality** is the estimated number of distinct values in an index.

For example:

- An index containing mostly distinct values has relatively high cardinality.
- An index containing many repeated values has relatively low cardinality.

MySQL maintains index statistics to help the optimizer estimate how useful an index may be.

### Important point

Cardinality shown by MySQL is an estimate. It should not automatically be treated as the exact number of distinct values currently present in the table.

## 4. Difference Between Selectivity and Cardinality

| Feature | Selectivity | Cardinality |
|---|---|---|
| Meaning | Describes how well an index distinguishes rows. | Estimated number of distinct indexed values. |
| Focus | Effectiveness of filtering. | Distinct-value estimate. |
| Representation | Often expressed as a ratio or percentage. | Usually represented as an estimated count. |
| Relationship | Depends on distinct values relative to total rows. | Contributes to understanding selectivity. |

A common conceptual formula for selectivity is:

\[
\text{Selectivity} =
\frac{\text{Distinct Values}}{\text{Total Rows}}
\]

For example, if a column has 100 distinct values in a table containing 1,000 rows:

\[
\text{Selectivity} = \frac{100}{1000} = 0.1
\]

This is a conceptual calculation, not a measurement of the current `EMP` table.

A higher ratio generally indicates higher selectivity.

## 5. High Selectivity and Low Selectivity

### High Selectivity

A column has high selectivity when most of its values are distinct.

Examples of columns that commonly have high selectivity include:

- Employee identifiers
- Unique email addresses
- Unique reference numbers

An index on such a column can often help locate a small number of matching rows.

### Low Selectivity

A column has low selectivity when many rows share the same values.

Examples include:

- Gender categories
- Status categories
- Boolean columns

An index on a low-selectivity column may be less useful for some queries because a search can still match a large portion of the table.

However, low selectivity does not mean an index is always useless. Its usefulness depends on the query and execution plan.

## 6. How to View Index Cardinality in MySQL

We can use `SHOW INDEX` to inspect index information.

### Syntax

```sql
SHOW INDEX FROM table_name;
```

### Example

```sql
SHOW INDEX FROM emp;
```

Important output columns include:

| Column | Meaning |
|---|---|
| `Key_name` | Name of the index. |
| `Column_name` | Column included in the index. |
| `Non_unique` | Indicates whether the index allows duplicate key values. |
| `Seq_in_index` | Position of a column within a composite index. |
| `Cardinality` | Estimated number of distinct indexed values. |

### Understanding Cardinality

Suppose the output shows a cardinality estimate for an index.

That number represents MySQL's estimate of the distinct indexed values.

It is not necessarily an exact count.

## 7. How to Refresh Index Statistics

MySQL uses index statistics when estimating query costs.

For InnoDB tables, statistics can be refreshed using `ANALYZE TABLE`.

### Syntax

```sql
ANALYZE TABLE table_name;
```

### Example

```sql
ANALYZE TABLE emp;
```

This asks MySQL to update table and index statistics.

The optimizer can use the refreshed statistics when selecting an execution plan.

### Important points

1. `ANALYZE TABLE` is a maintenance statement, not a SELECT query.
2. It does not create a new index.
3. It does not change the table's stored business data.
4. Statistics are estimates and may change as data changes.
5. InnoDB can also automatically update statistics under its configured behavior.

## 8. How Selectivity Influences Index Usage

Consider a query that searches using the employee identifier:

```sql
SELECT *
FROM emp
WHERE emp_id = 10;
```

An index on `EMP_ID` can help MySQL locate the matching row efficiently.

Now consider:

```sql
SELECT *
FROM emp
WHERE dept_id = 22;
```

Multiple employees may belong to department 22.

An index on `DEPT_ID` may still be useful, but MySQL must consider how many rows are expected to match.

If a query matches a large percentage of the table, scanning the table may sometimes be cheaper than using the index and retrieving many rows individually.

Therefore, an index does not guarantee that MySQL will use it.

## 9. Selectivity in Composite Indexes

Selectivity also matters when an index contains multiple columns.

For example, consider a composite index:

```sql
CREATE INDEX idx_emp_dept_job
ON emp (dept_id, job_id);
```

This index contains the columns in the following order:

1. `DEPT_ID`
2. `JOB_ID`

The combination of these values may distinguish rows more effectively than either column alone.

The order of columns matters because MySQL generally uses the leftmost-prefix principle when accessing composite indexes.

The optimizer considers the query conditions and available statistics when deciding whether this index is useful.

## 10. Important Difference: Cardinality Is Not the Number of Rows

Do not confuse these concepts:

- **Total rows:** Number of records stored in the table.
- **Cardinality:** Estimated number of distinct indexed values.
- **Selectivity:** How effectively distinct values distinguish rows relative to the total.

An index can have fewer distinct values than the total number of table rows because duplicate values may exist.

## 11. Common Mistakes

### Mistake 1: Treating cardinality as the exact number of distinct values

MySQL's displayed cardinality is an estimate, not necessarily an exact count.

### Mistake 2: Assuming high selectivity guarantees index usage

The optimizer considers estimated costs and query conditions before selecting an execution plan.

### Mistake 3: Assuming low-selectivity indexes are always useless

An index with low selectivity can still be useful for particular queries or workloads.

### Mistake 4: Confusing cardinality with the total number of rows

Cardinality refers to estimated distinct indexed values, not the total row count.

### Mistake 5: Assuming ANALYZE TABLE creates indexes

`ANALYZE TABLE` updates table and index statistics. It does not create an index.

## 12. Interview Questions and Answers

### Q1. What is index selectivity?

Index selectivity describes how effectively an indexed column distinguishes rows. It is commonly understood using the ratio of distinct values to total rows.

### Q2. What is index cardinality?

Index cardinality is the estimated number of distinct values in an index.

### Q3. What is the difference between selectivity and cardinality?

Cardinality represents an estimated distinct-value count, while selectivity describes how effectively those distinct values distinguish rows relative to the total number of rows.

### Q4. Which column generally has higher selectivity: an employee ID or a department ID?

An employee ID generally has higher selectivity because it identifies individual employee records, while department IDs can repeat.

### Q5. Does a high-cardinality index always get used?

No. The optimizer considers the query, estimated costs, statistics, and other factors.

### Q6. Can a low-selectivity index be useful?

Yes. Its usefulness depends on the query conditions and workload.

### Q7. How can we view index cardinality?

Use:

```sql
SHOW INDEX FROM table_name;
```

Check the `Cardinality` column.

### Q8. How can we refresh index statistics?

Use:

```sql
ANALYZE TABLE table_name;
```

### Q9. Is cardinality always exact?

No. The cardinality displayed for InnoDB indexes is an estimate.

### Q10. Does ANALYZE TABLE create an index?

No. It updates table and index statistics used by the optimizer.

## Conclusion

Index selectivity and cardinality help explain how useful an index may be for retrieving records.

Cardinality estimates the number of distinct indexed values, while selectivity describes how effectively those values distinguish rows.

Understanding both concepts helps us understand MySQL's index selection and query optimization decisions.
