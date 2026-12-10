# Composite Indexes and Leftmost Prefix Principle in MySQL

## 1. Introduction

A **Composite Index** is an index created using two or more columns of a table.

It is also called a **Multi-Column Index**.

Composite indexes are useful when queries frequently filter, search, or sort using combinations of columns.

The order of columns in a composite index is important because MySQL generally uses the index according to its leftmost prefixes.

This behavior is called the **Leftmost Prefix Principle**.

## 2. What Is a Composite Index?

A composite index contains multiple columns in a specific order.

### Syntax

```sql
CREATE INDEX index_name
ON table_name (column1, column2);
```

### Example

```sql
CREATE INDEX idx_emp_dept_salary
ON emp (dept_id, salary);
```

This creates a composite index on the `EMP` table using:

1. `DEPT_ID` – First indexed column.
2. `SALARY` – Second indexed column.

The index is organized using the values of these columns in the specified order.

## 3. Understanding Column Order

Consider the following composite index:

```sql
CREATE INDEX idx_emp_dept_salary
ON emp (dept_id, salary);
```

Its indexed column order is:

```text
DEPT_ID → SALARY
```

The first column is `DEPT_ID`, and the second column is `SALARY`.

This order affects which query conditions can efficiently use the index.

An index on `(dept_id, salary)` is different from an index on `(salary, dept_id)`.

## 4. What Is the Leftmost Prefix Principle?

The **Leftmost Prefix Principle** means that MySQL can generally use a composite index through its leftmost column or a continuous sequence of columns starting from the left.

For this index:

```sql
CREATE INDEX idx_emp_dept_salary
ON emp (dept_id, salary);
```

The leftmost prefixes are:

1. `DEPT_ID`
2. `DEPT_ID, SALARY`

Therefore, the index can generally support queries that use:

- Only `DEPT_ID`.
- Both `DEPT_ID` and `SALARY`.

It is not generally as effective for a query that searches only by `SALARY`.

## 5. Queries That Can Use the Composite Index

Assume the following index exists:

```sql
CREATE INDEX idx_emp_dept_salary
ON emp (dept_id, salary);
```

### 5.1 Query Using the First Column

```sql
SELECT *
FROM emp
WHERE dept_id = 22;
```

**Explanation:**

- The query searches using `DEPT_ID`.
- `DEPT_ID` is the first column in the index.
- MySQL can use the composite index for this search.

### 5.2 Query Using Both Columns

```sql
SELECT *
FROM emp
WHERE dept_id = 22
AND salary > 30000;
```

**Explanation:**

- The query searches using `DEPT_ID` and `SALARY`.
- Both columns are part of the composite index.
- MySQL can use the index to narrow down the matching records.

### 5.3 Query Using the First Column with an Additional Condition

```sql
SELECT *
FROM emp
WHERE dept_id = 22
AND salary = 45500;
```

**Explanation:**

- `DEPT_ID` is the leftmost column.
- `SALARY` is the next indexed column.
- Both conditions match the index's column order.

The optimizer may choose the composite index for this query.

## 6. Query That Does Not Generally Benefit from the Leftmost Prefix

Consider:

```sql
SELECT *
FROM emp
WHERE salary > 30000;
```

**Explanation:**

- The query searches only using `SALARY`.
- `SALARY` is the second column in the index.
- The first indexed column, `DEPT_ID`, is not specified.
- Therefore, the composite index is generally not suitable for efficiently locating rows using only `SALARY`.

MySQL may choose a table scan or another available index.

**Important:** This does not mean MySQL can never access a composite index for such a query. Index statistics, index skip scan availability, and optimizer decisions can affect the execution plan. The leftmost-prefix rule describes the normal and most important usage pattern.

## 7. What Happens When We Change the Column Order?

Consider two different indexes.

### Index 1

```sql
CREATE INDEX idx_emp_dept_salary
ON emp (dept_id, salary);
```

Column order:

```text
DEPT_ID → SALARY
```

This index generally supports searches using:

- `DEPT_ID`
- `DEPT_ID, SALARY`

### Index 2

```sql
CREATE INDEX idx_emp_salary_dept
ON emp (salary, dept_id);
```

Column order:

```text
SALARY → DEPT_ID
```

This index generally supports searches using:

- `SALARY`
- `SALARY, DEPT_ID`

### Comparison

| Query condition | Index `(DEPT_ID, SALARY)` | Index `(SALARY, DEPT_ID)` |
|---|---|---|
| `DEPT_ID` only | Leftmost prefix | Not a leftmost prefix |
| `SALARY` only | Not a leftmost prefix | Leftmost prefix |
| Both columns | Both indexed columns | Both indexed columns |

