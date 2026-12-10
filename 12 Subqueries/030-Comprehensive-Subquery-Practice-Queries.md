# 12.30 Comprehensive Subquery Practice Queries in MySQL

## 1. Introduction

This document provides practical SQL questions and complete solutions covering the subquery concepts explained throughout this folder.

The purpose is to strengthen your understanding of:

- Writing subqueries from scratch.
- Identifying inner and outer queries.
- Understanding how inner-query results are used.
- Choosing the correct subquery operator.
- Working with single-row and multiple-row subqueries.
- Writing correlated and non-correlated subqueries.
- Using IN, NOT IN, EXISTS, NOT EXISTS, ANY, ALL and SOME.
- Writing nested and multi-level subqueries.
- Using subqueries with SELECT, FROM, WHERE, HAVING, CASE, UPDATE and DELETE.
- Understanding NULL-related behavior.
- Comparing subqueries with JOINs and CTEs.
- Reading query results and checking correctness.

All examples use only the established practice tables:

1. EMP
2. DEPT
3. J_GRADE

No additional practice tables or invented records are used.

## 2. Tables Used for Practice

### 2.1 EMP Table

Columns:

| Column | Description |
|---|---|
| EMP_ID | Employee ID |
| F_NAME | First name |
| L_NAME | Last name |
| EMAIL | Email address |
| PHONE_NUMBER | Phone number |
| HIRE_DATE | Employee hiring date |
| JOB_ID | Job identifier |
| SALARY | Employee salary |
| COMMISSION_PCT | Commission percentage |
| MANAGER_ID | Manager ID |
| DEPT_ID | Department ID |

### 2.2 DEPT Table

Columns:

| Column | Description |
|---|---|
| DEPT_ID | Department ID |
| DEPT_NAME | Department name |
| MANAGER_ID | Department manager ID |
| LOC_ID | Location ID |

### 2.3 J_GRADE Table

Columns:

| Column | Description |
|---|---|
| GRADE | Salary grade |
| LOW_SAL | Minimum salary for the grade |
| HIGH_SAL | Maximum salary for the grade |

## 3. Important Reference Results

Before solving the practice questions, understand these existing values.

### 3.1 Overall EMP Details

```sql
SELECT COUNT(*) AS TOTAL_EMPLOYEES,
       SUM(SALARY) AS TOTAL_SALARY,
       AVG(SALARY) AS AVG_SALARY
FROM EMP;
```

Output:

| TOTAL_EMPLOYEES | TOTAL_SALARY | AVG_SALARY |
|---:|---:|---:|
| 19 | 675500 | 35552.6316 |

### 3.2 Department-Wise Salary Details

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

Output:

| DEPT_ID | EMP_COUNT | TOTAL_SALARY | AVG_SALARY | MIN_SALARY | MAX_SALARY |
|---:|---:|---:|---:|---:|---:|
| 21 | 1 | 34000 | 34000 | 34000 | 34000 |
| 22 | 6 | 273000 | 45500 | 28500 | 85000 |
| 23 | 4 | 102500 | 25625 | 12000 | 46000 |
| 24 | 3 | 120000 | 40000 | 12000 | 55000 |
| 25 | 1 | 18000 | 18000 | 18000 | 18000 |
| 110 | 4 | 128000 | 32000 | 9500 | 53000 |

### 3.3 Departments Without Employees

The DEPT table contains departments 20, 26 and 190 that have no matching employees in EMP.

These values will be useful in NOT EXISTS and NOT IN examples.

## 4. Single-Row Subquery Practice

### Question 1: Display employees earning more than the overall average salary.

**Concept:** Single-row subquery using AVG().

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

**Inner Query:**

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

**Outer Query Logic:**

The outer query retrieves employees whose salary is greater than 35552.6316.

**Final Output:**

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

**Total rows:** 9.

### Question 2: Display employees earning less than the overall average salary.

