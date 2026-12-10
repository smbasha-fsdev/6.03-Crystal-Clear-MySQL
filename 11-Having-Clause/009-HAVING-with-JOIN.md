# HAVING with JOIN in MySQL

## 1. Introduction

In MySQL, we can combine the `HAVING` clause with `JOIN` operations to filter grouped records using aggregate conditions.

A JOIN combines related records from two or more tables. The `GROUP BY` clause creates groups from the joined result, and `HAVING` filters those groups based on aggregate calculations.

For example:

- Display department names having more than three employees.
- Display departments whose total employee salary is greater than 100000.
- Display departments whose average salary is greater than 40000.
- Display departments having more than one distinct job designation.
- Display all departments, including departments without employees, and filter them using employee counts.

This document uses the existing `EMP` and `DEPT` practice tables.

## 2. Understanding the Relationship Between EMP and DEPT

The `EMP` and `DEPT` tables are related through the `DEPT_ID` column.

**EMP table:**

- `EMP_ID`
- `F_NAME`
- `L_NAME`
- `JOB_ID`
- `SALARY`
- `DEPT_ID`

**DEPT table:**

- `DEPT_ID`
- `DEPT_NAME`
- `MANAGER_ID`
- `LOC_ID`

The relationship is:

```sql
EMP.DEPT_ID = DEPT.DEPT_ID
```

We can use this relationship to retrieve employee and department information together.

## 3. Basic INNER JOIN with GROUP BY

### Example 1: Display Department Names and Employee Counts

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(E.EMP_ID) AS TOTAL_EMPLOYEES
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | TOTAL_EMPLOYEES |
|---:|---|---:|
| 21 | Marketing | 1 |
| 22 | Shipping | 6 |
| 23 | IT | 4 |
| 24 | Sales | 3 |
| 25 | Executive | 1 |
| 110 | Acc | 4 |

**Explanation:**

1. `FROM DEPT D` selects the DEPT table and gives it the alias `D`.
2. `INNER JOIN EMP E` joins the EMP table using alias `E`.
3. `ON D.DEPT_ID = E.DEPT_ID` matches departments with their employees.
4. `GROUP BY D.DEPT_ID, D.DEPT_NAME` creates one group for each matching department.
5. `COUNT(E.EMP_ID)` counts employees in each department.
6. `ORDER BY D.DEPT_ID` sorts the result.

**Important:** `COUNT(E.EMP_ID)` counts actual employee records because `EMP_ID` is a non-NULL identifier for each employee.

## 4. Using HAVING with COUNT() and INNER JOIN

### Example 1: Display Departments Having More Than Three Employees

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(E.EMP_ID) AS TOTAL_EMPLOYEES
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING COUNT(E.EMP_ID) > 3
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | TOTAL_EMPLOYEES |
|---:|---|---:|
| 22 | Shipping | 6 |
| 23 | IT | 4 |
| 110 | Acc | 4 |

**Explanation:**

1. The INNER JOIN combines matching departments and employees.
2. GROUP BY creates department-wise groups.
3. COUNT(E.EMP_ID) calculates the employee count in each group.
4. HAVING keeps only departments having more than three employees.

### Example 2: Display Departments Having Exactly Four Employees

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(E.EMP_ID) AS TOTAL_EMPLOYEES
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING COUNT(E.EMP_ID) = 4
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | TOTAL_EMPLOYEES |
|---:|---|---:|
| 23 | IT | 4 |
| 110 | Acc | 4 |

### Example 3: Display Departments Having Fewer Than Three Employees

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(E.EMP_ID) AS TOTAL_EMPLOYEES
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING COUNT(E.EMP_ID) < 3
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | TOTAL_EMPLOYEES |
|---:|---|---:|
| 21 | Marketing | 1 |
| 25 | Executive | 1 |

## 5. Using HAVING with SUM() and INNER JOIN

### Example 1: Display Departments Having Total Salary Greater Than 100000

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       SUM(E.SALARY) AS TOTAL_SALARY
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING SUM(E.SALARY) > 100000
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | TOTAL_SALARY |
|---:|---|---:|
| 22 | Shipping | 273000 |
| 23 | IT | 102500 |
| 24 | Sales | 120000 |
| 110 | Acc | 128000 |

