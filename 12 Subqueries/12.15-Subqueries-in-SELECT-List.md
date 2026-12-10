# 12.15 Subqueries in the SELECT List

## 1. Introduction

The SELECT list specifies which columns or expressions should appear in the query result.

A subquery can also be written inside the SELECT list.

This allows us to display a calculated value or a value retrieved from another query alongside the columns selected by the outer query.

In simple words:

- The outer query retrieves records.
- The subquery calculates or retrieves an additional value.
- That value appears as another column in the final output.

A subquery used as a single value in the SELECT list is commonly called a **scalar subquery**.

### Example

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY,
       (SELECT AVG(SALARY)
        FROM EMP) AS AVG_SALARY
FROM EMP;
```

Here:

- The outer query retrieves employee details.
- The inner query calculates the overall average salary.
- The calculated average appears as an additional column named `AVG_SALARY`.

## 2. Basic Syntax

```sql
SELECT column1,
       column2,
       (SELECT expression
        FROM table_name
        WHERE condition) AS alias_name
FROM outer_table;
```

The subquery is enclosed in parentheses and written as an expression in the SELECT list.

### Important Rule

A scalar subquery used as a SELECT-list expression must return:

- Exactly one column.
- At most one row.

If it returns no rows, its scalar value is NULL.

If it returns more than one row, MySQL raises an error.

If it returns more than one column, it cannot be used as a scalar expression.

## 3. Display Overall Average Salary Alongside Every Employee

### Requirement

Display every employee's ID, name and salary along with the overall average salary.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY,
       (SELECT AVG(SALARY)
        FROM EMP) AS OVERALL_AVG_SALARY
FROM EMP
ORDER BY EMP_ID;
```

### Step 1: Understand the Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP;
```

The inner query calculates the average salary of all employees.

Total salary:

```text
675500
```

Employee count:

```text
19
```

Average salary:

```text
675500 / 19 = 35552.6316
```

Inner query output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Step 2: Understand the Outer Query

The outer query retrieves all employee records.

The scalar subquery supplies the same overall average salary as an additional column.

### Final Output

| EMP_ID | F_NAME | SALARY | OVERALL_AVG_SALARY |
|---:|---|---:|---:|
| 1 | Akash | 34000 | 35552.6316 |
| 2 | Prabhakaran | 45000 | 35552.6316 |
| 3 | DEEP | 55000 | 35552.6316 |
| 4 | Ashwin | 36000 | 35552.6316 |
| 5 | John | 18000 | 35552.6316 |
| 7 | Shashi | 85000 | 35552.6316 |
| 8 | Andy | 28500 | 35552.6316 |
| 9 | Daniel | 12000 | 35552.6316 |
| 10 | Adam | 53000 | 35552.6316 |
| 11 | Meghana | 53000 | 35552.6316 |
| 12 | Madavan | 25000 | 35552.6316 |
| 13 | Braven | 45500 | 35552.6316 |
| 14 | Mamatha | 46000 | 35552.6316 |
| 15 | Savitha | 12000 | 35552.6316 |
| 16 | Mrudul | 19500 | 35552.6316 |
| 17 | Pankaj | 39500 | 35552.6316 |
| 18 | Janardhan | 29500 | 35552.6316 |
| 19 | Sardhar | 29500 | 35552.6316 |
| 20 | Jinnath | 9500 | 35552.6316 |

### Important Observation

The inner query does not refer to any outer-query column.

Therefore, it is a non-correlated scalar subquery.

The overall average is the same for every employee.

## 4. Display Each Department's Employee Count

### Requirement

Display every department along with the number of employees working in it.

### Query

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       (SELECT COUNT(*)
        FROM EMP E
        WHERE E.DEPT_ID = D.DEPT_ID) AS EMP_COUNT
FROM DEPT D
ORDER BY D.DEPT_ID;
```

### Step 1: Understand the Outer Query

```sql
SELECT D.DEPT_ID, D.DEPT_NAME
FROM DEPT D;
```

The outer query retrieves department IDs and department names.

### Step 2: Understand the Inner Query

