# 12.27 Subquery vs JOIN vs CTE in MySQL

## 1. Introduction

In MySQL, subqueries, JOINs and Common Table Expressions (CTEs) are different SQL techniques used to retrieve and work with related data.

They can sometimes solve the same problem, but their structure, purpose and readability are different.

Understanding these three techniques helps us choose an appropriate approach for a particular requirement.

This topic explains:

- What a subquery is.
- What a JOIN is.
- What a CTE is.
- How each technique works.
- How to solve the same requirement using all three techniques.
- Differences in execution and readability.
- When to use each technique.
- Common mistakes and interview questions.

**Important:** A CTE is not technically the same thing as a subquery. It is a named result set defined using the WITH clause. However, CTEs and subqueries can often be used to solve similar problems.

## 2. What Is a Subquery?

A subquery is a SQL query written inside another SQL statement.

The inner query produces a result that is used by the outer query.

### General Syntax

```sql
SELECT column1,
       column2
FROM table_name
WHERE column_name =
(
    SELECT column_name
    FROM another_table
    WHERE condition
);
```

### Example

**Requirement:** Display employees who work in department 22.

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID
FROM EMP
WHERE DEPT_ID =
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_NAME = 'Shipping'
)
ORDER BY EMP_ID;
```

### Step 1: Execute the Inner Query

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_NAME = 'Shipping';
```

Output:

| DEPT_ID |
|---:|
| 22 |

The inner query returns department ID 22.

### Step 2: Execute the Outer Query

The outer query effectively becomes:

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID
FROM EMP
WHERE DEPT_ID = 22
ORDER BY EMP_ID;
```

Output:

| EMP_ID | F_NAME | DEPT_ID |
|---:|---|---:|
| 2 | Prabhakaran | 22 |
| 7 | Shashi | 22 |
| 8 | Andy | 22 |
| 13 | Braven | 22 |
| 17 | Pankaj | 22 |
| 18 | Janardhan | 22 |

### Important Points

- A subquery can return a single value, a row or multiple rows.
- The outer query uses the subquery result.
- Subqueries can be used in SELECT, FROM, WHERE and HAVING clauses, subject to MySQL syntax rules.
- Subqueries can be correlated or non-correlated.
- Operators such as IN, EXISTS, ANY and ALL can be used with suitable subqueries.

## 3. What Is a JOIN?

A JOIN combines rows from two or more tables using a related column or join condition.

JOINs are commonly used when information is distributed across multiple tables.

### General Syntax

```sql
SELECT column_list
FROM table1
JOIN table2
ON table1.common_column = table2.common_column;
```

### Example

**Requirement:** Display employee details along with their department names.

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       D.DEPT_NAME
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
ORDER BY E.EMP_ID;
```

### Understanding the Query

- EMP contains employee information.
- DEPT contains department information.
- EMP.DEPT_ID and DEPT.DEPT_ID are related columns.
- INNER JOIN combines rows where the department IDs match.

### Output

| EMP_ID | F_NAME | DEPT_ID | DEPT_NAME |
|---:|---|---:|---|
| 1 | Akash | 21 | Marketing |
| 2 | Prabhakaran | 22 | Shipping |
| 3 | DEEP | 24 | Sales |
| 4 | Ashwin | 110 | Acc |
| 5 | John | 25 | Executive |
| 7 | Shashi | 22 | Shipping |
| 8 | Andy | 22 | Shipping |
| 9 | Daniel | 23 | IT |
| 10 | Adam | 110 | Acc |
| 11 | Meghana | 24 | Sales |
| 12 | Madavan | 23 | IT |
| 13 | Braven | 22 | Shipping |
| 14 | Mamatha | 23 | IT |
| 15 | Savitha | 24 | Sales |
| 16 | Mrudul | 23 | IT |
| 17 | Pankaj | 22 | Shipping |
| 18 | Janardhan | 22 | Shipping |
| 19 | Sardhar | 110 | Acc |
| 20 | Jinnath | 110 | Acc |

### Important Points

- JOIN combines data from related tables.
- INNER JOIN returns matching rows.
- LEFT JOIN returns all rows from the left table and matching rows from the right table.
- RIGHT JOIN returns all rows from the right table and matching rows from the left table.
- CROSS JOIN produces combinations of rows from both tables.
- A JOIN condition determines how rows are matched.

