# 12.1 Introduction to Subqueries

## 1. What Is a Subquery?

A **Subquery** is a SQL query written inside another SQL query.

In simple words, when one query needs information from another query to retrieve its final result, we can write the required query inside the main query. This inner query is called a subquery.

A subquery is also known as:

- Inner Query
- Nested Query

### Simple Example

Suppose we want to display employees whose salary is greater than Pandey's salary.

To solve this, we need two pieces of information:

1. First, find Pandey's salary.
2. Then, find employees whose salary is greater than that salary.

We can perform both operations using a subquery.

```sql
SELECT EMP_ID, F_NAME, L_NAME, SALARY
FROM EMP
WHERE SALARY > (SELECT SALARY
                FROM EMP
                WHERE L_NAME = 'Pandey');
```

Here, one query is written inside another query.

The inner query finds Pandey's salary, and the outer query uses that salary to retrieve the required employees.

---

## 2. Why Do We Use Subqueries?

Sometimes, we cannot directly write the final condition because we first need to retrieve some information from the database.

A subquery helps us retrieve that information and use it in another query.

### Example: Without a Subquery

Suppose Pandey's salary is already known to us as 34000.

We can write:

```sql
SELECT EMP_ID, F_NAME, L_NAME, SALARY
FROM EMP
WHERE SALARY > 34000;
```

This query works because we already know Pandey's salary.

However, imagine that we do not know Pandey's salary.

We would have to execute another query first:

```sql
SELECT SALARY
FROM EMP
WHERE L_NAME = 'Pandey';
```

After finding the salary, we would use that result in the main query.

Instead of executing two separate queries manually, we can combine them using a subquery.

### Example: With a Subquery

```sql
SELECT EMP_ID, F_NAME, L_NAME, SALARY
FROM EMP
WHERE SALARY > (SELECT SALARY
                FROM EMP
                WHERE L_NAME = 'Pandey');
```

### Difference

| Without Subquery | With Subquery |
|---|---|
| We provide the salary directly. | The inner query finds the salary. |
| We need to know the value beforehand. | We do not need to know the value beforehand. |
| The value may need to be updated manually if the data changes. | The inner query retrieves the current matching value when the statement runs. |

**Important:** Both approaches can produce the same result when the supplied value is correct. The subquery is useful because it retrieves the required value from the database instead of depending on us to provide it manually.

---

## 3. Main Query and Subquery

A SQL statement containing another query has two important parts.

### 3.1 Main Query / Outer Query

The query that contains another query is called the **Main Query** or **Outer Query**.

It uses the result returned by the inner query to retrieve the final records.

### 3.2 Inner Query / Subquery

The query written inside another query is called the **Inner Query** or **Subquery**.

It retrieves the information required by the main query.

### Example

```sql
SELECT EMP_ID, F_NAME, L_NAME, SALARY
FROM EMP
WHERE SALARY > (SELECT SALARY
                FROM EMP
                WHERE L_NAME = 'Pandey');
```

Identify the two queries.

**Outer Query:**

```sql
SELECT EMP_ID, F_NAME, L_NAME, SALARY
FROM EMP
WHERE SALARY > (...);
```

**Inner Query:**

```sql
SELECT SALARY
FROM EMP
WHERE L_NAME = 'Pandey';
```

### Remember

- Main Query = Outer Query
- Inner Query = Subquery
- Subquery = Inner Query = Nested Query

These names refer to the same basic relationship between the two queries.

---

## 4. Understanding How a Subquery Works

Let's understand the previous query step by step.

### Complete Query

```sql
SELECT EMP_ID, F_NAME, L_NAME, SALARY
FROM EMP
WHERE SALARY > (SELECT SALARY
                FROM EMP
                WHERE L_NAME = 'Pandey');
```

### Step 1: Identify the Inner Query

```sql
SELECT SALARY
FROM EMP
WHERE L_NAME = 'Pandey';
```

This query searches the EMP table for the employee whose last name is Pandey.

### Step 2: Execute the Inner Query

The matching employee record is:

| EMP_ID | F_NAME | L_NAME | SALARY |
|---:|---|---|---:|
| 1 | Akash | Pandey | 34000 |

Therefore, the inner query returns:

| SALARY |
|---:|
| 34000 |

The inner query has returned one value: `34000`.

### Step 3: Understand the Outer Query

The outer query is:

```sql
SELECT EMP_ID, F_NAME, L_NAME, SALARY
FROM EMP
WHERE SALARY > (...);
```

