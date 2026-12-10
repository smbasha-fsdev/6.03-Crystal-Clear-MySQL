# 12.18 Subqueries with GROUP BY and Aggregate Functions

## 1. Introduction

The `GROUP BY` clause groups rows that have the same values in one or more columns.

Aggregate functions perform calculations on each group or on an entire result set.

Common aggregate functions include:

| Function | Purpose |
|---|---|
| `COUNT()` | Counts rows or non-NULL values |
| `SUM()` | Calculates the total |
| `AVG()` | Calculates the average |
| `MIN()` | Finds the minimum value |
| `MAX()` | Finds the maximum value |

Subqueries can be combined with `GROUP BY` and aggregate functions to solve more complex requirements.

For example, we can:

- Compare each department's average salary with the overall average salary.
- Compare department totals with another department's total.
- Find departments with more employees than the average department count.
- Compare each employee's salary with their own department's average.
- Calculate aggregate values using nested subqueries.

In this topic, all examples use the established `EMP` table and its original records.

## 2. Understanding GROUP BY with Aggregate Functions

Before combining subqueries with grouping, understand how grouping works.

### Example: Calculate Department-Wise Employee Count

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMP_COUNT
FROM EMP
GROUP BY DEPT_ID
ORDER BY DEPT_ID;
```

### Explanation

1. `FROM EMP` reads the employee records.
2. `GROUP BY DEPT_ID` creates a separate group for each department.
3. `COUNT(*)` counts the employees in each department.
4. `ORDER BY DEPT_ID` sorts the result.

### Output

| DEPT_ID | EMP_COUNT |
|---:|---:|
| 21 | 1 |
| 22 | 6 |
| 23 | 4 |
| 24 | 3 |
| 25 | 1 |
| 110 | 4 |

There are six populated departments in the EMP table.

### Example: Calculate Department-Wise Salary Statistics

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMP_COUNT,
       SUM(SALARY) AS TOTAL_SALARY,
       AVG(SALARY) AS AVG_SALARY,
       MIN(SALARY) AS MIN_SALARY,
       MAX(SALARY) AS MAX_SALARY
FROM EMP
GROUP BY DEPT_ID
ORDER BY DEPT_ID;
```

### Output

| DEPT_ID | EMP_COUNT | TOTAL_SALARY | AVG_SALARY | MIN_SALARY | MAX_SALARY |
|---:|---:|---:|---:|---:|---:|
| 21 | 1 | 34000 | 34000 | 34000 | 34000 |
| 22 | 6 | 273000 | 45500 | 28500 | 85000 |
| 23 | 4 | 102500 | 25625 | 12000 | 46000 |
| 24 | 3 | 120000 | 40000 | 12000 | 55000 |
| 25 | 1 | 18000 | 18000 | 18000 | 18000 |
| 110 | 4 | 128000 | 32000 | 9500 | 53000 |

These grouped results will help us understand the following subquery examples.

## 3. Compare Department-Wise Average Salary with Overall Average Salary

### Requirement

Display departments whose average salary is greater than the average salary of all employees.

### Query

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

### Step 1: Execute the Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP;
```

The inner query calculates the average salary of all 19 employees.

Total salary:

```text
675500
```

Employee count:

```text
19
```

Calculation:

```text
675500 / 19 = 35552.6316
```

Inner query output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Step 2: Execute the Outer Query's Grouping

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID;
```

Grouped result:

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 23 | 25625 |
| 24 | 40000 |
| 25 | 18000 |
| 110 | 32000 |

### Step 3: Apply the HAVING Condition

```sql
HAVING AVG(SALARY) > 35552.6316
```

| DEPT_ID | AVG_SALARY | Condition | Result |
|---:|---:|---|---|
| 21 | 34000 | 34000 > 35552.6316 | FALSE |
| 22 | 45500 | 45500 > 35552.6316 | TRUE |
| 23 | 25625 | 25625 > 35552.6316 | FALSE |
| 24 | 40000 | 40000 > 35552.6316 | TRUE |
| 25 | 18000 | 18000 > 35552.6316 | FALSE |
| 110 | 32000 | 32000 > 35552.6316 | FALSE |

### Final Output

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 22 | 45500 |
| 24 | 40000 |

