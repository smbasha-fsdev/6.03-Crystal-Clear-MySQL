# 12.4 Single-Row Subqueries

## 1. What Is a Single-Row Subquery?

A **Single-Row Subquery** is a subquery that returns only one row from the inner query.

The outer query uses the value returned by the inner query to perform a comparison or another operation.

In simple words:

1. The inner query retrieves one row.
2. The inner query returns the required value.
3. The outer query uses that value.
4. The outer query produces the final result.

### Basic Syntax

```sql
SELECT column_names
FROM table_name
WHERE column_name comparison_operator
      (SELECT column_name
       FROM table_name
       WHERE condition);
```

### Important Points

- A single-row subquery returns one row.
- A scalar comparison normally requires one column and at most one row.
- Single-row comparison operators can be used with scalar subqueries.
- If the subquery returns more than one row, a scalar comparison raises an error.
- If the subquery returns no rows, its scalar result is `NULL`.

**Remember:** Single-row refers to the number of rows returned, not the number of columns in the outer query.

---

## 2. Understanding a Single-Row Subquery with a Simple Example

### Question

Display employees whose salary is greater than Pandey's salary.

### Step 1: Understand the Requirement

We need to find employees whose salary is greater than the salary of Pandey.

First, we need to find Pandey's salary.

### Step 2: Write the Inner Query

```sql
SELECT SALARY
FROM EMP
WHERE L_NAME = 'Pandey';
```

### Step 3: Execute the Inner Query

The matching employee record is:

| EMP_ID | F_NAME | L_NAME | SALARY |
|---:|---|---|---:|
| 1 | Akash | Pandey | 34000 |

The inner query returns:

| SALARY |
|---:|
| 34000 |

The inner query returns one row and one column.

### Step 4: Write the Outer Query

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > 34000;
```

The outer query retrieves employees whose salary is greater than 34000.

### Step 5: Combine Both Queries

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > (SELECT SALARY
                FROM EMP
                WHERE L_NAME = 'Pandey');
```

### Final Output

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

### Explanation

1. The inner query finds Pandey's salary.
2. It returns 34000.
3. The outer query compares every employee's salary with 34000.
4. Employees earning more than 34000 are displayed.

---

## 3. Single-Row Comparison Operators

Single-row subqueries are commonly used with the following comparison operators:

| Operator | Meaning |
|---|---|
| `=` | Equal to |
| `<>` | Not equal to |
| `!=` | Not equal to |
| `>` | Greater than |
| `<` | Less than |
| `>=` | Greater than or equal to |
| `<=` | Less than or equal to |

Let's understand each operator using practical examples.

---

## 4. Single-Row Subquery Using the Equal To (=) Operator

The `=` operator checks whether two values are equal.

### Question

Display employees whose job ID is the same as King's job ID.

### Step 1: Find King's Job ID

```sql
SELECT JOB_ID
FROM EMP
WHERE L_NAME = 'King';
```

### Inner Query Output

| JOB_ID |
|---|
| ST_CLERK |

The inner query returns one row containing `ST_CLERK`.

### Step 2: Understand the Outer Query

The outer query should retrieve employees whose job ID is equal to `ST_CLERK`.

### Step 3: Complete Query

```sql
SELECT EMP_ID, F_NAME, JOB_ID
FROM EMP
WHERE JOB_ID = (SELECT JOB_ID
                FROM EMP
                WHERE L_NAME = 'King');
```

### Final Output

| EMP_ID | F_NAME | JOB_ID |
|---:|---|---|
| 8 | Andy | ST_CLERK |
| 9 | Daniel | ST_CLERK |
| 10 | Adam | ST_CLERK |
| 11 | Meghana | ST_CLERK |

### Explanation

- Inner query finds King's job ID.
- The returned value is `ST_CLERK`.
- The outer query checks which employees have the same job ID.
- All matching employees are displayed.

**Remember:** Use `=` when the inner query provides one value and the requirement is to find an equal value.

---

## 5. Single-Row Subquery Using the Not Equal To (<> and !=) Operators

The `<>` and `!=` operators both mean **not equal to** in MySQL.

They check whether two values are different.

### Question

Display employees whose salary is not equal to Pandey's salary.

### Step 1: Find Pandey's Salary

```sql
SELECT SALARY
FROM EMP
WHERE L_NAME = 'Pandey';
```

### Inner Query Output

| SALARY |
|---:|
| 34000 |

### Step 2: Understand the Outer Query

The outer query should retrieve employees whose salary is different from 34000.

### Step 3: Complete Query Using <>

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY <> (SELECT SALARY
                 FROM EMP
                 WHERE L_NAME = 'Pandey');
