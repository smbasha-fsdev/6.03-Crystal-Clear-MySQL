# 12.25 Multiple Subqueries in One Statement in MySQL

## 1. Introduction

A single SQL statement can contain more than one subquery.

When a requirement involves multiple conditions or calculations, we may need multiple subqueries to retrieve the required information.

For example, suppose we need to find employees who:

- Earn more than the overall average salary.
- Work in a department whose name is IT, Shipping or Acc.
- Have a department that contains more than three employees.

Each condition can be evaluated using a separate subquery.

A statement containing multiple subqueries allows MySQL to evaluate these conditions together and return the final result.

Multiple subqueries can appear in:

- SELECT clause
- FROM clause
- WHERE clause
- HAVING clause
- INSERT statements
- UPDATE statements
- DELETE statements
- CASE expressions

This document explains how multiple subqueries work together, how MySQL evaluates them, and how to understand their intermediate and final results.

## 2. Understanding Multiple Subqueries

A query containing two or more subqueries is called a statement with multiple subqueries.

### General Structure

```sql
SELECT column1,
       column2
FROM table_name
WHERE column1 IN
(
    SELECT column1
    FROM another_table
    WHERE condition1
)
AND column2 >
(
    SELECT AVG(column2)
    FROM another_table
    WHERE condition2
);
```

### Explanation

This statement contains two subqueries.

**First subquery:**

```sql
SELECT column1
FROM another_table
WHERE condition1;
```

It returns a set of values for the IN operator.

**Second subquery:**

```sql
SELECT AVG(column2)
FROM another_table
WHERE condition2;
```

It returns a scalar value.

The outer query uses both results to filter the final records.

### Important Observation

Each subquery has its own purpose.

The outer query combines the results using operators such as:

- AND
- OR
- IN
- NOT IN
- EXISTS
- NOT EXISTS
- Comparison operators

## 3. Multiple Subqueries in the WHERE Clause Using AND

AND requires every specified condition to be TRUE.

### Requirement

Display employees who:

1. Earn more than the overall average salary.
2. Work in departments whose names are IT, Shipping or Acc.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY,
       DEPT_ID
FROM EMP
WHERE SALARY >
(
    SELECT AVG(SALARY)
    FROM EMP
)
AND DEPT_ID IN
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_NAME IN ('IT', 'Shipping', 'Acc')
)
ORDER BY EMP_ID;
```

### Step 1: Execute the First Subquery

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

The first subquery returns one scalar value.

Therefore, the first condition becomes:

```sql
SALARY > 35552.6316
```

### Step 2: Execute the Second Subquery

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_NAME IN ('IT', 'Shipping', 'Acc');
```

Output:

| DEPT_ID |
|---:|
| 22 |
| 23 |
| 110 |

The second subquery returns three department IDs.

Therefore, the second condition becomes:

```sql
DEPT_ID IN (22, 23, 110)
```

### Step 3: Understand the Combined Condition

The outer query now applies:

```sql
WHERE SALARY > 35552.6316
AND DEPT_ID IN (22, 23, 110)
```

Both conditions must be TRUE.

### Final Output

| EMP_ID | F_NAME | SALARY | DEPT_ID |
|---:|---|---:|---:|
| 2 | Prabhakaran | 45000 | 22 |
| 4 | Ashwin | 36000 | 110 |
| 7 | Shashi | 85000 | 22 |
| 10 | Adam | 53000 | 110 |
| 13 | Braven | 45500 | 22 |
| 14 | Mamatha | 46000 | 23 |
| 17 | Pankaj | 39500 | 22 |

### Final Result

7 employees satisfy both conditions.

### Important Observation

The first subquery checks salary against the overall average.

The second subquery identifies qualifying departments.

AND combines the two conditions.

## 4. Multiple Subqueries in the WHERE Clause Using OR

OR requires at least one specified condition to be TRUE.

### Requirement

Display employees who satisfy either condition:

1. Earn more than the overall average salary.
2. Work in department 25.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY,
       DEPT_ID
FROM EMP
WHERE SALARY >
(
    SELECT AVG(SALARY)
    FROM EMP
)
OR DEPT_ID IN
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_ID = 25
)
ORDER BY EMP_ID;
```

### Step 1: First Subquery

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

The first condition is:

```sql
SALARY > 35552.6316
```

### Step 2: Second Subquery

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_ID = 25;
```

Output:

| DEPT_ID |
|---:|
| 25 |

The second condition is:

```sql
DEPT_ID IN (25)
```

### Step 3: Combined Condition

```sql
WHERE SALARY > 35552.6316
OR DEPT_ID IN (25)
```

Only one condition needs to be TRUE.

### Final Output

| EMP_ID | F_NAME | SALARY | DEPT_ID |
|---:|---|---:|---:|
| 2 | Prabhakaran | 45000 | 22 |
| 3 | DEEP | 55000 | 24 |
| 4 | Ashwin | 36000 | 110 |
| 5 | John | 18000 | 25 |
| 7 | Shashi | 85000 | 22 |
| 10 | Adam | 53000 | 110 |
| 11 | Meghana | 53000 | 24 |
| 13 | Braven | 45500 | 22 |
| 14 | Mamatha | 46000 | 24 |
| 17 | Pankaj | 39500 | 22 |

### Final Result

10 employees satisfy at least one condition.

### Important Observation

John is included because he works in department 25, even though his salary is below the overall average.

This demonstrates the difference between AND and OR.

## 5. Multiple Subqueries Using IN and NOT IN

A statement can contain both IN and NOT IN.

### Requirement

Display employees who:

1. Work in a department that has more than three employees.
2. Do not work in department 23.

### Query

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
AND DEPT_ID NOT IN
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_ID = 23
)
ORDER BY EMP_ID;
```

### Step 1: First Subquery

```sql
SELECT DEPT_ID
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 3;
```

Output:

| DEPT_ID |
|---:|
| 22 |
| 23 |
| 110 |

These departments have more than three employees.

### Step 2: Second Subquery

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_ID = 23;
```

Output:

| DEPT_ID |
|---:|
| 23 |

The second subquery identifies department 23 for exclusion.

### Step 3: Combined Condition

```sql
WHERE DEPT_ID IN (22, 23, 110)
AND DEPT_ID NOT IN (23)
```

The qualifying departments are 22 and 110.

### Final Output

| EMP_ID | F_NAME | DEPT_ID |
|---:|---|---:|
| 2 | Prabhakaran | 22 |
| 4 | Ashwin | 110 |
| 7 | Shashi | 22 |
| 8 | Andy | 22 |
| 10 | Adam | 110 |
| 13 | Braven | 22 |
| 17 | Pankaj | 22 |
| 18 | Janardhan | 22 |
| 19 | Sardhar | 110 |
| 20 | Jinnath | 110 |

### Final Result

10 employees satisfy both conditions.

## 6. Multiple Scalar Subqueries in the WHERE Clause

A statement can contain multiple scalar subqueries.

Each scalar subquery returns one value.

### Requirement

Display employees whose salary is:

1. Greater than the overall average salary.
2. Less than the highest salary in EMP.