```sql
SELECT COUNT(*)
FROM EMP E
WHERE E.DEPT_ID = D.DEPT_ID;
```

The inner query counts employees belonging to the current outer department.

For example:

When the outer query considers department 22:

```sql
SELECT COUNT(*)
FROM EMP E
WHERE E.DEPT_ID = 22;
```

Output:

| COUNT(*) |
|---:|
| 6 |

When the outer query considers department 23:

```sql
SELECT COUNT(*)
FROM EMP E
WHERE E.DEPT_ID = 23;
```

Output:

| COUNT(*) |
|---:|
| 4 |

The same relationship is used for every department.

### Final Output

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

### Important Observation

The inner query refers to `D.DEPT_ID`, which belongs to the outer query.

Therefore, this is a correlated scalar subquery.

Also, `COUNT(*)` returns one row even when no matching employees exist. In that situation, its result is zero.

## 5. Display Each Department's Average Salary

### Requirement

Display each department along with its average employee salary.

### Query

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       (SELECT AVG(E.SALARY)
        FROM EMP E
        WHERE E.DEPT_ID = D.DEPT_ID) AS AVG_SALARY
FROM DEPT D
ORDER BY D.DEPT_ID;
```

### Inner Query

```sql
SELECT AVG(E.SALARY)
FROM EMP E
WHERE E.DEPT_ID = D.DEPT_ID;
```

The inner query calculates the average salary for the current department.

### Department-Wise Average Values

| DEPT_ID | DEPT_NAME | AVG_SALARY |
|---:|---|---:|
| 20 | Admin | NULL |
| 21 | Marketing | 34000 |
| 22 | Shipping | 45500 |
| 23 | IT | 25625 |
| 24 | Sales | 40000 |
| 25 | Executive | 18000 |
| 26 | Admin | NULL |
| 110 | Acc | 32000 |
| 190 | Contracting | NULL |

### Why Are Some Values NULL?

Departments 20, 26 and 190 do not have employees.

For those departments, the inner query has no matching salary values.

`AVG()` ignores NULL values and returns NULL when there are no non-NULL values to average.

### Important

This query is correlated because the inner query uses the outer query's department ID.

## 6. Display Each Department's Maximum Salary

### Requirement

Display each department along with its highest employee salary.

### Query

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       (SELECT MAX(E.SALARY)
        FROM EMP E
        WHERE E.DEPT_ID = D.DEPT_ID) AS MAX_SALARY
FROM DEPT D
ORDER BY D.DEPT_ID;
```

### Inner Query

```sql
SELECT MAX(E.SALARY)
FROM EMP E
WHERE E.DEPT_ID = D.DEPT_ID;
```

The inner query calculates the maximum salary for the current department.

### Final Output

| DEPT_ID | DEPT_NAME | MAX_SALARY |
|---:|---|---:|
| 20 | Admin | NULL |
| 21 | Marketing | 34000 |
| 22 | Shipping | 85000 |
| 23 | IT | 46000 |
| 24 | Sales | 55000 |
| 25 | Executive | 18000 |
| 26 | Admin | NULL |
| 110 | Acc | 53000 |
| 190 | Contracting | NULL |

### Explanation

`MAX()` returns the highest non-NULL salary.

If there are no matching employee records, the result is NULL.

## 7. Display Each Department's Minimum Salary

### Requirement

Display every department along with its lowest employee salary.

### Query

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       (SELECT MIN(E.SALARY)
        FROM EMP E
        WHERE E.DEPT_ID = D.DEPT_ID) AS MIN_SALARY