## 4. What Is a CTE?

CTE stands for **Common Table Expression**.

A CTE is a named temporary result set defined using the WITH clause.

It can be referenced by the main SQL statement that follows it.

### General Syntax

```sql
WITH cte_name AS
(
    SELECT column_list
    FROM table_name
    WHERE condition
)
SELECT column_list
FROM cte_name;
```

### Example

**Requirement:** Display employees who work in department 22.

```sql
WITH SHIPPING_DEPT AS
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_NAME = 'Shipping'
)
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID
FROM EMP E
WHERE E.DEPT_ID =
(
    SELECT DEPT_ID
    FROM SHIPPING_DEPT
)
ORDER BY E.EMP_ID;
```

### Step 1: Define the CTE

```sql
WITH SHIPPING_DEPT AS
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_NAME = 'Shipping'
)
```

The CTE produces:

| DEPT_ID |
|---:|
| 22 |

### Step 2: Use the CTE

The main query uses the result named SHIPPING_DEPT.

### Output

| EMP_ID | F_NAME | DEPT_ID |
|---:|---|---:|
| 2 | Prabhakaran | 22 |
| 7 | Shashi | 22 |
| 8 | Andy | 22 |
| 13 | Braven | 22 |
| 17 | Pankaj | 22 |
| 18 | Janardhan | 22 |

### Important Points

- A CTE is defined using WITH.
- A CTE has a name.
- The main query can refer to that name.
- A CTE can make complex SQL easier to organize.
- Multiple CTEs can be defined in one WITH clause.
- Recursive CTEs are supported using WITH RECURSIVE.
- A CTE exists only for the duration of the statement in which it is defined.

## 5. Solving the Same Requirement Using a Subquery, JOIN and CTE

The same requirement can sometimes be solved using different SQL techniques.

Understanding this is important because it helps us choose a suitable query structure.

### Requirement

Display employee ID, employee name and department name for employees working in the Shipping department.

### Method 1: Using a Subquery

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID
FROM EMP
WHERE DEPT_ID =
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_NAME = 'Shipping'
)
ORDER BY EMP_ID;
```

Output:

| EMP_ID | F_NAME | DEPT_ID |
|---:|---|---:|
| 2 | Prabhakaran | 22 |
| 7 | Shashi | 22 |
| 8 | Andy | 22 |
| 13 | Braven | 22 |
| 17 | Pankaj | 22 |
| 18 | Janardhan | 22 |

This query identifies the department ID first and then retrieves employees from that department.

### Method 2: Using a JOIN

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       D.DEPT_NAME
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
WHERE D.DEPT_NAME = 'Shipping'
ORDER BY E.EMP_ID;
```

Output:

| EMP_ID | F_NAME | DEPT_NAME |
|---:|---|---|
| 2 | Prabhakaran | Shipping |
| 7 | Shashi | Shipping |
| 8 | Andy | Shipping |
| 13 | Braven | Shipping |
| 17 | Pankaj | Shipping |
| 18 | Janardhan | Shipping |

This query directly combines EMP and DEPT and filters the department name.

### Method 3: Using a CTE

```sql
WITH SHIPPING_DEPT AS
(
    SELECT DEPT_ID,
           DEPT_NAME
    FROM DEPT
    WHERE DEPT_NAME = 'Shipping'
)
SELECT E.EMP_ID,
       E.F_NAME,
       S.DEPT_NAME
FROM EMP E
INNER JOIN SHIPPING_DEPT S
ON E.DEPT_ID = S.DEPT_ID
ORDER BY E.EMP_ID;
```

Output:

| EMP_ID | F_NAME | DEPT_NAME |
|---:|---|---|
| 2 | Prabhakaran | Shipping |
| 7 | Shashi | Shipping |
| 8 | Andy | Shipping |
| 13 | Braven | Shipping |
| 17 | Pankaj | Shipping |
| 18 | Janardhan | Shipping |

### Comparison

