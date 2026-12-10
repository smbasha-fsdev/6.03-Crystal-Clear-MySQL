# EXPLAIN Statement in MySQL

## 1. Introduction

The `EXPLAIN` statement is used to display information about how MySQL executes a SQL statement.

It helps us understand the execution plan chosen by the MySQL optimizer.

An execution plan describes how MySQL intends to retrieve or modify data, including:

- Which tables are accessed.
- Which indexes may be used.
- How tables are joined.
- How many rows MySQL estimates it must examine.
- The order in which tables are accessed.

`EXPLAIN` is useful for understanding query performance and identifying possible improvements.

## 2. Purpose of EXPLAIN

The main purposes are:

- To understand how MySQL processes a query.
- To inspect the indexes considered by the optimizer.
- To identify possible full table scans.
- To understand the order of table access.
- To inspect join operations.
- To identify possible query performance problems.

## 3. Basic Syntax

```sql
EXPLAIN SELECT column_name
FROM table_name
WHERE condition;
```

We can also use `EXPLAIN` with other supported statements, including `SELECT`, `INSERT`, `UPDATE`, and `DELETE`.

For a beginner, start by using it with `SELECT` statements.

## 4. Example Using the Existing EMP Table

Consider the following query:

```sql
EXPLAIN
SELECT *
FROM EMP
WHERE EMP_ID = 1;
```

**Explanation:**

1. `EXPLAIN` asks MySQL to display the execution plan.
2. `SELECT *` requests all columns.
3. `FROM EMP` identifies the table.
4. `WHERE EMP_ID = 1` specifies the filtering condition.

MySQL displays an execution-plan result instead of simply returning the employee record.

The exact plan depends on the table definition, indexes, statistics, and MySQL version.

## 5. Understanding EXPLAIN Output

A traditional `EXPLAIN` result commonly includes the following columns:

| Column | Meaning |
|---|---|
| id | Query identifier for a SELECT operation. |
| select_type | Type of SELECT operation. |
| table | Table accessed in that plan row. |
| partitions | Partitions considered, when applicable. |
| type | Access method used to retrieve rows. |
| possible_keys | Indexes that may be usable. |
| key | Index selected by the optimizer. |
| key_len | Length of the selected index key. |
| ref | Columns or constants compared with the selected index. |
| rows | Estimated number of rows MySQL expects to examine. |
| filtered | Estimated percentage of rows remaining after filtering. |
| Extra | Additional execution-plan information. |

Not every column will contain a value for every query.

## 6. Important EXPLAIN Columns

### 6.1 id

Identifies a SELECT operation within the query plan.

For a simple SELECT query, the `id` value is commonly `1`.

Queries containing subqueries or other query blocks can have additional identifiers.

### 6.2 select_type

Indicates the type of SELECT operation.

Common values include:

- `SIMPLE`: A simple SELECT without UNION or subqueries.
- `PRIMARY`: The outermost SELECT in a query containing subqueries.
- `SUBQUERY`: A subquery that is not part of a FROM clause.
- `DERIVED`: A derived table in the FROM clause.
- `UNION`: A SELECT operation that is part of a UNION.

The exact value depends on the query structure.

### 6.3 table

Displays the table associated with the execution-plan row.

For a simple query using the `EMP` table, this column displays `EMP`.

### 6.4 type

Indicates the access method MySQL uses to retrieve rows.

Some commonly encountered values include:

| Type | General meaning |
|---|---|
| system | A special case of the const access type for a table with one row. |
| const | A table can be read with at most one matching row using a primary key or unique index lookup with constant values. |
| eq_ref | One matching row is read from a table for each combination of rows from preceding tables, using a unique index lookup. |
| ref | Rows are retrieved using a non-unique index lookup. |
| range | Rows are retrieved from an index using a range of values. |
| index | MySQL scans an index rather than performing a full table scan. |
| ALL | MySQL performs a full table scan. |

**Important:**

- `ALL` can indicate that MySQL examines the entire table.
- `index` does not automatically mean that a query is efficient.
- The best access method depends on the query and data distribution.
- A full table scan is not always bad, especially for small tables or queries that need a large portion of the data.

### 6.5 possible_keys

Displays indexes that MySQL considers possible candidates for retrieving rows.

It does not mean that all listed indexes will be used.

### 6.6 key

Displays the index actually selected by the optimizer.

If no index is selected, the value is generally `NULL`.

### 6.7 rows

Displays the optimizer's estimated number of rows it expects to examine.

It is an estimate, not necessarily the exact number of rows returned by the query.

### 6.8 Extra

Provides additional information about how MySQL processes the query.

Common values include:

- `Using where`: A condition is applied to filter rows.
- `Using index`: The query can retrieve the required information from the index without reading the full table rows.
- `Using temporary`: MySQL uses a temporary table to process part of the query.
- `Using filesort`: MySQL performs an additional sorting operation rather than obtaining the required order directly from an index.

These messages must be interpreted in the context of the complete execution plan.

## 7. EXPLAIN with WHERE Condition

We can use `EXPLAIN` to inspect a query containing a WHERE condition.

**Example:**

```sql
EXPLAIN
SELECT *
FROM EMP
WHERE DEPT_ID = 22;
```

This displays how MySQL plans to retrieve rows from `EMP` that satisfy the department condition.

The selected access method depends on the available indexes and optimizer decisions.

## 8. EXPLAIN with JOIN

We can also inspect queries containing joins.

**Example:**