**Explanation:**

1. INNER JOIN combines department and employee records.
2. GROUP BY groups employees department-wise.
3. SUM(E.SALARY) calculates the total salary for each department.
4. HAVING filters departments whose total salary exceeds 100000.

### Example 2: Display Departments Having Total Salary Between 100000 and 200000

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       SUM(E.SALARY) AS TOTAL_SALARY
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING SUM(E.SALARY) BETWEEN 100000 AND 200000
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | TOTAL_SALARY |
|---:|---|---:|
| 23 | IT | 102500 |
| 24 | Sales | 120000 |
| 110 | Acc | 128000 |

## 6. Using HAVING with AVG() and INNER JOIN

### Example 1: Display Departments Having Average Salary Greater Than 40000

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       AVG(E.SALARY) AS AVERAGE_SALARY
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING AVG(E.SALARY) > 40000
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | AVERAGE_SALARY |
|---:|---|---:|
| 22 | Shipping | 45500.0000 |

### Example 2: Display Departments Having Average Salary Less Than 35000

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       AVG(E.SALARY) AS AVERAGE_SALARY
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING AVG(E.SALARY) < 35000
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | AVERAGE_SALARY |
|---:|---|---:|
| 21 | Marketing | 34000.0000 |
| 23 | IT | 25625.0000 |
| 25 | Executive | 18000.0000 |
| 110 | Acc | 32000.0000 |

## 7. Using HAVING with MIN() and MAX() and INNER JOIN

### Example 1: Display Departments Having Minimum Salary Less Than 15000

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       MIN(E.SALARY) AS MINIMUM_SALARY
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING MIN(E.SALARY) < 15000
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | MINIMUM_SALARY |
|---:|---|---:|
| 23 | IT | 12000 |
| 24 | Sales | 12000 |
| 110 | Acc | 9500 |

### Example 2: Display Departments Having Maximum Salary Greater Than 50000

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       MAX(E.SALARY) AS MAXIMUM_SALARY
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING MAX(E.SALARY) > 50000
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | MAXIMUM_SALARY |
|---:|---|---:|
| 22 | Shipping | 85000 |
| 24 | Sales | 55000 |
| 110 | Acc | 53000 |

## 8. Using HAVING with COUNT(DISTINCT) and INNER JOIN

We can count distinct job designations for each department and filter the groups using HAVING.

### Example

Display department names having more than one distinct job designation.

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(DISTINCT E.JOB_ID) AS DISTINCT_JOB_COUNT
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING COUNT(DISTINCT E.JOB_ID) > 1
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | DISTINCT_JOB_COUNT |
|---:|---|---:|
| 22 | Shipping | 6 |
| 23 | IT | 4 |
| 24 | Sales | 3 |
| 110 | Acc | 4 |

**Explanation:**

1. INNER JOIN combines matching department and employee records.
2. GROUP BY creates department-wise groups.
3. COUNT(DISTINCT E.JOB_ID) counts unique job designations in each department.
4. HAVING keeps departments having more than one distinct job designation.

## 9. Combining Multiple Aggregate Conditions with JOIN

We can use multiple aggregate functions inside the HAVING clause.

### Example 1: Departments Having More Than Three Employees AND Total Salary Greater Than 100000

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(E.EMP_ID) AS TOTAL_EMPLOYEES,
       SUM(E.SALARY) AS TOTAL_SALARY
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING COUNT(E.EMP_ID) > 3
AND SUM(E.SALARY) > 100000
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | TOTAL_EMPLOYEES | TOTAL_SALARY |
|---:|---|---:|---:|
| 22 | Shipping | 6 | 273000 |
| 23 | IT | 4 | 102500 |
| 110 | Acc | 4 | 128000 |

**Explanation:**

Both conditions must be true:

1. The department must have more than three employees.
2. Its total salary must exceed 100000.

Department 24 is excluded because it has only three employees.