| Feature | Subquery | JOIN | CTE |
|---|---|---|---|
| Main purpose | Uses a query result inside another query | Combines related rows | Defines a named result set |
| Syntax | Nested SELECT | JOIN ... ON | WITH ... AS |
| Can combine columns from tables | Possible through suitable query structures | Yes, directly | Yes, through the main query |
| Reusable name within statement | No separate name by default | Table aliases | Yes |
| Can contain multiple query levels | Yes | Can use nested query logic | Yes |
| Recursive processing | Not by itself | Not by itself | Supported with recursive CTE |
| Best use | Filtering or calculating using another query | Combining related table data | Organizing complex or reusable query logic |

**Important:** The three methods are not always interchangeable. The correct method depends on the required output and query logic.

## 6. Subquery vs JOIN: Important Differences

A subquery and a JOIN can sometimes return similar results, but they represent different query approaches.

### 6.1 Subquery Focuses on a Result

Example:

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_NAME IN ('IT', 'Shipping')
)
ORDER BY EMP_ID;
```

The inner query returns department IDs for IT and Shipping.

The outer query retrieves employees belonging to those departments.

### 6.2 JOIN Focuses on Combining Rows

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.SALARY,
       D.DEPT_NAME
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
WHERE D.DEPT_NAME IN ('IT', 'Shipping')
ORDER BY E.EMP_ID;
```

The query combines employee and department information.

### Important Difference in Output

The JOIN query includes DEPT_NAME because it directly combines the tables.

The subquery example does not include DEPT_NAME in its SELECT list.

A subquery can also be written to return department names or other required columns, but its structure may differ.

### 6.3 JOIN Can Produce Duplicate Rows

If the joined table contains multiple matching records for a key, a JOIN can produce multiple rows for one row from the first table.

A subquery using IN checks membership in the returned set and does not multiply the outer row because of duplicate values in the inner result.

For example, consider:

```sql
SELECT EMP_ID,
       F_NAME
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM EMP
);
```

The outer EMP rows are not duplicated because the inner query happens to return the same department ID multiple times.

### 6.4 EXISTS and JOIN Are Not Always Equivalent

EXISTS checks whether at least one matching row exists.

Example:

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

Output:

| DEPT_ID | DEPT_NAME |
|---:|---|
| 21 | Marketing |
| 22 | Shipping |
| 23 | IT |
| 24 | Sales |
| 25 | Executive |
| 110 | Acc |

A JOIN can also retrieve departments having employees:

```sql
SELECT DISTINCT D.DEPT_ID,
                D.DEPT_NAME
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
ORDER BY D.DEPT_ID;
```

DISTINCT is used because multiple employees can belong to the same department.

Without DISTINCT, the JOIN returns one row for every matching employee.

EXISTS does not multiply the department row when several employees match.

## 7. Subquery vs CTE: Important Differences

A CTE and a subquery can both contain SELECT statements, but they are written differently.

### 7.1 Subquery Example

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

The average salary calculation is written directly inside the outer query.

### 7.2 CTE Example

```sql
WITH AVG_EMP_SALARY AS
(
    SELECT AVG(SALARY) AS AVG_SALARY
    FROM EMP
)
SELECT E.EMP_ID,
       E.F_NAME,
       E.SALARY
FROM EMP E
CROSS JOIN AVG_EMP_SALARY A
WHERE E.SALARY > A.AVG_SALARY
ORDER BY E.EMP_ID;
```

The average salary calculation is defined separately using a CTE.

The main query then uses that named result.

### Output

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

### Comparison

| Feature | Subquery | CTE |
|---|---|---|
| Definition | SELECT inside another SQL statement | Named result set using WITH |
| Separate name | Not required | Required |
| Readability | Can become difficult with deep nesting | Often clearer for complex logic |
| Multiple references | May require repeating the subquery | Can reference the CTE multiple times |
| Recursive queries | Not directly supported as recursive CTEs | Supported using WITH RECURSIVE |
| Scope | Part of the containing statement | Available within the statement |

### Important Observation

A CTE does not automatically execute faster than a subquery.

The MySQL optimizer decides how to process the query.

Depending on the query, a CTE may be merged into the main query or materialized.

## 8. JOIN vs CTE

A JOIN combines rows from tables or table-like results.

A CTE defines a named result set. That result can then be used in a JOIN, subquery or another supported query operation.

Therefore, JOIN and CTE are not direct alternatives in every situation.

