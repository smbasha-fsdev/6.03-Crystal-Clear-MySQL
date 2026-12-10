# Using EXPLAIN to Understand Index Usage in MySQL

## 1. Introduction

Creating an index does not guarantee that MySQL will use it for every query.

The MySQL optimizer examines a query and chooses an execution plan based on its cost estimates, available indexes, table statistics, and other factors.

We can use the `EXPLAIN` statement to understand how MySQL plans to execute a query.

It helps us investigate:

- Whether an index is being considered or used.
- Which table access method is selected.
- Which indexes are available.
- Which index is selected.
- How many rows MySQL estimates it must examine.
- Whether additional filtering or sorting may be required.

## 2. What Is EXPLAIN?

`EXPLAIN` displays information about the execution plan of a SQL statement.

It is commonly used with SELECT queries to understand how MySQL accesses tables and indexes.

### Syntax

```sql
EXPLAIN
SELECT column_list
FROM table_name
WHERE condition;
```

### Example

```sql
EXPLAIN
SELECT *
FROM emp
WHERE emp_id = 10;
```

This displays the execution plan for retrieving the employee whose `EMP_ID` is 10.

The actual plan depends on the indexes and statistics available in the database.

## 3. Important EXPLAIN Output Columns

The traditional tabular output of `EXPLAIN` contains several important columns.

| Column | Meaning |
|---|---|
| `id` | Identifier of the SELECT query block. |
| `select_type` | Type of SELECT query block. |
| `table` | Table accessed in that query block. |
| `partitions` | Partitions that may be accessed, when applicable. |
| `type` | Access method used to retrieve rows. |
| `possible_keys` | Indexes that could be considered for the table access. |
| `key` | Index selected by the optimizer. |
| `key_len` | Length of the selected index key portion used. |
| `ref` | Values or columns compared with the selected index. |
| `rows` | Estimated number of rows MySQL expects to examine. |
| `filtered` | Estimated percentage of examined rows that pass the table condition. |
| `Extra` | Additional execution-plan information. |

Not every column is equally important for every query.

## 4. Understanding the type Column

The `type` column describes how MySQL accesses rows.

Some commonly encountered access methods are:

| Access type | General meaning |
|---|---|
| `system` | Special case of a one-row system table. |
| `const` | The table can be read with at most one matching row using a constant unique lookup. |
| `eq_ref` | A unique index lookup is used for each combination of rows from preceding tables. |
| `ref` | A non-unique index lookup is used. |
| `range` | An index range scan is used. |
| `index` | An index scan is performed. |
| `ALL` | A full table scan is performed. |

These access types have different characteristics.

A full table scan is not automatically a problem. For a small table or a query that needs many rows, scanning the table can be an efficient choice.

Similarly, an index scan is not automatically faster than every other access method.

## 5. Understanding possible_keys and key

These two columns are especially important when studying index usage.

### possible_keys

Shows indexes that the optimizer considers possible candidates for accessing the table.

It can contain more than one index name.

It can also be NULL when no suitable index is available for the access considered.

### key

Shows the index actually selected by the optimizer for table access.

If `key` is NULL, no index was selected for that table access.

### Difference

| possible_keys | key | Meaning |
|---|---|---|
| Index name | Same index name | The candidate index was selected. |
| Multiple index names | One index name | One candidate was selected. |
| Index name | NULL | An index was considered, but none was selected. |
| NULL | NULL | No candidate index was selected for that table access. |

Important: `possible_keys` is not a guarantee that an index will be used.

## 6. Understanding the rows Column

The `rows` column gives MySQL's estimate of how many rows it expects to examine for the table access.

It is an estimate, not necessarily the actual number of rows read.

For example, if the estimated value is 5, MySQL expects to examine approximately five rows for that access operation.

The actual number can differ because of data distribution, statistics, and execution conditions.

## 7. Understanding the Extra Column

The `Extra` column provides additional information about the execution plan.