The best column order depends on the queries the application executes.

## 8. Composite Index and Range Conditions

Composite indexes can also support queries containing range conditions.

Consider:

```sql
SELECT *
FROM emp
WHERE dept_id = 22
AND salary > 30000;
```

Here:

- `DEPT_ID` uses an equality condition.
- `SALARY` uses a range condition.

The index can use the equality condition on the first column and the range condition on the next column.

However, once a range condition is used, later indexed columns generally cannot further narrow the index lookup in the same way as equality conditions.

The optimizer may still use later columns for filtering or other purposes.

## 9. Composite Index and ORDER BY

A composite index can also help queries that use `ORDER BY`.

For example:

```sql
SELECT *
FROM emp
WHERE dept_id = 22
ORDER BY salary;
```

An index on `(dept_id, salary)` may help MySQL retrieve rows for the specified department in salary order.

Whether MySQL uses the index depends on the query, index definition, sort direction, and optimizer decisions.

## 10. How to Verify Composite Index Usage

We can use `EXPLAIN` to inspect the query execution plan.

### Example

```sql
EXPLAIN
SELECT *
FROM emp
WHERE dept_id = 22
AND salary > 30000;
```

Important columns include:

| Column | Purpose |
|---|---|
| `possible_keys` | Indexes that may be considered. |
| `key` | Index selected by the optimizer. |
| `key_len` | Length of the index key portion used. |
| `rows` | Estimated number of rows to examine. |
| `Extra` | Additional execution information. |

The actual execution plan depends on available indexes, table statistics, data distribution, and MySQL version.

## 11. Important Rules for Composite Indexes

1. A composite index contains two or more columns.
2. Column order matters.
3. MySQL generally uses the leftmost prefix of a composite index.
4. An index on `(A, B)` generally supports searches using `A` and `(A, B)`.
5. An index on `(A, B)` is not generally as effective for searches using only `B`.
6. Equality conditions on leading columns can help locate matching ranges.
7. Range conditions affect how later index columns can be used for lookup.
8. Composite indexes may help with suitable `ORDER BY` operations.
9. Avoid creating duplicate or unnecessary composite indexes.
10. Use `EXPLAIN` to inspect the execution plan instead of assuming an index is being used.

## 12. Common Mistakes

### Mistake 1: Assuming column order does not matter

An index on `(dept_id, salary)` is not equivalent to an index on `(salary, dept_id)`.

### Mistake 2: Searching only with the second column

An index on `(dept_id, salary)` is generally not suitable for efficiently searching only by `salary`.

### Mistake 3: Creating too many composite indexes

Too many indexes consume storage and increase the cost of data modifications.

### Mistake 4: Assuming every matching query uses the index

The optimizer decides whether the index is beneficial.

### Mistake 5: Confusing index column order with WHERE condition order

The order in which conditions appear in the WHERE clause does not need to match the index definition.

For example, both queries can potentially use the same composite index:

```sql
SELECT *
FROM emp
WHERE dept_id = 22
AND salary > 30000;
```

```sql
SELECT *
FROM emp
WHERE salary > 30000
AND dept_id = 22;
```

The optimizer considers the conditions and available indexes, not merely their written order.

## 13. Interview Questions and Answers

### Q1. What is a composite index?

A composite index is an index created on two or more columns of a table.

### Q2. What is the leftmost prefix principle?

It means that MySQL can generally use a composite index through its leftmost column or a continuous sequence of columns starting from the left.

### Q3. Can an index on `(A, B)` be used for a query filtering only on A?

Yes. A is the first column, so it is a leftmost prefix.

### Q4. Can an index on `(A, B)` efficiently support a query filtering only on B?

Generally, no. B is not the leftmost column.

### Q5. Does column order matter in a composite index?

Yes. Column order affects which query conditions can use the index efficiently.

### Q6. What is the difference between `(A, B)` and `(B, A)`?

They have different column orders and support different leftmost prefixes.

### Q7. Can a composite index help with ORDER BY?

Yes. It can help when the query's filtering and sorting requirements match the index order.

### Q8. Does the order of conditions in WHERE matter for composite index usage?

No. The written order of conditions does not need to match the index column order.

### Q9. How do you check whether a composite index is used?

Use `EXPLAIN` and inspect the `possible_keys` and `key` columns.

### Q10. Should we create a composite index for every combination of columns?

No. Create composite indexes based on actual query patterns and performance requirements.

## Conclusion

Composite indexes allow MySQL to organize multiple columns together for efficient data retrieval.

The leftmost prefix principle is essential for understanding how MySQL can use these indexes.

Choosing the correct column order according to query requirements helps create more effective indexes.
