# 12.2 Properties of Subqueries

## 1. Introduction

A subquery is a SQL query written inside another SQL query.

Before learning the different types of subqueries, we need to understand the important properties and rules that govern how subqueries work.

These properties help us:

- Write subqueries correctly.
- Select the appropriate comparison operator.
- Understand how many rows and columns a subquery can return.
- Avoid common SQL errors.
- Understand how MySQL handles subqueries.

Let's learn each property with simple examples.

---

## 2. Property 1: A Subquery Must Be Enclosed in Parentheses

A subquery must be enclosed within parentheses when it is used as a nested query expression.

### Example

**Question:** Display employees whose salary is greater than Pandey's salary.

```sql
SELECT EMP_ID, F_NAME, L_NAME, SALARY
FROM EMP
WHERE SALARY > (SELECT SALARY
                FROM EMP
                WHERE L_NAME = 'Pandey');
```

### Identify the Subquery

```sql
(SELECT SALARY
 FROM EMP
 WHERE L_NAME = 'Pandey')
```

The inner query is enclosed within parentheses.

### Inner Query Output

| SALARY |
|---:|
| 34000 |

### Outer Query Uses the Result

The outer query effectively checks:

```sql
WHERE SALARY > 34000
```

It displays employees whose salary is greater than 34000.

### Remember

- A subquery is enclosed in parentheses.
- The opening parenthesis comes before the inner `SELECT`.
- The closing parenthesis comes after the inner query.

---

## 3. Property 2: Number of Columns Returned by a Subquery

A subquery can return one column or multiple columns.

However, the number of columns returned by the subquery must be compatible with the way the outer query uses the result.

Let's understand this in detail.

### 3.1 Single-Column Subquery

A single-column subquery returns only one column.

**Example:**

```sql
SELECT SALARY
FROM EMP
WHERE L_NAME = 'Pandey';
```

**Output:**

| SALARY |
|---:|
| 34000 |

The subquery returns only one column: `SALARY`.

We can use this result in a scalar comparison.

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > (SELECT SALARY
                FROM EMP
                WHERE L_NAME = 'Pandey');
```

Here:

- Outer query compares one column: `SALARY`.
- Inner query returns one column: `SALARY`.

The comparison is compatible.

### 3.2 Multiple-Column Subquery

A multiple-column subquery returns more than one column.

For example:

```sql
SELECT DEPT_ID, DEPT_NAME
FROM DEPT
WHERE DEPT_ID = 22;
```

**Output:**

| DEPT_ID | DEPT_NAME |
|---:|---|
| 22 | Shipping |

This query returns two columns:

- `DEPT_ID`
- `DEPT_NAME`

A multiple-column subquery can be used when the outer query compares a corresponding combination of columns.

**Example:**

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, JOB_ID
FROM EMP
WHERE (DEPT_ID, JOB_ID) IN
      (SELECT DEPT_ID, JOB_ID
       FROM EMP
       WHERE EMP_ID = 7);
```

### Understand the Inner Query

```sql
SELECT DEPT_ID, JOB_ID
FROM EMP
WHERE EMP_ID = 7;
```

**Inner Query Output:**

| DEPT_ID | JOB_ID |
|---:|---|
| 22 | ST_MAN |

The inner query returns two columns.

The outer query compares the combination:

```sql
(DEPT_ID, JOB_ID)
```

with the combinations returned by the inner query.

### Final Output

| EMP_ID | F_NAME | DEPT_ID | JOB_ID |
|---:|---|---:|---|
| 7 | Shashi | 22 | ST_MAN |

### Important

A multiple-column subquery cannot be used as though it were a single scalar value.

For example, this is not a valid scalar comparison:

```sql
WHERE DEPT_ID = (SELECT DEPT_ID, JOB_ID
                 FROM EMP
                 WHERE EMP_ID = 7);
```

The subquery returns two columns, but the outer condition expects one value for comparison.

**Remember:** The number of columns returned by a subquery must match the comparison structure used by the outer query.

---

## 4. Property 3: ORDER BY in a Subquery

The source Oracle notes state that `ORDER BY` cannot be used in a subquery.

For MySQL, this rule needs clarification.

**MySQL does allow `ORDER BY` in supported subquery contexts.** However, sorting inside a subquery does not automatically guarantee the final display order of the outer query.

Let's understand the difference.

### 4.1 ORDER BY in the Outer Query

**Question:** Display employees earning more than Pandey, sorted by salary in descending order.

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > (SELECT SALARY
                FROM EMP
                WHERE L_NAME = 'Pandey')