Some commonly encountered values include:

| Extra value | Meaning |
|---|---|
| `Using where` | A condition is applied to filter rows. |
| `Using index` | The query can obtain the required columns from the index without needing to read the table rows for those columns. |
| `Using index condition` | Index Condition Pushdown is used to evaluate a condition using index entries before retrieving full rows. |
| `Using temporary` | MySQL uses an internal temporary table for part of the query. |
| `Using filesort` | MySQL performs an additional sorting operation rather than obtaining the requested order directly from an index. |
| `Using join buffer` | A join buffer is used for part of the join execution. |

These messages must be interpreted in the context of the entire execution plan.

For example, `Using filesort` does not necessarily mean MySQL is sorting files on disk.

## 8. EXPLAIN with a WHERE Condition

Consider the following query:

```sql
EXPLAIN
SELECT *
FROM emp
WHERE emp_id = 10;
```

MySQL examines the available indexes and estimates the cost of retrieving the matching row.

If a suitable index on `EMP_ID` exists and the optimizer chooses it, the `key` column shows that index.

If no suitable index exists, MySQL may choose another access method, such as a table scan.

The exact output depends on the actual table definition, indexes, and statistics.

## 9. EXPLAIN with ORDER BY

We can also use `EXPLAIN` to understand how MySQL handles sorting.

```sql
EXPLAIN
SELECT emp_id, f_name, salary
FROM emp
ORDER BY salary;
```

MySQL examines whether an available index can help retrieve rows in the required order.

If it cannot use an appropriate index for the requested ordering, the plan may show:

```text
Using filesort
```

This indicates an additional sorting operation.

It does not automatically mean that the query is inefficient. The overall query and execution cost must be considered.

## 10. EXPLAIN with JOIN

`EXPLAIN` can also help us understand how MySQL accesses tables during JOIN operations.

```sql
EXPLAIN
SELECT e.emp_id,
       e.f_name,
       d.dept_name
FROM emp e
INNER JOIN dept d
    ON e.dept_id = d.dept_id;
```

The output contains information for the tables involved in the join.

We can examine:

- The order in which tables are accessed.
- The access method for each table.
- Candidate indexes.
- Selected indexes.
- Estimated rows examined.
- Join-related information in `Extra`.

MySQL may reorder tables during optimization. Do not assume that the written order of tables is always the execution order.

## 11. EXPLAIN FORMAT=JSON

MySQL supports additional output formats.

One useful format is JSON.

### Syntax

```sql
EXPLAIN FORMAT=JSON
SELECT column_list
FROM table_name
WHERE condition;
```

### Example

```sql
EXPLAIN FORMAT=JSON
SELECT *
FROM emp
WHERE emp_id = 10;
```

JSON output provides a more detailed, structured description of the execution plan.

It can include information about:

- Table access.
- Selected indexes.
- Estimated rows.
- Filtering.
- Cost estimates.
- Conditions used by the optimizer.

## 12. EXPLAIN ANALYZE

`EXPLAIN ANALYZE` provides execution-plan information along with actual execution measurements.

### Syntax

```sql
EXPLAIN ANALYZE
SELECT column_list
FROM table_name
WHERE condition;
```

### Example

```sql
EXPLAIN ANALYZE
SELECT *
FROM emp
WHERE emp_id = 10;
```

Unlike ordinary `EXPLAIN`, `EXPLAIN ANALYZE` executes the statement and reports actual runtime information.

It can provide details such as:

- Actual execution time.
- Actual rows returned by plan operations.
- Number of loops.
- Estimated rows compared with actual rows.

### Important warning

`EXPLAIN ANALYZE` executes the query.

Use it carefully with queries that are expensive or have side effects. Do not assume it is a dry-run command.

## 13. Difference Between EXPLAIN and EXPLAIN ANALYZE