FROM DEPT D
ORDER BY D.DEPT_ID;
```

### Inner Query

```sql
SELECT MIN(E.SALARY)
FROM EMP E
WHERE E.DEPT_ID = D.DEPT_ID;
```

### Final Output

| DEPT_ID | DEPT_NAME | MIN_SALARY |
|---:|---|---:|
| 20 | Admin | NULL |
| 21 | Marketing | 34000 |
| 22 | Shipping | 28500 |
| 23 | IT | 12000 |
| 24 | Sales | 12000 |
| 25 | Executive | 18000 |
| 26 | Admin | NULL |
| 110 | Acc | 9500 |
| 190 | Contracting | NULL |

### Explanation

The inner query calculates the minimum salary separately for each department.

Departments without employees receive NULL.

## 8. Display Each Employee Along with Their Department Name

### Requirement

Display employee details along with the department name using a scalar subquery in the SELECT list.

### Query

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       (SELECT D.DEPT_NAME
        FROM DEPT D
        WHERE D.DEPT_ID = E.DEPT_ID) AS DEPT_NAME
FROM EMP E
ORDER BY E.EMP_ID;
```

### Step 1: Outer Query

```sql
SELECT E.EMP_ID, E.F_NAME, E.DEPT_ID
FROM EMP E;
```

The outer query retrieves employee details.

### Step 2: Inner Query

```sql
SELECT D.DEPT_NAME
FROM DEPT D
WHERE D.DEPT_ID = E.DEPT_ID;
```

For each employee, the inner query finds the department name matching that employee's department ID.

For example, when the outer query considers employee 2:

```sql
SELECT D.DEPT_NAME
FROM DEPT D
WHERE D.DEPT_ID = 22;
```

Output:

| DEPT_NAME |
|---|
| Shipping |

### Final Output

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

### Important Observation

The inner query returns one department name for each employee because `DEPT.DEPT_ID` identifies a single department record.

This is a correlated scalar subquery.

## 9. Display Each Employee Along with Their Department's Average Salary

### Requirement

Display employee details along with the average salary of the employee's department.

### Query

```sql
SELECT E1.EMP_ID,
       E1.F_NAME,
       E1.DEPT_ID,
       E1.SALARY,
       (SELECT AVG(E2.SALARY)
        FROM EMP E2
        WHERE E2.DEPT_ID = E1.DEPT_ID) AS DEPT_AVG_SALARY
FROM EMP E1
ORDER BY E1.EMP_ID;
```

### Inner Query

```sql
SELECT AVG(E2.SALARY)
FROM EMP E2
WHERE E2.DEPT_ID = E1.DEPT_ID;
```

The inner query calculates the average salary for the department of the current employee.

### Department Averages

| DEPT_ID | Average Salary |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 23 | 25625 |
| 24 | 40000 |
| 25 | 18000 |
| 110 | 32000 |

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY | DEPT_AVG_SALARY |
|---:|---|---:|---:|---:|
| 1 | Akash | 21 | 34000 | 34000 |
| 2 | Prabhakaran | 22 | 45000 | 45500 |
| 3 | DEEP | 24 | 55000 | 40000 |
| 4 | Ashwin | 110 | 36000 | 32000 |
| 5 | John | 25 | 18000 | 18000 |
| 7 | Shashi | 22 | 85000 | 45500 |
| 8 | Andy | 22 | 28500 | 45500 |
| 9 | Daniel | 23 | 12000 | 25625 |
| 10 | Adam | 110 | 53000 | 32000 |
| 11 | Meghana | 24 | 53000 | 40000 |
| 12 | Madavan | 23 | 25000 | 25625 |
| 13 | Braven | 22 | 45500 | 45500 |
| 14 | Mamatha | 23 | 46000 | 25625 |
| 15 | Savitha | 24 | 12000 | 40000 |
| 16 | Mrudul | 23 | 19500 | 25625 |
| 17 | Pankaj | 22 | 39500 | 45500 |
| 18 | Janardhan | 22 | 29500 | 45500 |
| 19 | Sardhar | 110 | 29500 | 32000 |
| 20 | Jinnath | 110 | 9500 | 32000 |

### Important Observation

The department average is repeated for every employee belonging to the same department.

For example:

- Every employee in department 22 receives an average of 45500.
- Every employee in department 23 receives an average of 25625.
- Every employee in department 110 receives an average of 32000.

## 10. Display Each Employee Along with Their Department's Employee Count

### Requirement

Display every employee with the total number of employees working in their department.

### Query