### Example: JOIN Directly

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       D.DEPT_NAME
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
ORDER BY E.EMP_ID;
```

### Example: CTE Followed by JOIN

```sql
WITH DEPARTMENT_DETAILS AS
(
    SELECT DEPT_ID,
           DEPT_NAME
    FROM DEPT
)
SELECT E.EMP_ID,
       E.F_NAME,
       D.DEPT_NAME
FROM EMP E
INNER JOIN DEPARTMENT_DETAILS D
ON E.DEPT_ID = D.DEPT_ID
ORDER BY E.EMP_ID;
```

Both queries return the same employee and department information.

The second query uses a CTE to define the department result set before joining it.

### Important Observation

A CTE can be combined with JOIN.

For example:

```sql
WITH HIGH_SALARY_EMPLOYEES AS
(
    SELECT EMP_ID,
           F_NAME,
           DEPT_ID,
           SALARY
    FROM EMP
    WHERE SALARY > 40000
)
SELECT H.EMP_ID,
       H.F_NAME,
       H.SALARY,
       D.DEPT_NAME
FROM HIGH_SALARY_EMPLOYEES H
INNER JOIN DEPT D
ON H.DEPT_ID = D.DEPT_ID
ORDER BY H.EMP_ID;
```

This query:

1. Defines employees earning more than 40000.
2. Stores the result under the CTE name HIGH_SALARY_EMPLOYEES for the statement.
3. Joins that result with DEPT.
4. Displays employee and department information.

## 9. Multiple Subqueries vs Multiple CTEs

When a query contains several independent calculations, it may be easier to understand by using multiple CTEs.

### Requirement

Display departments whose average salary is greater than the overall employee average.

### Method 1: Using Nested Subqueries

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
ORDER BY DEPT_ID;
```

### Output

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 22 | 45500 |
| 24 | 40000 |

### Method 2: Using Multiple CTEs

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
ORDER BY D.DEPT_ID;
```

### Understanding the CTEs

**CTE 1: OVERALL_AVERAGE**

```sql
SELECT AVG(SALARY) AS AVG_SALARY
FROM EMP;
```

Output:

| AVG_SALARY |
|---:|
| 35552.6316 |

**CTE 2: DEPARTMENT_AVERAGES**

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID;
```

Output:

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 23 | 25625 |
| 24 | 40000 |
| 25 | 18000 |
| 110 | 32000 |

The final query compares each department average with the overall employee average.

### Final Output

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 22 | 45500 |
| 24 | 40000 |

### Important Observation

Both methods solve the same requirement.

The CTE version separates the calculations into named sections, which can make complex queries easier to understand.

## 10. When Should We Use a Subquery?

Use a subquery when the requirement naturally involves using the result of another query.

Common situations include:

- Comparing salary with an overall average.
- Finding records belonging to a set of departments.
- Finding the highest or lowest value.
- Checking whether matching records exist.
- Finding records that do not have matching records.
- Filtering based on grouped or calculated results.
- Using correlated conditions.

### Example 1: Salary Greater Than Overall Average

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

### Example 2: Employees in Departments Having More Than Three Employees

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM EMP
    GROUP BY DEPT_ID
    HAVING COUNT(*) > 3
)
ORDER BY EMP_ID;
```

### Example 3: Departments Without Employees

```sql
SELECT DEPT_ID,
       DEPT_NAME
FROM DEPT D
WHERE NOT EXISTS
(
    SELECT 1
    FROM EMP E
    WHERE E.DEPT_ID = D.DEPT_ID
)
ORDER BY DEPT_ID;
```

Output:

| DEPT_ID | DEPT_NAME |
|---:|---|
| 20 | Admin |
| 26 | Admin |
| 190 | Contracting |

## 11. When Should We Use a JOIN?

Use a JOIN when the requirement involves combining columns or records from related tables.

Common situations include:

- Displaying employee and department details together.
- Displaying information from multiple related tables.
- Matching records using common columns.
- Retrieving columns from both sides of a relationship.
- Finding matching or non-matching records using suitable JOIN types.

### Example 1: Employee and Department Details

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.SALARY,
       D.DEPT_NAME
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
ORDER BY E.EMP_ID;
```