### Query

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
AND SALARY <
(
    SELECT MAX(SALARY)
    FROM EMP
)
ORDER BY EMP_ID;
```

### Step 1: First Subquery

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Step 2: Second Subquery

```sql
SELECT MAX(SALARY)
FROM EMP;
```

Output:

| MAX(SALARY) |
|---:|
| 85000 |

### Step 3: Combined Condition

```sql
WHERE SALARY > 35552.6316
AND SALARY < 85000
```

### Final Output

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 2 | Prabhakaran | 45000 |
| 3 | DEEP | 55000 |
| 4 | Ashwin | 36000 |
| 10 | Adam | 53000 |
| 11 | Meghana | 53000 |
| 13 | Braven | 45500 |
| 14 | Mamatha | 46000 |
| 17 | Pankaj | 39500 |

### Final Result

8 employees satisfy both conditions.

Shashi is excluded because his salary equals the maximum salary, not less than it.

## 7. Multiple Subqueries with Different Comparison Operators

Different comparison operators can be used with separate subqueries in the same statement.

### Requirement

Display employees whose salary:

1. Is greater than the overall average salary.
2. Is not equal to the maximum salary.

### Query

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
AND SALARY <>
(
    SELECT MAX(SALARY)
    FROM EMP
)
ORDER BY EMP_ID;
```

### First Subquery

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Second Subquery

```sql
SELECT MAX(SALARY)
FROM EMP;
```

Output:

| MAX(SALARY) |
|---:|
| 85000 |

### Combined Condition

```sql
WHERE SALARY > 35552.6316
AND SALARY <> 85000
```

### Final Output

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 2 | Prabhakaran | 45000 |
| 3 | DEEP | 55000 |
| 4 | Ashwin | 36000 |
| 10 | Adam | 53000 |
| 11 | Meghana | 53000 |
| 13 | Braven | 45500 |
| 14 | Mamatha | 46000 |
| 17 | Pankaj | 39500 |

### Important Observation

For this particular data, the result is the same as the previous example.

However, the conditions are logically different:

- `<` excludes values equal to the maximum and values above it.
- `<>` excludes only values equal to the maximum.

## 8. Multiple Correlated Subqueries in the SELECT Clause

A SELECT statement can contain multiple scalar subqueries in its SELECT list.

Each subquery can calculate a different value for the current outer row.

### Requirement

Display employees who earn more than their department's average salary.

For each employee, also display:

- Their department's average salary.
- The overall average salary.

### Query

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       E.SALARY,

       (
           SELECT AVG(E2.SALARY)
           FROM EMP E2
           WHERE E2.DEPT_ID = E.DEPT_ID
       ) AS DEPT_AVG_SALARY,

       (
           SELECT AVG(E3.SALARY)
           FROM EMP E3
       ) AS OVERALL_AVG_SALARY

FROM EMP E
WHERE E.SALARY >
(
    SELECT AVG(E4.SALARY)
    FROM EMP E4
    WHERE E4.DEPT_ID = E.DEPT_ID
)
ORDER BY E.EMP_ID;
```

### Understanding the Subqueries

There are three subqueries.

**Subquery 1: Department average in SELECT**

```sql
SELECT AVG(E2.SALARY)
FROM EMP E2
WHERE E2.DEPT_ID = E.DEPT_ID;
```

This calculates the average salary of the current employee's department.

It is correlated because it refers to the outer query's `E.DEPT_ID`.

**Subquery 2: Overall average in SELECT**

```sql
SELECT AVG(E3.SALARY)
FROM EMP E3;
```

This calculates the overall average salary.

It is non-correlated because it does not refer to the outer query.

**Subquery 3: Department average in WHERE**

```sql
SELECT AVG(E4.SALARY)
FROM EMP E4
WHERE E4.DEPT_ID = E.DEPT_ID;
```

This calculates the average salary for the current employee's department and filters employees whose salary is above that average.

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY | DEPT_AVG_SALARY | OVERALL_AVG_SALARY |
|---:|---|---:|---:|---:|---:|
| 3 | DEEP | 24 | 55000 | 40000 | 35552.6316 |
| 7 | Shashi | 22 | 85000 | 45500 | 35552.6316 |
| 10 | Adam | 110 | 53000 | 32000 | 35552.6316 |
| 11 | Meghana | 24 | 53000 | 40000 | 35552.6316 |
| 14 | Mamatha | 23 | 46000 | 25625 | 35552.6316 |

### Final Result

5 employees earn more than their department's average salary.

### Important Observation

The same statement can contain correlated and non-correlated subqueries.

Each subquery performs a separate calculation.

## 9. Multiple Subqueries with EXISTS and NOT EXISTS

EXISTS and NOT EXISTS can be combined in one statement.

### Requirement

Display employees who:

1. Work in a department that exists in DEPT.
2. Do not have another employee with a higher salary in the same department.

This identifies the highest-paid employee or employees in each department.

### Query

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       E.SALARY
FROM EMP E
WHERE EXISTS
(
    SELECT 1
    FROM DEPT D
    WHERE D.DEPT_ID = E.DEPT_ID
)
AND NOT EXISTS
(
    SELECT 1
    FROM EMP E2
    WHERE E2.DEPT_ID = E.DEPT_ID
    AND E2.SALARY > E.SALARY
)
ORDER BY E.DEPT_ID;
```

