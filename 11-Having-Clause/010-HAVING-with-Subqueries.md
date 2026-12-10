# HAVING with Subqueries in MySQL

## 1. Introduction

A subquery is a query written inside another SQL query.

In MySQL, we can use subqueries inside the `HAVING` clause to compare group-level aggregate values with values calculated by another query.

A subquery used inside `HAVING` can help answer questions such as:

- Display departments whose average salary is greater than the overall average salary.
- Display departments whose total salary is greater than a specified department's total salary.
- Display departments whose employee count is greater than the average department employee count.
- Display departments whose maximum salary is greater than the overall average salary.
- Display departments whose total salary is greater than the average department salary total.

All examples use the existing `EMP` and `DEPT` practice tables and their original records.

## 2. Basic Syntax

```sql
SELECT column_name,
       AGGREGATE_FUNCTION(column_name)
FROM table_name
GROUP BY column_name
HAVING AGGREGATE_FUNCTION(column_name) operator
       (subquery);
```

**Explanation:**

1. The outer query retrieves records and creates groups.
2. The aggregate function calculates a value for each group.
3. The subquery calculates another value.
4. HAVING compares the outer group's aggregate value with the subquery result.
5. Only groups satisfying the condition are returned.

## 3. Understanding a Subquery in HAVING

### Example 1: Display Departments Whose Average Salary Is Greater Than the Overall Average Salary

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) >
       (
           SELECT AVG(SALARY)
           FROM EMP
       )
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 22 | 45500.0000 |
| 24 | 40000.0000 |

**Explanation:**

The inner query:

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Calculates the overall average salary.

Result:

```text
35552.6316
```

The outer query:

1. Groups employees by department.
2. Calculates the average salary of each department.
3. Compares each department's average with the overall average.
4. Returns departments whose average salary is greater than the overall average.

Department 21 has an average salary of 34000, so it is excluded.

Department 24 has an average salary of 40000, so it is included.

## 4. HAVING with a Scalar Subquery

A scalar subquery returns a single value.

It can be used with comparison operators such as:

- `=`
- `>`
- `<`
- `>=`
- `<=`
- `<>`

### Example 1: Display Departments Whose Total Salary Is Greater Than 100000

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) >
       (
           SELECT 100000
       )
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 22 | 273000 |
| 23 | 102500 |
| 24 | 120000 |
| 110 | 128000 |

**Explanation:**

The inner query returns the single value `100000`.

The outer query calculates department-wise salary totals and returns groups whose total is greater than that value.

### Example 2: Display Departments Whose Average Salary Is Greater Than the Salary of Employee 1

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) >
       (
           SELECT SALARY
           FROM EMP
           WHERE EMP_ID = 1
       )
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 22 | 45500.0000 |
| 24 | 40000.0000 |

**Explanation:**

The inner query retrieves the salary of employee 1.

Employee 1's salary is 34000.

The outer query displays departments whose average salary is greater than 34000.

**Important:** A scalar subquery used with a comparison operator must return exactly one row and one column. If it returns more than one row, MySQL raises an error.

## 5. HAVING with an Aggregate Subquery

We can use aggregate functions inside a subquery to calculate comparison values.

### Example 1: Display Departments Whose Average Salary Is Greater Than the Overall Average Salary

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) >
       (
           SELECT AVG(SALARY)
           FROM EMP
       )
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 22 | 45500.0000 |
| 24 | 40000.0000 |

### Example 2: Display Departments Whose Minimum Salary Is Greater Than the Overall Minimum Salary

```sql
SELECT DEPT_ID,
       MIN(SALARY) AS MINIMUM_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MIN(SALARY) >
       (
           SELECT MIN(SALARY)
           FROM EMP
       )
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | MINIMUM_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 28500 |
| 23 | 12000 |
| 24 | 12000 |
| 25 | 18000 |

**Explanation:**

The overall minimum salary is 9500.

The outer query returns departments whose minimum salary is greater than 9500.

Department 110 is excluded because its minimum salary is exactly 9500.

### Example 3: Display Departments Whose Maximum Salary Is Greater Than the Overall Average Salary

```sql
SELECT DEPT_ID,
       MAX(SALARY) AS MAXIMUM_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MAX(SALARY) >
       (
           SELECT AVG(SALARY)
           FROM EMP
       )
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | MAXIMUM_SALARY |
|---:|---:|
| 22 | 85000 |
| 24 | 55000 |
| 110 | 53000 |