### Example 2: Departments Having Average Salary Greater Than 30000 OR Maximum Salary Greater Than 80000

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       AVG(E.SALARY) AS AVERAGE_SALARY,
       MAX(E.SALARY) AS MAXIMUM_SALARY
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING AVG(E.SALARY) > 30000
OR MAX(E.SALARY) > 80000
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | AVERAGE_SALARY | MAXIMUM_SALARY |
|---:|---|---:|---:|
| 21 | Marketing | 34000.0000 | 34000 |
| 22 | Shipping | 45500.0000 | 85000 |
| 24 | Sales | 40000.0000 | 55000 |
| 110 | Acc | 32000.0000 | 53000 |

**Explanation:**

A department is included when at least one condition is true:

- Its average salary is greater than 30000.
- Its maximum salary is greater than 80000.

## 10. Combining WHERE, JOIN, GROUP BY and HAVING

`WHERE` filters individual records before grouping. `HAVING` filters the groups after aggregate calculations.

### Example 1: Departments Having More Than One Employee Earning More Than 30000

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(E.EMP_ID) AS TOTAL_EMPLOYEES
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
WHERE E.SALARY > 30000
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING COUNT(E.EMP_ID) > 1
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | TOTAL_EMPLOYEES |
|---:|---|---:|
| 24 | Sales | 2 |
| 110 | Acc | 2 |

**Explanation:**

1. INNER JOIN combines matching records.
2. WHERE selects employees earning more than 30000.
3. GROUP BY groups the selected employees by department.
4. COUNT(E.EMP_ID) counts qualifying employees in each group.
5. HAVING returns departments having more than one qualifying employee.

### Example 2: Departments Having Total Salary Greater Than 50000 Among Employees Earning More Than 20000

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       SUM(E.SALARY) AS TOTAL_SALARY
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
WHERE E.SALARY > 20000
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING SUM(E.SALARY) > 50000
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | TOTAL_SALARY |
|---:|---|---:|
| 22 | Shipping | 273000 |
| 23 | IT | 71000 |
| 24 | Sales | 108000 |
| 110 | Acc | 118500 |

**Explanation:**

The WHERE condition first removes employees earning 20000 or less. The SUM() function then calculates totals from the remaining employees. HAVING filters those department totals.

## 11. Using HAVING with LEFT JOIN

An INNER JOIN returns only matching records from both tables.

A LEFT JOIN returns all records from the left table and matching records from the right table. When there is no matching record, columns from the right table contain NULL.

This is useful when we want to include departments that do not have employees.

### Example 1: Display All Departments and Their Employee Counts

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(E.EMP_ID) AS TOTAL_EMPLOYEES
FROM DEPT D
LEFT JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | TOTAL_EMPLOYEES |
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

**Explanation:**

1. DEPT is the left table.
2. LEFT JOIN preserves all department records.
3. Departments without employees receive NULL values for the EMP columns.
4. COUNT(E.EMP_ID) counts only matching employee IDs.
5. Therefore, departments without employees have a count of zero.

**Important:** In this query, `COUNT(E.EMP_ID)` is used instead of `COUNT(*)`.

`COUNT(*)` would count the preserved department row even when no employee matches. That would produce a count of one for a department without employees.

### Example 2: Display Departments Having Zero Employees

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(E.EMP_ID) AS TOTAL_EMPLOYEES
FROM DEPT D
LEFT JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING COUNT(E.EMP_ID) = 0
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | TOTAL_EMPLOYEES |
|---:|---|---:|
| 20 | Admin | 0 |
| 26 | Admin | 0 |
| 190 | Contracting | 0 |

**Explanation:**

The LEFT JOIN retains departments without matching employees. The HAVING condition selects groups where the employee ID count is zero.

### Example 3: Display Departments Having At Least Three Employees

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(E.EMP_ID) AS TOTAL_EMPLOYEES
FROM DEPT D
LEFT JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING COUNT(E.EMP_ID) >= 3
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | TOTAL_EMPLOYEES |
|---:|---|---:|
| 22 | Shipping | 6 |
| 23 | IT | 4 |
| 24 | Sales | 3 |
| 110 | Acc | 4 |

## 12. Using HAVING with Multiple Tables and Multiple Aggregate Functions

We can combine JOIN, GROUP BY, COUNT(), SUM(), AVG(), MIN() and MAX() in a single query.

### Example

Display departments satisfying all these conditions:

- More than two employees.
- Total salary greater than 100000.
- Average salary greater than 30000.
- Maximum salary greater than 50000.

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(E.EMP_ID) AS TOTAL_EMPLOYEES,
       SUM(E.SALARY) AS TOTAL_SALARY,
       AVG(E.SALARY) AS AVERAGE_SALARY,
       MIN(E.SALARY) AS MINIMUM_SALARY,
       MAX(E.SALARY) AS MAXIMUM_SALARY
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING COUNT(E.EMP_ID) > 2
AND SUM(E.SALARY) > 100000
AND AVG(E.SALARY) > 30000
AND MAX(E.SALARY) > 50000
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | TOTAL_EMPLOYEES | TOTAL_SALARY | AVERAGE_SALARY | MINIMUM_SALARY | MAXIMUM_SALARY |
|---:|---|---:|---:|---:|---:|---:|
| 22 | Shipping | 6 | 273000 | 45500.0000 | 28500 | 85000 |
| 24 | Sales | 3 | 120000 | 40000.0000 | 12000 | 55000 |
| 110 | Acc | 4 | 128000 | 32000.0000 | 9500 | 53000 |

**Explanation:**

1. INNER JOIN combines matching department and employee records.
2. GROUP BY creates department-wise groups.
3. COUNT(), SUM(), AVG(), MIN() and MAX() calculate the required values.
4. HAVING checks all four conditions.
5. Only departments satisfying every condition are returned.

## 13. Understanding the Execution Order

Consider this query:

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(E.EMP_ID) AS TOTAL_EMPLOYEES
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
WHERE E.SALARY > 20000
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING COUNT(E.EMP_ID) > 2
ORDER BY D.DEPT_ID;
```

The logical processing order is:

1. `FROM` and `JOIN` – identify and combine the source tables.
2. `ON` – apply the join condition.
3. `WHERE` – filter individual joined records.
4. `GROUP BY` – create groups.
5. `HAVING` – filter groups using aggregate conditions.
6. `SELECT` – calculate and return the selected expressions.
7. `ORDER BY` – sort the result.

**Important:** This is the logical processing order. MySQL's optimizer may choose a different physical execution plan while preserving the query's result.

## 14. Important Points

1. JOIN combines related records from multiple tables.
2. `GROUP BY` creates groups from the joined records.
3. `HAVING` filters groups using aggregate conditions.
4. Aggregate functions can be used with joined tables.
5. Use table aliases to make queries easier to read.
6. Use qualified column names such as `E.SALARY` when columns may exist in multiple tables.
7. `COUNT(E.EMP_ID)` counts matching employee records.
8. `COUNT(DISTINCT E.JOB_ID)` counts distinct job designations.
9. INNER JOIN excludes departments without matching employees.
10. LEFT JOIN preserves all departments from the left table.
11. With LEFT JOIN, `COUNT(E.EMP_ID)` returns zero for departments without employees.
12. `COUNT(*)` behaves differently from `COUNT(E.EMP_ID)` with LEFT JOIN.
13. WHERE filters records before grouping.
14. HAVING filters groups after aggregate calculations.
15. Multiple aggregate conditions can be combined using AND and OR.

## 15. Common Mistakes

### Mistake 1: Using WHERE Instead of HAVING for Aggregate Conditions

Incorrect:

```sql
SELECT D.DEPT_ID,
       COUNT(E.EMP_ID) AS TOTAL_EMPLOYEES
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
WHERE COUNT(E.EMP_ID) > 3
GROUP BY D.DEPT_ID;
```

**Reason:**

WHERE cannot directly filter groups using aggregate functions.

Correct:

```sql
SELECT D.DEPT_ID,
       COUNT(E.EMP_ID) AS TOTAL_EMPLOYEES
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID
HAVING COUNT(E.EMP_ID) > 3;
```

### Mistake 2: Forgetting the JOIN Condition

Incorrect:

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(E.EMP_ID) AS TOTAL_EMPLOYEES
FROM DEPT D
INNER JOIN EMP E
GROUP BY D.DEPT_ID, D.DEPT_NAME;
```

**Reason:**

The query does not specify how DEPT and EMP should be matched. In MySQL, an INNER JOIN requires an ON or USING condition.