### Important Concept

The inner query calculates one overall average.

The outer query calculates one average for each department.

The HAVING clause compares each department average with the overall average.

## 4. Compare Department-Wise Average Salary with a Particular Department's Average

### Requirement

Display departments whose average salary is greater than the average salary of department 23.

### Query

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) >
       (
           SELECT AVG(SALARY)
           FROM EMP
           WHERE DEPT_ID = 23
       )
ORDER BY DEPT_ID;
```

### Step 1: Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP
WHERE DEPT_ID = 23;
```

Department 23 has these salaries:

| EMP_ID | SALARY |
|---:|---:|
| 9 | 12000 |
| 12 | 25000 |
| 14 | 46000 |
| 16 | 19500 |

Calculation:

```text
(12000 + 25000 + 46000 + 19500) / 4

= 102500 / 4

= 25625
```

Inner query output:

| AVG(SALARY) |
|---:|
| 25625 |

### Step 2: Outer Query Grouped Result

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 23 | 25625 |
| 24 | 40000 |
| 25 | 18000 |
| 110 | 32000 |

### Step 3: Apply the Comparison

```sql
HAVING AVG(SALARY) > 25625
```

Qualifying departments:

- Department 21: 34000
- Department 22: 45500
- Department 24: 40000
- Department 110: 32000

Department 23 is not included because its average is exactly 25625.

### Final Output

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 24 | 40000 |
| 110 | 32000 |

## 5. Compare Department-Wise Total Salary with a Particular Department's Total

### Requirement

Display departments whose total salary is greater than the total salary of department 21.

### Query

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) >
       (
           SELECT SUM(SALARY)
           FROM EMP
           WHERE DEPT_ID = 21
       )
ORDER BY DEPT_ID;
```

### Step 1: Inner Query

```sql
SELECT SUM(SALARY)
FROM EMP
WHERE DEPT_ID = 21;
```

Department 21 has one employee with a salary of 34000.

Inner query output:

| SUM(SALARY) |
|---:|
| 34000 |

### Step 2: Outer Query Grouped Result

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 273000 |
| 23 | 102500 |
| 24 | 120000 |
| 25 | 18000 |
| 110 | 128000 |

### Step 3: Apply HAVING

```sql
HAVING SUM(SALARY) > 34000
```

Departments 22, 23, 24 and 110 satisfy the condition.

Department 21 is excluded because its total is equal to 34000, not greater.

### Final Output

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 22 | 273000 |
| 23 | 102500 |
| 24 | 120000 |
| 110 | 128000 |

## 6. Compare Department-Wise Employee Count with Average Employee Count

### Requirement

Display departments whose employee count is greater than the average number of employees per populated department.

### Query

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMP_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) >
       (
           SELECT AVG(DEPT_EMP_COUNT)
           FROM
           (
               SELECT COUNT(*) AS DEPT_EMP_COUNT
               FROM EMP
               GROUP BY DEPT_ID
           ) AS DEPT_COUNTS
       )
ORDER BY DEPT_ID;
```

### Step 1: Understand the Innermost Query

```sql
SELECT COUNT(*) AS DEPT_EMP_COUNT
FROM EMP
GROUP BY DEPT_ID;
```

It calculates the employee count of each populated department.

Output:

| DEPT_EMP_COUNT |
|---:|
| 1 |
| 6 |
| 4 |
| 3 |
| 1 |
| 4 |

### Step 2: Understand the Middle Query

```sql
SELECT AVG(DEPT_EMP_COUNT)
FROM
(
    SELECT COUNT(*) AS DEPT_EMP_COUNT
    FROM EMP
    GROUP BY DEPT_ID
) AS DEPT_COUNTS;
```

The inner grouped result is treated as a derived table named `DEPT_COUNTS`.

The middle query calculates the average of those six department counts.

Calculation:

```text
(1 + 6 + 4 + 3 + 1 + 4) / 6

= 19 / 6

= 3.1667
```

Middle query output:

| AVG(DEPT_EMP_COUNT) |
|---:|
| 3.1667 |

### Step 3: Understand the Outer Query

The outer query calculates employee counts department-wise.

It compares each count with 3.1667.