```sql
SELECT E1.EMP_ID,
       E1.F_NAME,
       E1.DEPT_ID,
       (SELECT COUNT(*)
        FROM EMP E2
        WHERE E2.DEPT_ID = E1.DEPT_ID) AS DEPT_EMP_COUNT
FROM EMP E1
ORDER BY E1.EMP_ID;
```

### Inner Query

```sql
SELECT COUNT(*)
FROM EMP E2
WHERE E2.DEPT_ID = E1.DEPT_ID;
```

The inner query counts employees in the current employee's department.

### Final Output

| EMP_ID | F_NAME | DEPT_ID | DEPT_EMP_COUNT |
|---:|---|---:|---:|
| 1 | Akash | 21 | 1 |
| 2 | Prabhakaran | 22 | 6 |
| 3 | DEEP | 24 | 3 |
| 4 | Ashwin | 110 | 4 |
| 5 | John | 25 | 1 |
| 7 | Shashi | 22 | 6 |
| 8 | Andy | 22 | 6 |
| 9 | Daniel | 23 | 4 |
| 10 | Adam | 110 | 4 |
| 11 | Meghana | 24 | 3 |
| 12 | Madavan | 23 | 4 |
| 13 | Braven | 22 | 6 |
| 14 | Mamatha | 23 | 4 |
| 15 | Savitha | 24 | 3 |
| 16 | Mrudul | 23 | 4 |
| 17 | Pankaj | 22 | 6 |
| 18 | Janardhan | 22 | 6 |
| 19 | Sardhar | 110 | 4 |
| 20 | Jinnath | 110 | 4 |

### Important

This query displays employee records only.

Unlike the department-count example in Section 4, departments without employees do not appear because the outer query reads from EMP.

## 11. Display Employee Salary Along with the Overall Maximum Salary

### Requirement

Display each employee's salary alongside the highest salary in the entire EMP table.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY,
       (SELECT MAX(SALARY)
        FROM EMP) AS HIGHEST_SALARY
FROM EMP
ORDER BY EMP_ID;
```

### Inner Query

```sql
SELECT MAX(SALARY)
FROM EMP;
```

Output:

| MAX(SALARY) |
|---:|
| 85000 |

### Final Output

| EMP_ID | F_NAME | SALARY | HIGHEST_SALARY |
|---:|---|---:|---:|
| 1 | Akash | 34000 | 85000 |
| 2 | Prabhakaran | 45000 | 85000 |
| 3 | DEEP | 55000 | 85000 |
| 4 | Ashwin | 36000 | 85000 |
| 5 | John | 18000 | 85000 |
| 7 | Shashi | 85000 | 85000 |
| 8 | Andy | 28500 | 85000 |
| 9 | Daniel | 12000 | 85000 |
| 10 | Adam | 53000 | 85000 |
| 11 | Meghana | 53000 | 85000 |
| 12 | Madavan | 25000 | 85000 |
| 13 | Braven | 45500 | 85000 |
| 14 | Mamatha | 46000 | 85000 |
| 15 | Savitha | 12000 | 85000 |
| 16 | Mrudul | 19500 | 85000 |
| 17 | Pankaj | 39500 | 85000 |
| 18 | Janardhan | 29500 | 85000 |
| 19 | Sardhar | 29500 | 85000 |
| 20 | Jinnath | 9500 | 85000 |

## 12. Display Employee Salary Along with the Overall Minimum Salary

### Requirement

Display each employee's salary alongside the lowest salary in the EMP table.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY,
       (SELECT MIN(SALARY)
        FROM EMP) AS LOWEST_SALARY
FROM EMP
ORDER BY EMP_ID;
```

### Inner Query

```sql
SELECT MIN(SALARY)
FROM EMP;
```

Output:

| MIN(SALARY) |
|---:|
| 9500 |

### Final Output