```

### Explanation

The condition effectively becomes:

```sql
WHERE SALARY <> 34000;
```

It excludes the employee whose salary is exactly 34000.

### Alternative Using !=

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY != (SELECT SALARY
                 FROM EMP
                 WHERE L_NAME = 'Pandey');
```

Both queries produce the same result.

**Remember:**

- `<>` means not equal to.
- `!=` also means not equal to in MySQL.
- Both can be used for this comparison.

---

## 6. Single-Row Subquery Using the Greater Than (>) Operator

The `>` operator checks whether one value is greater than another value.

### Question

Display employees whose salary is greater than Pandey's salary.

### Query

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > (SELECT SALARY
                FROM EMP
                WHERE L_NAME = 'Pandey');
```

### Inner Query Output

| SALARY |
|---:|
| 34000 |

### Outer Query Condition

```sql
WHERE SALARY > 34000;
```

### Final Output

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

### Explanation

The outer query displays only employees whose salary is strictly greater than 34000.

An employee earning exactly 34000 is not included.

---

## 7. Single-Row Subquery Using the Less Than (<) Operator

The `<` operator checks whether one value is less than another value.

### Question

Display employees whose salary is less than Pandey's salary.

### Query

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY < (SELECT SALARY
                FROM EMP
                WHERE L_NAME = 'Pandey');
```

### Inner Query Output

| SALARY |
|---:|
| 34000 |

### Outer Query Condition

```sql
WHERE SALARY < 34000;
```

### Final Output

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 5 | John | 18000 |
| 8 | Andy | 28500 |
| 9 | Daniel | 12000 |
| 12 | Madavan | 25000 |
| 15 | Savitha | 12000 |
| 16 | Mrudul | 19500 |
| 18 | Janardhan | 29500 |
| 19 | Sardhar | 29500 |
| 20 | Jinnath | 9500 |

### Explanation

The outer query retrieves employees whose salary is strictly less than 34000.

An employee earning exactly 34000 is not included.

---

## 8. Single-Row Subquery Using the Greater Than or Equal To (>=) Operator

The `>=` operator checks whether a value is greater than or equal to another value.

### Question

Display employees whose salary is greater than or equal to Pandey's salary.

### Query

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY >= (SELECT SALARY
                 FROM EMP
                 WHERE L_NAME = 'Pandey');
```

### Inner Query Output

| SALARY |
|---:|
| 34000 |

### Outer Query Condition

```sql
WHERE SALARY >= 34000;
```

### Final Output

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 1 | Akash | 34000 |
| 2 | Prabhakaran | 45000 |
| 3 | DEEP | 55000 |
| 4 | Ashwin | 36000 |
| 7 | Shashi | 85000 |
| 10 | Adam | 53000 |
| 11 | Meghana | 53000 |
| 13 | Braven | 45500 |
| 14 | Mamatha | 46000 |
| 17 | Pankaj | 39500 |

### Explanation

The `>=` operator includes:

- Employees earning more than 34000.
- Employees earning exactly 34000.

Therefore, Pandey is also included because his salary equals 34000.

---

## 9. Single-Row Subquery Using the Less Than or Equal To (<=) Operator

The `<=` operator checks whether a value is less than or equal to another value.

### Question

Display employees whose salary is less than or equal to Pandey's salary.

### Query

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY <= (SELECT SALARY
                 FROM EMP
                 WHERE L_NAME = 'Pandey');
```

### Inner Query Output

| SALARY |
|---:|
| 34000 |

### Outer Query Condition

```sql
WHERE SALARY <= 34000;
```

### Final Output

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

### Explanation

The `<=` operator includes:

- Employees earning less than 34000.
- Employees earning exactly 34000.

Therefore, Pandey is also included.

---

## 10. Single-Row Subquery Using an Aggregate Function

Aggregate functions can also be used inside single-row subqueries.

Common aggregate functions include:

- `COUNT()`
- `SUM()`
- `AVG()`
- `MIN()`
- `MAX()`

An aggregate function without a `GROUP BY` clause normally returns one result row.

Let's understand some examples.

### 10.1 Employees Earning More Than the Overall Average Salary

**Question:** Display employees whose salary is greater than the average salary of all employees.

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > (SELECT AVG(SALARY)
                FROM EMP);
```

**Inner Query:**

```sql
SELECT AVG(SALARY)
FROM EMP;
```

**Inner Query Output:**

| AVG(SALARY) |
|---:|
| 35552.6316 |

The inner query calculates the average salary of all 19 employees.

The outer query compares each employee's salary with the overall average.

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

### 10.2 Employees Earning the Highest Salary

**Question:** Display the employee or employees who earn the highest salary.

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY = (SELECT MAX(SALARY)
                FROM EMP);
```

**Inner Query Output:**

| MAX(SALARY) |
|---:|
| 85000 |