**Concept:** Single-row subquery using AVG().

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY <
(
    SELECT AVG(SALARY)
    FROM EMP
)
ORDER BY EMP_ID;
```

The inner query returns 35552.6316.

The outer query retrieves employees earning less than this value.

**Final Output:**

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 1 | Akash | 34000 |
| 5 | John | 18000 |
| 8 | Andy | 28500 |
| 9 | Daniel | 12000 |
| 12 | Madavan | 25000 |
| 15 | Savitha | 12000 |
| 16 | Mrudul | 19500 |
| 18 | Janardhan | 29500 |
| 19 | Sardhar | 29500 |
| 20 | Jinnath | 9500 |

**Total rows:** 10.

### Question 3: Display employees earning the highest salary in the entire EMP table.

**Concept:** Single-row subquery using MAX().

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY =
(
    SELECT MAX(SALARY)
    FROM EMP
);
```

**Inner Query:**

```sql
SELECT MAX(SALARY)
FROM EMP;
```

Output:

| MAX(SALARY) |
|---:|
| 85000 |

**Final Output:**

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 7 | Shashi | 85000 |

### Question 4: Display employees earning the minimum salary in the entire EMP table.

**Concept:** Single-row subquery using MIN().

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY =
(
    SELECT MIN(SALARY)
    FROM EMP
);
```

The inner query returns 9500.

**Final Output:**

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 20 | Jinnath | 9500 |

## 5. Multiple-Row Subquery Practice

### Question 5: Display employees working in departments where at least one employee earns more than 50000.

**Concept:** IN with a multiple-row subquery.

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

**Inner Query:**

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

The inner query returns four rows, including a duplicate department ID.

The matching department IDs are 22, 24 and 110.

**Final Output:**

| EMP_ID | F_NAME | DEPT_ID |
|---:|---|---:|
| 2 | Prabhakaran | 22 |
| 3 | DEEP | 24 |
| 4 | Ashwin | 110 |
| 7 | Shashi | 22 |
| 8 | Andy | 22 |
| 9 | Daniel | 23 |
| 10 | Adam | 110 |
| 11 | Meghana | 24 |
| 12 | Madavan | 23 |
| 13 | Braven | 22 |
| 14 | Mamatha | 23 |
| 15 | Savitha | 24 |
| 16 | Mrudul | 23 |
| 17 | Pankaj | 22 |
| 18 | Janardhan | 22 |
| 19 | Sardhar | 110 |
| 20 | Jinnath | 110 |

**Important:** Department 23 also appears in the final result because this query retrieves employees from departments 22, 24 and 110 only if the inner query returns those IDs. The actual matching departments are 22, 24 and 110, so the correct final output is:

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

**Total rows:** 13.

### Question 6: Display departments that do not have employees.

**Concept:** NOT IN with a subquery.

```sql
SELECT DEPT_ID,
       DEPT_NAME
FROM DEPT
WHERE DEPT_ID NOT IN
(
    SELECT DEPT_ID
    FROM EMP
)
ORDER BY DEPT_ID;
```

**Inner Query:**

```sql
SELECT DEPT_ID
FROM EMP;
```

The inner query returns department IDs that are present in EMP.

**Outer Query Logic:**

The outer query retrieves departments whose IDs do not appear in the inner result.

**Final Output:**

| DEPT_ID | DEPT_NAME |
|---:|---|
| 20 | Admin |
| 26 | Admin |
| 190 | Contracting |

**Important:** If the inner query can return NULL, NOT IN may produce unexpected results. Check NULL values or consider NOT EXISTS when appropriate.

### Question 7: Display employees earning more than at least one employee in department 23.

**Concept:** ANY.

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY > ANY
(
    SELECT SALARY
    FROM EMP
    WHERE DEPT_ID = 23
)
ORDER BY EMP_ID;
```

**Inner Query Output:**

| SALARY |
|---:|
| 12000 |
| 25000 |
| 46000 |
| 19500 |