| EMP_ID | F_NAME | SALARY | LOWEST_SALARY |
|---:|---|---:|---:|
| 1 | Akash | 34000 | 9500 |
| 2 | Prabhakaran | 45000 | 9500 |
| 3 | DEEP | 55000 | 9500 |
| 4 | Ashwin | 36000 | 9500 |
| 5 | John | 18000 | 9500 |
| 7 | Shashi | 85000 | 9500 |
| 8 | Andy | 28500 | 9500 |
| 9 | Daniel | 12000 | 9500 |
| 10 | Adam | 53000 | 9500 |
| 11 | Meghana | 53000 | 9500 |
| 12 | Madavan | 25000 | 9500 |
| 13 | Braven | 45500 | 9500 |
| 14 | Mamatha | 46000 | 9500 |
| 15 | Savitha | 12000 | 9500 |
| 16 | Mrudul | 19500 | 9500 |
| 17 | Pankaj | 39500 | 9500 |
| 18 | Janardhan | 29500 | 9500 |
| 19 | Sardhar | 29500 | 9500 |
| 20 | Jinnath | 9500 | 9500 |

## 13. Use a Scalar Subquery Inside an Expression

A scalar subquery can be used as part of a larger expression in the SELECT list.

### Requirement

Display every employee's salary and the difference between their salary and the overall average salary.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY,
       SALARY -
       (SELECT AVG(SALARY)
        FROM EMP) AS DIFFERENCE_FROM_AVG
FROM EMP
ORDER BY EMP_ID;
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

### Understand the Expression

```sql
SALARY - 35552.6316
```

For Akash:

```text
34000 - 35552.6316 = -1552.6316
```

For DEEP:

```text
55000 - 35552.6316 = 19447.3684
```

For Shashi:

```text
85000 - 35552.6316 = 49447.3684
```

### Final Output

| EMP_ID | F_NAME | SALARY | DIFFERENCE_FROM_AVG |
|---:|---|---:|---:|
| 1 | Akash | 34000 | -1552.6316 |
| 2 | Prabhakaran | 45000 | 9447.3684 |
| 3 | DEEP | 55000 | 19447.3684 |
| 4 | Ashwin | 36000 | 447.3684 |
| 5 | John | 18000 | -17552.6316 |
| 7 | Shashi | 85000 | 49447.3684 |
| 8 | Andy | 28500 | -7052.6316 |
| 9 | Daniel | 12000 | -23552.6316 |
| 10 | Adam | 53000 | 17447.3684 |
| 11 | Meghana | 53000 | 17447.3684 |
| 12 | Madavan | 25000 | -10552.6316 |
| 13 | Braven | 45500 | 9947.3684 |
| 14 | Mamatha | 46000 | 10447.3684 |
| 15 | Savitha | 12000 | -23552.6316 |
| 16 | Mrudul | 19500 | -16052.6316 |
| 17 | Pankaj | 39500 | 3947.3684 |
| 18 | Janardhan | 29500 | -6052.6316 |
| 19 | Sardhar | 29500 | -6052.6316 |
| 20 | Jinnath | 9500 | -26052.6316 |

### Explanation

- A positive value means the employee earns more than the overall average.
- A negative value means the employee earns less than the overall average.
- Zero would mean the employee earns exactly the overall average.

The subquery supplies one scalar value, which is then used in the arithmetic expression.

## 14. Use COALESCE with a Scalar Subquery

A scalar subquery may return NULL.

COALESCE can provide an alternative value when the subquery result is NULL.

### Requirement

Display every department with its average salary. Show zero when a department has no employees.

### Query

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COALESCE(
           (SELECT AVG(E.SALARY)
            FROM EMP E
            WHERE E.DEPT_ID = D.DEPT_ID),
           0
       ) AS AVG_SALARY