### Example 2: Departments Without Employees

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME
FROM DEPT D
LEFT JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
WHERE E.EMP_ID IS NULL
ORDER BY D.DEPT_ID;
```

Output:

| DEPT_ID | DEPT_NAME |
|---:|---|
| 20 | Admin |
| 26 | Admin |
| 190 | Contracting |

This uses a LEFT JOIN to preserve all departments and then selects departments without matching employees.

## 12. When Should We Use a CTE?

Use a CTE when a query has multiple logical steps or when naming intermediate results improves readability.

Common situations include:

- Breaking a complex query into smaller sections.
- Using an intermediate result more than once.
- Organizing multiple calculations.
- Writing recursive queries.
- Separating filtering and aggregation steps.
- Making long SQL statements easier to maintain.

### Example: Employees Earning More Than Their Department Average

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

### CTE Output

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 23 | 25625 |
| 24 | 40000 |
| 25 | 18000 |
| 110 | 32000 |

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY | AVG_SALARY |
|---:|---|---:|---:|---:|
| 3 | DEEP | 24 | 55000 | 40000 |
| 7 | Shashi | 22 | 85000 | 45500 |
| 10 | Adam | 110 | 53000 | 32000 |
| 11 | Meghana | 24 | 53000 | 40000 |
| 14 | Mamatha | 23 | 46000 | 25625 |

### Important Observation

The CTE calculates department averages once in the logical query structure.

The main query uses the named result to compare each employee's salary with the corresponding department average.

The optimizer determines the actual execution strategy.

## 13. What Is a Recursive CTE?

A recursive CTE is a CTE that refers to itself.

It is useful for processing hierarchical or repeatedly connected data.

Examples of recursive CTE applications include:

- Organizational hierarchies.
- Tree structures.
- Number sequences.
- Parent-child relationships.
- Hierarchical categories.

### General Syntax

```sql
WITH RECURSIVE cte_name AS
(
    -- Anchor member
    SELECT initial_value

    UNION ALL

    -- Recursive member
    SELECT next_value
    FROM cte_name
    WHERE condition
)
SELECT *
FROM cte_name;
```

A recursive CTE has two main parts:

1. **Anchor member:** Produces the initial result.
2. **Recursive member:** Uses the previous result to generate additional rows.

### Example: Generate Numbers from 1 to 5

This example uses a recursive CTE without creating any additional table.

```sql
WITH RECURSIVE NUMBERS AS
(
    SELECT 1 AS NUM

    UNION ALL

    SELECT NUM + 1
    FROM NUMBERS
    WHERE NUM < 5
)
SELECT NUM
FROM NUMBERS;
```

Output:

| NUM |
|---:|
| 1 |
| 2 |
| 3 |
| 4 |
| 5 |

### Execution Explanation

**Anchor member:**

```sql
SELECT 1 AS NUM;
```

Produces the first value:

| NUM |
|---:|
| 1 |

**First recursive step:**

The previous result is 1.

```sql
SELECT 1 + 1;
```

Produces 2.

**Second recursive step:**

The previous result is 2.

Produces 3.

**Third recursive step:**

Produces 4.

**Fourth recursive step:**

Produces 5.

The condition `NUM < 5` becomes false when NUM is 5, so recursion stops.

### Important Points

- Recursive CTEs use WITH RECURSIVE.
- They require an anchor member.
- They require a recursive member.
- UNION ALL is commonly used to combine the two members.
- A stopping condition is essential.
- MySQL has a recursion-depth limit controlled by `cte_max_recursion_depth`.

**Version note:** CTEs and recursive CTEs are supported in MySQL 8.0 and later.

## 14. Can a Subquery Be Used Inside a CTE?

Yes.

A CTE can contain a subquery in its definition.

Similarly, a subquery can reference a CTE in the main statement.

### Example

**Requirement:** Display employees earning more than the overall average salary and show their department names.

```sql
WITH EMPLOYEE_DETAILS AS
(
    SELECT EMP_ID,
           F_NAME,
           DEPT_ID,
           SALARY
    FROM EMP
    WHERE SALARY >
    (
        SELECT AVG(SALARY)
        FROM EMP
    )
)
SELECT E.EMP_ID,
       E.F_NAME,
       E.SALARY,
       D.DEPT_NAME
