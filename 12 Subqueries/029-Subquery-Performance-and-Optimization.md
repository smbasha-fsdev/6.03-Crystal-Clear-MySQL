# 12.29 Subquery Performance and Optimization in MySQL

## 1. Introduction

Writing a correct SQL query is important, but understanding how efficiently MySQL executes that query is also important.

A query may return the correct result but take longer than necessary, especially when tables contain large amounts of data.

Subquery performance depends on several factors:

- Number of rows in the tables.
- Number of rows returned by the inner query.
- Whether the subquery is correlated or non-correlated.
- Availability of suitable indexes.
- Filtering and grouping conditions.
- JOIN conditions.
- MySQL optimizer transformations.
- Whether intermediate results are materialized.
- Query execution plans.

This document explains how to understand and optimize subqueries in MySQL.

Topics covered:

- Logical query processing versus actual execution.
- Correlated and non-correlated subquery performance.
- Subquery materialization.
- Semijoin and antijoin optimization.
- Indexes and subqueries.
- Subquery versus JOIN performance.
- CTE performance.
- EXPLAIN and EXPLAIN ANALYZE.
- Common performance mistakes.
- Practical optimization techniques.

**Important:** A subquery is not automatically slower than a JOIN. The MySQL optimizer can transform different query structures into efficient execution strategies. Always examine the execution plan before deciding which query is better.

## 2. What Is Query Optimization?

Query optimization means improving the efficiency of a SQL query while preserving its correct result.

An optimized query should aim to:

- Read fewer unnecessary rows.
- Reduce unnecessary calculations.
- Use suitable indexes.
- Avoid unnecessary intermediate results.
- Reduce repeated work where possible.
- Retrieve only the required columns.
- Use an efficient execution strategy.

### Example: Retrieve All Columns

```sql
SELECT *
FROM EMP
WHERE DEPT_ID = 22;
```

This retrieves every column for employees in department 22.

### Alternative: Retrieve Only Required Columns

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE DEPT_ID = 22;
```

The second query requests only three columns.

Selecting only the required columns can reduce the amount of data that must be transferred and processed, especially when tables contain many columns.

**Important:** Selecting fewer columns does not guarantee that MySQL will read fewer table rows. Row filtering, indexes and the execution plan also matter.

## 3. Logical Query Processing vs Actual Execution

A common beginner misunderstanding is that MySQL always executes every inner query completely before starting the outer query.

This is a useful way to understand simple subquery logic, but it does not describe every actual execution plan.

### 3.1 Logical Understanding

Consider this query:

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY >
(
    SELECT AVG(SALARY)
    FROM EMP
)
ORDER BY EMP_ID;
```

For learning purposes, understand it in two steps.

**Step 1: Calculate the average salary.**

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Result:

| AVG(SALARY) |
|---:|
| 35552.6316 |

**Step 2: Retrieve employees earning more than that average.**

The outer condition becomes conceptually:

```sql
WHERE SALARY > 35552.6316
```

Output:

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 2 | Prabhakaran | 45000 |
| 3 | DEEP | 55000 |
| 4 | Ashwin | 36000 |
| 7 | Shashi | 85000 |
| 10 | Adam | 53000 |
| 11 | Meghana | 53000 |
| 13 | Braven | 45500 |
| 14 | Mamatha | 46000 |
| 17 | Pankaj | 39500 |

### 3.2 Actual Execution

MySQL has an optimizer that examines the query and determines an execution strategy.

Depending on the query, the optimizer may:

- Execute a subquery as a separate operation.
- Materialize a subquery result.
- Transform an IN subquery into a semijoin.
- Transform certain NOT EXISTS or NOT IN queries into antijoin strategies.
- Merge a derived table or CTE into the outer query.
- Use indexes to find matching rows.

Therefore, the logical inner-query-first explanation is useful for understanding SQL, but the actual execution must be investigated using EXPLAIN.

## 4. Non-Correlated Subquery Performance

A non-correlated subquery does not depend on a value from the outer query.