| DEPT_ID | EMP_COUNT | Condition | Result |
|---:|---:|---|---|
| 21 | 1 | 1 > 3.1667 | FALSE |
| 22 | 6 | 6 > 3.1667 | TRUE |
| 23 | 4 | 4 > 3.1667 | TRUE |
| 24 | 3 | 3 > 3.1667 | FALSE |
| 25 | 1 | 1 > 3.1667 | FALSE |
| 110 | 4 | 4 > 3.1667 | TRUE |

### Final Output

| DEPT_ID | EMP_COUNT |
|---:|---:|
| 22 | 6 |
| 23 | 4 |
| 110 | 4 |

### Important Concept

The query contains three calculation levels:

1. Innermost query: Calculates employee count for every department.
2. Middle query: Calculates the average of those department counts.
3. Outer query: Finds departments whose employee count is greater than that average.

The derived table needs an alias in MySQL. Here, the alias is `DEPT_COUNTS`.

## 7. Compare Department-Wise Maximum Salary with Overall Average Salary

### Requirement

Display departments whose highest salary is greater than the overall average salary.

### Query

```sql
SELECT DEPT_ID,
       MAX(SALARY) AS MAX_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MAX(SALARY) >
       (
           SELECT AVG(SALARY)
           FROM EMP
       )
ORDER BY DEPT_ID;
```

### Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Outer Grouped Result

| DEPT_ID | MAX_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 85000 |
| 23 | 46000 |
| 24 | 55000 |
| 25 | 18000 |
| 110 | 53000 |

### Comparison

```sql
HAVING MAX(SALARY) > 35552.6316
```

### Final Output

| DEPT_ID | MAX_SALARY |
|---:|---:|
| 22 | 85000 |
| 23 | 46000 |
| 24 | 55000 |
| 110 | 53000 |

## 8. Compare Department-Wise Minimum Salary with Overall Average Salary

### Requirement

Display departments whose minimum salary is less than the overall average salary.

### Query

```sql
SELECT DEPT_ID,
       MIN(SALARY) AS MIN_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MIN(SALARY) <
       (
           SELECT AVG(SALARY)
           FROM EMP
       )
ORDER BY DEPT_ID;
```

### Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Outer Grouped Result

| DEPT_ID | MIN_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 28500 |
| 23 | 12000 |
| 24 | 12000 |
| 25 | 18000 |
| 110 | 9500 |

Every department's minimum salary is less than 35552.6316.

### Final Output

| DEPT_ID | MIN_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 28500 |
| 23 | 12000 |
| 24 | 12000 |
| 25 | 18000 |
| 110 | 9500 |

## 9. Use a Correlated Aggregate Subquery to Compare Employee Salary with Department Average

### Requirement

Display employees whose salary is greater than the average salary of their own department.

### Query

```sql
SELECT E1.EMP_ID,
       E1.F_NAME,
       E1.DEPT_ID,
       E1.SALARY
FROM EMP E1
WHERE E1.SALARY >
      (
          SELECT AVG(E2.SALARY)
          FROM EMP E2
          WHERE E2.DEPT_ID = E1.DEPT_ID
      )
ORDER BY E1.DEPT_ID,
         E1.EMP_ID;
```

### Step 1: Understand the Inner Query

```sql
SELECT AVG(E2.SALARY)
FROM EMP E2
WHERE E2.DEPT_ID = E1.DEPT_ID;
```

The inner query calculates the average salary for the department of the current outer employee.

The condition:

```sql
WHERE E2.DEPT_ID = E1.DEPT_ID
```

connects the inner query with the outer query.

Therefore, the subquery is correlated.

### Step 2: Understand the Outer Query

The outer query examines employees one by one.

For every employee:

1. The inner query calculates the average salary of that employee's department.
2. The outer query compares the employee's salary with that average.
3. Employees earning more than their department average are retained.

### Department-Wise Average Reference

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 23 | 25625 |
| 24 | 40000 |
| 25 | 18000 |
| 110 | 32000 |

### Step 3: Final Result

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 7 | Shashi | 22 | 85000 |
| 3 | DEEP | 24 | 55000 |
| 11 | Meghana | 24 | 53000 |
| 14 | Mamatha | 23 | 46000 |
| 10 | Adam | 110 | 53000 |