FROM EMPLOYEE_DETAILS E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
ORDER BY E.EMP_ID;
```

### Explanation

1. The CTE contains a subquery that calculates the overall average salary.
2. The CTE selects employees earning more than that average.
3. The main query joins the CTE result with DEPT.
4. The final output displays employee and department information.

### Output

| EMP_ID | F_NAME | SALARY | DEPT_NAME |
|---:|---|---:|---|
| 2 | Prabhakaran | 45000 | Shipping |
| 3 | DEEP | 55000 | Sales |
| 4 | Ashwin | 36000 | Acc |
| 7 | Shashi | 85000 | Shipping |
| 10 | Adam | 53000 | Acc |
| 11 | Meghana | 53000 | Sales |
| 13 | Braven | 45500 | Shipping |
| 14 | Mamatha | 46000 | IT |
| 17 | Pankaj | 39500 | Shipping |

## 15. Performance: Subquery vs JOIN vs CTE

There is no universal rule that one technique is always faster.

Performance depends on several factors:

- Table size.
- Index availability.
- Join conditions.
- Filter conditions.
- Number of rows returned.
- Query structure.
- MySQL version.
- Optimizer transformations.
- Whether a subquery is correlated.
- Whether a CTE is merged or materialized.

### 15.1 Subquery Performance

A non-correlated subquery may be evaluated or transformed efficiently by the optimizer.

A correlated subquery depends on values from the outer query.

Some correlated subqueries may require repeated work, although MySQL can optimize certain forms.

### 15.2 JOIN Performance

JOINs can be efficient for combining related data.

Indexes on join columns can help the optimizer find matching rows efficiently.

However, an incorrect join condition can create too many rows or produce incorrect results.

### 15.3 CTE Performance

A CTE improves organization and readability, but it does not guarantee faster execution.

MySQL may:

- Merge a CTE into the outer query.
- Materialize a CTE into an intermediate result.
- Reuse or process its result according to the query structure and optimizer decisions.

### 15.4 Use EXPLAIN

EXPLAIN helps inspect how MySQL plans to execute a query.

Example:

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

You can also use EXPLAIN with suitable subquery and CTE statements.

Review the execution plan instead of assuming that one SQL technique is always faster.

## 16. Common Mistakes

### Mistake 1: Assuming Every Subquery Is Slower Than a JOIN

This is incorrect.

MySQL can optimize different query forms. Performance must be evaluated using the execution plan and actual workload.

### Mistake 2: Assuming a CTE Is Always Faster

A CTE is mainly a query-organization feature.

It does not guarantee better performance.

### Mistake 3: Forgetting the JOIN Condition

Incorrect:

```sql
SELECT E.EMP_ID,
       D.DEPT_NAME
FROM EMP E
JOIN DEPT D;
```

Without an appropriate join condition, this can produce a Cartesian product.

Correct:

```sql
SELECT E.EMP_ID,
       D.DEPT_NAME
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID;
```

### Mistake 4: Ignoring Duplicate Rows

A JOIN may return multiple rows when one record matches multiple records in the other table.

Use DISTINCT only when removing duplicates is part of the requirement.

### Mistake 5: Using = for a Multi-Row Subquery

Incorrect:

```sql
SELECT EMP_ID,
       F_NAME