## 6. HAVING with a Subquery Using GROUP BY

A subquery can also contain `GROUP BY` to calculate values separately for each group.

### Example 1: Display Departments Whose Total Salary Is Greater Than the Average Department Total Salary

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) >
       (
           SELECT AVG(DEPARTMENT_TOTAL)
           FROM
           (
               SELECT SUM(SALARY) AS DEPARTMENT_TOTAL
               FROM EMP
               GROUP BY DEPT_ID
           ) AS DEPARTMENT_TOTALS
       )
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 22 | 273000 |
| 23 | 102500 |
| 24 | 120000 |
| 110 | 128000 |

**Explanation:**

The innermost query:

```sql
SELECT SUM(SALARY) AS DEPARTMENT_TOTAL
FROM EMP
GROUP BY DEPT_ID;
```

Calculates the total salary for each department.

Its values are:

| DEPT_ID | DEPARTMENT_TOTAL |
|---:|---:|
| 21 | 34000 |
| 22 | 273000 |
| 23 | 102500 |
| 24 | 120000 |
| 25 | 18000 |
| 110 | 128000 |

The middle query calculates the average of these six department totals.

\[
\frac{675500}{6}=112583.3333
\]

The outer query displays departments whose total salary is greater than 112583.3333.

Department 23 has a total salary of 102500, which is below the average, so it should not appear.

**Correct output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 22 | 273000 |
| 24 | 120000 |
| 110 | 128000 |

**Important:** The nested derived table requires an alias in MySQL. Here, `DEPARTMENT_TOTALS` is the alias.

## 7. HAVING with IN and a Subquery

`IN` checks whether a value matches any value returned by a subquery.

### Example 1: Display Departments Whose Average Salary Matches One of the Department Maximum Salaries

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) IN
       (
           SELECT MAX(SALARY)
           FROM EMP
           GROUP BY DEPT_ID
       )
ORDER BY DEPT_ID;
```

**Explanation:**

1. The inner query calculates the maximum salary for each department.
2. The outer query calculates the average salary for each department.
3. IN checks whether each department's average salary matches any maximum salary returned by the subquery.

This example demonstrates the use of `IN` with a multi-row subquery. The result depends on the actual values in the practice table.

## 8. HAVING with ANY and a Subquery

`ANY` compares a value with the values returned by a subquery.

The condition is true when the comparison is true for at least one value returned by the subquery.

### Example 1: Display Departments Whose Average Salary Is Greater Than ANY Department Minimum Salary

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) > ANY
       (
           SELECT MIN(SALARY)
           FROM EMP
           GROUP BY DEPT_ID
       )
ORDER BY DEPT_ID;
```

**Explanation:**

1. The inner query calculates minimum salary department-wise.
2. The outer query calculates average salary department-wise.
3. `> ANY` returns a department when its average salary is greater than at least one minimum salary returned by the subquery.

Because the department minimum salaries include 9500, 12000, 18000, 28500 and 34000, this condition is true for every department in the existing EMP data.

## 9. HAVING with ALL and a Subquery

`ALL` compares a value with every value returned by a subquery.

The condition is true only when the comparison is true for all returned values.

### Example 1: Display Departments Whose Average Salary Is Greater Than ALL Department Minimum Salaries

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) > ALL
       (
           SELECT MIN(SALARY)
           FROM EMP
           GROUP BY DEPT_ID
       )
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 21 | 34000.0000 |
| 22 | 45500.0000 |
| 23 | 25625.0000 |
| 24 | 40000.0000 |
| 110 | 32000.0000 |

**Explanation:**

The largest department minimum salary is 34000.

The condition requires the average salary to be greater than every department minimum salary.

Department 21 has an average salary of exactly 34000, so it is excluded.

Department 25 has an average salary of 18000, so it is also excluded.

## 10. HAVING with EXISTS and a Correlated Subquery

`EXISTS` checks whether a subquery returns at least one row.

A correlated subquery refers to a column from the outer query.

### Example 1: Display Departments Having at Least One Employee Earning More Than 50000