The minimum salary is 12000.

`> ANY` means greater than at least one value in the returned set.

Therefore, the outer condition is equivalent to:

```sql
WHERE SALARY > 12000
```

**Final Output:**

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 1 | Akash | 34000 |
| 2 | Prabhakaran | 45000 |
| 3 | DEEP | 55000 |
| 4 | Ashwin | 36000 |
| 5 | John | 18000 |
| 7 | Shashi | 85000 |
| 8 | Andy | 28500 |
| 10 | Adam | 53000 |
| 11 | Meghana | 53000 |
| 12 | Madavan | 25000 |
| 13 | Braven | 45500 |
| 14 | Mamatha | 46000 |
| 16 | Mrudul | 19500 |
| 17 | Pankaj | 39500 |
| 18 | Janardhan | 29500 |
| 19 | Sardhar | 29500 |

**Total rows:** 16.

### Question 8: Display employees earning more than every employee in department 23.

**Concept:** ALL.

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY > ALL
(
    SELECT SALARY
    FROM EMP
    WHERE DEPT_ID = 23
)
ORDER BY EMP_ID;
```

The maximum salary in department 23 is 46000.

`> ALL` means greater than every value returned by the inner query.

Therefore, the outer condition is equivalent to:

```sql
WHERE SALARY > 46000
```

**Final Output:**

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 3 | DEEP | 55000 |
| 7 | Shashi | 85000 |
| 10 | Adam | 53000 |
| 11 | Meghana | 53000 |

**Total rows:** 4.

## 6. Correlated Subquery Practice

### Question 9: Display employees earning more than their own department's average salary.

**Concept:** Correlated subquery using AVG().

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

**Inner Query:**

```sql
SELECT AVG(X.SALARY)
FROM EMP X
WHERE X.DEPT_ID = E.DEPT_ID;
```

The inner query uses `E.DEPT_ID` from the outer query.

It calculates the average salary for the department of the current outer employee.

**Department Average Reference:**

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 23 | 25625 |
| 24 | 40000 |
| 25 | 18000 |
| 110 | 32000 |

**Final Output:**

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 3 | DEEP | 24 | 55000 |
| 7 | Shashi | 22 | 85000 |
| 10 | Adam | 110 | 53000 |
| 11 | Meghana | 24 | 53000 |
| 14 | Mamatha | 23 | 46000 |

### Question 10: Display the highest-paid employee from each department.

**Concept:** Correlated subquery using MAX().

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       E.SALARY
FROM EMP E
WHERE E.SALARY =
(
    SELECT MAX(X.SALARY)
    FROM EMP X
    WHERE X.DEPT_ID = E.DEPT_ID
)
ORDER BY E.DEPT_ID;
```

The inner query calculates the maximum salary for the current employee's department.

**Final Output:**

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 1 | Akash | 21 | 34000 |
| 7 | Shashi | 22 | 85000 |
| 14 | Mamatha | 23 | 46000 |
| 3 | DEEP | 24 | 55000 |
| 5 | John | 25 | 18000 |
| 10 | Adam | 110 | 53000 |

### Question 11: Display departments that have at least one employee.

**Concept:** Correlated EXISTS.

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

The inner query checks whether an employee exists for the current department.

**Final Output:**

| DEPT_ID | DEPT_NAME |
|---:|---|
| 21 | Marketing |
| 22 | Shipping |
| 23 | IT |
| 24 | Sales |
| 25 | Executive |
| 110 | Acc |

### Question 12: Display departments that do not have employees.

**Concept:** Correlated NOT EXISTS.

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

The inner query checks whether an employee exists for each department.

NOT EXISTS returns departments for which no matching employee is found.

**Final Output:**

| DEPT_ID | DEPT_NAME |
|---:|---|
| 20 | Admin |
| 26 | Admin |
| 190 | Contracting |

## 7. Nested and Multi-Level Subquery Practice

### Question 13: Display employees working in the department named Shipping.

