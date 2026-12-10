# View Algorithms and Performance in MySQL

## 1. Introduction

A MySQL view is a virtual table defined by a SELECT statement.

When we query a view, MySQL must process its underlying SELECT statement to produce the result.

MySQL provides view algorithms that influence how the view definition is processed.

The three view algorithms are:

1. MERGE
2. TEMPTABLE
3. UNDEFINED

Understanding these algorithms helps us understand view execution, query optimization, and performance.

This document covers:

- What view algorithms are.
- MERGE algorithm.
- TEMPTABLE algorithm.
- UNDEFINED algorithm.
- How to specify an algorithm.
- How to inspect a view algorithm.
- Performance considerations.
- Common mistakes and interview questions.

## 2. What Is a View Algorithm?

A view algorithm determines how MySQL processes a view when the view is referenced in a query.

For example:

```sql
CREATE VIEW employee_details AS
SELECT
    emp_id,
    f_name,
    l_name,
    salary
FROM emp;
```

When we execute:

```sql
SELECT *
FROM employee_details;
```

MySQL processes the view definition to retrieve the required records.

The algorithm influences how MySQL handles the view's SELECT statement.

## 3. Types of View Algorithms

MySQL supports three view algorithms:

| Algorithm | Meaning |
|---|---|
| MERGE | Combines the view definition with the outer query. |
| TEMPTABLE | Materializes the view result into an internal temporary table. |
| UNDEFINED | Allows MySQL to choose an appropriate algorithm. |

## 4. MERGE Algorithm

The MERGE algorithm combines the view's SELECT statement with the outer query.

Instead of first creating a separate temporary result for the view, MySQL processes the combined query.

### Syntax

```sql
CREATE ALGORITHM = MERGE
VIEW view_name AS
SELECT column_list
FROM table_name;
```

### Example

```sql
CREATE ALGORITHM = MERGE
VIEW employee_details AS
SELECT
    emp_id,
    f_name,
    l_name,
    salary
FROM emp;
```

Now execute:

```sql
SELECT f_name, salary
FROM employee_details
WHERE salary > 30000;
```

### Understanding the processing

The view definition is:

```sql
SELECT
    emp_id,
    f_name,
    l_name,
    salary
FROM emp;
```

The outer query is:

```sql
SELECT f_name, salary
FROM employee_details
WHERE salary > 30000;
```

Conceptually, MERGE allows MySQL to process the combined query as though the view definition were incorporated into the outer query:

```sql
SELECT f_name, salary
FROM emp
WHERE salary > 30000;
```

This is a conceptual illustration of query merging. The MySQL optimizer determines the actual execution plan.

### Advantages

- Avoids the need to materialize a separate view result.
- Allows conditions from the outer query to be considered during optimization.
- Can reduce unnecessary intermediate data processing.
- Often works efficiently for simple views.

### Important point

MERGE is not guaranteed to be available for every view definition.

Some view definitions contain constructs that prevent merging.

## 5. TEMPTABLE Algorithm

The TEMPTABLE algorithm materializes the view's result into an internal temporary table.

MySQL first processes the view definition and produces an intermediate result. The outer query then operates on that result.

### Syntax

```sql
CREATE ALGORITHM = TEMPTABLE
VIEW view_name AS
SELECT column_list
FROM table_name;
```

### Example

```sql
CREATE ALGORITHM = TEMPTABLE
VIEW department_salary_summary AS
SELECT
    dept_id,
    SUM(salary) AS total_salary
FROM emp
GROUP BY dept_id;
```

Now execute:

```sql
SELECT *
FROM department_salary_summary;
```

### Understanding the processing

The view definition first calculates the total salary for each department.

Conceptually, the processing is:

1. Execute the SELECT statement defining the view.
2. Calculate the department-level results.
3. Store the result in an internal temporary table.
4. Read the required rows from that intermediate result.

The temporary table is managed internally by MySQL. It is not a permanent table that the user needs to create or drop.

### Advantages

- Supports view definitions that cannot use MERGE.
- Provides a materialized intermediate result for processing the outer query.
- Can be useful for certain complex view definitions.

### Disadvantages

- Requires additional processing to materialize the result.
- May consume memory or disk resources.
- Can add overhead for large intermediate results.

## 6. UNDEFINED Algorithm

UNDEFINED allows MySQL to determine which algorithm should be used.