FROM DEPT D
ORDER BY D.DEPT_ID;
```

### Inner Query

```sql
SELECT AVG(E.SALARY)
FROM EMP E
WHERE E.DEPT_ID = D.DEPT_ID;
```

For departments without employees, the inner query returns NULL.

### Understand COALESCE

```sql
COALESCE(value, 0)
```

COALESCE returns the first non-NULL expression.

Therefore:

- If the average salary exists, it returns the average.
- If the average salary is NULL, it returns zero.

### Final Output

| DEPT_ID | DEPT_NAME | AVG_SALARY |
|---:|---|---:|
| 20 | Admin | 0 |
| 21 | Marketing | 34000 |
| 22 | Shipping | 45500 |
| 23 | IT | 25625 |
| 24 | Sales | 40000 |
| 25 | Executive | 18000 |
| 26 | Admin | 0 |
| 110 | Acc | 32000 |
| 190 | Contracting | 0 |

### Important

The original average salary is NULL for departments without employees.

COALESCE changes only the displayed result. It does not insert or modify any records.

## 15. Scalar Subquery Returning No Rows

A scalar subquery can return no rows.

When that happens, its scalar result is NULL.

### Example

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       (SELECT E.F_NAME
        FROM EMP E
        WHERE E.DEPT_ID = D.DEPT_ID
        AND E.EMP_ID = 999) AS EMPLOYEE_NAME
FROM DEPT D
ORDER BY D.DEPT_ID;
```

The inner query searches for employee ID 999 in each department.

There is no such employee in the established EMP records.

Therefore, the inner query returns no rows for every department.

### Result

| DEPT_ID | DEPT_NAME | EMPLOYEE_NAME |
|---:|---|---|
| 20 | Admin | NULL |
| 21 | Marketing | NULL |
| 22 | Shipping | NULL |
| 23 | IT | NULL |
| 24 | Sales | NULL |
| 25 | Executive | NULL |
| 26 | Admin | NULL |
| 110 | Acc | NULL |
| 190 | Contracting | NULL |

### Important

A scalar subquery returning no rows produces NULL.

This is different from a subquery returning more than one row, which produces an error in a scalar context.

## 16. Scalar Subquery Returning More Than One Row

A scalar subquery must return at most one row.

Consider the following query:

```sql
SELECT EMP_ID,
       F_NAME,
       (SELECT DEPT_NAME
        FROM DEPT
        WHERE DEPT_NAME = 'Admin') AS DEPARTMENT_NAME
FROM EMP;
```

### Inner Query

```sql
SELECT DEPT_NAME
FROM DEPT
WHERE DEPT_NAME = 'Admin';
```

Inner query output:

| DEPT_NAME |
|---|
| Admin |
| Admin |

The inner query returns two rows.

### Result

MySQL raises an error because the scalar subquery returns more than one row.

### Correct Approach 1: Use IN in a WHERE Clause

If the requirement is to filter employees by departments named Admin, use:

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID IN
      (SELECT DEPT_ID
       FROM DEPT
       WHERE DEPT_NAME = 'Admin');
```

This query returns no rows because departments 20 and 26 have no employees.

### Correct Approach 2: Use a JOIN When Multiple Matching Rows Are Needed

If the requirement is to combine records from tables, a JOIN may be more appropriate.

The correct solution depends on whether the requirement is to retrieve one scalar value, filter against multiple values, or combine multiple result sets.

## 17. Scalar Subquery Returning Multiple Columns

A scalar subquery cannot return multiple columns.

Incorrect:

```sql
SELECT EMP_ID,
       F_NAME,
       (SELECT DEPT_ID, DEPT_NAME
        FROM DEPT
        WHERE DEPT_ID = 22) AS DEPARTMENT_DETAILS
FROM EMP;
```

The inner query returns two columns:

- DEPT_ID
- DEPT_NAME

A scalar expression in the SELECT list expects one column.

### Correct Approach

If both department columns are required, use a JOIN:

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       D.DEPT_ID,
       D.DEPT_NAME
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
ORDER BY E.EMP_ID;
```

This is more appropriate because the requirement is to display multiple related columns.

## 18. Correlated vs Non-Correlated Subqueries in the SELECT List

Both correlated and non-correlated scalar subqueries can be used in the SELECT list.

### Non-Correlated Example

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY,
       (SELECT AVG(SALARY)
        FROM EMP) AS OVERALL_AVG
FROM EMP;
```

The inner query does not refer to any outer-query column.

It calculates the same overall average for every employee.

### Correlated Example

```sql
SELECT E1.EMP_ID,
       E1.F_NAME,
       E1.DEPT_ID,
       (SELECT AVG(E2.SALARY)
        FROM EMP E2
        WHERE E2.DEPT_ID = E1.DEPT_ID) AS DEPT_AVG