### Example

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY >
(
    SELECT AVG(SALARY)
    FROM EMP
)
ORDER BY EMP_ID;
```

The inner query calculates the overall average salary.

It does not reference an outer-query alias.

### Important Points

- The inner query is logically independent of the outer query.
- Its result does not change based on the current outer row.
- MySQL may evaluate, cache, materialize or transform the subquery depending on its structure.
- Do not assume that the inner query is physically executed exactly once in every possible query plan.

### Optimization Consideration

Avoid unnecessary repeated calculations in SQL you write.

However, do not manually rewrite every non-correlated subquery. First check whether the optimizer already handles it efficiently.

## 5. Correlated Subquery Performance

A correlated subquery refers to a column from the outer query.

### Example

**Requirement:** Display employees whose salary is greater than the average salary of their own department.

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       E.SALARY
FROM EMP E
WHERE E.SALARY >
(
    SELECT AVG(X.SALARY)
    FROM EMP X
    WHERE X.DEPT_ID = E.DEPT_ID
)
ORDER BY E.EMP_ID;
```

### Understanding the Logic

The inner query uses:

```sql
WHERE X.DEPT_ID = E.DEPT_ID
```

The outer alias `E` identifies the current employee's department.

The inner alias `X` identifies employees whose salaries are included in that department's average.

### Department Averages

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 23 | 25625 |
| 24 | 40000 |
| 25 | 18000 |
| 110 | 32000 |

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 3 | DEEP | 24 | 55000 |
| 7 | Shashi | 22 | 85000 |
| 10 | Adam | 110 | 53000 |
| 11 | Meghana | 24 | 53000 |
| 14 | Mamatha | 23 | 46000 |

### Why Can a Correlated Subquery Be Expensive?

A correlated subquery depends on values from the outer query.

Some correlated query plans may perform substantial repeated work when many outer rows must be processed.

However, MySQL can optimize certain correlated subqueries. Do not assume that every correlated subquery is executed from scratch for every outer row.

### Optimization Approach

When a correlated subquery calculates the same aggregate for employees belonging to the same department, consider calculating department averages as a grouped result and joining that result with EMP.

This can make the logical structure clearer and may improve performance for suitable data sizes and query plans.

## 6. Rewrite a Correlated Subquery Using a JOIN

### Original Query: Correlated Subquery

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       E.SALARY
FROM EMP E
WHERE E.SALARY >
(
    SELECT AVG(X.SALARY)
    FROM EMP X
    WHERE X.DEPT_ID = E.DEPT_ID
)
ORDER BY E.EMP_ID;
```

### Alternative Query: JOIN with Grouped Results

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       E.SALARY,
       D.AVG_SALARY
FROM EMP E
INNER JOIN
(
    SELECT DEPT_ID,
           AVG(SALARY) AS AVG_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) D
ON E.DEPT_ID = D.DEPT_ID
WHERE E.SALARY > D.AVG_SALARY
ORDER BY E.EMP_ID;
```

### Understanding the Alternative

**Step 1: Calculate department averages.**

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID;
```

**Step 2: Join the grouped result with EMP.**

The JOIN matches each employee with the average salary of that employee's department.

**Step 3: Apply the salary condition.**

```sql
WHERE E.SALARY > D.AVG_SALARY
```

### Output

| EMP_ID | F_NAME | DEPT_ID | SALARY | AVG_SALARY |
|---:|---|---:|---:|---:|
| 3 | DEEP | 24 | 55000 | 40000 |
| 7 | Shashi | 22 | 85000 | 45500 |
| 10 | Adam | 110 | 53000 | 32000 |
| 11 | Meghana | 24 | 53000 | 40000 |
| 14 | Mamatha | 23 | 46000 | 25625 |

### Comparison

| Correlated subquery | JOIN with grouped result |
|---|---|
| Compares each employee with a department aggregate | Calculates department aggregates and joins them |
| Uses a correlated condition | Uses a JOIN condition |
| Expresses the comparison directly | Makes the intermediate aggregate visible |
| May involve repeated work depending on the plan | May process grouped results efficiently |

**Important:** Both queries produce the same result for this requirement. Neither query is guaranteed to be faster in every situation.

Use EXPLAIN to compare their execution plans.

## 7. Subquery Materialization

Materialization means MySQL creates an intermediate result for a query operation and uses that result during execution.

This can happen when processing suitable subqueries, derived tables or CTEs.

### Example

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM EMP
    WHERE SALARY > 50000
)
ORDER BY EMP_ID;
```