**Concept:** Nested subquery.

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

**Inner Query:**

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_NAME = 'Shipping';
```

Output:

| DEPT_ID |
|---:|
| 22 |

**Outer Query:**

The outer query retrieves employees whose DEPT_ID is 22.

**Final Output:**

| EMP_ID | F_NAME | DEPT_ID |
|---:|---|---:|
| 2 | Prabhakaran | 22 |
| 7 | Shashi | 22 |
| 8 | Andy | 22 |
| 13 | Braven | 22 |
| 17 | Pankaj | 22 |
| 18 | Janardhan | 22 |

### Question 14: Display employees working in departments where the average salary is greater than the overall average salary.

**Concept:** Nested subqueries with grouped results.

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID,
       SALARY
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM EMP
    GROUP BY DEPT_ID
    HAVING AVG(SALARY) >
    (
        SELECT AVG(SALARY)
        FROM EMP
    )
)
ORDER BY EMP_ID;
```

**Innermost Query:**

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

**Middle Query:**

```sql
SELECT DEPT_ID
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) > 35552.6316;
```

Output:

| DEPT_ID |
|---:|
| 22 |
| 24 |

**Outer Query:**

The outer query retrieves all employees belonging to departments 22 and 24.

**Final Output:**

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 2 | Prabhakaran | 22 | 45000 |
| 3 | DEEP | 24 | 55000 |
| 7 | Shashi | 22 | 85000 |
| 8 | Andy | 22 | 28500 |
| 11 | Meghana | 24 | 53000 |
| 13 | Braven | 22 | 45500 |
| 15 | Savitha | 24 | 12000 |
| 17 | Pankaj | 22 | 39500 |
| 18 | Janardhan | 22 | 29500 |

**Total rows:** 9.

### Question 15: Display departments having more than three employees.

**Concept:** Correlated subquery with COUNT().

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME
FROM DEPT D
WHERE
(
    SELECT COUNT(*)
    FROM EMP E
    WHERE E.DEPT_ID = D.DEPT_ID
) > 3
ORDER BY D.DEPT_ID;
```

The inner query counts employees for the current department.

**Final Output:**

| DEPT_ID | DEPT_NAME |
|---:|---|
| 22 | Shipping |
| 23 | IT |
| 110 | Acc |

### Question 16: Display employees working in departments having more than three employees.

**Concept:** Nested subquery using COUNT() and IN.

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

The inner query returns department IDs 22, 23 and 110.

**Final Output:**

| EMP_ID | F_NAME | DEPT_ID |
|---:|---|---:|
| 2 | Prabhakaran | 22 |
| 4 | Ashwin | 110 |
| 7 | Shashi | 22 |
| 8 | Andy | 22 |
| 9 | Daniel | 23 |
| 10 | Adam | 110 |
| 12 | Madavan | 23 |
| 13 | Braven | 22 |
| 14 | Mamatha | 23 |
| 16 | Mrudul | 23 |
| 17 | Pankaj | 22 |
| 18 | Janardhan | 22 |
| 19 | Sardhar | 110 |
| 20 | Jinnath | 110 |

**Total rows:** 14.

## 8. Multiple-Column Subquery Practice

### Question 17: Display employees whose department and job combination matches a combination found among employees earning more than 50000.

**Concept:** Multiple-column subquery using IN.

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID,
       JOB_ID,
       SALARY
FROM EMP
WHERE (DEPT_ID, JOB_ID) IN
(
    SELECT DEPT_ID,
           JOB_ID
    FROM EMP
    WHERE SALARY > 50000
)
ORDER BY EMP_ID;
```

**Inner Query:**

```sql
SELECT DEPT_ID,
       JOB_ID
FROM EMP
WHERE SALARY > 50000;
```

Output:

| DEPT_ID | JOB_ID |
|---:|---|
| 24 | AD_VP |
| 22 | ST_MAN |
| 110 | ST_CLERK |
| 24 | ST_CLERK |