**Final Output:**

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 7 | Shashi | 85000 |

### 10.3 Employees Earning the Lowest Salary

**Question:** Display the employee or employees who earn the lowest salary.

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY = (SELECT MIN(SALARY)
                FROM EMP);
```

**Inner Query Output:**

| MIN(SALARY) |
|---:|
| 9500 |

**Final Output:**

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 20 | Jinnath | 9500 |

### 10.4 Display the Total Number of Employees Along with Employees Earning More Than the Average Salary

The inner query can calculate an aggregate value, while the outer query retrieves employee records based on that value.

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > (SELECT AVG(SALARY)
                FROM EMP);
```

This is the same average-salary example explained earlier. The important point is that `AVG()` returns one value here, making it suitable for a scalar comparison.

---

## 11. Single-Row Subquery Using a Nested Subquery

A single-row subquery can also contain another subquery.

### Question

Display employees whose salary is greater than the average salary of the department in which Prabhakaran works.

### Complete Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY > (SELECT AVG(SALARY)
                FROM EMP
                WHERE DEPT_ID = (SELECT DEPT_ID
                                 FROM EMP
                                 WHERE F_NAME = 'Prabhakaran'));
```

### Step 1: Execute the Innermost Query

```sql
SELECT DEPT_ID
FROM EMP
WHERE F_NAME = 'Prabhakaran';
```

**Output:**

| DEPT_ID |
|---:|
| 22 |

### Step 2: Use the Result in the Middle Query

```sql
SELECT AVG(SALARY)
FROM EMP
WHERE DEPT_ID = 22;
```

**Output:**

| AVG(SALARY) |
|---:|
| 45500 |

### Step 3: Use the Result in the Outer Query

The outer condition becomes:

```sql
WHERE SALARY > 45500;
```

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 3 | DEEP | 24 | 55000 |
| 7 | Shashi | 22 | 85000 |
| 10 | Adam | 110 | 53000 |
| 11 | Meghana | 24 | 53000 |
| 14 | Mamatha | 23 | 46000 |

### Explanation

- The innermost query finds Prabhakaran's department ID.
- The middle query calculates the average salary of that department.
- The outer query finds employees whose salary is greater than that average.

This example demonstrates that single-row subqueries can be used inside nested query structures.

---

## 12. What Happens When a Single-Row Subquery Returns Zero Rows?

A scalar subquery can return no matching rows.

In MySQL, a scalar subquery that returns no rows produces `NULL`.

### Example

**Question:** Display employees whose salary is greater than the salary of an employee whose last name is Unknown.

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > (SELECT SALARY
                FROM EMP
                WHERE L_NAME = 'Unknown');
```

### Inner Query

```sql
SELECT SALARY
FROM EMP
WHERE L_NAME = 'Unknown';
```

**Inner Query Output:**

No rows returned.

### What Happens Next?

Because the scalar subquery returns no rows, its value is `NULL`.

The outer condition effectively becomes:

```sql
WHERE SALARY > NULL;
```

A comparison with `NULL` using `>` does not evaluate to TRUE. It evaluates to UNKNOWN.

The `WHERE` clause keeps only rows for which its condition is TRUE.

### Final Output

No rows returned.

**Important:** A scalar subquery returning zero rows is not the same as a scalar subquery returning more than one row.

---

## 13. What Happens When a Single-Row Subquery Returns Multiple Rows?

A scalar subquery must return at most one row.

If it returns multiple rows, MySQL raises an error.

### Example

**Question:** Display employees whose salary is equal to the salary of Pandey or Singh.

First, consider the inner query:

```sql
SELECT SALARY
FROM EMP
WHERE L_NAME IN ('Pandey', 'Singh');
```

### Inner Query Output

| SALARY |
|---:|
| 34000 |
| 12000 |

The inner query returns two rows.

Now consider this outer query:

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY = (SELECT SALARY
                FROM EMP
                WHERE L_NAME IN ('Pandey', 'Singh'));
```

### What Happens?

The outer query uses `=` and expects one scalar value.

However, the inner query returns two values.

Therefore, MySQL raises an error similar to:

```text
ERROR 1242 (21000): Subquery returns more than 1 row
```

### Correct Query

For this requirement, use `IN` because we want to compare the salary with multiple values.

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY IN (SELECT SALARY
                 FROM EMP
                 WHERE L_NAME IN ('Pandey', 'Singh'));
```

### Final Output

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 1 | Akash | 34000 |
| 9 | Daniel | 12000 |
| 15 | Savitha | 12000 |

### Explanation

- The inner query returns 34000 and 12000.
- `IN` checks whether an employee's salary matches either value.
- The outer query displays all matching employee records.

**Remember:** A subquery that returns multiple rows is not suitable for a scalar comparison using `=`. Choose an appropriate multiple-row operator instead.