### Inner Query

```sql
SELECT DEPT_ID
FROM EMP
WHERE SALARY > 50000;
```

Output:

| DEPT_ID |
|---:|
| 24 |
| 22 |
| 110 |
| 24 |

The inner query returns department IDs, including a duplicate department ID.

### Outer Query

The outer query retrieves employees whose department IDs belong to the returned set.

The matching departments are 22, 24 and 110.

### Final Output

| EMP_ID | F_NAME | DEPT_ID |
|---:|---|---:|
| 2 | Prabhakaran | 22 |
| 3 | DEEP | 24 |
| 4 | Ashwin | 110 |
| 7 | Shashi | 22 |
| 8 | Andy | 22 |
| 10 | Adam | 110 |
| 11 | Meghana | 24 |
| 13 | Braven | 22 |
| 15 | Savitha | 24 |
| 17 | Pankaj | 22 |
| 18 | Janardhan | 22 |
| 19 | Sardhar | 110 |
| 20 | Jinnath | 110 |

### Important Points

- Materialization creates an intermediate result for use during execution.
- It can prevent repeated execution of some query operations.
- It can require additional memory or temporary storage.
- It is not always the most efficient strategy.
- MySQL decides whether materialization is appropriate for supported query forms.

**Remember:** Materialization is an execution strategy, not a requirement that every subquery must follow.

## 8. Semijoin Optimization

A semijoin is a strategy used to find rows from one side of a relationship when at least one matching row exists on the other side.

In MySQL, suitable IN and EXISTS subqueries may be transformed into semijoins.

### Example Using IN

**Requirement:** Display departments that have employees.

```sql
SELECT DEPT_ID,
       DEPT_NAME
FROM DEPT
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM EMP
)
ORDER BY DEPT_ID;
```

### Example Using EXISTS

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME
FROM DEPT D
WHERE EXISTS
(
    SELECT 1
    FROM EMP E
    WHERE E.DEPT_ID = D.DEPT_ID
)
ORDER BY D.DEPT_ID;
```

### Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 21 | Marketing |
| 22 | Shipping |
| 23 | IT |
| 24 | Sales |
| 25 | Executive |
| 110 | Acc |

### Why Is Semijoin Optimization Useful?

The requirement is to find departments having at least one employee.

It does not require retrieving every matching employee row.

A semijoin strategy can help the optimizer process this type of existence requirement efficiently.

### Important Points

- Semijoin is an optimization strategy.
- It is not a separate SQL keyword that must be written in the query.
- MySQL can transform suitable IN and EXISTS subqueries.
- The exact transformation depends on query structure and optimizer conditions.

## 9. Antijoin Optimization

An antijoin finds rows from one side that do not have a matching row on the other side.

Suitable NOT EXISTS and NOT IN queries may be transformed into antijoin strategies by MySQL.

### Example Using NOT EXISTS

**Requirement:** Display departments that do not have employees.

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME
FROM DEPT D
WHERE NOT EXISTS
(
    SELECT 1
    FROM EMP E
    WHERE E.DEPT_ID = D.DEPT_ID
)
ORDER BY D.DEPT_ID;
```

### Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 20 | Admin |
| 26 | Admin |
| 190 | Contracting |

