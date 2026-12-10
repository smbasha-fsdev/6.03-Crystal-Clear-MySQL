# 12.19 Subqueries with JOINs in MySQL

## 1. Introduction

A JOIN combines related records from two or more tables.

A subquery is a query written inside another SQL statement.

In MySQL, JOINs and subqueries can be combined to solve requirements that involve retrieving related records and performing additional calculations or filtering.

For example, we can:

- Display employees working in departments whose average salary is above the overall average.
- Display department names along with department-wise aggregate calculations.
- Find employees earning more than their own department's average salary.
- Display departments having more than a particular number of employees.
- Join a table with the result of a grouped subquery.
- Use subqueries with INNER JOIN and LEFT JOIN.
- Retrieve records by joining against maximum or minimum aggregate values.

This topic explains how JOINs and subqueries work together, using only the established `EMP`, `DEPT` and `J_GRADE` tables and their original records.

## 2. Understanding JOINs and Subqueries Together

Consider these two tables:

**EMP**

Contains employee information, including `DEPT_ID`.

**DEPT**

Contains department information, including `DEPT_ID` and `DEPT_NAME`.

The common column is:

```sql
EMP.DEPT_ID = DEPT.DEPT_ID
```

We can use this condition to combine employee and department information.

### Example: Display Employee Names and Department Names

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

### Explanation

1. `EMP E` assigns the alias `E` to the EMP table.
2. `DEPT D` assigns the alias `D` to the DEPT table.
3. `INNER JOIN` combines matching records.
4. The ON condition matches the department IDs.
5. Only employees with matching department records appear.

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

There are 19 matching employee records.

## 3. Use a Subquery with INNER JOIN to Filter Employees by Overall Average Salary

### Requirement

Display employee details along with department names for employees whose salary is greater than the overall average salary.

### Query

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.SALARY,
       D.DEPT_NAME
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
WHERE E.SALARY >
      (
          SELECT AVG(SALARY)
          FROM EMP
      )
ORDER BY E.EMP_ID;
```

### Step 1: Execute the Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP;
```

There are 19 employees.

Total salary:

```text
675500
```

Average calculation:

```text
675500 / 19 = 35552.6316
```

Inner query output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Step 2: Understand the JOIN

```sql
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
```

This combines employee records with their matching department records.

### Step 3: Apply the WHERE Condition

```sql
WHERE E.SALARY > 35552.6316
```

The employees satisfying this condition are:

| EMP_ID | F_NAME | SALARY | DEPT_ID |
|---:|---|---:|---:|
| 2 | Prabhakaran | 45000 | 22 |
| 3 | DEEP | 55000 | 24 |
| 4 | Ashwin | 36000 | 110 |
| 7 | Shashi | 85000 | 22 |
| 10 | Adam | 53000 | 110 |
| 11 | Meghana | 53000 | 24 |
| 13 | Braven | 45500 | 22 |
| 14 | Mamatha | 46000 | 23 |
| 17 | Pankaj | 39500 | 22 |

### Final Output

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

### Important Concept

The subquery calculates the overall average salary.

The JOIN retrieves department names.

The outer WHERE condition filters employees based on the value returned by the subquery.

## 4. Join DEPT with a Grouped Subquery

A subquery in the FROM clause can calculate grouped results. The outer query can then JOIN those results with another table.

Such a subquery is called a **derived table**.

### Requirement

Display department names and average salaries for departments whose average salary is greater than the overall average salary.