The outer query needs the value returned by the inner query.

The condition effectively becomes:

```sql
WHERE SALARY > 34000
```

### Step 4: Execute the Outer Query

The database retrieves employees whose salary is greater than 34000.

### Final Output

| EMP_ID | F_NAME | L_NAME | SALARY |
|---:|---|---|---:|
| 2 | Prabhakaran | Ganeshan | 45000 |
| 3 | DEEP | Nair | 55000 |
| 4 | Ashwin | K | 36000 |
| 7 | Shashi | Raj | 85000 |
| 10 | Adam | Sam | 53000 |
| 11 | Meghana | Devraj | 53000 |
| 13 | Braven | Bhupathi | 45500 |
| 14 | Mamatha | T | 46000 |
| 17 | Pankaj | patel | 39500 |

### Execution Flow

```text
                  OUTER QUERY
                      |
                      |
               Needs Pandey's
                   salary
                      |
                      v
                 INNER QUERY
                      |
                      |
             Searches EMP table
             WHERE L_NAME = 'Pandey'
                      |
                      v
              Returns SALARY
                   34000
                      |
                      v
                OUTER QUERY
                      |
                      |
              SALARY > 34000
                      |
                      v
                FINAL RESULT
             Employees earning
                above 34000
```

**Important:** The inner query provides the value. The outer query uses that value to retrieve the final result.

---

## 5. Basic Example: Employees Working in the Same Department as Prabhakaran

### Question

Write a query to display the department ID and first name of all employees who work in the same department as Prabhakaran.

### Step 1: Understand the Requirement

We need to find employees working in Prabhakaran's department.

First, we need to know Prabhakaran's department ID.

### Step 2: Write the Inner Query

```sql
SELECT DEPT_ID
FROM EMP
WHERE F_NAME = 'Prabhakaran';
```

This query retrieves Prabhakaran's department ID.

### Step 3: Inner Query Output

| DEPT_ID |
|---:|
| 22 |

Therefore, Prabhakaran works in department 22.

### Step 4: Write the Outer Query

```sql
SELECT DEPT_ID, F_NAME
FROM EMP
WHERE DEPT_ID = 22;
```

This retrieves employees whose department ID is 22.

### Step 5: Combine Both Queries

Instead of manually entering department ID 22, we can use the inner query.

```sql
SELECT DEPT_ID, F_NAME
FROM EMP
WHERE DEPT_ID = (SELECT DEPT_ID
                 FROM EMP
                 WHERE F_NAME = 'Prabhakaran');
```

### Final Output

| DEPT_ID | F_NAME |
|---:|---|
| 22 | Prabhakaran |
| 22 | Shashi |
| 22 | Andy |
| 22 | Braven |
| 22 | Pankaj |
| 22 | Janardhan |

### Explanation

1. The inner query finds Prabhakaran's department ID.
2. The inner query returns 22.
3. The outer query checks which employees have department ID 22.
4. The matching employee records are displayed.

---

## 6. Basic Example: Employees Working in the Administration Department

### Question

Write a query to display the department ID, first name and job ID of employees who work in the Administration department.

### Step 1: Understand the Requirement

The employee details are stored in the EMP table.

The department name is stored in the DEPT table.

Therefore, we need information from both tables.

First, we find the department ID of the Administration department.

### Step 2: Write the Inner Query

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_NAME = 'Admin';
```

### Step 3: Inner Query Output

| DEPT_ID |
|---:|
| 20 |
| 26 |

The DEPT table contains two records with the department name Admin.

### Step 4: Understand the Outer Query

We need employees whose department IDs match the department IDs returned by the inner query.

The inner query returns two values: 20 and 26.

Therefore, we use `IN` to check against both values.

### Step 5: Complete Query

```sql
SELECT DEPT_ID, F_NAME, JOB_ID
FROM EMP
WHERE DEPT_ID IN (SELECT DEPT_ID
                  FROM DEPT
                  WHERE DEPT_NAME = 'Admin');