### Alternative Using LEFT JOIN

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME
FROM DEPT D
LEFT JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
WHERE E.EMP_ID IS NULL
ORDER BY D.DEPT_ID;
```

Both queries find departments without matching employees.

### Important Points

- Antijoin represents a non-matching relationship.
- NOT EXISTS is often a clear way to express this requirement.
- LEFT JOIN with an IS NULL condition is another valid approach.
- NOT IN requires special care when its subquery can return NULL.
- The optimizer may use an antijoin transformation for suitable query forms.

## 10. Indexes and Subquery Performance

An index is a data structure that can help MySQL find rows without scanning the entire table.

Indexes are particularly useful for columns frequently used in:

- WHERE conditions.
- JOIN conditions.
- Correlated subquery conditions.
- ORDER BY operations.
- GROUP BY operations.

However, an index is not automatically useful for every query.

### Example Without Considering an Index

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID
FROM EMP
WHERE DEPT_ID = 22;
```

The query filters employees using DEPT_ID.

If the table is large and there is no suitable index, MySQL may need to examine many rows.

### Check Existing Indexes

```sql
SHOW INDEX FROM EMP;
```

```sql
SHOW INDEX FROM DEPT;
```

These statements display the indexes defined on the tables.

### Create an Index on EMP.DEPT_ID

If no suitable index exists and the workload justifies it, an index can be created:

```sql
CREATE INDEX IDX_EMP_DEPT_ID
ON EMP(DEPT_ID);
```

This index may help queries that search or join using EMP.DEPT_ID.

**Important:** Do not create the index blindly. First check existing indexes, table size, query frequency and execution plans.

### Example: Correlated Subquery

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       E.SALARY
FROM EMP E
WHERE E.SALARY >
(
    SELECT AVG(X.SALARY)
    FROM EMP X
    WHERE X.DEPT_ID = E.DEPT_ID
);
```

The inner query filters EMP using DEPT_ID.

An index involving DEPT_ID may help locate rows belonging to the required department.

For this aggregate query, an index containing both DEPT_ID and SALARY may also be worth evaluating.

### Example Composite Index

```sql
CREATE INDEX IDX_EMP_DEPT_SALARY
ON EMP(DEPT_ID, SALARY);
```

This composite index may help suitable queries that filter by DEPT_ID and use SALARY.

However, the actual benefit depends on the execution plan and workload.

### Important Index Rules

1. Check existing indexes before creating new ones.
2. Index columns frequently used in selective filters and joins.
3. Consider composite indexes when queries use multiple related columns.
4. Avoid creating unnecessary indexes.
5. Remember that indexes consume storage.
6. Additional indexes can increase the cost of INSERT, UPDATE and DELETE operations.
7. An index does not guarantee that MySQL will use it.
8. The leftmost-prefix rule matters for composite indexes.

## 11. Composite Index and Column Order

A composite index contains more than one column.

For example:

```sql
CREATE INDEX IDX_EMP_DEPT_SALARY
ON EMP(DEPT_ID, SALARY);
```

The index begins with DEPT_ID and then SALARY.

### Suitable Query Pattern

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE DEPT_ID = 22
  AND SALARY > 40000;
```

The index may help MySQL locate rows using the department and salary conditions.

### Important Observation

An index on:

```sql
(DEPT_ID, SALARY)
```

is not equivalent to an index on:

```sql
(SALARY, DEPT_ID)
```

The column order affects which search conditions can use the index efficiently.

### Leftmost-Prefix Rule

For a composite index on:

```text
(DEPT_ID, SALARY)
```

MySQL can generally use the index for searches involving:

- DEPT_ID.
- DEPT_ID and SALARY together.

It generally cannot use that index as an equally effective lookup index for a condition using only SALARY.

Always inspect the execution plan to understand how the index is being used.

## 12. Subquery vs JOIN: Performance Comparison

A common question is whether a JOIN is always faster than a subquery.

The answer is **No**.

MySQL can transform some subqueries into JOIN-like execution strategies.

### Method 1: Using IN

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_NAME IN ('IT', 'Shipping')
)
ORDER BY EMP_ID;
```

### Method 2: Using INNER JOIN

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
WHERE D.DEPT_NAME IN ('IT', 'Shipping')
ORDER BY E.EMP_ID;
```