**Outer Query Logic:**

The outer query compares both DEPT_ID and JOB_ID.

Both values must match a pair returned by the inner query.

**Final Output:**

| EMP_ID | F_NAME | DEPT_ID | JOB_ID | SALARY |
|---:|---|---:|---|---:|
| 3 | DEEP | 24 | AD_VP | 55000 |
| 7 | Shashi | 22 | ST_MAN | 85000 |
| 10 | Adam | 110 | ST_CLERK | 53000 |
| 11 | Meghana | 24 | ST_CLERK | 53000 |

**Important:** Multiple-column IN compares complete combinations. Matching only one column is not sufficient.

## 9. Subquery with HAVING

### Question 18: Display departments whose average salary is greater than the overall average salary.

**Concept:** Subquery inside HAVING.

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

The inner query calculates the overall average salary.

The outer query groups employees department-wise and compares each department's average against the overall average.

**Final Output:**

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 22 | 45500 |
| 24 | 40000 |

### Question 19: Display departments whose employee count is greater than the employee count of department 21.

**Concept:** Subquery inside HAVING.

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMP_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) >
(
    SELECT COUNT(*)
    FROM EMP
    WHERE DEPT_ID = 21
)
ORDER BY DEPT_ID;
```

The inner query returns 1.

The outer query retrieves departments having more than one employee.

**Final Output:**

| DEPT_ID | EMP_COUNT |
|---:|---:|
| 22 | 6 |
| 23 | 4 |
| 24 | 3 |
| 110 | 4 |

## 10. Subquery in the SELECT Clause

### Question 20: Display each employee's salary along with the overall average salary.

**Concept:** Scalar subquery in SELECT.

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY,
       (
           SELECT AVG(SALARY)
           FROM EMP
       ) AS OVERALL_AVG_SALARY
FROM EMP
ORDER BY EMP_ID;
```

The subquery returns one value: 35552.6316.

That value is displayed alongside each employee's details.

**Output Structure:**

| EMP_ID | F_NAME | SALARY | OVERALL_AVG_SALARY |
|---:|---|---:|---:|
| 1 | Akash | 34000 | 35552.6316 |
| 2 | Prabhakaran | 45000 | 35552.6316 |
| 3 | DEEP | 55000 | 35552.6316 |
| 4 | Ashwin | 36000 | 35552.6316 |
| 5 | John | 18000 | 35552.6316 |
| ... | ... | ... | ... |
| 20 | Jinnath | 9500 | 35552.6316 |

The query returns all 19 employees.

## 11. Subquery in the FROM Clause

### Question 21: Display department-wise average salaries using a derived table.

**Concept:** Derived table.

```sql
SELECT D.DEPT_ID,
       D.AVG_SALARY
FROM
(
    SELECT DEPT_ID,
           AVG(SALARY) AS AVG_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) D
ORDER BY D.DEPT_ID;
```

**Inner Query:**

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID;
```

The inner query calculates department-wise average salaries.

The outer query reads the derived result using alias D.

**Final Output:**

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 23 | 25625 |
| 24 | 40000 |
| 25 | 18000 |
| 110 | 32000 |

### Question 22: Display departments having an average salary greater than 30000 using a derived table.

```sql
SELECT D.DEPT_ID,
       D.AVG_SALARY
FROM
(
    SELECT DEPT_ID,
           AVG(SALARY) AS AVG_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) D
WHERE D.AVG_SALARY > 30000
ORDER BY D.DEPT_ID;
```

**Final Output:**

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 24 | 40000 |
| 110 | 32000 |

## 12. Subquery with CASE

### Question 23: Classify employees according to whether their salary is above or below the overall average.

**Concept:** Subquery inside CASE.

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY,
       CASE
           WHEN SALARY >
           (
               SELECT AVG(SALARY)
               FROM EMP
           )
           THEN 'ABOVE AVERAGE'

           WHEN SALARY <
           (
               SELECT AVG(SALARY)
               FROM EMP
           )
           THEN 'BELOW AVERAGE'

           ELSE 'EQUAL TO AVERAGE'
       END AS SALARY_STATUS
FROM EMP
ORDER BY EMP_ID;
```