### First Subquery: EXISTS

```sql
SELECT 1
FROM DEPT D
WHERE D.DEPT_ID = E.DEPT_ID;
```

It checks whether the employee's department exists in DEPT.

All 19 employees have matching department records.

Therefore, EXISTS is TRUE for every employee.

### Second Subquery: NOT EXISTS

```sql
SELECT 1
FROM EMP E2
WHERE E2.DEPT_ID = E.DEPT_ID
AND E2.SALARY > E.SALARY;
```

It searches for another employee in the same department with a higher salary.

If a higher-paid employee exists, NOT EXISTS becomes FALSE.

If no higher-paid employee exists, NOT EXISTS becomes TRUE.

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 1 | Akash | 21 | 34000 |
| 7 | Shashi | 22 | 85000 |
| 14 | Mamatha | 23 | 46000 |
| 3 | DEEP | 24 | 55000 |
| 5 | John | 25 | 18000 |
| 10 | Adam | 110 | 53000 |

### Final Result

6 employees are returned.

### Important Observation

If two or more employees share the highest salary in a department, this query returns all of them.

It does not arbitrarily select only one employee.

## 10. Multiple Subqueries with Aggregate Functions

Multiple subqueries can calculate different aggregate values.

### Requirement

Display departments whose:

1. Average employee salary is greater than the overall average salary.
2. Employee count is greater than one.

### Query

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME
FROM DEPT D
WHERE
(
    SELECT AVG(E.SALARY)
    FROM EMP E
    WHERE E.DEPT_ID = D.DEPT_ID
) >
(
    SELECT AVG(SALARY)
    FROM EMP
)
AND
(
    SELECT COUNT(*)
    FROM EMP E
    WHERE E.DEPT_ID = D.DEPT_ID
) > 1
ORDER BY D.DEPT_ID;
```

### Subquery 1: Department Average

```sql
SELECT AVG(E.SALARY)
FROM EMP E
WHERE E.DEPT_ID = D.DEPT_ID;
```

It calculates the average salary for each department.

### Subquery 2: Overall Average

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Subquery 3: Department Employee Count

```sql
SELECT COUNT(*)
FROM EMP E
WHERE E.DEPT_ID = D.DEPT_ID;
```

It calculates the employee count for the current department.

### Intermediate Results

| DEPT_ID | DEPT_AVG_SALARY | EMPLOYEE_COUNT |
|---:|---:|---:|
| 21 | 34000 | 1 |
| 22 | 45500 | 6 |
| 23 | 25625 | 4 |
| 24 | 40000 | 3 |
| 25 | 18000 | 1 |
| 110 | 32000 | 4 |

Departments 20, 26 and 190 have no employees, so their average is NULL and their count is zero.

### Combined Conditions

```sql
WHERE DEPT_AVG_SALARY > 35552.6316
AND EMPLOYEE_COUNT > 1
```

Departments 22 and 24 satisfy both conditions.

### Final Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 22 | Shipping |
| 24 | Sales |

### Final Result

2 departments satisfy both conditions.

## 11. Multiple Subqueries with ANY and ALL

ANY and ALL can be used with other subqueries in the same statement.

### Requirement

Display employees who:

1. Earn more than at least one salary in department 23.
2. Work in a department with more than three employees.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY,
       DEPT_ID
FROM EMP
WHERE SALARY > ANY
(
    SELECT SALARY
    FROM EMP
    WHERE DEPT_ID = 23
)
AND DEPT_ID IN
(
    SELECT DEPT_ID
    FROM EMP
    GROUP BY DEPT_ID
    HAVING COUNT(*) > 3
)
ORDER BY EMP_ID;
```