Both queries return the employees belonging to IT and Shipping.

### Output

| EMP_ID | F_NAME | DEPT_ID |
|---:|---|---:|
| 2 | Prabhakaran | 22 |
| 4 | Ashwin | 110 |
| 7 | Shashi | 22 |
| 8 | Andy | 22 |
| 9 | Daniel | 23 |
| 12 | Madavan | 23 |
| 13 | Braven | 22 |
| 14 | Mamatha | 23 |
| 16 | Mrudul | 23 |
| 17 | Pankaj | 22 |
| 18 | Janardhan | 22 |
| 19 | Sardhar | 110 |
| 20 | Jinnath | 110 |

### Important Difference

The JOIN can return duplicate outer rows if the joined side has multiple matching records.

The IN condition checks membership in the returned set and does not multiply the outer row because the inner result contains duplicates.

Therefore, when rewriting a subquery as a JOIN, check whether the relationship is one-to-one, one-to-many or many-to-many.

### Performance Rule

Do not rewrite a subquery into a JOIN only because someone says JOIN is always faster.

Compare:

- Result correctness.
- Number of rows examined.
- Index usage.
- Execution plan.
- Actual execution time.

## 13. CTE Performance and Materialization

A CTE is a named result set defined using WITH.

A CTE can improve readability, but it does not guarantee faster execution.

### Example

```sql
WITH DEPARTMENT_AVERAGES AS
(
    SELECT DEPT_ID,
           AVG(SALARY) AS AVG_SALARY
    FROM EMP
    GROUP BY DEPT_ID
)
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       E.SALARY,
       D.AVG_SALARY
FROM EMP E
INNER JOIN DEPARTMENT_AVERAGES D
ON E.DEPT_ID = D.DEPT_ID
WHERE E.SALARY > D.AVG_SALARY
ORDER BY E.EMP_ID;
```

### How MySQL May Process a CTE

Depending on the query structure, MySQL may:

**1. Merge the CTE**

The CTE query can be merged into the outer query.

This allows the optimizer to consider the combined query structure.

**2. Materialize the CTE**

MySQL can create an intermediate result and use it in the outer query.

### What Is CTE Materialization?

CTE materialization means MySQL produces an intermediate result for the CTE and uses that result during query execution.

Materialization may be useful in some cases, but it can also require temporary storage.

### What Is CTE Merging?

CTE merging means MySQL incorporates the CTE's query into the outer query rather than keeping it as a separate materialized result.

### Important Points

- CTEs are useful for organizing complex queries.
- CTEs do not guarantee faster execution.
- MySQL may merge or materialize a CTE.
- The optimizer determines the execution strategy.
- EXPLAIN can help investigate the plan.

## 14. Avoid SELECT * in Large Queries

Using SELECT * retrieves every column from the selected table or result.

When only a few columns are needed, selecting them explicitly is often better.

### Less Specific Query

```sql
SELECT *
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_NAME = 'Shipping'
);
```

### More Specific Query

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID,
       SALARY
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_NAME = 'Shipping'
)
ORDER BY EMP_ID;
```

### Benefits of Selecting Required Columns

- Less unnecessary data is returned.
- Less data may need to be transferred.
- Query output is easier to understand.
- Covering-index opportunities may become available in suitable cases.

**Important:** Selecting specific columns does not guarantee an index-only lookup. MySQL must still evaluate the actual query plan.

## 15. Avoid Unnecessary Repeated Subqueries

If the same complex calculation is repeated several times in a statement, consider whether a CTE or derived table can make the query easier to maintain.

### Repeated Calculation Example

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) >
(
    SELECT AVG(SALARY)
    FROM EMP
)
AND AVG(SALARY) > 30000
ORDER BY DEPT_ID;
```

The overall average calculation appears once here, but complex queries may repeat the same expression in multiple places.

### Alternative Using a CTE