FROM EMP E1;
```

The inner query refers to `E1.DEPT_ID`.

Its result depends on the current outer employee's department.

### Comparison

| Feature | Non-Correlated | Correlated |
|---|---|---|
| Outer-column reference | No | Yes |
| Dependency | Independent | Depends on outer row |
| Example | Overall average salary | Department average salary |
| Result across employees | Same value | Can vary by department |

## 19. Subquery in SELECT List vs Subquery in WHERE Clause

The location of a subquery determines how its result is used.

### Subquery in SELECT List

Used to display an additional value.

```sql
SELECT EMP_ID,
       F_NAME,
       (SELECT AVG(SALARY)
        FROM EMP) AS AVG_SALARY
FROM EMP;
```

The average salary appears as an output column.

### Subquery in WHERE Clause

Used to filter records.

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY >
      (SELECT AVG(SALARY)
       FROM EMP);
```

Only employees earning more than the average salary are returned.

### Main Difference

| SELECT List | WHERE Clause |
|---|---|
| Adds a calculated or retrieved value to the output | Filters records |
| Scalar result becomes an output expression | Result is used in a condition |
| Can display a value for every outer row | Determines whether a row is included |

## 20. Subquery in SELECT List vs JOIN

Some SELECT-list scalar subqueries can be rewritten using JOINs.

### Using a Scalar Subquery

Display every department with its employee count.

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       (SELECT COUNT(*)
        FROM EMP E
        WHERE E.DEPT_ID = D.DEPT_ID) AS EMP_COUNT
FROM DEPT D
ORDER BY D.DEPT_ID;
```

### Using a LEFT JOIN

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(E.EMP_ID) AS EMP_COUNT
FROM DEPT D
LEFT JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
ORDER BY D.DEPT_ID;
```

### Final Output

Both queries produce:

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

### Explanation

The scalar subquery calculates the employee count for each department.

The LEFT JOIN combines departments with matching employee records. COUNT(E.EMP_ID) counts matching employees while retaining departments without employees.

### Important

`COUNT(E.EMP_ID)` is used instead of `COUNT(*)`.

With a LEFT JOIN, a department without employees still produces one joined row containing NULL values from EMP.

`COUNT(*)` would count that joined row as one, whereas `COUNT(E.EMP_ID)` correctly returns zero.

Neither method is automatically faster in every situation. Compare execution plans when performance matters.

## 21. Common Mistakes

### Mistake 1: Returning Multiple Rows in a Scalar Subquery

Incorrect:

```sql
SELECT EMP_ID,
       (SELECT DEPT_NAME
        FROM DEPT
        WHERE DEPT_NAME = 'Admin') AS DEPT_NAME
FROM EMP;
```

The inner query returns two rows.

A scalar subquery cannot return multiple rows.

### Mistake 2: Returning Multiple Columns

Incorrect:

```sql
SELECT EMP_ID,
       (SELECT DEPT_ID, DEPT_NAME
        FROM DEPT
        WHERE DEPT_ID = 22)
FROM EMP;
```

A scalar expression requires one column.

### Mistake 3: Forgetting the Correlation Condition

Incorrect:

```sql
SELECT D.DEPT_ID,
       (SELECT COUNT(*)
        FROM EMP E) AS EMP_COUNT
FROM DEPT D;
```

This query displays the overall employee count for every department.

If the requirement is to display department-wise counts, the inner query must be correlated.

Correct:

```sql
SELECT D.DEPT_ID,
       (SELECT COUNT(*)
        FROM EMP E
        WHERE E.DEPT_ID = D.DEPT_ID) AS EMP_COUNT
FROM DEPT D;
```

### Mistake 4: Assuming a No-Row Result Is an Error

A scalar subquery returning no rows produces NULL.

It does not produce a multiple-row error.

### Mistake 5: Confusing Aggregate Results

Compare:

```sql
SELECT AVG(SALARY)
FROM EMP;
```

This calculates the overall average salary.

```sql
SELECT AVG(E.SALARY)
FROM EMP E
WHERE E.DEPT_ID = D.DEPT_ID;
```