The output is ordered by department ID and employee ID.

### Important Concept

The inner aggregate function `AVG()` is calculated separately for the department associated with each outer employee.

This is different from a non-correlated aggregate subquery, which calculates one overall value independently of the outer row.

## 10. Use a Subquery to Find Departments with the Highest Average Salary

### Requirement

Display the department or departments having the highest average salary.

### Query

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) =
       (
           SELECT MAX(DEPT_AVG)
           FROM
           (
               SELECT AVG(SALARY) AS DEPT_AVG
               FROM EMP
               GROUP BY DEPT_ID
           ) AS DEPT_AVERAGES
       );
```

### Step 1: Innermost Query

```sql
SELECT AVG(SALARY) AS DEPT_AVG
FROM EMP
GROUP BY DEPT_ID;
```

Output:

| DEPT_AVG |
|---:|
| 34000 |
| 45500 |
| 25625 |
| 40000 |
| 18000 |
| 32000 |

### Step 2: Middle Query

```sql
SELECT MAX(DEPT_AVG)
FROM
(
    SELECT AVG(SALARY) AS DEPT_AVG
    FROM EMP
    GROUP BY DEPT_ID
) AS DEPT_AVERAGES;
```

The middle query finds the maximum value from the department average results.

Output:

| MAX(DEPT_AVG) |
|---:|
| 45500 |

### Step 3: Outer Query

The outer query calculates department-wise average salary again.

The HAVING condition retains departments whose average salary equals 45500.

### Final Output

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 22 | 45500 |

### Important Concept

The maximum of grouped averages is calculated using a derived table.

The derived table is necessary because MySQL does not allow directly nesting `MAX(AVG(SALARY))` at the same query level.

## 11. Use a Subquery to Find Departments with the Lowest Average Salary

### Requirement

Display the department or departments having the lowest average salary.

### Query

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) =
       (
           SELECT MIN(DEPT_AVG)
           FROM
           (
               SELECT AVG(SALARY) AS DEPT_AVG
               FROM EMP
               GROUP BY DEPT_ID
           ) AS DEPT_AVERAGES
       );
```

### Step 1: Innermost Query

```sql
SELECT AVG(SALARY) AS DEPT_AVG
FROM EMP
GROUP BY DEPT_ID;
```

Output:

| DEPT_AVG |
|---:|
| 34000 |
| 45500 |
| 25625 |
| 40000 |
| 18000 |
| 32000 |

### Step 2: Middle Query

```sql
SELECT MIN(DEPT_AVG)
FROM
(
    SELECT AVG(SALARY) AS DEPT_AVG
    FROM EMP
    GROUP BY DEPT_ID
) AS DEPT_AVERAGES;
```

Output:

| MIN(DEPT_AVG) |
|---:|
| 18000 |

### Step 3: Outer Query

The outer query finds departments whose average salary equals 18000.

### Final Output

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 25 | 18000 |

## 12. Use a Subquery to Find Departments with the Highest Total Salary

### Requirement

Display the department or departments whose total salary is the highest.

### Query

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) =
       (
           SELECT MAX(DEPT_TOTAL)
           FROM
           (
               SELECT SUM(SALARY) AS DEPT_TOTAL
               FROM EMP
               GROUP BY DEPT_ID
           ) AS DEPT_TOTALS
       );
```

### Step 1: Innermost Query

```sql
SELECT SUM(SALARY) AS DEPT_TOTAL
FROM EMP
GROUP BY DEPT_ID;
```

Output:

| DEPT_TOTAL |
|---:|
| 34000 |
| 273000 |
| 102500 |
| 120000 |
| 18000 |
| 128000 |

### Step 2: Middle Query

```sql
SELECT MAX(DEPT_TOTAL)
FROM
(
    SELECT SUM(SALARY) AS DEPT_TOTAL
    FROM EMP
    GROUP BY DEPT_ID
) AS DEPT_TOTALS;
```

Output:

| MAX(DEPT_TOTAL) |
|---:|
| 273000 |

### Step 3: Outer Query

The outer query finds departments whose total salary equals 273000.

### Final Output

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 22 | 273000 |

## 13. Use a Subquery to Find Departments with the Lowest Total Salary

### Requirement

Display departments whose total salary is the lowest.

### Query

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) =
       (
           SELECT MIN(DEPT_TOTAL)
           FROM
           (
               SELECT SUM(SALARY) AS DEPT_TOTAL
               FROM EMP
               GROUP BY DEPT_ID
           ) AS DEPT_TOTALS
       );
```