ORDER BY SALARY DESC;
```

Here:

- The inner query finds Pandey's salary.
- The outer query retrieves employees earning more than that salary.
- The outer `ORDER BY` sorts the final result.

### 4.2 ORDER BY Inside a Subquery

We can use `ORDER BY` inside a subquery when it has a meaningful purpose.

For example, suppose we want to display the employee who earns the highest salary.

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY = (SELECT SALARY
                FROM EMP
                ORDER BY SALARY DESC
                LIMIT 1);
```

### Understand the Inner Query

```sql
SELECT SALARY
FROM EMP
ORDER BY SALARY DESC
LIMIT 1;
```

Step by step:

1. `ORDER BY SALARY DESC` sorts salaries from highest to lowest.
2. `LIMIT 1` selects the first row.
3. The inner query returns the highest salary.

**Inner Query Output:**

| SALARY |
|---:|
| 85000 |

### Outer Query

The outer query searches for employees whose salary is equal to 85000.

**Final Output:**

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 7 | Shashi | 85000 |

### Important Difference

| ORDER BY in Outer Query | ORDER BY in Inner Query |
|---|---|
| Sorts the final result displayed by the main query. | Can help determine which rows the inner query selects when used with `LIMIT`. |
| Controls the final output order. | Does not automatically control the outer query's final output order. |

**Remember:** If you want the final result sorted, use `ORDER BY` in the outer query.

---

## 5. Property 4: GROUP BY and ORDER BY Are Different

The Oracle notes mention that `GROUP BY` can be used to perform the same function as `ORDER BY` in a subquery.

This statement needs correction.

**GROUP BY and ORDER BY perform different operations. They are not interchangeable.**

### GROUP BY

`GROUP BY` combines rows having the same value in specified columns into groups.

Example:

```sql
SELECT DEPT_ID, COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID;
```

This query groups employees by department and counts the employees in each department.

### ORDER BY

`ORDER BY` sorts the result.

Example:

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
ORDER BY SALARY DESC;
```

This query sorts employee records from the highest salary to the lowest salary.

### Difference

| GROUP BY | ORDER BY |
|---|---|
| Groups rows having common values. | Sorts the result rows. |
| Commonly used with aggregate functions. | Used to arrange rows in a particular order. |
| Does not guarantee a particular display order. | Controls the requested display order. |

**Remember:** GROUP BY is for grouping. ORDER BY is for sorting.

---

## 6. Property 5: A Subquery Can Return One Row or Multiple Rows

A subquery can return different numbers of rows depending on its condition.

It may return:

1. Zero rows.
2. One row.
3. Multiple rows.

Let's understand each situation.

### 6.1 Subquery Returning Zero Rows

**Example:**

```sql
SELECT SALARY
FROM EMP
WHERE L_NAME = 'Unknown';
```

No employee in our established EMP records has the last name `Unknown`.

**Output:**

No rows returned.

A subquery returning zero rows is not necessarily an error.

When a scalar subquery returns zero rows, MySQL treats its value as `NULL`.

### 6.2 Subquery Returning One Row

**Example:**

```sql
SELECT SALARY
FROM EMP
WHERE L_NAME = 'Pandey';
```

**Output:**

| SALARY |
|---:|
| 34000 |

The subquery returns one row and one column.

We can use this value in a scalar comparison.

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > (SELECT SALARY
                FROM EMP
                WHERE L_NAME = 'Pandey');
```

### 6.3 Subquery Returning Multiple Rows

**Example:**

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_NAME = 'Admin';
```

**Output:**

| DEPT_ID |
|---:|
| 20 |
| 26 |

The subquery returns two rows.

To compare an employee's department ID against these multiple values, we can use `IN`.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID IN (SELECT DEPT_ID
                  FROM DEPT
                  WHERE DEPT_NAME = 'Admin');
```

**Final Output:**

No rows returned.

The inner query returns department IDs 20 and 26, but no employee belongs to either department.

---

## 7. Property 6: Choose the Correct Operator Based on the Subquery Result

The comparison operator must be appropriate for the type of result returned by the subquery.

### 7.1 Using = with a Single-Value Subquery

**Question:** Display employees working in the same department as Prabhakaran.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID = (SELECT DEPT_ID
                 FROM EMP
                 WHERE F_NAME = 'Prabhakaran');
```

The inner query returns one department ID: 22.

The `=` operator compares each employee's department ID with 22.

### 7.2 Using IN with a Multiple-Row Subquery

**Question:** Display employee IDs whose department IDs exist in the DEPT table.

```sql
SELECT EMP_ID
FROM EMP
WHERE DEPT_ID IN (SELECT DEPT_ID
                  FROM DEPT);