```sql
WITH OVERALL_AVERAGE AS
(
    SELECT AVG(SALARY) AS AVG_SALARY
    FROM EMP
),
DEPARTMENT_AVERAGES AS
(
    SELECT DEPT_ID,
           AVG(SALARY) AS AVG_SALARY
    FROM EMP
    GROUP BY DEPT_ID
)
SELECT D.DEPT_ID,
       D.AVG_SALARY
FROM DEPARTMENT_AVERAGES D
CROSS JOIN OVERALL_AVERAGE O
WHERE D.AVG_SALARY > O.AVG_SALARY
  AND D.AVG_SALARY > 30000
ORDER BY D.DEPT_ID;
```

### Output

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 22 | 45500 |
| 24 | 40000 |

The CTE version gives the intermediate calculations meaningful names.

**Important:** A CTE improves organization, but do not assume it eliminates all repeated physical work or guarantees a faster execution plan.

## 16. Using EXPLAIN to Analyze Subqueries

EXPLAIN displays information about how MySQL plans to execute a SQL statement.

It helps investigate:

- Which tables are accessed.
- Which indexes may be used.
- How tables are joined.
- Which access methods are selected.
- Estimated rows examined.
- Whether temporary tables or other operations may be involved.

### General Syntax

```sql
EXPLAIN
SELECT column_list
FROM table_name
WHERE condition;
```

### Example 1: EXPLAIN with a Non-Correlated Subquery

```sql
EXPLAIN
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY >
(
    SELECT AVG(SALARY)
    FROM EMP
);
```

### Example 2: EXPLAIN with a Correlated Subquery

```sql
EXPLAIN
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       E.SALARY
FROM EMP E
WHERE E.SALARY >
(
    SELECT AVG(X.SALARY)
    FROM EMP X
    WHERE X.DEPT_ID = E.DEPT_ID
);
```

### Example 3: EXPLAIN with a JOIN

```sql
EXPLAIN
SELECT E.EMP_ID,
       E.F_NAME,
       D.DEPT_NAME
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
WHERE D.DEPT_NAME = 'Shipping';
```

### Important EXPLAIN Columns

| Column | Meaning |
|---|---|
| id | Identifier of a SELECT operation |
| select_type | Type of SELECT operation |
| table | Table or derived result being accessed |
| partitions | Partitions considered, when applicable |
| type | Access method |
| possible_keys | Indexes MySQL may be able to use |
| key | Index selected by the optimizer |
| key_len | Length of the selected index key |
| ref | Columns or constants compared with the selected index |
| rows | Estimated rows examined |
| filtered | Estimated percentage of rows passing a condition |
| Extra | Additional execution information |

### Important Access Types

| Access type | General meaning |
|---|---|
| system | Very small system table access |
| const | At most one matching row from a constant lookup |
| eq_ref | One matching row for each combination of preceding rows |
| ref | Non-unique index lookup |
| range | Index range scan |
| index | Full index scan |
| ALL | Full table scan |

**Important:** These access types must be interpreted in context. A full table scan is not automatically bad, especially for a small table or when a large proportion of rows must be returned.

## 17. Using EXPLAIN ANALYZE

EXPLAIN provides the execution plan.