### Step 1: Innermost Query

```sql
SELECT SUM(SALARY) AS DEPT_TOTAL
FROM EMP
GROUP BY DEPT_ID;
```

Output:

| DEPT_TOTAL |
|---:|
| 34000 |
| 273000 |
| 102500 |
| 120000 |
| 18000 |
| 128000 |

### Step 2: Middle Query

```sql
SELECT MIN(DEPT_TOTAL)
FROM
(
    SELECT SUM(SALARY) AS DEPT_TOTAL
    FROM EMP
    GROUP BY DEPT_ID
) AS DEPT_TOTALS;
```

Output:

| MIN(DEPT_TOTAL) |
|---:|
| 18000 |

### Step 3: Outer Query

The outer query finds the department whose total salary equals 18000.

### Final Output

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 25 | 18000 |

## 14. Understand GROUP BY with Multiple Columns

`GROUP BY` can group records using more than one column.

For example:

```sql
SELECT DEPT_ID,
       JOB_ID,
       COUNT(*) AS EMP_COUNT,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID,
         JOB_ID
ORDER BY DEPT_ID,
         JOB_ID;
```

### Explanation

The query groups records using the combination of:

- `DEPT_ID`
- `JOB_ID`

Each unique combination forms a separate group.

For example, employees in department 22 with job ID `ST_CLERK` form one group.

Employees in department 22 with job ID `SA_REP` form another group.

### Output

| DEPT_ID | JOB_ID | EMP_COUNT | AVG_SALARY |
|---:|---|---:|---:|
| 21 | AD_PRES | 1 | 34000 |
| 22 | AD_VP | 1 | 45000 |
| 22 | MD_MAN | 1 | 39500 |
| 22 | MD_REP | 1 | 29500 |
| 22 | SA_REP | 1 | 45500 |
| 22 | ST_CLERK | 1 | 28500 |
| 22 | ST_MAN | 1 | 85000 |
| 23 | AD_ASST | 1 | 19500 |
| 23 | SA_MAN | 1 | 25000 |
| 23 | SA_REP | 1 | 46000 |
| 23 | ST_CLERK | 1 | 12000 |
| 24 | AD_VP | 1 | 55000 |
| 24 | SA_REP | 1 | 12000 |
| 24 | ST_CLERK | 1 | 53000 |
| 25 | IT_PROG | 1 | 18000 |
| 110 | AC_ACCOUNT | 1 | 9500 |
| 110 | AC_MGR | 1 | 29500 |
| 110 | IT_PROG | 1 | 36000 |
| 110 | ST_CLERK | 1 | 53000 |

### Important Concept

When multiple columns are used in GROUP BY, MySQL creates groups based on the unique combination of all those columns.

A subquery can also be used to compare these grouped results with aggregate values calculated separately.

## 15. Use a Subquery with Multiple-Column Grouping

### Requirement

Display department and job combinations whose average salary is greater than the overall average salary.

### Query

```sql
SELECT DEPT_ID,
       JOB_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID,
         JOB_ID
HAVING AVG(SALARY) >
       (
           SELECT AVG(SALARY)
           FROM EMP
       )
ORDER BY DEPT_ID,
         JOB_ID;
```

### Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Outer Query

The outer query groups records using both department ID and job ID.

Since each combination in the current EMP records contains one employee, its group average is that employee's salary.

### Final Output

| DEPT_ID | JOB_ID | AVG_SALARY |
|---:|---|---:|
| 22 | AD_VP | 45000 |
| 22 | MD_MAN | 39500 |
| 22 | SA_REP | 45500 |
| 22 | ST_MAN | 85000 |
| 23 | SA_REP | 46000 |
| 24 | AD_VP | 55000 |
| 24 | ST_CLERK | 53000 |
| 110 | IT_PROG | 36000 |
| 110 | ST_CLERK | 53000 |