The subquery calculates the overall average salary.

CASE compares each employee's salary with that average.

**Output Structure:**

| EMP_ID | F_NAME | SALARY | SALARY_STATUS |
|---:|---|---:|---|
| 1 | Akash | 34000 | BELOW AVERAGE |
| 2 | Prabhakaran | 45000 | ABOVE AVERAGE |
| 3 | DEEP | 55000 | ABOVE AVERAGE |
| 4 | Ashwin | 36000 | ABOVE AVERAGE |
| 5 | John | 18000 | BELOW AVERAGE |
| ... | ... | ... | ... |

All 19 employees are returned.

No employee has a salary exactly equal to the overall average.

## 13. Subquery with J_GRADE

### Question 24: Display employees whose salary falls within the H grade salary range.

**Concept:** Subqueries using BETWEEN and a scalar result from J_GRADE.

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY BETWEEN
(
    SELECT LOW_SAL
    FROM J_GRADE
    WHERE GRADE = 'H'
)
AND
(
    SELECT HIGH_SAL
    FROM J_GRADE
    WHERE GRADE = 'H'
)
ORDER BY EMP_ID;
```

**First Inner Query:**

```sql
SELECT LOW_SAL
FROM J_GRADE
WHERE GRADE = 'H';
```

Output:

| LOW_SAL |
|---:|
| 35001 |

**Second Inner Query:**

```sql
SELECT HIGH_SAL
FROM J_GRADE
WHERE GRADE = 'H';
```

Output:

| HIGH_SAL |
|---:|
| 89000 |

The outer query retrieves employees whose salaries are between 35001 and 89000, including both boundaries.

**Final Output:**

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

**Total rows:** 9.

## 14. Subquery vs JOIN Practice

### Question 25: Display employees working in departments named IT or Shipping using a subquery.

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

### Equivalent JOIN Query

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

Both queries return the same employees for these tables.

**Final Output:**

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

**Total rows:** 13.

### Important Comparison

| Subquery | JOIN |
|---|---|
| Uses a nested SELECT to identify matching department IDs | Directly combines EMP and DEPT |
| IN checks membership in the inner result | INNER JOIN matches rows using a condition |
| Does not multiply outer rows because of duplicate values in the IN result | Can produce duplicate rows when the joined side has multiple matches |
| Useful for expressing membership requirements | Useful when columns from both tables are needed |

Neither approach is automatically faster in every situation.

## 15. Subquery with CTE

### Question 26: Display employees earning more than their department's average salary using a CTE.

**Concept:** CTE with grouped results.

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

**CTE Logic:**

The CTE calculates one average salary for each department.

The outer query joins the CTE result with EMP and compares each employee's salary with the department average.

**Final Output:**

| EMP_ID | F_NAME | DEPT_ID | SALARY | AVG_SALARY |
|---:|---|---:|---:|---:|
| 3 | DEEP | 24 | 55000 | 40000 |
| 7 | Shashi | 22 | 85000 | 45500 |
| 10 | Adam | 110 | 53000 | 32000 |
| 11 | Meghana | 24 | 53000 | 40000 |
| 14 | Mamatha | 23 | 46000 | 25625 |

## 16. UPDATE with Subquery

### Question 27: Increase the salary of employees working in department 22 by 1000.

**Concept:** UPDATE with a subquery identifying department employees.

```sql
UPDATE EMP
SET SALARY = SALARY + 1000
WHERE EMP_ID IN
(
    SELECT EMP_ID
    FROM
    (
        SELECT EMP_ID
        FROM EMP
        WHERE DEPT_ID = 22
    ) AS DEPARTMENT_EMPLOYEES
);
```

**Explanation:**

1. The innermost query identifies employee IDs in department 22.
2. The derived table provides those IDs to the outer UPDATE.
3. The UPDATE increases the salary of matching employees by 1000.

**Important:** This statement changes data. Run it only on a practice copy when you intend to modify the records.

The original EMP salary values used in the other examples must remain unchanged for their expected outputs.

## 17. DELETE with Subquery

### Question 28: Identify employees whose salary is below the overall average salary.

**Concept:** Subquery used to identify rows for a DELETE condition.

First, use SELECT to inspect the rows:

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY <
(
    SELECT AVG(SALARY)
    FROM EMP
)
ORDER BY EMP_ID;
```