### Syntax

```sql
CREATE ALGORITHM = UNDEFINED
VIEW view_name AS
SELECT column_list
FROM table_name;
```

### Example

```sql
CREATE ALGORITHM = UNDEFINED
VIEW employee_details AS
SELECT
    emp_id,
    f_name,
    l_name,
    salary
FROM emp;
```

### Explanation

When UNDEFINED is specified, MySQL attempts to use MERGE when possible.

If MERGE cannot be used, MySQL can use TEMPTABLE.

UNDEFINED is also the default algorithm when no ALGORITHM clause is specified.

### Example without an explicit algorithm

```sql
CREATE VIEW employee_details AS
SELECT
    emp_id,
    f_name,
    l_name,
    salary
FROM emp;
```

MySQL handles the algorithm selection according to its default behavior.

## 7. Comparing MERGE, TEMPTABLE, and UNDEFINED

| Feature | MERGE | TEMPTABLE | UNDEFINED |
|---|---|---|---|
| Processing approach | Combines view and outer query | Materializes an intermediate result | MySQL chooses |
| Internal temporary result required for the view algorithm | No | Yes | Depends on selected algorithm |
| Can be used with every view definition | No | More broadly applicable | MySQL selects an available approach |
| Query optimization | Can optimize the merged query | Outer query operates on materialized result | Depends on selected algorithm |
| Default algorithm | No | No | Yes |

## 8. Specifying an Algorithm When Creating a View

We can specify the algorithm using the ALGORITHM clause.

### General syntax

```sql
CREATE ALGORITHM = algorithm_name
VIEW view_name AS
SELECT column_list
FROM table_name;
```

Supported values:

```sql
ALGORITHM = MERGE
ALGORITHM = TEMPTABLE
ALGORITHM = UNDEFINED
```

### Example

```sql
CREATE ALGORITHM = MERGE
VIEW employee_names AS
SELECT
    emp_id,
    f_name,
    l_name
FROM emp;
```

**Important:** If MERGE is requested for a view definition that cannot be merged, MySQL may process it using an alternative algorithm and issue a warning. Do not assume that writing ALGORITHM = MERGE guarantees that merging will occur.

## 9. Modifying a View Algorithm

We can use `ALTER VIEW` to change a view's algorithm.

### Syntax

```sql
ALTER ALGORITHM = algorithm_name
VIEW view_name AS
SELECT column_list
FROM table_name;
```

### Example

```sql
ALTER ALGORITHM = TEMPTABLE
VIEW employee_details AS
SELECT
    emp_id,
    f_name,
    l_name,
    salary
FROM emp;
```

This changes the view definition and requests the TEMPTABLE algorithm.

Before altering a view, check whether the new definition affects dependent queries or applications.

## 10. Viewing the Algorithm of a View

We can inspect the view definition using `SHOW CREATE VIEW`.

### Syntax

```sql
SHOW CREATE VIEW view_name;
```

### Example

```sql
SHOW CREATE VIEW employee_details;
```

The output includes the CREATE VIEW statement and its algorithm information.

We can also inspect the algorithm through `INFORMATION_SCHEMA.VIEWS`.

### Example

```sql
SELECT
    TABLE_NAME,
    ALGORITHM
FROM INFORMATION_SCHEMA.VIEWS
WHERE TABLE_SCHEMA = DATABASE();
```

The `ALGORITHM` column identifies the algorithm recorded for the view.

## 11. How View Algorithms Affect Performance

View algorithms can influence query processing, but the fastest algorithm depends on the actual query and data.

### 11.1 MERGE Performance

MERGE allows the optimizer to combine the view definition with the outer query.

This can allow conditions to be applied closer to the underlying tables and may reduce unnecessary intermediate processing.

### 11.2 TEMPTABLE Performance

TEMPTABLE requires MySQL to materialize the view result.

This can introduce additional processing and resource usage.

However, materialization is necessary for some view definitions and can be appropriate for those queries.

### 11.3 UNDEFINED Performance

UNDEFINED allows MySQL to select an applicable algorithm.

For ordinary view creation, this is generally a sensible default unless there is a specific reason to request another algorithm.

### Important performance considerations