```

### Final Output

No rows are returned.

### Why Is the Output Empty?

The inner query returns department IDs 20 and 26.

However, there are no employees in the EMP table whose department ID is either 20 or 26.

Therefore, the outer query does not find matching employee records.

**Important:** An empty result is also a valid query result. It does not necessarily mean that the SQL statement is incorrect.

---

## 7. Basic Example: Employees Whose Department Exists in the DEPT Table

### Question

Write a query to display the employee IDs of employees whose department ID exists in the DEPT table.

### Step 1: Inner Query

```sql
SELECT DEPT_ID
FROM DEPT;
```

This retrieves the department IDs from the DEPT table.

### Step 2: Understand the Outer Query

```sql
SELECT EMP_ID
FROM EMP
WHERE DEPT_ID IN (...);
```

The outer query checks whether each employee's department ID is present among the department IDs returned by the inner query.

### Step 3: Complete Query

```sql
SELECT EMP_ID
FROM EMP
WHERE DEPT_ID IN (SELECT DEPT_ID
                  FROM DEPT);
```

### Final Output

| EMP_ID |
|---:|
| 1 |
| 2 |
| 3 |
| 4 |
| 5 |
| 7 |
| 8 |
| 9 |
| 10 |
| 11 |
| 12 |
| 13 |
| 14 |
| 15 |
| 16 |
| 17 |
| 18 |
| 19 |
| 20 |

All 19 employees have department IDs that exist in the DEPT table.

---

## 8. Important Example: A Query Containing Two Subqueries

A single outer query can contain more than one subquery.

Let's understand this using the existing EMP table.

### Question

Display the last name and job ID of employees whose job ID is the same as King's job ID and whose salary is greater than Singh's salary.

### Step 1: Find King's Job ID

```sql
SELECT JOB_ID
FROM EMP
WHERE L_NAME = 'King';
```

### Inner Query 1 Output

| JOB_ID |
|---|
| ST_CLERK |

### Step 2: Find Singh's Salary

```sql
SELECT SALARY
FROM EMP
WHERE L_NAME = 'Singh';
```

### Inner Query 2 Output

| SALARY |
|---:|
| 12000 |

### Step 3: Understand Both Conditions

The first condition is:

```sql
JOB_ID = 'ST_CLERK'
```

The second condition is:

```sql
SALARY > 12000
```

Both conditions must be satisfied because they are connected using `AND`.

### Step 4: Complete Query

```sql
SELECT L_NAME, JOB_ID
FROM EMP
WHERE JOB_ID = (SELECT JOB_ID
                FROM EMP
                WHERE L_NAME = 'King')
AND SALARY > (SELECT SALARY
              FROM EMP
              WHERE L_NAME = 'Singh');
```

### Final Output

| L_NAME | JOB_ID |
|---|---|
| J | ST_CLERK |
| Sam | ST_CLERK |
| Devraj | ST_CLERK |

### Explanation

- The first subquery finds King's job ID: `ST_CLERK`.
- The second subquery finds Singh's salary: `12000`.
- The outer query checks both conditions.
- Andy, Adam and Meghana satisfy both conditions.

**Note:** The Oracle source material shows no data for this example. Using the actual records in our established EMP table, the correct output contains three employees. Always verify the output against the data being used.

---

## 9. Important Basic Rules of Subqueries

The following are foundational rules to understand before studying the different types of subqueries.

### Rule 1: Enclose a Subquery in Parentheses

A subquery is written inside parentheses.

Correct:

```sql
SELECT EMP_ID
FROM EMP
WHERE SALARY > (SELECT SALARY
                FROM EMP
                WHERE L_NAME = 'Pandey');
```

The parentheses identify the inner query.

### Rule 2: Match the Number of Columns with the Comparison

A single-column comparison normally uses a subquery that returns one column.

Example:

```sql
WHERE SALARY > (SELECT SALARY
                FROM EMP
                WHERE L_NAME = 'Pandey');
```

Here, the outer query compares one salary value with the salary returned by the subquery.

Multiple-column subqueries are also possible, but the comparison must be written using compatible multiple-column syntax. We will study them separately.

### Rule 3: Choose an Appropriate Operator

The operator must be suitable for the result returned by the subquery.

Examples:

```sql
WHERE SALARY > (SELECT SALARY
                FROM EMP
                WHERE L_NAME = 'Pandey');
```

```sql
WHERE DEPT_ID IN (SELECT DEPT_ID
                  FROM DEPT);