This calculates the average salary for the current department.

The second query is correlated.

### Mistake 6: Using COUNT(*) to Count Matching Rows After a LEFT JOIN

Incorrect for this requirement:

```sql
SELECT D.DEPT_ID, COUNT(*)
FROM DEPT D
LEFT JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID;
```

A department without employees still produces a joined row, so COUNT(*) returns one.

Correct:

```sql
SELECT D.DEPT_ID, COUNT(E.EMP_ID)
FROM DEPT D
LEFT JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID;
```

COUNT(E.EMP_ID) counts only non-NULL employee IDs.

## 22. Performance Considerations

A SELECT-list subquery may calculate a value for every outer row logically, particularly when it is correlated.

However, the physical execution strategy is determined by MySQL's optimizer.

Consider these practices:

1. Keep scalar subqueries simple.
2. Ensure the subquery returns at most one row.
3. Use appropriate indexes for matching columns.
4. Avoid unnecessary repeated calculations.
5. Compare a scalar subquery with a JOIN or grouped derived table when appropriate.
6. Use EXPLAIN to inspect the execution plan.
7. Do not assume that rewriting every subquery as a JOIN improves performance.

### Example Using EXPLAIN

```sql
EXPLAIN
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       (SELECT COUNT(*)
        FROM EMP E
        WHERE E.DEPT_ID = D.DEPT_ID) AS EMP_COUNT
FROM DEPT D;
```

EXPLAIN provides information about the execution plan selected by MySQL.

The actual plan depends on the MySQL version, indexes, table statistics and optimizer decisions.

## 23. Practice Questions

Use only the established EMP, DEPT and J_GRADE tables and their original records.

### Basic Level

1. Display every employee with the overall average salary.
2. Display every employee with the overall maximum salary.
3. Display every employee with the overall minimum salary.
4. Display every department with its employee count.
5. Display every department with its average salary.
6. Display every department with its maximum salary.
7. Display every department with its minimum salary.
8. Display every employee with their department name.

### Intermediate Level

9. Display each employee with their department's average salary.
10. Display each employee with their department's employee count.
11. Display each employee with the difference between their salary and the overall average salary.
12. Display every department with zero instead of NULL when no average salary exists.
13. Display departments with their total salary using a scalar subquery.
14. Display each employee with the highest salary in their department.
15. Display every employee with their department's minimum salary.
16. Rewrite a department employee-count scalar subquery using LEFT JOIN and compare the outputs.

### Concept and Interview Questions

17. What is a subquery in the SELECT list?
18. What is a scalar subquery?
19. How many columns can a scalar subquery return?
20. What happens when a scalar subquery returns no rows?
21. What happens when a scalar subquery returns multiple rows?
22. Can a correlated subquery be used in the SELECT list?
23. What is the difference between correlated and non-correlated scalar subqueries?
24. Can aggregate functions be used inside a SELECT-list subquery?
25. What is the difference between a SELECT-list subquery and a WHERE-clause subquery?
26. How can a scalar subquery be rewritten using a JOIN?
27. Why is COUNT(E.EMP_ID) useful with a LEFT JOIN?
28. How can EXPLAIN help analyze SELECT-list subqueries?

## 24. Summary

A subquery in the SELECT list is used to display an additional calculated or retrieved value alongside the outer query's columns.

Important points:

1. A scalar subquery returns one column and at most one row.
2. A scalar subquery returning no rows produces NULL.
3. A scalar subquery returning multiple rows causes an error.
4. A scalar subquery returning multiple columns cannot be used as a scalar expression.
5. Non-correlated subqueries can display the same calculated value for every outer row.
6. Correlated subqueries can calculate row-dependent values.
7. Aggregate functions such as AVG, COUNT, MAX and MIN can be used.
8. COALESCE can replace a NULL scalar result with an alternative value.
9. Some SELECT-list subqueries can be rewritten using JOINs.
10. EXPLAIN helps inspect the execution plan.

**Main concept:** A subquery in the SELECT list allows an additional value to be calculated or retrieved for display alongside the columns returned by the outer query.