### First Subquery

```sql
SELECT SALARY
FROM EMP
WHERE DEPT_ID = 23;
```

Output:

| SALARY |
|---:|
| 12000 |
| 25000 |
| 46000 |
| 19500 |

The condition is:

```sql
SALARY > ANY (12000, 25000, 46000, 19500)
```

This means the salary must be greater than at least one value.

Because the smallest value is 12000, the condition is equivalent to:

```sql
SALARY > 12000
```

### Second Subquery

```sql
SELECT DEPT_ID
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 3;
```

Output:

| DEPT_ID |
|---:|
| 22 |
| 23 |
| 110 |

### Combined Condition

```sql
WHERE SALARY > 12000
AND DEPT_ID IN (22, 23, 110)
```

### Final Output

| EMP_ID | F_NAME | SALARY | DEPT_ID |
|---:|---|---:|---:|
| 2 | Prabhakaran | 45000 | 22 |
| 4 | Ashwin | 36000 | 110 |
| 7 | Shashi | 85000 | 22 |
| 8 | Andy | 28500 | 22 |
| 10 | Adam | 53000 | 110 |
| 12 | Madavan | 25000 | 23 |
| 13 | Braven | 45500 | 22 |
| 14 | Mamatha | 46000 | 23 |
| 16 | Mrudul | 19500 | 23 |
| 17 | Pankaj | 39500 | 22 |
| 18 | Janardhan | 29500 | 22 |

### Final Result

11 employees satisfy both conditions.

## 12. Multiple Subqueries with CASE Expressions

Subqueries can be used inside CASE expressions.

A statement can contain multiple scalar subqueries in different CASE conditions.

### Requirement

Classify each employee according to their salary compared with:

- Overall average salary.
- Maximum salary in EMP.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY,
       CASE
           WHEN SALARY =
           (
               SELECT MAX(SALARY)
               FROM EMP
           )
           THEN 'Highest Salary'

           WHEN SALARY >
           (
               SELECT AVG(SALARY)
               FROM EMP
           )
           THEN 'Above Average'

           ELSE 'Average or Below'
       END AS SALARY_CATEGORY
FROM EMP
ORDER BY EMP_ID;
```

### First Subquery

```sql
SELECT MAX(SALARY)
FROM EMP;
```

Output:

| MAX(SALARY) |
|---:|
| 85000 |

### Second Subquery

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Understanding CASE Execution

MySQL evaluates the CASE conditions in order.

1. If salary equals 85000, the result is `Highest Salary`.
2. Otherwise, if salary is greater than 35552.6316, the result is `Above Average`.
3. Otherwise, the result is `Average or Below`.

### Sample Output

| EMP_ID | F_NAME | SALARY | SALARY_CATEGORY |
|---:|---|---:|---|
| 1 | Akash | 34000 | Average or Below |
| 2 | Prabhakaran | 45000 | Above Average |
| 3 | DEEP | 55000 | Above Average |
| 4 | Ashwin | 36000 | Above Average |
| 5 | John | 18000 | Average or Below |
| 7 | Shashi | 85000 | Highest Salary |
| 8 | Andy | 28500 | Average or Below |
| 9 | Daniel | 12000 | Average or Below |
| 10 | Adam | 53000 | Above Average |
| 11 | Meghana | 53000 | Above Average |
| 12 | Madavan | 25000 | Average or Below |
| 13 | Braven | 45500 | Above Average |
| 14 | Mamatha | 46000 | Above Average |
| 15 | Savitha | 12000 | Average or Below |
| 16 | Mrudul | 19500 | Average or Below |
| 17 | Pankaj | 39500 | Above Average |
| 18 | Janardhan | 29500 | Average or Below |
| 19 | Sardhar | 29500 | Average or Below |
| 20 | Jinnath | 9500 | Average or Below |

### Important Observation

A CASE expression can contain multiple subqueries.

The first matching WHEN condition determines the returned category.

## 13. Multiple Subqueries in the HAVING Clause

Subqueries can be used in multiple HAVING conditions.

### Requirement

Display departments whose:

1. Average salary is greater than the overall average salary.
2. Total salary is greater than the total salary of department 21.

### Query

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) >
(
    SELECT AVG(SALARY)
    FROM EMP
)
AND SUM(SALARY) >
(
    SELECT SUM(SALARY)
    FROM EMP
    WHERE DEPT_ID = 21
)
ORDER BY DEPT_ID;
```