```sql
SELECT E.DEPT_ID,
       AVG(E.SALARY) AS AVERAGE_SALARY
FROM EMP E
GROUP BY E.DEPT_ID
HAVING EXISTS
       (
           SELECT 1
           FROM EMP E2
           WHERE E2.DEPT_ID = E.DEPT_ID
           AND E2.SALARY > 50000
       )
ORDER BY E.DEPT_ID;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 22 | 45500.0000 |
| 24 | 40000.0000 |
| 110 | 32000.0000 |

**Explanation:**

1. The outer query groups employees by department.
2. The subquery checks employees belonging to the current outer department.
3. `E2.DEPT_ID = E.DEPT_ID` connects the inner query to the outer group.
4. `E2.SALARY > 50000` checks whether that department has at least one employee earning more than 50000.
5. EXISTS returns true when at least one matching employee is found.

**Important:** `EXISTS` checks whether rows exist. The `SELECT 1` expression is commonly used because the actual selected value is not important.

## 11. HAVING with NOT EXISTS and a Correlated Subquery

`NOT EXISTS` checks whether a subquery returns no rows.

### Example 1: Display Departments Having No Employee Earning More Than 50000

```sql
SELECT E.DEPT_ID,
       COUNT(E.EMP_ID) AS TOTAL_EMPLOYEES
FROM EMP E
GROUP BY E.DEPT_ID
HAVING NOT EXISTS
       (
           SELECT 1
           FROM EMP E2
           WHERE E2.DEPT_ID = E.DEPT_ID
           AND E2.SALARY > 50000
       )
ORDER BY E.DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_EMPLOYEES |
|---:|---:|
| 21 | 1 |
| 23 | 4 |
| 25 | 1 |

**Explanation:**

The subquery checks whether the current department has any employee earning more than 50000.

`NOT EXISTS` returns true only when no such employee exists.

Therefore, departments 22, 24 and 110 are excluded.

## 12. HAVING with a Subquery Using JOIN

A subquery can use JOIN operations to retrieve comparison values.

### Example 1: Display Departments Whose Average Salary Is Greater Than the Average Salary of Department 22

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       AVG(E.SALARY) AS AVERAGE_SALARY
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING AVG(E.SALARY) >
       (
           SELECT AVG(E2.SALARY)
           FROM EMP E2
           WHERE E2.DEPT_ID = 22
       )
ORDER BY D.DEPT_ID;
```

**Output:**

No rows are returned.

**Explanation:**

Department 22 has an average salary of 45500.

The outer query searches for departments whose average salary is greater than 45500.

No department in the existing EMP records has an average salary greater than 45500.

## 13. Combining WHERE, GROUP BY, HAVING and a Subquery

We can combine all these clauses to filter records and compare group-level calculations.

### Example 1: Display Departments Whose Average Salary Among Employees Earning More Than 20000 Is Greater Than the Overall Average Salary

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
WHERE SALARY > 20000
GROUP BY DEPT_ID
HAVING AVG(SALARY) >
       (
           SELECT AVG(SALARY)
           FROM EMP
       )
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 22 | 45500.0000 |
| 24 | 54000.0000 |
| 110 | 39500.0000 |

**Explanation:**

1. WHERE selects employees earning more than 20000.
2. GROUP BY creates department-wise groups from those employees.
3. AVG(SALARY) calculates the average salary of each filtered group.
4. The subquery calculates the overall average salary from all EMP records.
5. HAVING compares each filtered department average with the overall average.

The overall average salary is 35552.6316.

## 14. Important Points

1. A subquery is a query written inside another query.
2. A scalar subquery returns one value.
3. A multi-row subquery returns multiple rows.
4. A subquery can be used inside HAVING.
5. Aggregate functions can be used inside subqueries.
6. A subquery can contain GROUP BY.
7. `IN` checks whether a value matches any value returned by a subquery.
8. `ANY` requires the comparison to be true for at least one returned value.
9. `ALL` requires the comparison to be true for every returned value.
10. `EXISTS` checks whether at least one row is returned.
11. `NOT EXISTS` checks whether no rows are returned.
12. A correlated subquery refers to a column from the outer query.
13. A scalar subquery used with a comparison operator must return one row and one column.
14. A derived table in the FROM clause must have an alias in MySQL.
15. WHERE filters individual records before grouping.
16. HAVING filters groups after aggregate calculations.

## 15. Common Mistakes

### Mistake 1: Scalar Subquery Returning Multiple Rows

Incorrect:

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) >
       (
           SELECT SALARY
           FROM EMP
       );
```