1. Keep view definitions understandable.
2. Avoid selecting unnecessary columns.
3. Use appropriate indexes on underlying tables.
4. Filter data efficiently.
5. Avoid unnecessary nested views.
6. Examine the execution plan of important queries.
7. Test performance with realistic data volumes.
8. Do not assume TEMPTABLE is always slower or MERGE is always faster.

## 12. Using EXPLAIN to Understand Queries Involving Views

We can use EXPLAIN to inspect how MySQL plans to execute a query involving a view.

### Example

```sql
EXPLAIN
SELECT f_name, salary
FROM employee_details
WHERE salary > 30000;
```

EXPLAIN provides execution-plan information, including information about the underlying tables and access methods.

For a MERGE view, the execution plan can show the underlying table rather than treating the view as a separate materialized object.

For a TEMPTABLE view, the execution plan may show a materialized derived result.

The exact output depends on the query, view definition, and MySQL version.

**Important:** EXPLAIN displays the execution plan. `EXPLAIN ANALYZE` actually executes the query and reports execution measurements.

## 13. Important Rules to Remember

1. MySQL supports MERGE, TEMPTABLE, and UNDEFINED view algorithms.
2. MERGE combines the view definition with the outer query.
3. TEMPTABLE materializes the view result into an internal temporary table.
4. UNDEFINED allows MySQL to choose an appropriate algorithm.
5. UNDEFINED is the default when no algorithm is specified.
6. Not every view definition supports MERGE.
7. Requesting MERGE does not guarantee that merging will occur.
8. TEMPTABLE can require additional memory or disk resources.
9. The algorithm can be specified using CREATE VIEW or ALTER VIEW.
10. SHOW CREATE VIEW helps inspect a view definition.
11. INFORMATION_SCHEMA.VIEWS contains algorithm metadata.
12. Actual performance should be measured using realistic queries and data.

## 14. Common Mistakes

### Mistake 1: Thinking MERGE creates a permanent table

MERGE does not create a permanent table. It combines the view definition with the outer query.

### Mistake 2: Thinking TEMPTABLE creates a permanent table

TEMPTABLE uses an internal temporary result. It does not create a permanent user table.

### Mistake 3: Assuming MERGE always works

Some view definitions cannot be merged.

### Mistake 4: Assuming UNDEFINED means no algorithm is used

UNDEFINED means MySQL chooses an applicable algorithm.

### Mistake 5: Assuming MERGE is always faster

Performance depends on query structure, indexes, data size, and the execution plan.

### Mistake 6: Confusing a view with a materialized view

A normal MySQL view stores its SELECT definition, not a permanently maintained copy of its result.

TEMPTABLE materialization during query processing does not turn a normal view into a materialized view.

## 15. Interview Questions and Answers

### Q1. What are view algorithms in MySQL?

View algorithms determine how MySQL processes a view when it is referenced in a query.

### Q2. What are the three view algorithms?

MERGE, TEMPTABLE, and UNDEFINED.

### Q3. What is the MERGE algorithm?

It combines the view definition with the outer query so that MySQL can optimize the combined query.

### Q4. What is the TEMPTABLE algorithm?

It materializes the view result into an internal temporary table before processing the outer query.

### Q5. What is the UNDEFINED algorithm?

It allows MySQL to choose an applicable algorithm.

### Q6. Which algorithm is the default?

UNDEFINED is the default when no algorithm is specified.

### Q7. Does MERGE work for every view?

No. Some view definitions contain constructs that prevent merging.

### Q8. Does TEMPTABLE create a permanent table?

No. It creates an internal temporary result managed by MySQL.

### Q9. How do you specify a view algorithm?

Use the ALGORITHM clause in CREATE VIEW or ALTER VIEW.

### Q10. How do you check a view's algorithm?

Use SHOW CREATE VIEW or query the ALGORITHM column in INFORMATION_SCHEMA.VIEWS.

### Q11. Does MERGE always provide better performance?

No. Performance depends on the query, view definition, indexes, and execution plan.

### Q12. What is the difference between a normal view and a materialized view?

A normal view stores a SELECT definition and retrieves data from underlying objects when queried. A materialized view stores a persisted result that must be refreshed or maintained. MySQL does not provide native materialized views as a standard database object.

## Conclusion

MySQL provides MERGE, TEMPTABLE, and UNDEFINED algorithms to control how view definitions are processed.

Understanding these algorithms helps us interpret query execution, inspect view behavior, and make better decisions when optimizing queries involving views.