### First Subquery

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Second Subquery

```sql
SELECT SUM(SALARY)
FROM EMP
WHERE DEPT_ID = 21;
```

Output:

| SUM(SALARY) |
|---:|
| 34000 |

### Intermediate Department Results

| DEPT_ID | AVG_SALARY | TOTAL_SALARY |
|---:|---:|---:|
| 21 | 34000 | 34000 |
| 22 | 45500 | 273000 |
| 23 | 25625 | 102500 |
| 24 | 40000 | 120000 |
| 25 | 18000 | 18000 |
| 110 | 32000 | 128000 |

### Combined HAVING Conditions

```sql
HAVING AVG(SALARY) > 35552.6316
AND SUM(SALARY) > 34000
```

Departments 22 and 24 satisfy both conditions.

### Final Output

| DEPT_ID | AVG_SALARY | TOTAL_SALARY |
|---:|---:|---:|
| 22 | 45500 | 273000 |
| 24 | 40000 | 120000 |

## 14. Multiple Subqueries in the FROM Clause and WHERE Clause

A derived table is a subquery used in the FROM clause.

A statement can combine a derived table with another subquery in the WHERE clause.

### Requirement

Display departments that:

1. Have an average salary greater than the overall average salary.
2. Have more than one employee.

### Query

```sql
SELECT X.DEPT_ID,
       X.AVG_SALARY,
       X.EMPLOYEE_COUNT
FROM
(
    SELECT DEPT_ID,
           AVG(SALARY) AS AVG_SALARY,
           COUNT(*) AS EMPLOYEE_COUNT
    FROM EMP
    GROUP BY DEPT_ID
) X
WHERE X.AVG_SALARY >
(
    SELECT AVG(SALARY)
    FROM EMP
)
AND X.EMPLOYEE_COUNT > 1
ORDER BY X.DEPT_ID;
```

### Step 1: Execute the Derived Table

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID;
```

Output:

| DEPT_ID | AVG_SALARY | EMPLOYEE_COUNT |
|---:|---:|---:|
| 21 | 34000 | 1 |
| 22 | 45500 | 6 |
| 23 | 25625 | 4 |
| 24 | 40000 | 3 |
| 25 | 18000 | 1 |
| 110 | 32000 | 4 |

The derived table calculates department-wise averages and employee counts.

### Step 2: Execute the Scalar Subquery

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Step 3: Apply the Outer Conditions

```sql
WHERE X.AVG_SALARY > 35552.6316
AND X.EMPLOYEE_COUNT > 1
```

### Final Output

| DEPT_ID | AVG_SALARY | EMPLOYEE_COUNT |
|---:|---:|---:|
| 22 | 45500 | 6 |
| 24 | 40000 | 3 |

### Important Observation

This statement combines:

- A derived table in FROM.
- A scalar subquery in WHERE.
- A normal outer condition.

Each part contributes to the final result.

## 15. Multiple Subqueries with Different Levels of Correlation

A single statement can contain:

- Non-correlated subqueries.
- Correlated subqueries.
- Multiple scalar subqueries.

### Requirement

Display employees who:

1. Earn more than the overall average salary.
2. Earn more than their own department's average salary.

### Query

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       E.SALARY
FROM EMP E
WHERE E.SALARY >
(
    SELECT AVG(SALARY)
    FROM EMP
)
AND E.SALARY >
(
    SELECT AVG(E2.SALARY)
    FROM EMP E2
    WHERE E2.DEPT_ID = E.DEPT_ID
)
ORDER BY E.EMP_ID;
```