**Reason:**

The inner query returns multiple salary rows. The `>` comparison expects a single value from this scalar subquery.

Correct:

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) >
       (
           SELECT AVG(SALARY)
           FROM EMP
       );
```

### Mistake 2: Using WHERE for Aggregate Conditions

Incorrect:

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
WHERE AVG(SALARY) > 30000
GROUP BY DEPT_ID;
```

Correct:

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) > 30000;
```

### Mistake 3: Forgetting the Alias for a Derived Table

Incorrect:

```sql
SELECT AVG(DEPARTMENT_TOTAL)
FROM
(
    SELECT SUM(SALARY) AS DEPARTMENT_TOTAL
    FROM EMP
    GROUP BY DEPT_ID
);
```

Correct:

```sql
SELECT AVG(DEPARTMENT_TOTAL)
FROM
(
    SELECT SUM(SALARY) AS DEPARTMENT_TOTAL
    FROM EMP
    GROUP BY DEPT_ID
) AS DEPARTMENT_TOTALS;
```

### Mistake 4: Confusing ANY and ALL

- `ANY` requires at least one comparison to be true.
- `ALL` requires every comparison to be true.

They produce different results when a subquery returns multiple values.

## 16. Practice Questions

Write MySQL queries using the existing EMP and DEPT tables.

1. Display departments whose average salary is greater than the overall average salary.
2. Display departments whose total salary is greater than 100000 using a scalar subquery.
3. Display departments whose average salary is greater than the salary of employee 1.
4. Display departments whose minimum salary is greater than the overall minimum salary.
5. Display departments whose maximum salary is greater than the overall average salary.
6. Display departments whose total salary is greater than the average department total salary.
7. Display departments whose average salary matches any department maximum salary using IN.
8. Display departments whose average salary is greater than ANY department minimum salary.
9. Display departments whose average salary is greater than ALL department minimum salaries.
10. Display departments having at least one employee earning more than 50000 using EXISTS.
11. Display departments having no employee earning more than 50000 using NOT EXISTS.
12. Display department names whose average salary is greater than the average salary of department 22.
13. Display departments whose average salary among employees earning more than 20000 is greater than the overall average salary.
14. Display departments whose total salary is greater than the total salary of department 25.
15. Display departments whose employee count is greater than the average employee count per department.

## 17. Interview Questions and Answers

**Q1. What is a subquery?**

A subquery is a query written inside another SQL query.

**Q2. Can we use a subquery inside HAVING?**

Yes. A subquery can be used inside HAVING to compare aggregate values with values returned by another query.

**Q3. What is a scalar subquery?**

A scalar subquery returns exactly one row and one column.

**Q4. What happens if a scalar subquery returns multiple rows?**

MySQL raises an error when a scalar comparison subquery returns more than one row.

**Q5. Can we use aggregate functions inside a subquery?**

Yes. Functions such as SUM(), AVG(), MIN(), MAX() and COUNT() can be used inside a subquery.

**Q6. What is a correlated subquery?**

A correlated subquery refers to a column from the outer query and is evaluated in relation to the outer query's rows or groups.

**Q7. What is the difference between IN and EXISTS?**

IN checks whether a value matches a value returned by a subquery. EXISTS checks whether the subquery returns at least one row.

**Q8. What is the difference between ANY and ALL?**

ANY requires at least one comparison to be true. ALL requires every comparison to be true.

**Q9. What is NOT EXISTS?**

NOT EXISTS returns true when the subquery returns no rows.

**Q10. Can a subquery contain GROUP BY?**

Yes. A subquery can group records and calculate aggregate values for each group.

**Q11. Can we combine JOIN and subqueries inside HAVING?**

Yes. The outer query and the subquery can use JOIN operations where required.

**Q12. Why does a derived table need an alias in MySQL?**

MySQL requires a derived table in the FROM clause to have a table alias so that it can be referenced as a table expression.