The SELECT returns 10 employees.

If a DELETE operation is intentionally required on a separate practice copy, the corresponding statement is:

```sql
DELETE FROM EMP
WHERE SALARY <
(
    SELECT AVG_SALARY
    FROM
    (
        SELECT AVG(SALARY) AS AVG_SALARY
        FROM EMP
    ) AS SALARY_AVERAGE
);
```

**Important:**

- DELETE permanently removes matching rows unless the transaction is rolled back.
- Inspect the SELECT result before executing DELETE.
- Use a transaction or a separate practice copy.
- The derived table is used to avoid the MySQL same-target-table restriction that can affect some DELETE subqueries.

## 18. NULL-Related Subquery Practice

### Question 29: Display departments that have no matching employees using NOT EXISTS.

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

**Output:**

| DEPT_ID | DEPT_NAME |
|---:|---|
| 20 | Admin |
| 26 | Admin |
| 190 | Contracting |

### Question 30: Display employees whose department ID is not NULL.

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID
FROM EMP
WHERE DEPT_ID IS NOT NULL
ORDER BY EMP_ID;
```

The established EMP records have department IDs for all 19 employees.

**Output:** All 19 employees.

### Important NULL Reminder

NULL is not equal to zero, an empty string or another NULL.

When a subquery returns NULL, comparisons using IN, NOT IN, ANY or ALL can produce UNKNOWN in situations where a normal TRUE or FALSE result might be expected.

Use IS NULL, IS NOT NULL and NOT EXISTS according to the actual requirement.

## 19. Additional Practice Questions

Try solving these questions independently before looking at the earlier solutions.

### Beginner Level

1. Display employees earning more than the minimum salary in EMP.
2. Display employees earning less than the maximum salary in EMP.
3. Display employees working in the department named IT.
4. Display employees working in the department named Sales.
5. Display employees working in departments 22 and 23 using IN.
6. Display departments that do not have employees.
7. Display employees whose salary is greater than 40000 using a scalar subquery.
8. Display employees whose salary is equal to the highest salary in EMP.

### Intermediate Level

9. Display employees earning more than their department's average salary.
10. Display employees earning less than their department's average salary.
11. Display the minimum-paid employee from each department.
12. Display the maximum-paid employee from each department.
13. Display departments having more than two employees.
14. Display employees working in departments having more than three employees.
15. Display departments whose average salary is greater than 30000.
16. Display employees earning more than at least one employee in department 24.
17. Display employees earning more than every employee in department 22.
18. Display departments having employees earning more than 50000.

### Advanced Level

19. Display employees whose salary is greater than the average salary of departments having more than three employees.
20. Display employees whose department and job combination matches a combination found among employees earning more than 40000.
21. Display departments whose average salary is greater than the overall average and whose employee count is greater than two.
22. Display employees whose salary is above their department average and above the overall average.
23. Display employees working in departments that have at least one employee earning more than the overall average.
24. Display departments where the minimum salary is lower than the overall average.
25. Display employees whose salary is within the salary range of grade H.
26. Display department-wise employee counts using a derived table.
27. Rewrite a correlated subquery using a grouped derived table.
28. Rewrite an IN subquery using an equivalent JOIN.
29. Rewrite a NOT IN query using NOT EXISTS.
30. Compare the execution plans of a correlated subquery and a JOIN-based alternative using EXPLAIN.

## 20. Important Answers for Self-Checking

Use these expected results to verify your solutions.

| Question | Expected result |
|---|---|
| Employees above overall average | 9 employees |
| Employees below overall average | 10 employees |
| Highest salary | 85000 |
| Lowest salary | 9500 |
| Departments without employees | 20, 26, 190 |
| Employees above ANY salary in department 23 | 16 employees |
| Employees above ALL salaries in department 23 | 4 employees |
| Employees above their department average | 5 employees |
| Highest-paid employee per department | 6 employees |
| Departments having employees | 21, 22, 23, 24, 25, 110 |
| Departments having more than three employees | 22, 23, 110 |
| Departments with average salary above overall average | 22, 24 |
| Employees in departments named IT or Shipping | 13 employees |
| Employees matching the multiple-column subquery | 4 employees |
| Employees within grade H salary range | 9 employees |

## 21. Common Mistakes to Avoid

1. Using `=` when the inner query returns multiple rows.
2. Using IN when the requirement needs a single scalar comparison without understanding the difference.
3. Forgetting the correlation condition in a correlated subquery.
4. Confusing `> ANY` with `> ALL`.
5. Forgetting that `> ANY` means greater than at least one returned value.
6. Forgetting that `> ALL` means greater than every returned value.
7. Ignoring NULL behavior in NOT IN.
8. Using a non-correlated subquery when the requirement needs a comparison with each outer row.
9. Forgetting to give a derived table an alias.
10. Using columns that are not present in the established tables.
11. Rewriting an IN subquery as a JOIN without checking for duplicate rows.
12. Executing UPDATE or DELETE before checking the affected records with SELECT.
13. Assuming that every subquery is physically executed in the order suggested by its logical explanation.
14. Assuming that a JOIN is always faster than a subquery.

## 22. Final Revision: Subquery Types

| Subquery type | Main purpose | Common example |
|---|---|---|
| Single-row | Returns one value | `=`, `>`, `<`, `AVG()`, `MAX()` |
| Multiple-row | Returns multiple values | `IN`, `ANY`, `ALL`, `SOME` |
| Multiple-column | Returns multiple columns | `(DEPT_ID, JOB_ID) IN (...)` |
| Non-correlated | Independent of outer query | Overall average salary |
| Correlated | Depends on outer-query values | Employee salary compared with department average |
| Nested | One subquery inside another | Department ID obtained from DEPT |
| Multi-level nested | Multiple levels of subqueries | Nested department and salary calculations |
| Scalar in SELECT | Displays one calculated value | Overall average alongside employees |
| Derived table | Uses a subquery in FROM | Department averages |
| EXISTS | Checks matching-row existence | Departments having employees |
| NOT EXISTS | Checks absence of matching rows | Departments without employees |
| Subquery in HAVING | Filters grouped results | Average salary above overall average |
| Subquery in CASE | Uses a subquery in conditional expressions | Salary classification |
| UPDATE subquery | Identifies rows for modification | Employees belonging to department 22 |
| DELETE subquery | Identifies rows for deletion | Employees below overall average |

## 23. Final Summary

Subqueries are an important part of MySQL because they allow one query to use the result of another query.

To write subqueries confidently:

1. Understand the requirement.
2. Identify what the inner query must return.
3. Decide whether the inner query returns one row or multiple rows.
4. Choose the appropriate operator.
5. Write and test the inner query.
6. Use the inner-query result in the outer query.
7. Check the final output against the expected result.
8. Consider NULL behavior and duplicate values.
9. Use EXPLAIN when investigating performance.
10. Compare equivalent alternatives without assuming one query structure is always faster.

The most important skill is not memorizing subquery syntax. It is understanding what information the inner query returns, how the outer query uses that information, and why the final result is correct.
