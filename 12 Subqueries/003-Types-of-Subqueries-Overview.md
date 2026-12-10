# 12.3 Types of Subqueries Overview

## 1. Introduction

In the previous topics, we learned:

- What a subquery is.
- What the inner query and outer query mean.
- How a subquery works.
- Important properties and rules of subqueries.

Now, let's understand the different types of subqueries.

A subquery can be classified in different ways depending on:

1. The number of rows it returns.
2. The number of columns it returns.
3. Its relationship with the outer query.
4. The purpose for which it is used.

Understanding these classifications helps us select the correct operator and write the required SQL query.

---

## 2. Classification Based on the Number of Rows Returned

Based on the number of rows returned by the inner query, subqueries can be classified into the following types.

1. Single-Row Subquery
2. Multiple-Row Subquery
3. Zero-Row Result

Let's understand each one.

### 2.1 Single-Row Subquery

A **Single-Row Subquery** is a subquery that returns only one row.

The outer query can use the value returned by the inner query for comparison.

**Example Question:**

Display employees whose salary is greater than Pandey's salary.

**Query:**

```sql
SELECT EMP_ID, F_NAME, L_NAME, SALARY
FROM EMP
WHERE SALARY > (SELECT SALARY
                FROM EMP
                WHERE L_NAME = 'Pandey');
```

**Step 1: Execute the inner query.**

```sql
SELECT SALARY
FROM EMP
WHERE L_NAME = 'Pandey';
```

**Inner Query Output:**

| SALARY |
|---:|
| 34000 |

The inner query returns one row containing one value.

**Step 2: Understand the outer query.**

The outer query uses the returned value.

Its condition becomes:

```sql
WHERE SALARY > 34000
```

**Final Output:**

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

**Important:** A single-row subquery is commonly used with single-row comparison operators such as:

- `=`
- `>`
- `<`
- `>=`
- `<=`
- `<>`
- `!=`

We will study these operators with separate examples.

### 2.2 Multiple-Row Subquery

A **Multiple-Row Subquery** is a subquery that returns more than one row.

When an inner query returns multiple values, we need an appropriate multiple-row operator to compare them with the outer query.

Common operators include:

- `IN`
- `NOT IN`
- `ANY`
- `SOME`
- `ALL`

**Example Question:**

Display employee IDs and names of employees whose department IDs are present in the DEPT table.

**Query:**

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID IN (SELECT DEPT_ID
                  FROM DEPT);
```

**Step 1: Execute the inner query.**

```sql
SELECT DEPT_ID
FROM DEPT;
```

**Inner Query Output:**

| DEPT_ID |
|---:|
| 20 |
| 21 |
| 22 |
| 23 |
| 24 |
| 25 |
| 110 |
| 190 |
| 26 |

The inner query returns multiple rows.

**Step 2: Understand the outer query.**

The outer query checks whether each employee's department ID is present in the list returned by the inner query.

For example:

- Employee 1 has department ID 21. It exists in DEPT.
- Employee 2 has department ID 22. It exists in DEPT.
- Employee 20 has department ID 110. It exists in DEPT.

**Final Output:**

| EMP_ID | F_NAME | DEPT_ID |
|---:|---|---:|
| 1 | Akash | 21 |
| 2 | Prabhakaran | 22 |
| 3 | DEEP | 24 |
| 4 | Ashwin | 110 |
| 5 | John | 25 |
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

**Important:** A multiple-row subquery may return one or more rows. The operator must be appropriate for the returned result.

### 2.3 Subquery Returning Zero Rows

A subquery can also return no matching rows.

This is not automatically an SQL error.

**Example:**

```sql
SELECT SALARY
FROM EMP
WHERE L_NAME = 'Unknown';
```

No employee in our EMP table has the last name `Unknown`.

**Output:**

No rows returned.

Now consider using this as a scalar subquery:

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > (SELECT SALARY
                FROM EMP
                WHERE L_NAME = 'Unknown');
```

The scalar subquery returns `NULL` because it returns no rows.

The comparison `SALARY > NULL` evaluates to UNKNOWN, so no employee records satisfy the `WHERE` condition.

**Final Output:** No rows returned.

**Remember:** Zero rows, one row and multiple rows are different possible results of a subquery. We must understand the returned result before choosing an operator.

---

## 3. Classification Based on the Number of Columns Returned

Based on the number of columns returned by the inner query, subqueries can be classified into:

1. Single-Column Subquery
2. Multiple-Column Subquery