### First Subquery: Non-Correlated

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

It does not refer to the outer query.

### Second Subquery: Correlated

```sql
SELECT AVG(E2.SALARY)
FROM EMP E2
WHERE E2.DEPT_ID = E.DEPT_ID;
```

It refers to the current outer employee's department.

Its result can differ for each employee.

### Department Average Values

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

### Important Observation

The first subquery compares every employee with the same overall average.

The second subquery compares each employee with a department-specific average.

Both conditions must be TRUE.

## 16. Understanding Evaluation and Execution Flow

When a statement contains multiple subqueries, each subquery participates in evaluating the outer statement.

However, the logical explanation of query processing should not be confused with a guaranteed physical execution order.

MySQL's optimizer may transform or optimize subqueries.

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
AND DEPT_ID IN
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_NAME = 'IT'
);
```

### Logical Explanation

**First calculation:**

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Result: `35552.6316`

**Second calculation:**

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_NAME = 'IT';
```

Result: `23`

**Outer conditions:**

```sql
WHERE SALARY > 35552.6316
AND DEPT_ID IN (23)
```

The only employee in department 23 whose salary is greater than the overall average is Mamatha.

### Final Output

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 14 | Mamatha | 46000 |

### Important Observation

The intermediate results make the query easier to understand.

They are a logical learning method, not a claim that MySQL must execute every subquery separately in that exact order.

## 17. Common Mistakes with Multiple Subqueries

### Mistake 1: Confusing AND and OR

AND requires all conditions to be TRUE.

OR requires at least one condition to be TRUE.

### Mistake 2: Using IN with a Scalar Subquery Result Incorrectly

IN is commonly used with a subquery returning one or more values.

A comparison such as `=`, `>`, `<` or `<>` generally expects a scalar subquery when used directly with a subquery.

### Mistake 3: Using a Multi-Row Subquery as a Scalar

Incorrect:

```sql
SELECT EMP_ID,
       F_NAME
FROM EMP
WHERE SALARY >
(
    SELECT SALARY
    FROM EMP
    WHERE DEPT_ID = 23
);
```

The inner query returns multiple salary values.

A scalar comparison cannot accept multiple rows.

Possible solutions include:

- Use IN when checking membership.
- Use ANY or ALL when comparing with multiple values.
- Use an aggregate when a single value is required.

### Mistake 4: Forgetting Correlation

A correlated subquery must correctly refer to the outer query's alias.

Example:

```sql
WHERE E2.DEPT_ID = E.DEPT_ID
```

Here, E2 belongs to the inner query and E belongs to the outer query.

### Mistake 5: Using NOT IN Without Considering NULL

If a NOT IN subquery returns NULL, the comparison can evaluate to UNKNOWN.

NOT EXISTS is often a safer alternative when checking that no matching record exists.

### Mistake 6: Repeating the Same Subquery Unnecessarily

If the same calculation is repeated many times, consider whether a JOIN, derived table or CTE would make the statement easier to read and maintain.

### Mistake 7: Forgetting Parentheses

Use parentheses to clearly separate subqueries and conditions.

### Mistake 8: Assuming a Fixed Physical Execution Order