FROM EMP
WHERE DEPT_ID =
(
    SELECT DEPT_ID
    FROM DEPT
);
```

The inner query returns multiple department IDs.

Use IN when the requirement is to match against a set of department IDs.

### Mistake 6: Forgetting the CTE Name

Incorrect:

```sql
WITH DEPARTMENT_DETAILS AS
(
    SELECT DEPT_ID,
           DEPT_NAME
    FROM DEPT
)
SELECT *
FROM DEPT_DETAILS;
```

The defined CTE name is DEPARTMENT_DETAILS, not DEPT_DETAILS.

Correct:

```sql
WITH DEPARTMENT_DETAILS AS
(
    SELECT DEPT_ID,
           DEPT_NAME
    FROM DEPT
)
SELECT *
FROM DEPARTMENT_DETAILS;
```

### Mistake 7: Forgetting the CTE Scope

A CTE is available only within the SQL statement where it is defined.

It is not a permanent table.

### Mistake 8: Assuming CTEs and Subqueries Are Identical

A CTE is a named query result defined using WITH.

A subquery is a query nested inside another SQL statement.

They may solve similar problems, but they are different SQL constructs.

## 17. Quick Comparison Table

| Question | Subquery | JOIN | CTE |
|---|---|---|---|
| Uses SELECT inside another query? | Yes | Not required | Its definition uses SELECT |
| Combines columns from multiple tables? | Possible | Yes | Possible through the main query |
| Has a named intermediate result? | Not by default | Table aliases | Yes |
| Supports multiple logical query steps? | Yes | Yes | Yes |
| Supports recursion? | Not as a recursive CTE | Not directly | Yes, with WITH RECURSIVE |
| Can be used with aggregate functions? | Yes | Yes | Yes |
| Can be correlated? | Yes | JOIN conditions can reference table aliases | A CTE definition has its own query scope and is not generally a correlated derived table |
| Does it guarantee better performance? | No | No | No |

## 18. Which One Should We Choose?

Choose the technique based on the requirement.

| Requirement | Suitable approach |
|---|---|
| Compare salary with overall average | Subquery or CTE |
| Display employee and department columns together | JOIN |
| Find departments having employees | EXISTS or JOIN |
| Find departments without employees | NOT EXISTS or LEFT JOIN |
| Organize several intermediate calculations | CTE |
| Process hierarchical data recursively | Recursive CTE |
| Filter using a calculated result | Subquery or CTE |
| Combine multiple related tables | JOIN |
| Reuse a named intermediate result in a statement | CTE |

### Practical Recommendation

- Use subqueries when the requirement naturally depends on another query's result.
- Use JOINs when you need to combine related records and columns.
- Use CTEs when breaking a complex statement into named logical steps improves readability.
- Use recursive CTEs when the requirement involves recursive or hierarchical processing.
- Compare execution plans when performance matters.

## 19. Practice Questions

Use only the established EMP, DEPT and J_GRADE tables and their original records.

### Basic Level

1. What is a subquery?
2. What is a JOIN?
3. What is a CTE?
4. What does CTE stand for?
5. Which keyword is used to define a CTE?
6. What is the main purpose of a JOIN?
7. What is the main purpose of a subquery?
8. What is the scope of a CTE?
9. Can a CTE contain an aggregate function?
10. What is a recursive CTE?

### Intermediate Level

11. Display employees working in Shipping using a subquery.
12. Display employees working in Shipping using an INNER JOIN.
13. Display employees working in Shipping using a CTE.
14. Display employee names with their department names using JOIN.
15. Find departments without employees using NOT EXISTS.
16. Find departments without employees using LEFT JOIN.
17. Display employees earning more than the overall average using a subquery.
18. Display the same result using a CTE.
19. Find departments whose average salary is greater than the overall average.
20. Write a query using multiple CTEs.

### Advanced Level

21. What is the difference between a subquery and a JOIN?
22. What is the difference between a subquery and a CTE?
23. What is the difference between a JOIN and a CTE?
24. Can a CTE be used with JOIN?
25. Can a subquery be used inside a CTE?
26. Can a CTE be referenced more than once in its statement?
27. What is the difference between a correlated subquery and a CTE?
28. Does a CTE always execute faster than a subquery?
29. What is CTE materialization?
30. What is CTE merging?
31. What is the difference between UNION and UNION ALL in recursive CTEs?
32. What is the anchor member of a recursive CTE?
33. What is the recursive member of a recursive CTE?
34. How can EXPLAIN help compare query execution plans?
35. When should a complex subquery be rewritten using a JOIN or CTE?

## 20. Summary

Subqueries, JOINs and CTEs are important SQL techniques that solve different types of data-retrieval problems.

**Subquery**
- A query inside another SQL statement.
- Useful for filtering and comparing using another query's result.
- Can be correlated or non-correlated.
- Can return scalar, row or multiple-row results.

**JOIN**
- Combines related rows from multiple tables.
- Useful when columns from different tables are needed together.
- Requires suitable join conditions.
- Can produce duplicate rows when multiple matches exist.

**CTE**
- A named result set defined using WITH.
- Useful for organizing complex query logic.
- Can be referenced by the main statement.
- Supports recursive queries using WITH RECURSIVE.
- Does not guarantee better performance than subqueries or JOINs.

**Main concept:** A subquery supplies a query result, a JOIN combines related rows, and a CTE organizes a query result under a reusable name within a statement. Choose the approach that makes the required SQL logic correct, understandable and maintainable.