### 3.1 Single-Column Subquery

A **Single-Column Subquery** returns only one column from the inner query.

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

The inner query returns only one column: `SALARY`.

We can use this result in the outer query:

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > (SELECT SALARY
                FROM EMP
                WHERE L_NAME = 'Pandey');
```

Here, the outer query compares the `SALARY` column with the single value returned by the inner query.

### 3.2 Multiple-Column Subquery

A **Multiple-Column Subquery** returns more than one column.

It is also commonly called a multi-column subquery.

**Example Question:**

Find employees whose department ID and job ID both match the department ID and job ID of employee 7.

**Query:**

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, JOB_ID
FROM EMP
WHERE (DEPT_ID, JOB_ID) IN
      (SELECT DEPT_ID, JOB_ID
       FROM EMP
       WHERE EMP_ID = 7);
```

**Step 1: Execute the inner query.**

```sql
SELECT DEPT_ID, JOB_ID
FROM EMP
WHERE EMP_ID = 7;
```

**Inner Query Output:**

| DEPT_ID | JOB_ID |
|---:|---|
| 22 | ST_MAN |

The inner query returns two columns:

- `DEPT_ID`
- `JOB_ID`

**Step 2: Understand the outer query.**

The outer query compares the combination of two values:

```sql
(DEPT_ID, JOB_ID)
```

It searches for employees whose department ID is 22 and job ID is `ST_MAN`.

**Final Output:**

| EMP_ID | F_NAME | DEPT_ID | JOB_ID |
|---:|---|---:|---|
| 7 | Shashi | 22 | ST_MAN |

**Important:** The number and order of columns in the outer row comparison must correspond to the columns returned by the inner query.

---

## 4. Classification Based on the Relationship Between Inner and Outer Queries

Based on whether the inner query depends on the outer query, subqueries can be classified into:

1. Non-Correlated Subquery
2. Correlated Subquery

Let's understand the difference.

### 4.1 Non-Correlated Subquery

A **Non-Correlated Subquery** is a subquery that can execute independently of the outer query.

It does not refer to columns from the outer query.

The inner query retrieves its result independently, and the outer query uses that result.

**Example Question:**

Display employees whose salary is greater than the overall average salary.

**Query:**

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > (SELECT AVG(SALARY)
                FROM EMP);
```

**Step 1: Execute the inner query independently.**

```sql
SELECT AVG(SALARY)
FROM EMP;
```

**Inner Query Output:**

| AVG(SALARY) |
|---:|
| 35552.6316 |

The inner query calculates the average salary of all 19 employees.

**Step 2: Understand the outer query.**

The outer query uses the average salary returned by the inner query.

Its condition becomes:

```sql
WHERE SALARY > 35552.6316
```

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
| 18 | Janardhan | 29500 |

**Correction to the output:** The last row above, Janardhan with salary 29500, does not satisfy the condition. The correct final output is:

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

The inner query does not depend on any value from the outer query.

Therefore, this is a non-correlated subquery.

### 4.2 Correlated Subquery

A **Correlated Subquery** is a subquery that refers to a column from the outer query.

The inner query depends on the current row being considered by the outer query.

**Example Question:**

Display employees whose salary is greater than the average salary of their own department.

**Query:**

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       E.SALARY
FROM EMP E
WHERE E.SALARY > (SELECT AVG(M.SALARY)
                  FROM EMP M
                  WHERE M.DEPT_ID = E.DEPT_ID);
```

**Understand the Aliases:**

- `E` is the alias for the outer EMP table.
- `M` is the alias for the inner EMP table.

The aliases help us distinguish the two references to the same table.

**Step 1: Understand the outer query.**

The outer query considers employee records from EMP.

For each employee, it checks the employee's salary against the average salary of that employee's department.

**Step 2: Understand the inner query.**

```sql
SELECT AVG(M.SALARY)
FROM EMP M
WHERE M.DEPT_ID = E.DEPT_ID;
```

Notice this condition:

```sql
M.DEPT_ID = E.DEPT_ID
```

`E.DEPT_ID` comes from the outer query.

Therefore, the inner query depends on the outer query.

**Step 3: Understand the calculation.**

For example, employee Shashi belongs to department 22.

The inner query calculates the average salary of department 22:

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 22 | 45500 |

Shashi earns 85000.

Since 85000 is greater than 45500, Shashi satisfies the condition.

The same comparison is performed for the other employees using their respective department averages.