Correct:

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(E.EMP_ID) AS TOTAL_EMPLOYEES
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME;
```

### Mistake 3: Using COUNT(*) Instead of COUNT(E.EMP_ID) with LEFT JOIN

If the requirement is to count employees, this query is incorrect for departments without employees:

```sql
SELECT D.DEPT_ID,
       COUNT(*) AS TOTAL_EMPLOYEES
FROM DEPT D
LEFT JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID;
```

**Reason:**

A department without employees still produces one preserved row in the LEFT JOIN result. COUNT(*) counts that row.

Correct:

```sql
SELECT D.DEPT_ID,
       COUNT(E.EMP_ID) AS TOTAL_EMPLOYEES
FROM DEPT D
LEFT JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID;
```

### Mistake 4: Grouping Only by Department ID While Selecting Department Name

For a clear and portable query, include both selected non-aggregated department columns in GROUP BY:

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(E.EMP_ID) AS TOTAL_EMPLOYEES
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME;
```

## 16. Practice Questions

Write MySQL queries using the existing EMP and DEPT tables.

1. Display department names and employee counts using INNER JOIN.
2. Display departments having more than three employees.
3. Display departments having exactly four employees.
4. Display departments having fewer than three employees.
5. Display departments whose total salary is greater than 100000.
6. Display departments whose total salary is between 100000 and 200000.
7. Display departments whose average salary is greater than 40000.
8. Display departments whose average salary is less than 35000.
9. Display departments whose minimum salary is less than 15000.
10. Display departments whose maximum salary is greater than 50000.
11. Display department names having more than one distinct job designation.
12. Display departments having more than three employees and total salary greater than 100000.
13. Display departments having average salary greater than 30000 or maximum salary greater than 80000.
14. Display departments having more than one employee earning more than 30000.
15. Display departments whose total salary is greater than 50000 among employees earning more than 20000.
16. Display all departments and their employee counts using LEFT JOIN.
17. Display departments having zero employees using LEFT JOIN.
18. Display departments having at least three employees using LEFT JOIN.
19. Display department names, employee counts, total salary, average salary, minimum salary and maximum salary.
20. Display departments satisfying multiple aggregate conditions using JOIN and HAVING.

## 17. Interview Questions and Answers

**Q1. Can we use HAVING with JOIN?**

Yes. We can join tables, group the resulting records and use HAVING to filter groups based on aggregate conditions.

**Q2. What is the difference between WHERE and HAVING in a JOIN query?**

WHERE filters individual joined records before grouping. HAVING filters groups after aggregate calculations.

**Q3. Can we use COUNT() with JOIN and HAVING?**

Yes. For example, we can display departments having more than three employees.

**Q4. Can we use SUM() with JOIN and HAVING?**

Yes. We can calculate department-wise salary totals and filter departments based on those totals.

**Q5. What is the difference between INNER JOIN and LEFT JOIN?**

INNER JOIN returns matching records from both tables. LEFT JOIN returns all records from the left table and matching records from the right table.

**Q6. Why do we use COUNT(E.EMP_ID) instead of COUNT(*) with LEFT JOIN?**

COUNT(E.EMP_ID) counts only matching employee IDs. COUNT(*) also counts the preserved department row when no employee matches.

**Q7. Can we use multiple aggregate functions in HAVING?**

Yes. We can combine COUNT(), SUM(), AVG(), MIN() and MAX() conditions using AND and OR.

**Q8. Can we use COUNT(DISTINCT) with JOIN?**

Yes. It counts unique values from the joined records.

**Q9. Can we combine WHERE and HAVING in the same JOIN query?**

Yes. WHERE filters individual records before grouping, and HAVING filters the resulting groups.

**Q10. Why do we use table aliases in JOIN queries?**

Aliases make queries shorter and help identify which table a column belongs to.

**Q11. Can HAVING filter departments that do not have employees?**

Yes. With LEFT JOIN and `HAVING COUNT(E.EMP_ID) = 0`, we can retrieve departments without matching employee records.

**Q12. What is the logical processing order of a JOIN query containing HAVING?**

The relevant logical order is FROM/JOIN, ON, WHERE, GROUP BY, HAVING, SELECT and ORDER BY.