---

## 14. Single-Row Subquery vs Multiple-Row Subquery

| Single-Row Subquery | Multiple-Row Subquery |
|---|---|
| Returns one row. | Returns more than one row. |
| Scalar comparison operators are commonly used. | Multiple-row operators are commonly used. |
| Examples: `=`, `>`, `<`, `>=`, `<=`, `<>`, `!=`. | Examples: `IN`, `NOT IN`, `ANY`, `SOME`, `ALL`. |
| A scalar subquery returning multiple rows causes an error. | Multiple returned rows are expected and handled by suitable operators. |
| Example: Find salary greater than Pandey's salary. | Example: Find employees whose department IDs exist in DEPT. |

---

## 15. Common Mistakes in Single-Row Subqueries

### Mistake 1: Assuming a Subquery Always Returns One Row

A condition may return multiple records even when we expect only one.

For example:

```sql
SELECT SALARY
FROM EMP
WHERE DEPT_ID = 22;
```

This returns six rows because six employees belong to department 22.

Do not use this query as a scalar subquery with `=` unless the query is changed so that it returns at most one row.

### Mistake 2: Using = Instead of IN

Incorrect for a multiple-row result:

```sql
WHERE DEPT_ID = (SELECT DEPT_ID
                 FROM DEPT
                 WHERE DEPT_NAME = 'Admin');
```

Correct:

```sql
WHERE DEPT_ID IN (SELECT DEPT_ID
                  FROM DEPT
                  WHERE DEPT_NAME = 'Admin');
```

### Mistake 3: Confusing One Row with One Column

A single-row subquery describes the number of rows returned.

A single-column subquery describes the number of columns returned.

They are different classifications.

### Mistake 4: Ignoring NULL

A scalar subquery returning no rows produces `NULL`.

Comparisons such as:

```sql
SALARY > NULL
```

do not evaluate to TRUE.

Use `IS NULL` or `IS NOT NULL` when the requirement is to test for NULL.

### Mistake 5: Assuming Aggregate Functions Always Return One Non-NULL Value

An aggregate query without `GROUP BY` normally returns one row. However, the value may be `NULL`.

For example:

```sql
SELECT SUM(SALARY)
FROM EMP
WHERE DEPT_ID = 999;
```

The query returns one row with a `NULL` sum because no employee matches department 999.

By contrast:

```sql
SELECT COUNT(*)
FROM EMP
WHERE DEPT_ID = 999;
```

Returns one row with a count of `0`.

---

## 16. Practice Questions

Try to solve the following questions using single-row subqueries.

### Basic Level

1. Display employees whose salary is greater than Pandey's salary.
2. Display employees whose salary is less than Pandey's salary.
3. Display employees whose salary is equal to Pandey's salary.
4. Display employees whose salary is not equal to Pandey's salary.
5. Display employees whose job ID is the same as King's job ID.
6. Display employees whose salary is greater than or equal to Singh's salary.
7. Display employees whose salary is less than or equal to Singh's salary.

### Intermediate Level

8. Display employees whose salary is greater than the overall average salary.
9. Display employees who earn the highest salary.
10. Display employees who earn the lowest salary.
11. Display employees whose department ID is the same as Prabhakaran's department ID.
12. Display employees whose salary is greater than the average salary of Prabhakaran's department.
13. Display employees whose salary is greater than the average salary of the entire EMP table.

### Understanding and Error-Based Questions

14. What happens if a scalar subquery returns no rows?
15. What happens if a scalar subquery returns multiple rows?
16. Why can we use `=` with a single-value subquery?
17. Why is `IN` suitable for comparing multiple returned values?
18. What is the difference between a single-row and a single-column subquery?
19. Can an aggregate function be used inside a single-row subquery?
20. Does an aggregate query without `GROUP BY` always return one row?

---

## 17. Summary

A single-row subquery returns one row from the inner query.

It is commonly used with scalar comparison operators.

| Operator | Purpose |
|---|---|
| `=` | Find equal values |
| `<>` | Find different values |
| `!=` | Find different values |
| `>` | Find greater values |
| `<` | Find smaller values |
| `>=` | Find greater or equal values |
| `<=` | Find smaller or equal values |

Important rules:

1. A scalar subquery returns one column and at most one row.
2. A scalar subquery returning zero rows produces `NULL`.
3. A scalar subquery returning multiple rows raises an error.
4. Aggregate functions can be used in single-row subqueries.
5. Single-row subqueries can be nested inside other queries.
6. Always verify the number of rows returned by the inner query.
7. Choose the comparison operator according to the requirement and returned value.

**Main concept:** Before using a subquery with a single-row comparison operator, make sure the inner query returns at most one row and one column.