## 16. Difference Between Aggregate Subqueries and Grouped Subqueries

These concepts are related but not identical.

### Aggregate Subquery Without GROUP BY

```sql
SELECT AVG(SALARY)
FROM EMP;
```

This calculates one overall average.

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Aggregate Subquery with GROUP BY

```sql
SELECT DEPT_ID,
       AVG(SALARY)
FROM EMP
GROUP BY DEPT_ID;
```

This calculates one average for each populated department.

Output:

| DEPT_ID | AVG(SALARY) |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 23 | 25625 |
| 24 | 40000 |
| 25 | 18000 |
| 110 | 32000 |

### Comparison

| Aggregate Subquery Without GROUP BY | Aggregate Subquery With GROUP BY |
|---|---|
| Calculates an overall aggregate | Calculates aggregates for each group |
| Normally returns one row for an aggregate without grouping | Can return multiple rows |
| Useful for scalar comparisons | Useful for group-wise comparisons |
| Example: overall average salary | Example: department-wise average salary |

## 17. Important Rules and Observations

1. `GROUP BY` creates groups using one or more columns.
2. Aggregate functions calculate values for groups or result sets.
3. A subquery can return one value or multiple rows depending on its structure.
4. A scalar aggregate subquery without GROUP BY generally returns one row for aggregate functions such as `AVG`, `SUM`, `MIN`, `MAX` and `COUNT`.
5. A grouped aggregate subquery can return multiple rows.
6. Use `IN`, `ANY` or `ALL` when the comparison needs to handle multiple returned values.
7. Use `EXISTS` when the requirement is to check whether matching records exist.
8. Use a derived table when one aggregate calculation needs to be performed on the result of another grouped aggregate calculation.
9. Use `HAVING` to filter grouped results.
10. Use `WHERE` to filter individual rows before grouping.
11. Use table aliases to make correlated subqueries easier to understand.
12. Use `ORDER BY` when the output must appear in a particular order.

## 18. Common Mistakes

### Mistake 1: Using an Aggregate Function Directly in WHERE

Incorrect:

```sql
SELECT DEPT_ID,
       AVG(SALARY)
FROM EMP
WHERE AVG(SALARY) > 30000
GROUP BY DEPT_ID;
```

WHERE filters individual rows. It cannot directly filter grouped aggregate values.

Correct:

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) > 30000;
```

### Mistake 2: Forgetting GROUP BY

Incorrect for department-wise averages:

```sql
SELECT DEPT_ID,
       AVG(SALARY)
FROM EMP;
```

With `ONLY_FULL_GROUP_BY` enabled, this query is invalid because DEPT_ID is not grouped or aggregated.

Correct:

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID;
```

### Mistake 3: Using a Multi-Row Subquery with an Ordinary Equality Operator

A grouped subquery can return multiple values.

Incorrect:

```sql
SELECT DEPT_ID,
       AVG(SALARY)
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) >
       (
           SELECT AVG(SALARY)
           FROM EMP
           GROUP BY DEPT_ID
       );
```

The inner query returns multiple department averages. It cannot be used as a scalar value with ordinary `>`.

Use an appropriate operator such as `ANY` or `ALL`, or use a scalar subquery that returns one value.

### Mistake 4: Nesting Aggregate Functions at the Same Query Level

Incorrect:

```sql
SELECT MAX(AVG(SALARY))
FROM EMP
GROUP BY DEPT_ID;
```

MySQL does not allow this direct nesting of aggregate functions at the same query level.

Correct:

```sql
SELECT MAX(DEPT_AVG)
FROM
(
    SELECT AVG(SALARY) AS DEPT_AVG
    FROM EMP
    GROUP BY DEPT_ID
) AS DEPT_AVERAGES;
```

The derived table calculates department averages first. The outer query then calculates the maximum of those averages.

### Mistake 5: Forgetting a Derived Table Alias

Incorrect:

```sql
SELECT MAX(DEPT_AVG)
FROM
(
    SELECT AVG(SALARY) AS DEPT_AVG
    FROM EMP
    GROUP BY DEPT_ID
);
```

MySQL requires a derived table to have an alias.

Correct:

```sql
SELECT MAX(DEPT_AVG)
FROM
(
    SELECT AVG(SALARY) AS DEPT_AVG
    FROM EMP
    GROUP BY DEPT_ID
) AS DEPT_AVERAGES;
```

### Mistake 6: Confusing Overall Average with Department Average

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Calculates the average across all employees.

```sql
SELECT DEPT_ID,
       AVG(SALARY)
FROM EMP
GROUP BY DEPT_ID;
```

Calculates the average separately for each populated department.

These queries answer different requirements.

## 19. Performance Considerations

When working with subqueries and aggregate functions:

1. Avoid unnecessary nested queries.
2. Use the simplest query structure that clearly answers the requirement.
3. Use indexes on relevant filtering and joining columns where appropriate.
4. Remember that grouping and aggregation may require MySQL to process many rows.
5. Avoid repeatedly calculating complex grouped results when a derived table or CTE would make the query clearer.
6. Check execution plans using EXPLAIN.
7. Compare alternative query forms when working with large datasets.

### EXPLAIN Example

```sql
EXPLAIN
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) >
       (
           SELECT AVG(SALARY)
           FROM EMP
       );
```

EXPLAIN displays the execution plan selected by MySQL.

It can help examine how the tables are accessed and how the query is expected to execute.

## 20. Practice Questions

Use only the established EMP, DEPT and J_GRADE tables and their original records.

### Basic Level

1. Calculate the total salary of every department.
2. Calculate the average salary of every department.
3. Find the department with the highest average salary using a subquery.
4. Find the department with the lowest average salary using a subquery.
5. Find departments whose average salary is greater than the overall average salary.
6. Find departments whose total salary is greater than department 21's total salary.
7. Find departments whose maximum salary is greater than the overall average salary.
8. Find departments whose minimum salary is less than the overall average salary.

### Intermediate Level

9. Find departments having more employees than the average employee count per populated department.
10. Find departments whose average salary is greater than department 23's average salary.
11. Find departments whose total salary is the highest.
12. Find departments whose total salary is the lowest.
13. Find departments whose employee count is greater than department 21's employee count.
14. Display employees whose salary is greater than their own department's average salary.
15. Group records using DEPT_ID and JOB_ID and calculate the average salary for each group.
16. Display department and job combinations whose average salary is greater than the overall average salary.

### Advanced Level

17. Calculate the maximum department average using a derived table.
18. Calculate the minimum department average using a derived table.
19. Calculate the average employee count per populated department using nested subqueries.
20. Compare department-wise totals with the overall employee average.
21. Use a correlated aggregate subquery to find employees earning less than their own department's average.
22. Compare grouped results using ANY and ALL.
23. Use EXISTS with a grouped outer query to check whether matching department records exist.
24. Use EXPLAIN to inspect a query containing GROUP BY, HAVING and a subquery.

### Conceptual and Interview Questions

25. What is the purpose of GROUP BY?
26. What are aggregate functions?
27. What is the difference between an aggregate query with GROUP BY and one without GROUP BY?
28. Can a subquery return multiple grouped aggregate values?
29. Why is a derived table required when calculating the maximum of grouped averages?
30. What is the difference between WHERE and HAVING?
31. Can a correlated subquery use an aggregate function?
32. What happens when a scalar subquery returns more than one row?
33. Why is an alias required for a derived table in MySQL?
34. How can indexes help queries involving filtering and grouping?
35. How can EXPLAIN help analyze aggregate subqueries?

## 21. Summary

Subqueries can be combined with `GROUP BY` and aggregate functions to perform calculations at different levels.

Important concepts:

- `GROUP BY` creates groups.
- `COUNT()` calculates the number of records in each group.
- `SUM()` calculates group totals.
- `AVG()` calculates group averages.
- `MIN()` and `MAX()` find the minimum and maximum values.
- Scalar aggregate subqueries can provide one comparison value.
- Grouped aggregate subqueries can provide multiple comparison values.
- Correlated aggregate subqueries can calculate values based on the current outer row.
- Derived tables allow one grouped aggregate result to be processed by another aggregate function.
- `HAVING` filters grouped results.

**Main concept:** Combining subqueries, GROUP BY and aggregate functions allows SQL to calculate, compare and filter data at multiple levels of aggregation.