| Feature | EXPLAIN | EXPLAIN ANALYZE |
|---|---|---|
| Main purpose | Displays the execution plan. | Executes the statement and reports actual execution measurements. |
| Executes the query? | Ordinary SELECT plan inspection does not execute the SELECT query itself. | Yes. |
| Estimated rows | Available. | Available. |
| Actual execution measurements | Not provided by ordinary EXPLAIN. | Provided. |
| Useful for | Understanding the optimizer's planned access. | Comparing estimates with actual execution behavior. |

## 14. How EXPLAIN Helps in Index Optimization

A practical index investigation can follow these steps:

1. Identify a query that needs performance improvement.
2. Run `EXPLAIN` on the query.
3. Inspect `possible_keys` and `key`.
4. Examine the access method in `type`.
5. Review estimated rows in `rows`.
6. Check filtering and sorting information in `Extra`.
7. Consider whether an appropriate index is missing or unsuitable.
8. Make a carefully considered index change when justified.
9. Run `EXPLAIN` again and compare the plans.
10. When appropriate, use `EXPLAIN ANALYZE` to inspect actual execution measurements.

Do not create indexes just because `EXPLAIN` shows `ALL`. A table scan can be the optimizer's correct choice.

## 15. Common Mistakes

### Mistake 1: Assuming possible_keys means an index is being used

`possible_keys` lists candidate indexes. Check `key` to see the selected index.

### Mistake 2: Assuming key being NULL always means a bad query

A table scan can be efficient, particularly when the table is small or most rows are needed.

### Mistake 3: Treating rows as an exact count

The `rows` value is an estimate in ordinary EXPLAIN output.

### Mistake 4: Assuming Using filesort means disk sorting

The term describes an additional sorting operation. It does not necessarily mean sorting takes place on disk.

### Mistake 5: Treating EXPLAIN ANALYZE as a dry run

`EXPLAIN ANALYZE` executes the statement. It must be used carefully.

### Mistake 6: Assuming an index always improves performance

Indexes require storage and maintenance. Their usefulness depends on query patterns and data distribution.

## 16. Interview Questions and Answers

### Q1. What is EXPLAIN in MySQL?

`EXPLAIN` displays the execution plan selected by the MySQL optimizer for a statement.

### Q2. What is the purpose of EXPLAIN?

It helps us understand table access methods, candidate indexes, selected indexes, estimated rows, and other execution-plan details.

### Q3. What is the difference between possible_keys and key?

`possible_keys` lists candidate indexes, while `key` identifies the index selected by the optimizer.

### Q4. What does type = ALL indicate?

It indicates that MySQL performs a full table scan for that table access.

### Q5. What does type = range indicate?

It indicates that MySQL uses an index range scan.

### Q6. What does Using index mean?

It generally indicates that the required columns can be obtained from the index itself without an additional table-row lookup for those columns.

### Q7. What does Using filesort mean?

It indicates that MySQL performs an additional sorting operation instead of obtaining the required order directly from an index.

### Q8. What is EXPLAIN FORMAT=JSON?

It displays the execution plan in a structured JSON format with additional details.

### Q9. What is EXPLAIN ANALYZE?

It executes the statement and reports actual execution measurements along with the execution plan.

### Q10. Does EXPLAIN ANALYZE execute the query?

Yes. Unlike ordinary EXPLAIN plan inspection, `EXPLAIN ANALYZE` executes the statement.

### Q11. Does a full table scan always indicate poor performance?

No. A full table scan can be efficient for small tables or queries that need a large percentage of the table's rows.

### Q12. How can EXPLAIN help with index optimization?

It helps identify the access method, candidate indexes, selected indexes, estimated rows, and other plan details that can guide index decisions.

## Conclusion

`EXPLAIN` is an important MySQL tool for understanding query execution plans and index usage.

By examining access types, candidate indexes, selected indexes, estimated rows, and additional execution information, we can better understand how MySQL retrieves data.

`EXPLAIN ANALYZE` goes further by executing the statement and reporting actual execution measurements.