### Query

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       A.AVG_SALARY
FROM DEPT D
INNER JOIN
(
    SELECT DEPT_ID,
           AVG(SALARY) AS AVG_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS A
ON D.DEPT_ID = A.DEPT_ID
WHERE A.AVG_SALARY >
      (
          SELECT AVG(SALARY)
          FROM EMP
      )
ORDER BY D.DEPT_ID;
```

### Step 1: Execute the Derived Table Query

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

This result is treated as a temporary result set named `A` within the query.

### Step 2: Understand the JOIN

```sql
FROM DEPT D
INNER JOIN
(
    SELECT DEPT_ID,
           AVG(SALARY) AS AVG_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS A
ON D.DEPT_ID = A.DEPT_ID
```

The derived table contains department IDs and their average salaries.

The JOIN matches those department IDs with the DEPT table.

### Step 3: Execute the Scalar Subquery

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Step 4: Apply the WHERE Condition

```sql
WHERE A.AVG_SALARY > 35552.6316
```

Only department 22 and department 24 satisfy the condition.

### Final Output

| DEPT_ID | DEPT_NAME | AVG_SALARY |
|---:|---|---:|
| 22 | Shipping | 45500 |
| 24 | Sales | 40000 |

### Important Concept

The derived table calculates department-wise averages.

The JOIN retrieves the department names.

The scalar subquery calculates the overall average for comparison.

## 5. Join EMP with a Subquery That Finds Departments Having More Than Three Employees

### Requirement

Display employee details and department names for employees working in departments that have more than three employees.

### Query

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       D.DEPT_NAME
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
INNER JOIN
(
    SELECT DEPT_ID
    FROM EMP
    GROUP BY DEPT_ID
    HAVING COUNT(*) > 3
) AS A
ON E.DEPT_ID = A.DEPT_ID
ORDER BY E.DEPT_ID,
         E.EMP_ID;
```

### Step 1: Execute the Subquery

```sql
SELECT DEPT_ID
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 3;
```

First, MySQL groups employee records by department.

Then `COUNT(*)` calculates the number of employees in each department.

The HAVING condition retains departments having more than three employees.

Subquery output:

| DEPT_ID |
|---:|
| 22 |
| 23 |
| 110 |

### Step 2: Understand the JOINs

First JOIN:

```sql
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
```

Retrieves the department name for each employee.

Second JOIN:

```sql
INNER JOIN
(
    SELECT DEPT_ID
    FROM EMP
    GROUP BY DEPT_ID
    HAVING COUNT(*) > 3
) AS A
ON E.DEPT_ID = A.DEPT_ID
```

Retains employees whose department ID exists in the subquery result.

### Final Output

| EMP_ID | F_NAME | DEPT_ID | DEPT_NAME |
|---:|---|---:|---|
| 7 | Shashi | 22 | Shipping |
| 8 | Andy | 22 | Shipping |
| 13 | Braven | 22 | Shipping |
| 17 | Pankaj | 22 | Shipping |
| 18 | Janardhan | 22 | Shipping |
| 2 | Prabhakaran | 22 | Shipping |
| 9 | Daniel | 23 | IT |
| 12 | Madavan | 23 | IT |
| 14 | Mamatha | 23 | IT |
| 16 | Mrudul | 23 | IT |
| 4 | Ashwin | 110 | Acc |
| 10 | Adam | 110 | Acc |
| 19 | Sardhar | 110 | Acc |
| 20 | Jinnath | 110 | Acc |

There are 14 employees in the qualifying departments.

## 6. Use LEFT JOIN with a Grouped Subquery

### Requirement

Display every department and its employee count, including departments that do not have employees.

### Query

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(E.EMP_ID) AS EMP_COUNT
FROM DEPT D
LEFT JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID,
         D.DEPT_NAME
ORDER BY D.DEPT_ID;
```

This example demonstrates the JOIN and GROUP BY behavior that is useful when working with subqueries.

### Explanation

1. DEPT is the left table.
2. EMP is the right table.
3. LEFT JOIN retains every department.
4. Matching employee records are included.
5. Departments without employees still appear.
6. `COUNT(E.EMP_ID)` counts matching employees.
7. For departments without employees, the count is zero because `E.EMP_ID` is NULL in the unmatched row.

### Output

| DEPT_ID | DEPT_NAME | EMP_COUNT |
|---:|---|---:|
| 20 | Admin | 0 |
| 21 | Marketing | 1 |
| 22 | Shipping | 6 |
| 23 | IT | 4 |
| 24 | Sales | 3 |
| 25 | Executive | 1 |
| 26 | Admin | 0 |
| 110 | Acc | 4 |
| 190 | Contracting | 0 |

### Important Difference: COUNT(*) and COUNT(E.EMP_ID)

For a department without matching employees, LEFT JOIN still produces one result row containing NULL values from EMP.

Therefore:

- `COUNT(*)` counts that result row and returns 1.
- `COUNT(E.EMP_ID)` ignores the NULL employee ID and returns 0.

For counting matching employees after a LEFT JOIN, `COUNT(E.EMP_ID)` is appropriate.

## 7. Join EMP with a Subquery That Finds the Highest Salary in Each Department

### Requirement

Display employees who earn the highest salary in their respective departments, along with department names.

### Query

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       D.DEPT_NAME,
       E.SALARY
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
INNER JOIN
(
    SELECT DEPT_ID,
           MAX(SALARY) AS MAX_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS A
ON E.DEPT_ID = A.DEPT_ID
AND E.SALARY = A.MAX_SALARY
ORDER BY E.DEPT_ID;
```

### Step 1: Execute the Subquery

```sql
SELECT DEPT_ID,
       MAX(SALARY) AS MAX_SALARY
FROM EMP
GROUP BY DEPT_ID;
```

Output:

| DEPT_ID | MAX_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 85000 |
| 23 | 46000 |
| 24 | 55000 |
| 25 | 18000 |
| 110 | 53000 |

### Step 2: Understand the JOIN Conditions

```sql
ON E.DEPT_ID = A.DEPT_ID
AND E.SALARY = A.MAX_SALARY
```

Two conditions are checked:

1. The employee's department must match the department in the derived table.
2. The employee's salary must equal that department's maximum salary.

### Step 3: Join with DEPT

```sql
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
```

This retrieves the department name.

### Final Output

| EMP_ID | F_NAME | DEPT_ID | DEPT_NAME | SALARY |
|---:|---|---:|---|---:|
| 1 | Akash | 21 | Marketing | 34000 |
| 7 | Shashi | 22 | Shipping | 85000 |
| 14 | Mamatha | 23 | IT | 46000 |
| 3 | DEEP | 24 | Sales | 55000 |
| 5 | John | 25 | Executive | 18000 |
| 10 | Adam | 110 | Acc | 53000 |

### Important Concept

The subquery calculates the maximum salary for every department.

The outer query joins employees with those maximum values.

This approach also returns multiple employees if two or more employees share the maximum salary in a department.

## 8. Join EMP with a Subquery That Finds the Lowest Salary in Each Department

### Requirement

Display employees earning the lowest salary in their respective departments, along with department names.

### Query

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       D.DEPT_NAME,
       E.SALARY
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
INNER JOIN
(
    SELECT DEPT_ID,
           MIN(SALARY) AS MIN_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS A
ON E.DEPT_ID = A.DEPT_ID
AND E.SALARY = A.MIN_SALARY
ORDER BY E.DEPT_ID;
```

### Step 1: Execute the Subquery

```sql
SELECT DEPT_ID,
       MIN(SALARY) AS MIN_SALARY
FROM EMP
GROUP BY DEPT_ID;
```

Output:

| DEPT_ID | MIN_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 28500 |
| 23 | 12000 |
| 24 | 12000 |
| 25 | 18000 |
| 110 | 9500 |

### Step 2: Understand the JOIN

The derived table provides the minimum salary for each department.

The outer query matches employee records using both department ID and salary.

### Final Output

| EMP_ID | F_NAME | DEPT_ID | DEPT_NAME | SALARY |
|---:|---|---:|---|---:|
| 1 | Akash | 21 | Marketing | 34000 |
| 8 | Andy | 22 | Shipping | 28500 |
| 9 | Daniel | 23 | IT | 12000 |
| 15 | Savitha | 24 | Sales | 12000 |
| 5 | John | 25 | Executive | 18000 |
| 20 | Jinnath | 110 | Acc | 9500 |

## 9. Use a Subquery in a JOIN to Compare Department Averages

### Requirement

Display every department's average salary and the overall average salary together, but only for departments whose average salary is above the overall average.

### Query

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       A.AVG_SALARY,
       O.OVERALL_AVG
FROM DEPT D
INNER JOIN
(
    SELECT DEPT_ID,
           AVG(SALARY) AS AVG_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS A
ON D.DEPT_ID = A.DEPT_ID
CROSS JOIN
(
    SELECT AVG(SALARY) AS OVERALL_AVG
    FROM EMP
) AS O
WHERE A.AVG_SALARY > O.OVERALL_AVG
ORDER BY D.DEPT_ID;
```

### Step 1: Department-Wise Average Subquery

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

This derived table is named `A`.

### Step 2: Overall Average Subquery

```sql
SELECT AVG(SALARY) AS OVERALL_AVG
FROM EMP;
```

Output:

| OVERALL_AVG |
|---:|
| 35552.6316 |

This derived table is named `O`.

### Step 3: Understand CROSS JOIN

```sql
CROSS JOIN
(
    SELECT AVG(SALARY) AS OVERALL_AVG
    FROM EMP
) AS O
```

The overall average subquery returns one row.

CROSS JOIN combines that one row with each row from the department-wise result.

Conceptually, the combined result contains:

| DEPT_ID | AVG_SALARY | OVERALL_AVG |
|---:|---:|---:|
| 21 | 34000 | 35552.6316 |
| 22 | 45500 | 35552.6316 |
| 23 | 25625 | 35552.6316 |
| 24 | 40000 | 35552.6316 |
| 25 | 18000 | 35552.6316 |
| 110 | 32000 | 35552.6316 |

### Step 4: Apply WHERE

```sql
WHERE A.AVG_SALARY > O.OVERALL_AVG
```

Only departments 22 and 24 qualify.

### Final Output

| DEPT_ID | DEPT_NAME | AVG_SALARY | OVERALL_AVG |
|---:|---|---:|---:|
| 22 | Shipping | 45500 | 35552.6316 |
| 24 | Sales | 40000 | 35552.6316 |

## 10. Use a Correlated Subquery with JOINs

### Requirement

Display employees earning more than their own department's average salary, along with their department names.

### Query

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       D.DEPT_NAME,
       E.SALARY
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
WHERE E.SALARY >
      (
          SELECT AVG(E2.SALARY)
          FROM EMP E2
          WHERE E2.DEPT_ID = E.DEPT_ID
      )
ORDER BY E.DEPT_ID,
         E.EMP_ID;
```

### Step 1: Understand the JOIN

```sql
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
```

This retrieves department names for employees.

### Step 2: Understand the Correlated Subquery

```sql
SELECT AVG(E2.SALARY)
FROM EMP E2
WHERE E2.DEPT_ID = E.DEPT_ID
```

The inner query calculates the average salary of the department associated with the current outer employee.

The reference `E.DEPT_ID` belongs to the outer query.

Therefore, the subquery is correlated.

### Step 3: Department-Wise Average Reference

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 23 | 25625 |
| 24 | 40000 |
| 25 | 18000 |
| 110 | 32000 |

### Final Output

| EMP_ID | F_NAME | DEPT_NAME | SALARY |
|---:|---|---|---:|
| 7 | Shashi | Shipping | 85000 |
| 14 | Mamatha | IT | 46000 |
| 3 | DEEP | Sales | 55000 |
| 11 | Meghana | Sales | 53000 |
| 10 | Adam | Acc | 53000 |

## 11. Use LEFT JOIN with a Derived Table

### Requirement

Display every department, its name and its total salary. Departments without employees must also appear with a total salary of zero.

### Query

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COALESCE(A.TOTAL_SALARY, 0) AS TOTAL_SALARY
FROM DEPT D
LEFT JOIN
(
    SELECT DEPT_ID,
           SUM(SALARY) AS TOTAL_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS A
ON D.DEPT_ID = A.DEPT_ID
ORDER BY D.DEPT_ID;
```

### Step 1: Execute the Derived Table

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID;
```

Output:

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 273000 |
| 23 | 102500 |
| 24 | 120000 |
| 25 | 18000 |
| 110 | 128000 |

### Step 2: Understand LEFT JOIN

DEPT is the left table.

The derived table is the right side.

LEFT JOIN preserves all departments, even when no matching grouped salary result exists.

Departments 20, 26 and 190 have no employees.

Their derived-table salary values are NULL.

### Step 3: Understand COALESCE

```sql
COALESCE(A.TOTAL_SALARY, 0)
```

`COALESCE()` returns the first non-NULL value.

If the total salary is NULL, it returns zero.

### Final Output

| DEPT_ID | DEPT_NAME | TOTAL_SALARY |
|---:|---|---:|
| 20 | Admin | 0 |
| 21 | Marketing | 34000 |
| 22 | Shipping | 273000 |
| 23 | IT | 102500 |
| 24 | Sales | 120000 |
| 25 | Executive | 18000 |
| 26 | Admin | 0 |
| 110 | Acc | 128000 |
| 190 | Contracting | 0 |

## 12. Use a Subquery with JOIN to Find Departments Having No Employees

### Requirement

Display departments that do not have any employees.

### Method 1: Using LEFT JOIN and IS NULL

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME
FROM DEPT D
LEFT JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
WHERE E.EMP_ID IS NULL
ORDER BY D.DEPT_ID;
```

### Explanation

1. LEFT JOIN preserves every department.
2. Matching employee records are included.
3. Departments without employees receive NULL values for EMP columns.
4. `WHERE E.EMP_ID IS NULL` retains only those unmatched departments.

### Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 20 | Admin |
| 26 | Admin |
| 190 | Contracting |

### Method 2: Using NOT EXISTS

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

The correlated subquery checks whether an employee exists for each department.

`NOT EXISTS` retains departments for which no matching employee is found.

Output:

| DEPT_ID | DEPT_NAME |
|---:|---|
| 20 | Admin |
| 26 | Admin |
| 190 | Contracting |

### Important Concept

Both methods produce the same result for this requirement.

- LEFT JOIN with IS NULL checks for unmatched rows.
- NOT EXISTS checks whether a matching row does not exist.

## 13. Use a Subquery with JOIN to Find Employees in Departments with the Highest Average Salary

### Requirement

Display employees working in the department or departments having the highest average salary.

### Query

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       D.DEPT_NAME,
       E.SALARY
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
INNER JOIN
(
    SELECT DEPT_ID,
           AVG(SALARY) AS AVG_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS A
ON E.DEPT_ID = A.DEPT_ID
WHERE A.AVG_SALARY =
      (
          SELECT MAX(DEPT_AVG)
          FROM
          (
              SELECT AVG(SALARY) AS DEPT_AVG
              FROM EMP
              GROUP BY DEPT_ID
          ) AS DEPT_AVERAGES
      )
ORDER BY E.EMP_ID;
```

### Step 1: Department-Wise Average Subquery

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

### Step 2: Find the Highest Department Average

```sql
SELECT MAX(DEPT_AVG)
FROM
(
    SELECT AVG(SALARY) AS DEPT_AVG
    FROM EMP
    GROUP BY DEPT_ID
) AS DEPT_AVERAGES;
```

Output:

| MAX(DEPT_AVG) |
|---:|
| 45500 |

### Step 3: Apply the JOIN and Comparison

The derived table `A` contains the average salary of each department.

The outer query joins employees with their department averages.

The WHERE condition retains employees whose department average equals 45500.

Department 22 has the highest average salary.

### Final Output

| EMP_ID | F_NAME | DEPT_NAME | SALARY |
|---:|---|---|---:|
| 2 | Prabhakaran | Shipping | 45000 |
| 7 | Shashi | Shipping | 85000 |
| 8 | Andy | Shipping | 28500 |
| 13 | Braven | Shipping | 45500 |
| 17 | Pankaj | Shipping | 39500 |
| 18 | Janardhan | Shipping | 29500 |

## 14. Difference Between JOIN with a Subquery and JOIN with a Normal Table

| JOIN with a Normal Table | JOIN with a Subquery |
|---|---|
| Combines existing tables | Combines a table with a query result |
| Uses an existing table's columns | Uses columns produced by the subquery |
| Example: EMP JOIN DEPT | Example: EMP JOIN grouped EMP result |
| Does not require a derived-table alias | A derived table must have an alias in MySQL |

### Normal JOIN

```sql
SELECT E.EMP_ID,
       D.DEPT_NAME
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID;
```

### JOIN with a Derived Table

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       A.AVG_SALARY
FROM DEPT D
INNER JOIN
(
    SELECT DEPT_ID,
           AVG(SALARY) AS AVG_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS A
ON D.DEPT_ID = A.DEPT_ID;
```

The first query joins two existing tables.

The second query joins the DEPT table with a result produced by a subquery.

## 15. Important Rules When Combining JOINs and Subqueries

1. A subquery can be used in WHERE, SELECT, FROM and other supported SQL expression positions.
2. A subquery in the FROM clause acts as a derived table.
3. A derived table must have an alias in MySQL.
4. A JOIN condition determines how records from the tables or derived tables are matched.
5. A scalar subquery must return one value when used with ordinary scalar comparison operators.
6. A grouped subquery can return multiple rows.
7. Use `IN`, `ANY`, `ALL` or `EXISTS` when appropriate for multi-row subquery conditions.
8. A correlated subquery can refer to columns from an outer query.
9. LEFT JOIN preserves unmatched rows from its left side.
10. `COUNT(column)` ignores NULL values, whereas `COUNT(*)` counts result rows.
11. `COALESCE()` can replace NULL values with a specified alternative.
12. CROSS JOIN combines each row from one result with every row from the other result.
13. When joining a grouped subquery, ensure the JOIN condition matches the intended grouping columns.
14. Use table aliases to make complex queries easier to read.

## 16. Common Mistakes

### Mistake 1: Forgetting the Derived Table Alias

Incorrect:

```sql
SELECT D.DEPT_ID,
       A.AVG_SALARY
FROM DEPT D
INNER JOIN
(
    SELECT DEPT_ID,
           AVG(SALARY) AS AVG_SALARY
    FROM EMP
    GROUP BY DEPT_ID
)
ON D.DEPT_ID = A.DEPT_ID;
```

The derived table has no alias, but the outer query refers to it as `A`.

Correct:

```sql
SELECT D.DEPT_ID,
       A.AVG_SALARY
FROM DEPT D
INNER JOIN
(
    SELECT DEPT_ID,
           AVG(SALARY) AS AVG_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS A
ON D.DEPT_ID = A.DEPT_ID;
```

### Mistake 2: Using the Wrong JOIN Condition

Incorrect:

```sql
ON E.EMP_ID = A.DEPT_ID
```

This compares an employee ID with a department ID.

Correct:

```sql
ON E.DEPT_ID = A.DEPT_ID
```

Always match columns representing the same relationship.

### Mistake 3: Forgetting the Aggregate Grouping Column

Incorrect:

```sql
SELECT AVG(SALARY)
FROM EMP
GROUP BY DEPT_ID;
```

This produces multiple department averages but does not display which department each average belongs to.

When the outer query needs to JOIN using the department ID, include it:

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID;
```

### Mistake 4: Using COUNT(*) to Count Matching Employees after LEFT JOIN

Incorrect for counting employees in every department:

```sql
SELECT D.DEPT_ID,
       COUNT(*) AS EMP_COUNT
FROM DEPT D
LEFT JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID;
```

For departments without employees, LEFT JOIN still creates one unmatched result row. COUNT(*) counts that row.

Correct:

```sql
SELECT D.DEPT_ID,
       COUNT(E.EMP_ID) AS EMP_COUNT
FROM DEPT D
LEFT JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID;
```

### Mistake 5: Using a Multi-Row Subquery as a Scalar Value

A subquery that groups by department may return multiple rows.

It cannot be used as a single scalar value with `=` or `>`.

Use a suitable multi-row operator or restructure the query using a JOIN.

### Mistake 6: Ignoring Duplicate Rows

A JOIN can return multiple matching rows when the joined values are not unique.

For example, joining employees to departments produces one result per matching employee, not one result per department.

Understand the relationship between the joined columns before using DISTINCT or GROUP BY to remove or combine results.

## 17. Performance Considerations

When combining JOINs and subqueries:

1. Use indexes on columns frequently used in JOIN conditions and filtering.
2. Avoid selecting unnecessary columns.
3. Use appropriate filtering conditions.
4. Check whether the derived table needs to calculate all groups or only a filtered subset.
5. Avoid unnecessary nested subqueries.
6. Compare equivalent JOIN and EXISTS approaches when appropriate.
7. Use EXPLAIN to inspect the execution plan.
8. Do not assume a JOIN is always faster than a subquery. Performance depends on the query structure, indexes, data size and MySQL optimizer.

### EXPLAIN Example

```sql
EXPLAIN
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       A.AVG_SALARY
FROM DEPT D
INNER JOIN
(
    SELECT DEPT_ID,
           AVG(SALARY) AS AVG_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS A
ON D.DEPT_ID = A.DEPT_ID
WHERE A.AVG_SALARY > 35552.6316;
```

EXPLAIN helps inspect how MySQL plans to execute the JOIN and derived-table query.

## 18. Practice Questions

Use only the established EMP, DEPT and J_GRADE tables and their original records.

### Basic Level

1. Display employee names with their department names using INNER JOIN.
2. Display employees whose salary is greater than the overall average salary, along with their department names.
3. Display department names with department-wise average salaries using a derived table.
4. Display department names and total salaries using a grouped subquery.
5. Display all departments and their employee counts, including departments without employees.
6. Display departments without employees using LEFT JOIN and IS NULL.
7. Display departments without employees using NOT EXISTS.

### Intermediate Level

8. Display employees working in departments having more than three employees.
9. Display employees earning the highest salary in their respective departments.
10. Display employees earning the lowest salary in their respective departments.
11. Display employees whose salary is greater than their own department's average salary.
12. Display departments whose average salary is greater than the overall average salary.
13. Display departments having the highest average salary.
14. Display employees working in the department having the highest average salary.
15. Display departments whose total salary is greater than department 21's total salary.

### Advanced Level

16. Display all departments with total salary, replacing missing totals with zero.
17. Display employees whose salary is greater than the average salary of their department and show the department name.
18. Display department names, department averages and overall average salary in the same result.
19. Display employees whose department's maximum salary is greater than the overall average salary.
20. Compare department-wise employee counts with the average department employee count.
21. Use a derived table to calculate department-wise maximum salary and join it with EMP.
22. Use a derived table to calculate department-wise minimum salary and join it with EMP.
23. Solve a department-with-no-employees requirement using both LEFT JOIN and NOT EXISTS.
24. Use EXPLAIN to inspect a query containing a JOIN and a grouped subquery.

### Conceptual and Interview Questions

25. Can we use a subquery inside a JOIN?
26. What is a derived table?
27. Why is an alias required for a derived table in MySQL?
28. What is the difference between joining two normal tables and joining a table with a derived table?
29. Can a derived table contain GROUP BY?
30. Can we use aggregate functions inside a derived table?
31. What is the difference between INNER JOIN and LEFT JOIN when used with a subquery?
32. How can a correlated subquery be used with a JOIN?
33. Why should we use COUNT(E.EMP_ID) instead of COUNT(*) in certain LEFT JOIN queries?
34. What is the purpose of CROSS JOIN in a query containing a scalar aggregate subquery?
35. Is a JOIN always faster than a subquery?
36. How can EXPLAIN help analyze JOINs and subqueries?

## 19. Summary

JOINs and subqueries can work together to retrieve related records and perform advanced filtering and calculations.

Important concepts:

- A normal JOIN combines related tables.
- A subquery can provide values used to filter the outer query.
- A derived table is a subquery used in the FROM clause.
- A derived table can calculate grouped aggregate results.
- INNER JOIN returns matching records.
- LEFT JOIN preserves all records from its left table.
- CROSS JOIN combines rows from both sides.
- Correlated subqueries can use values from the outer query.
- Aggregate subqueries can calculate department-wise totals, averages, minimums and maximums.
- NOT EXISTS and LEFT JOIN with IS NULL can both identify unmatched records.

**Main concept:** Combining JOINs and subqueries allows MySQL to retrieve related information while also using calculated results for filtering, comparison and aggregation.