```

The first example uses a comparison operator with a single returned value. The second uses `IN` to check against multiple possible values.

### Rule 4: A Subquery Can Return Different Numbers of Rows

Depending on its condition, a subquery can return:

- No rows.
- One row.
- Multiple rows.

The outer query and its operator must be suitable for the result.

We will study these situations in detail in the separate lessons on single-row and multiple-row subqueries.

### Rule 5: ORDER BY in a Subquery

A subquery is not generally used to sort the final result.

In MySQL, `ORDER BY` can be used inside a subquery in supported contexts, but it may be ignored when it does not affect the outer query's result. When sorting the final displayed records, use `ORDER BY` in the outer query.

Example:

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > (SELECT SALARY
                FROM EMP
                WHERE L_NAME = 'Pandey')
ORDER BY SALARY DESC;
```

Here, the outer query sorts the final employee records by salary in descending order.

---

## 10. Important Difference: Subquery vs Join

A subquery and a join are two different ways of working with information from multiple tables or related data.

### Subquery Example

Display employee names who work in the IT department.

```sql
SELECT F_NAME
FROM EMP
WHERE DEPT_ID = (SELECT DEPT_ID
                 FROM DEPT
                 WHERE DEPT_NAME = 'IT');
```

### Join Example

```sql
SELECT E.F_NAME
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
WHERE D.DEPT_NAME = 'IT';
```

Both queries retrieve the employee names associated with the IT department.

### Difference

| Subquery | Join |
|---|---|
| Uses one query inside another query. | Combines related rows from tables. |
| The inner query provides information to the outer query. | Matching rows are combined using a join condition. |
| Can be used in different query clauses. | Used in the `FROM` part of a query. |
| Can be nested inside another query. | Can be combined with subqueries too. |

Both approaches are useful. The correct choice depends on the requirement and query structure.

---

## 11. Common Mistakes While Learning Subqueries

### Mistake 1: Using `=` When the Subquery Returns Multiple Rows

Consider:

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE DEPT_ID = (SELECT DEPT_ID
                 FROM DEPT
                 WHERE DEPT_NAME = 'Admin');
```

The inner query returns two department IDs: 20 and 26.

The `=` operator expects a single value in this scalar comparison. MySQL raises an error because the subquery returns more than one row.

For this requirement, use `IN`:

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE DEPT_ID IN (SELECT DEPT_ID
                  FROM DEPT
                  WHERE DEPT_NAME = 'Admin');
```

### Mistake 2: Forgetting Parentheses

Incorrect:

```sql
WHERE SALARY > SELECT SALARY
FROM EMP;
```

Correct:

```sql
WHERE SALARY > (SELECT SALARY
                FROM EMP
                WHERE L_NAME = 'Pandey');
```

### Mistake 3: Assuming Every Subquery Returns a Value

A subquery may return no rows.

For example:

```sql
SELECT SALARY
FROM EMP
WHERE L_NAME = 'Unknown';
```

If no employee has that last name, the subquery returns an empty result.

The outer query must be understood in the context of that empty result.

### Mistake 4: Confusing the Inner Query with the Outer Query

Always identify which query retrieves the required information and which query uses it.

For example:

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE DEPT_ID = (SELECT DEPT_ID
                 FROM EMP
                 WHERE F_NAME = 'Prabhakaran');
```

- Inner query finds Prabhakaran's department.
- Outer query finds employees in that department.

---

## 12. Practice Questions

Try to understand the requirements and identify the inner and outer queries before writing the complete SQL statement.

### Practice 1

Display employees whose salary is greater than the salary of Pandey.

### Practice 2

Display employees who work in the same department as Prabhakaran.

### Practice 3

Display employee IDs of employees whose department ID exists in the DEPT table.

### Practice 4

Display employee details of employees who work in the IT department.

### Practice 5

Display employees whose job ID is the same as King's job ID.

### Practice 6

Display employees whose salary is greater than Singh's salary.

### Practice 7

Display employees whose job ID matches King's job ID and whose salary is greater than Singh's salary.

### Practice 8

Find the department ID of the department named Admin, then display employees belonging to those departments.

---

## 13. Summary

| Term | Meaning |
|---|---|
| Subquery | A query written inside another query |
| Inner Query | Another name for a subquery |
| Nested Query | Another name for a subquery |
| Main Query | The query containing the subquery |
| Outer Query | Another name for the main query |
| Inner Query Result | The information returned by the subquery |
| Final Result | The result retrieved by the outer query |

### Remember

```text
SUBQUERY
   |
   v
Finds the required information
   |
   v
Returns its result
   |
   v
OUTER QUERY
   |
   v
Uses that result
   |
   v
FINAL OUTPUT
```

**Main concept:** A subquery allows one SQL query to retrieve information that another SQL query needs to complete its operation.