```sql
EXPLAIN
SELECT E.EMP_ID,
       E.F_NAME,
       D.DEPT_NAME
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID;
```

**Explanation:**

- `EMP E` assigns the alias `E` to the EMP table.
- `DEPT D` assigns the alias `D` to the DEPT table.
- The INNER JOIN combines matching rows.
- `EXPLAIN` displays the planned table access and join operations.

The output helps us understand the order in which MySQL plans to access the two tables and which indexes it may use.

## 9. EXPLAIN Formats

MySQL supports different output formats.

### 9.1 Traditional Format

This is the default format.

```sql
EXPLAIN
SELECT *
FROM EMP
WHERE EMP_ID = 1;
```

It displays the execution plan in tabular form.

### 9.2 JSON Format

The JSON format displays detailed execution-plan information in a structured JSON representation.

```sql
EXPLAIN FORMAT=JSON
SELECT *
FROM EMP
WHERE EMP_ID = 1;
```

This format can provide additional details about table access, costs, and optimizer decisions.

### 9.3 TREE Format

The TREE format displays the execution plan as a tree.

```sql
EXPLAIN FORMAT=TREE
SELECT *
FROM EMP
WHERE EMP_ID = 1;
```

It provides a more detailed view of the planned execution operations.

TREE format is supported in MySQL 8.0.16 and later.

## 10. EXPLAIN ANALYZE

`EXPLAIN ANALYZE` executes the specified query and displays the execution plan along with actual execution information.

**Syntax:**

```sql
EXPLAIN ANALYZE
SELECT *
FROM EMP
WHERE EMP_ID = 1;
```

Unlike ordinary `EXPLAIN`, `EXPLAIN ANALYZE` actually executes the query.

Its output can include:

- Actual time taken by operations.
- Actual number of rows produced.
- Number of loops.
- Estimated versus actual execution information.

**Important:**

- Use `EXPLAIN ANALYZE` carefully because it executes the query.
- It is supported in MySQL 8.0.18 and later.
- It is commonly used with SELECT queries for performance analysis.

## 11. EXPLAIN with DML Statements

MySQL also supports `EXPLAIN` for certain data-modification statements.

For example, we can inspect the plan of an UPDATE statement:

```sql
EXPLAIN
UPDATE EMP
SET SALARY = SALARY
WHERE EMP_ID = 1;
```

**Important:** Ordinary `EXPLAIN` displays the execution plan without performing the UPDATE. Do not confuse it with `EXPLAIN ANALYZE`, which executes the statement being analyzed.

The example uses a no-change assignment to avoid changing the existing practice data.

## 12. Important MySQL Notes

- `EXPLAIN` displays an execution plan.
- It is commonly used to analyze SELECT queries.
- Ordinary `EXPLAIN` does not execute the statement being explained.
- `EXPLAIN ANALYZE` executes the query and reports actual execution information.
- The optimizer chooses the execution plan.
- `possible_keys` lists candidate indexes.
- `key` identifies the selected index.
- `rows` is an estimate.
- A full table scan is not always inefficient.
- Execution plans can change when table data, indexes, statistics, or query conditions change.

## 13. Common Mistakes

**Mistake 1: Assuming EXPLAIN executes the SELECT query**

Ordinary `EXPLAIN` displays the execution plan. It does not execute the SELECT query to return its records.

**Mistake 2: Assuming possible_keys contains indexes actually used**

`possible_keys` lists candidate indexes. Check the `key` column to identify the selected index.

**Mistake 3: Assuming rows is the exact result count**

The `rows` value is an optimizer estimate of rows examined, not necessarily the number of rows returned.

**Mistake 4: Assuming ALL always means a bad query**

`ALL` indicates a full table scan. It may be reasonable when the table is small or most rows are needed.

**Mistake 5: Confusing EXPLAIN with EXPLAIN ANALYZE**

- `EXPLAIN` displays the planned execution.
- `EXPLAIN ANALYZE` executes the query and reports actual execution information.

## 14. Interview Questions and Answers

**Q1. What is EXPLAIN in MySQL?**

`EXPLAIN` displays information about how MySQL plans to execute a SQL statement.

**Q2. What is an execution plan?**

An execution plan describes the operations MySQL intends to perform to execute a query.

**Q3. What is the purpose of EXPLAIN?**

It helps understand table access, index selection, join operations, and possible performance issues.

**Q4. What is the difference between possible_keys and key?**

`possible_keys` displays candidate indexes, whereas `key` displays the index selected by the optimizer.

**Q5. What does type = ALL indicate?**

It indicates that MySQL performs a full table scan.

**Q6. What does type = const indicate?**

It indicates that MySQL can retrieve at most one matching row through a primary key or unique index lookup using constant values.

**Q7. What does the rows column represent?**

It represents the estimated number of rows MySQL expects to examine.

**Q8. What is the purpose of the Extra column?**

It provides additional information about query execution, such as filtering, index usage, temporary tables, and sorting.

**Q9. What is the difference between EXPLAIN and EXPLAIN ANALYZE?**

`EXPLAIN` displays the planned execution. `EXPLAIN ANALYZE` executes the query and reports actual execution information.

**Q10. Does EXPLAIN modify table records?**

Ordinary `EXPLAIN` does not execute the statement being explained, so it does not perform the corresponding data modification.

**Q11. Can EXPLAIN be used with JOIN queries?**

Yes. It helps inspect table access and join operations.

**Q12. Is a full table scan always bad?**

No. A full table scan can be appropriate for small tables or queries that need to retrieve a large portion of the table.