```

The inner query returns multiple department IDs.

`IN` checks whether an employee's department ID matches any value returned by the inner query.

### 7.3 What Happens If We Use = with Multiple Rows?

Consider:

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE DEPT_ID = (SELECT DEPT_ID
                 FROM DEPT
                 WHERE DEPT_NAME = 'Admin');
```

The inner query returns:

| DEPT_ID |
|---:|
| 20 |
| 26 |

But `=` in this scalar comparison expects at most one value.

MySQL raises an error because the subquery returns more than one row.

### Correct Query

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE DEPT_ID IN (SELECT DEPT_ID
                  FROM DEPT
                  WHERE DEPT_NAME = 'Admin');
```

### Remember

| Subquery Result | Suitable Comparison |
|---|---|
| One value | `=`, `>`, `<`, `>=`, `<=`, `<>` and other compatible scalar comparisons |
| Multiple values | `IN`, `NOT IN`, `ANY`, `SOME`, `ALL` |
| Check whether matching rows exist | `EXISTS`, `NOT EXISTS` |

These operators will be explained individually with practical examples in their respective lessons.

---

## 8. Property 7: A Scalar Subquery Must Return at Most One Row and One Column

A scalar subquery is a subquery used where a single value is expected.

For example:

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > (SELECT SALARY
                FROM EMP
                WHERE L_NAME = 'Pandey');
```

The inner query returns one column and one row.

The outer query uses the returned salary as a single value.

### What If It Returns No Rows?

A scalar subquery returning no rows produces `NULL`.

### What If It Returns More Than One Row?

MySQL raises an error because a scalar subquery cannot provide multiple rows where only one value is expected.

### Example of a Multiple-Row Error

```sql
SELECT SALARY
FROM EMP
WHERE L_NAME IN ('Pandey', 'Singh');
```

This inner query returns two salaries:

| SALARY |
|---:|
| 34000 |
| 12000 |

Using the same query as a scalar subquery with `=` would cause an error:

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY = (SELECT SALARY
                FROM EMP
                WHERE L_NAME IN ('Pandey', 'Singh'));
```

The subquery returns two rows, but the outer comparison expects one scalar value.

A suitable alternative is:

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY IN (SELECT SALARY
                 FROM EMP
                 WHERE L_NAME IN ('Pandey', 'Singh'));
```

This uses `IN` to compare against multiple returned values.

---

## 9. Property 8: A Subquery Can Be Nested Inside Another Subquery

A subquery can contain another subquery.

This is called a nested subquery.

In such a structure, we may have:

- Main query.
- Inner subquery.
- Another subquery inside that inner subquery.

### Example

Display employees whose salary is greater than the average salary of employees working in the same department as Prabhakaran.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY > (SELECT AVG(SALARY)
                FROM EMP
                WHERE DEPT_ID = (SELECT DEPT_ID
                                 FROM EMP
                                 WHERE F_NAME = 'Prabhakaran'));
```

### Understand the Innermost Query

```sql
SELECT DEPT_ID
FROM EMP
WHERE F_NAME = 'Prabhakaran';
```

Output:

| DEPT_ID |
|---:|
| 22 |

### Understand the Middle Query

The department ID returned by the innermost query is used here:

```sql
SELECT AVG(SALARY)
FROM EMP
WHERE DEPT_ID = 22;
```

Output:

| AVG(SALARY) |
|---:|
| 45500 |

### Understand the Main Query

The outer query effectively checks:

```sql
WHERE SALARY > 45500
```

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 3 | DEEP | 24 | 55000 |
| 7 | Shashi | 22 | 85000 |
| 10 | Adam | 110 | 53000 |
| 11 | Meghana | 24 | 53000 |
| 14 | Mamatha | 23 | 46000 |

### Execution Order for Understanding

```text
Innermost Query
      |
      v
Find Prabhakaran's DEPT_ID
      |
      v
Returns 22
      |
      v
Middle Subquery
      |
      v
Find average salary in DEPT_ID 22
      |
      v
Returns 45500
      |
      v
Main Query
      |
      v
Find employees earning more than 45500
      |
      v
Final Output
```

This example shows how one subquery can provide information to another subquery, which then provides information to the main query.

---

## 10. Property 9: A Subquery Can Be Used in Different Parts of a SQL Statement

Subqueries are not restricted to the `WHERE` clause.

Depending on the query structure, they can be used in different parts of a SQL statement.

Common locations include:

- `WHERE` clause.
- `HAVING` clause.
- `FROM` clause.
- `SELECT` list.

The rules and requirements differ depending on where the subquery is placed.

### 10.1 Subquery in WHERE

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > (SELECT AVG(SALARY)
                FROM EMP);
```