The logical explanation of subqueries does not guarantee the optimizer's physical execution sequence.

## 18. Performance Considerations

Multiple subqueries can make a query easier to express, but they can also increase query complexity.

Consider the following practices:

1. Use appropriate indexes on filtering and matching columns.
2. Avoid unnecessary correlated subqueries.
3. Avoid repeating expensive calculations when a derived table or CTE is clearer.
4. Use EXISTS when checking whether a matching row exists.
5. Use IN when comparing a value with a set of values.
6. Use aggregate functions when a single calculated value is required.
7. Avoid retrieving unnecessary columns.
8. Check how NULL affects comparisons.
9. Test intermediate results when debugging.
10. Use EXPLAIN to inspect the execution plan.

### EXPLAIN Example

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
)
AND DEPT_ID IN
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_NAME IN ('IT', 'Shipping', 'Acc')
);
```

EXPLAIN helps inspect how MySQL plans to execute the query.

## 19. Practice Questions

Use only the established EMP, DEPT and J_GRADE tables and their original records.

### Basic Level

1. What are multiple subqueries?
2. Can one SQL statement contain more than one subquery?
3. Where can multiple subqueries be used?
4. Explain multiple subqueries in the WHERE clause.
5. What is the difference between AND and OR when combining subqueries?
6. Can a statement contain multiple scalar subqueries?
7. Can IN and NOT IN be used in the same statement?
8. Can EXISTS and NOT EXISTS be used in the same statement?
9. Can multiple subqueries appear in the SELECT clause?
10. Can subqueries be used inside CASE expressions?

### Intermediate Level

11. Write a query to find employees earning more than the overall average and working in department 22.
12. Write a query to find employees earning more than the overall average or working in department 25.
13. Write a query to find employees working in departments with more than three employees but excluding department 23.
14. Write a query to find employees earning more than the overall average but less than the maximum salary.
15. Write a query to display department average and overall average salary together for employees above their department average.
16. Write a query to find the highest-paid employee in each department using EXISTS and NOT EXISTS.
17. Write a query to find departments whose average salary is greater than the overall average and whose employee count is greater than one.
18. Write a query using ANY and IN together.
19. Write a query using multiple subqueries inside CASE.
20. Write a query containing a derived table and a scalar subquery.

### Advanced Level

21. Explain how correlated and non-correlated subqueries can be combined.
22. Explain multiple subqueries in the HAVING clause.
23. Explain multiple scalar subqueries in the SELECT list.
24. What happens when one of the subqueries returns NULL?
25. How can NOT IN behave differently when its subquery returns NULL?
26. Why can a scalar comparison fail when its subquery returns multiple rows?
27. How can multiple subqueries affect query performance?
28. How can EXPLAIN help investigate a query with multiple subqueries?
29. When should repeated subqueries be replaced with a derived table or CTE?
30. Does MySQL always execute subqueries in the logical order used to explain them?

## 20. Summary

Multiple subqueries allow a single SQL statement to use multiple independent or correlated calculations.

Important concepts:

- A statement can contain two or more subqueries.
- Multiple subqueries can appear in SELECT, FROM, WHERE and HAVING.
- AND requires all conditions to be TRUE.
- OR requires at least one condition to be TRUE.
- IN and NOT IN can compare values with sets returned by subqueries.
- EXISTS and NOT EXISTS check whether matching rows exist.
- Multiple scalar subqueries can calculate different values.
- Correlated and non-correlated subqueries can be combined.
- Subqueries can appear inside CASE expressions.
- Derived tables can be combined with other subqueries.
- ANY and ALL can be used with other subqueries.
- NULL values must be considered carefully.
- The logical explanation of a query is not necessarily its physical execution order.
- EXPLAIN helps inspect query execution plans.

**Main concept:** Multiple subqueries allow MySQL to evaluate different conditions and calculations within one SQL statement. Each subquery provides a result, and the outer query combines those results to produce the final output.