EXPLAIN ANALYZE executes the statement and provides actual execution information along with the plan.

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
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY >
(
    SELECT AVG(SALARY)
    FROM EMP
);
```

### What Can It Show?

Depending on the plan, EXPLAIN ANALYZE can provide:

- Actual time information.
- Estimated rows.
- Actual rows.
- Number of loops.
- Information about the operations performed.

### EXPLAIN vs EXPLAIN ANALYZE

| EXPLAIN | EXPLAIN ANALYZE |
|---|---|
| Displays the execution plan | Executes the statement and reports actual execution information |
| Mainly provides optimizer estimates | Provides actual execution measurements |
| Does not execute the SELECT query itself | Executes the SELECT query |
| Useful for inspecting the planned strategy | Useful for comparing estimates with actual behavior |

### Version Note

EXPLAIN ANALYZE is available in MySQL 8.0.18 and later.

**Important:** EXPLAIN ANALYZE executes the statement. Use it carefully with data-modification statements because those statements can change data. The examples in this section use SELECT statements.

## 18. Understanding Subquery-Related EXPLAIN Information

When analyzing a subquery, the execution plan may display different select types and operations.

Some important terms include:

### 18.1 SIMPLE

A simple SELECT that does not use a UNION or subquery operation requiring a separate SELECT level.

### 18.2 PRIMARY

The outermost SELECT in a statement containing subqueries or other query blocks.

### 18.3 SUBQUERY

A subquery that is executed as a separate query block in the execution plan.

### 18.4 DEPENDENT SUBQUERY

A subquery that depends on values from an outer query block.

This is commonly associated with correlated subqueries.

### 18.5 DERIVED

A derived table is a subquery used in the FROM clause.

Example:

```sql
SELECT *
FROM
(
    SELECT DEPT_ID,
           AVG(SALARY) AS AVG_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS DEPARTMENT_AVERAGES;
```

### Important Observation

The exact EXPLAIN output depends on the query, MySQL version and optimizer transformations.

A subquery may be transformed, so its original SQL structure does not always appear as a separate SUBQUERY operation.

Do not identify performance problems using select_type alone.

## 19. Common Subquery Performance Mistakes

### Mistake 1: Assuming JOIN Is Always Faster

Incorrect assumption:

"Every subquery should be rewritten as a JOIN."

Why it is wrong:

MySQL can optimize suitable subqueries using transformations such as semijoins and materialization.

Correction:

Compare execution plans and verify result equivalence before rewriting.

### Mistake 2: Creating Too Many Indexes

Creating indexes on every column can increase storage and write costs.

Correction:

Create indexes based on actual query patterns and execution plans.

### Mistake 3: Using SELECT *

Selecting unnecessary columns can increase data transfer and processing.

Correction:

Retrieve only the columns required by the application or report.

### Mistake 4: Ignoring Correlated Subquery Conditions

A correlated query may perform expensive work depending on the outer rows and execution strategy.

Correction:

Check the execution plan and consider a grouped derived table or CTE when it provides a suitable alternative.

### Mistake 5: Repeating Complex Calculations

Repeated expressions can make SQL difficult to maintain.

Correction:

Consider a CTE or derived table to organize intermediate calculations.

### Mistake 6: Ignoring NULL Values in NOT IN

A NULL returned by the inner query can change the result of NOT IN.

Correction:

Filter NULL values or use NOT EXISTS when it expresses the requirement correctly.

### Mistake 7: Assuming an Index Is Always Used

MySQL may choose a table scan even when an index exists.

Possible reasons include:

- The table is small.
- A large percentage of rows must be returned.
- The index is not selective.
- The query conditions do not match the index structure.
- The optimizer estimates another access method to be cheaper.

Correction:

Inspect the `key`, `type`, `rows` and other EXPLAIN information.

### Mistake 8: Assuming EXPLAIN ANALYZE Is Only a Prediction

EXPLAIN ANALYZE actually executes the statement.

Correction:

Use it carefully, especially when analyzing UPDATE or DELETE statements.

## 20. Practical Optimization Checklist

Before considering a subquery optimized, check the following:

- [ ] Does the query return the correct result?
- [ ] Does the inner query return the expected number of rows?
- [ ] Is the subquery correlated or non-correlated?
- [ ] Are unnecessary columns being selected?
- [ ] Are filtering conditions correct?
- [ ] Are JOIN and correlation columns indexed where appropriate?
- [ ] Are existing indexes being reused?
- [ ] Is the query performing unnecessary grouping or sorting?
- [ ] Could a suitable semijoin or antijoin transformation apply?
- [ ] Is a derived table or CTE clearer for the requirement?
- [ ] Does the execution plan show unexpected full scans?
- [ ] Are estimated and actual row counts significantly different?
- [ ] Has the query been tested with realistic data volumes?

## 21. Best Practices for Subquery Optimization

1. Understand the requirement before rewriting the query.
2. Execute inner queries separately while learning and debugging.
3. Use the correct comparison operator for the returned result.
4. Prefer EXISTS when the requirement is to check whether a matching row exists.
5. Consider NOT EXISTS for non-matching-record requirements.
6. Check NULL behavior when using NOT IN.
7. Avoid unnecessary SELECT * operations.
8. Check existing indexes before creating new indexes.
9. Consider composite indexes for suitable multi-column search conditions.
10. Use EXPLAIN to inspect the execution plan.
11. Use EXPLAIN ANALYZE to compare estimates with actual execution behavior.
12. Compare subquery, JOIN and CTE alternatives only when they produce equivalent results.
13. Avoid unnecessary query rewrites based on general performance assumptions.
14. Test performance with realistic table sizes and data distributions.
15. Remember that query readability and maintainability are also important.

## 22. Practice Questions

Use only the established EMP, DEPT and J_GRADE tables and their original records.

### Basic Level

1. What is query optimization?
2. What is the purpose of an index?
3. What is a correlated subquery?
4. What is a non-correlated subquery?
5. What is subquery materialization?
6. What is a semijoin?
7. What is an antijoin?
8. What is EXPLAIN?
9. What is EXPLAIN ANALYZE?
10. What is a composite index?

### Intermediate Level

11. Why can a correlated subquery be expensive?
12. Rewrite a correlated subquery using a grouped derived table.
13. Explain how an index on EMP.DEPT_ID can help suitable queries.
14. What is the difference between materialization and merging?
15. Why is NOT EXISTS useful for finding departments without employees?
16. Why can NOT IN produce unexpected results when NULL is present?
17. What is the leftmost-prefix rule for composite indexes?
18. Why should unnecessary columns be avoided?
19. How can a CTE improve query readability?
20. Does a CTE guarantee better performance than a subquery?

### Advanced Level

21. Does MySQL always execute a non-correlated subquery only once?
22. Does MySQL always execute a correlated subquery from scratch for every outer row?
23. What is a semijoin transformation?
24. What is an antijoin transformation?
25. Under what circumstances can MySQL materialize a subquery?
26. What is the difference between EXPLAIN and EXPLAIN ANALYZE?
27. What does the DEPENDENT SUBQUERY select type indicate?
28. What does the DERIVED select type indicate?
29. Why might MySQL choose a full table scan even when an index exists?
30. How would you compare a correlated subquery with a JOIN-based alternative?
31. Why is it incorrect to assume that every JOIN is faster than a subquery?
32. How can a composite index help a query using multiple conditions?
33. What is the difference between CTE merging and CTE materialization?
34. Why should EXPLAIN ANALYZE be used carefully with data-modification statements?
35. What factors should be considered before creating a new index?

## 23. Summary

Subquery optimization is about understanding how MySQL processes a query and choosing an efficient approach without changing the required result.

Important concepts:

**Non-correlated subqueries**
- Do not depend on outer-query values.
- Can be evaluated or transformed by the optimizer.

**Correlated subqueries**
- Refer to outer-query values.
- May involve repeated work depending on the execution plan.
- Can sometimes be rewritten using grouped results and JOINs.

**Materialization**
- Creates an intermediate result for use during execution.
- Can be used for suitable subqueries, derived tables and CTEs.

**Semijoin and antijoin**
- Semijoin strategies help process matching-row requirements.
- Antijoin strategies help process non-matching-row requirements.
- MySQL can apply these transformations to suitable subqueries.

**Indexes**
- Can improve suitable filtering and matching operations.
- Must be designed according to actual query patterns.
- Increase storage requirements and can add write overhead.

**EXPLAIN and EXPLAIN ANALYZE**
- EXPLAIN shows the execution plan.
- EXPLAIN ANALYZE executes the statement and reports actual execution information.
- Both are useful for understanding query performance.

**Main concept:** Never assume that a subquery is slow simply because it is a subquery. Understand the query, inspect the execution plan, evaluate indexes and compare equivalent alternatives using realistic data. The best query is one that returns the correct result efficiently and remains understandable and maintainable.