**Final Output:**

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 7 | Shashi | 22 | 85000 |
| 10 | Adam | 110 | 53000 |
| 11 | Meghana | 24 | 53000 |
| 17 | Pankaj | 22 | 39500 |
| 18 | Janardhan | 22 | 29500 |

**Important:** This example is correlated because the inner query refers to `E.DEPT_ID` from the outer query.

The aliases `E` and `M` are table aliases. They are not mandatory in every subquery, but they make this correlated example easier to understand.

---

## 5. Classification Based on Nesting

### 5.1 Simple Subquery

A simple subquery contains one inner query inside the main query.

**Example:**

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > (SELECT SALARY
                FROM EMP
                WHERE L_NAME = 'Pandey');
```

There is one inner query and one outer query.

### 5.2 Nested Subquery

A nested subquery contains another subquery inside an inner query.

**Example Question:**

Display employees whose salary is greater than the average salary of the department in which Prabhakaran works.

**Query:**

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY > (SELECT AVG(SALARY)
                FROM EMP
                WHERE DEPT_ID = (SELECT DEPT_ID
                                 FROM EMP
                                 WHERE F_NAME = 'Prabhakaran'));
```

**Step 1: Execute the innermost query.**

```sql
SELECT DEPT_ID
FROM EMP
WHERE F_NAME = 'Prabhakaran';
```

Output:

| DEPT_ID |
|---:|
| 22 |

**Step 2: Use that result in the middle query.**

```sql
SELECT AVG(SALARY)
FROM EMP
WHERE DEPT_ID = 22;
```

Output:

| AVG(SALARY) |
|---:|
| 45500 |

**Step 3: Use the average in the outer query.**

The outer query checks:

```sql
WHERE SALARY > 45500
```

**Final Output:**

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 3 | DEEP | 24 | 55000 |
| 7 | Shashi | 22 | 85000 |
| 10 | Adam | 110 | 53000 |
| 11 | Meghana | 24 | 53000 |
| 14 | Mamatha | 23 | 46000 |

This query contains an inner subquery inside another subquery. Therefore, it is a nested subquery.

---

## 6. Summary of Subquery Types

| Classification | Type | Meaning |
|---|---|---|
| Based on rows | Single-row | Returns one row |
| Based on rows | Multiple-row | Returns multiple rows |
| Based on rows | Zero-row result | Returns no matching rows |
| Based on columns | Single-column | Returns one column |
| Based on columns | Multiple-column | Returns more than one column |
| Based on relationship | Non-correlated | Inner query does not depend on outer query |
| Based on relationship | Correlated | Inner query refers to the outer query |
| Based on nesting | Simple | One inner query inside the main query |
| Based on nesting | Nested | A subquery contains another subquery |

**Important:** These classifications describe different aspects of a subquery. They are not all mutually exclusive.

For example, a subquery can be:

- Single-row and non-correlated.
- Multiple-row and non-correlated.
- Single-row and correlated.
- Multiple-column and correlated.
- Nested and non-correlated.

A query can belong to more than one classification at the same time.

---

## 7. Practice Questions

Try to identify the type of subquery before writing the complete query.

### Question 1

Display employees whose salary is greater than Pandey's salary.

Identify:
- Number of rows returned.
- Number of columns returned.
- Whether it is correlated or non-correlated.

### Question 2

Display employees whose department IDs exist in the DEPT table.

Identify:
- Number of rows returned by the inner query.
- Appropriate comparison operator.

### Question 3

Display employees whose department ID and job ID match employee 7.

Identify:
- Number of columns returned.
- Type of comparison used.

### Question 4

Display employees whose salary is greater than their own department's average salary.

Identify:
- Whether the inner query depends on the outer query.
- Which alias refers to the outer query.

### Question 5

Display employees whose salary is greater than the average salary of Prabhakaran's department.

Identify:
- How many levels of queries are present.
- Which query executes first for understanding the result.

---

## 8. Important Points to Remember

1. A subquery can be classified based on rows, columns, relationship and nesting.
2. A single-row subquery returns one row.
3. A multiple-row subquery returns more than one row.
4. A subquery can also return zero rows.
5. A single-column subquery returns one column.
6. A multiple-column subquery returns more than one column.
7. A non-correlated subquery does not depend on the outer query.
8. A correlated subquery refers to a column from the outer query.
9. A nested subquery contains another subquery.
10. A subquery can belong to more than one classification.

**Main concept:** Before writing a subquery, understand what result it returns and whether it depends on the outer query. This knowledge helps you select the correct SQL operator and query structure.