The subquery provides the average salary used by the `WHERE` condition.

### 10.2 Subquery in HAVING

```sql
SELECT DEPT_ID, AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) > (SELECT AVG(SALARY)
                      FROM EMP);
```

The subquery provides the overall average salary.

The `HAVING` clause compares each department's average salary with that overall average.

### 10.3 Subquery in FROM

```sql
SELECT D.DEPT_ID, D.AVG_SALARY
FROM (SELECT DEPT_ID, AVG(SALARY) AS AVG_SALARY
      FROM EMP
      GROUP BY DEPT_ID) AS D;
```

The inner query produces a result set containing department IDs and average salaries.

The outer query retrieves data from that result set.

**Important:** A subquery used as a derived table in the `FROM` clause must have a table alias in MySQL. Here, the alias is `D`.

### 10.4 Subquery in SELECT

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY,
       (SELECT AVG(SALARY)
        FROM EMP) AS OVERALL_AVG_SALARY
FROM EMP;
```

The subquery calculates the overall average salary and displays it as an additional column in the result.

These placements will be studied in detail with their own examples and rules.

---

## 11. Property 10: A Subquery Must Return Compatible Data Types

When comparing a column with a subquery result, the values should have compatible data types.

For example, comparing a numeric salary with another numeric salary is appropriate.

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > (SELECT SALARY
                FROM EMP
                WHERE L_NAME = 'Pandey');
```

Here:

- Outer column: `SALARY`
- Inner query result: `SALARY`
- Both are numeric values.

The comparison is appropriate.

When writing subqueries, always understand the data type returned by the inner query and the data type expected by the outer expression.

---

## 12. Complete Summary of Subquery Properties

| No. | Property | Explanation |
|---:|---|---|
| 1 | Parentheses | A subquery is enclosed in parentheses. |
| 2 | Number of columns | A subquery can return one or multiple columns, depending on the comparison structure. |
| 3 | ORDER BY | MySQL supports ORDER BY in appropriate subquery contexts; it does not automatically sort the final outer result. |
| 4 | GROUP BY | Groups records; it does not replace ORDER BY. |
| 5 | Number of rows | A subquery can return zero, one or multiple rows. |
| 6 | Comparison operators | Choose operators according to the number and type of values returned. |
| 7 | Scalar subquery | Must return at most one row and one column. |
| 8 | Nested subquery | A subquery can contain another subquery. |
| 9 | Placement | Subqueries can appear in WHERE, HAVING, FROM and SELECT, among other supported contexts. |
| 10 | Data types | Returned values must be suitable for the outer expression. |

---

## 13. Practice Questions

Try to answer these questions after understanding the properties.

### Question 1

Write a subquery to display employees whose salary is greater than Pandey's salary.

**Concept:** Parentheses and single-value comparison.

### Question 2

Write a query to display employees who work in the same department as Prabhakaran.

**Concept:** Single-row subquery and `=` operator.

### Question 3

Write a query to display employees whose department IDs match the department IDs returned by the DEPT table.

**Concept:** Multiple-row subquery and `IN` operator.

### Question 4

Write a query to display the employee who earns the highest salary using `ORDER BY` and `LIMIT` inside a subquery.

**Concept:** ORDER BY inside a subquery.

### Question 5

Write a query to display employees whose salary is greater than the average salary of Prabhakaran's department.

**Concept:** Nested subqueries and aggregate functions.

### Question 6

Write a query to display department IDs and average salaries for departments whose average salary is greater than the overall employee average salary.

**Concept:** GROUP BY, HAVING and subquery.

### Question 7

Write a query to display each employee's salary along with the overall average salary in an additional column.

**Concept:** Subquery in the SELECT list.

---

## 14. Important Points to Remember

1. A subquery is written inside another SQL query.
2. A subquery must be enclosed in parentheses.
3. A subquery can return one or multiple columns.
4. A subquery can return zero, one or multiple rows.
5. A scalar subquery must return at most one row and one column.
6. Use `=` for a single-value comparison and suitable multiple-value operators when the subquery returns multiple values.
7. MySQL supports `ORDER BY` in appropriate subquery contexts.
8. `GROUP BY` and `ORDER BY` have different purposes.
9. A subquery can contain another subquery.
10. Subqueries can be placed in different parts of a SQL statement.
11. A derived table in the `FROM` clause requires an alias in MySQL.

**Main concept:** Before writing the outer query, understand what the inner query returns: how many rows, how many columns and what type of values. This helps you choose the correct operator and write a valid SQL statement.
