# 12.6 IN and NOT IN with Subqueries

## 1. Introduction

The `IN` and `NOT IN` operators are commonly used with subqueries when we need to check whether a value belongs to a set of values returned by an inner query.

They are especially useful when the inner query returns multiple rows.

- `IN` retrieves records whose values match at least one value returned by the subquery.
- `NOT IN` retrieves records whose values do not match any value returned by the subquery.

### Simple Example

Suppose an inner query returns these department IDs:

```text
22
23
110
```

The outer query can use:

```sql
WHERE DEPT_ID IN (22, 23, 110)
```

This retrieves employees whose department ID is 22, 23 or 110.

To exclude those departments:

```sql
WHERE DEPT_ID NOT IN (22, 23, 110)
```

This retrieves employees whose department ID is not 22, 23 or 110.

When we use a subquery, MySQL obtains these values from the inner query instead of requiring us to type them manually.

---

## 2. IN Operator with a Subquery

The `IN` operator checks whether a value matches at least one value returned by the subquery.

### Syntax

```sql
SELECT column_names
FROM table_name
WHERE column_name IN
      (SELECT column_name
       FROM table_name
       WHERE condition);
```

### Example 1: Display Employees Working in IT, Shipping and Accounting Departments

**Requirement:** Display employees who work in departments named IT, Shipping or Acc.

### Step 1: Understand the Requirement

The department names are stored in the `DEPT` table.

Employee details are stored in the `EMP` table.

We need to:

1. Find the department IDs for IT, Shipping and Acc.
2. Use those department IDs to retrieve employees from EMP.

### Step 2: Write the Inner Query

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_NAME IN ('IT', 'Shipping', 'Acc');
```

### Step 3: Inner Query Output

| DEPT_ID |
|---:|
| 22 |
| 23 |
| 110 |

The inner query returns three department IDs.

### Step 4: Write the Outer Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID IN (SELECT DEPT_ID
                  FROM DEPT
                  WHERE DEPT_NAME IN ('IT', 'Shipping', 'Acc'))
ORDER BY DEPT_ID, EMP_ID;
```

### Step 5: Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 2 | Prabhakaran | 22 | 45000 |
| 7 | Shashi | 22 | 85000 |
| 8 | Andy | 22 | 28500 |
| 13 | Braven | 22 | 45500 |
| 17 | Pankaj | 22 | 39500 |
| 18 | Janardhan | 22 | 29500 |
| 9 | Daniel | 23 | 12000 |
| 12 | Madavan | 23 | 25000 |
| 14 | Mamatha | 23 | 46000 |
| 16 | Mrudul | 23 | 19500 |
| 4 | Ashwin | 110 | 36000 |
| 10 | Adam | 110 | 53000 |
| 19 | Sardhar | 110 | 29500 |
| 20 | Jinnath | 110 | 9500 |

### Explanation

1. The inner query searches the DEPT table.
2. It retrieves department IDs 22, 23 and 110.
3. The outer query checks every employee's DEPT_ID against those three values.
4. If an employee's department ID matches at least one returned value, that employee is included.
5. The `ORDER BY` clause sorts the final result by department ID and employee ID.

**Important:** The inner query retrieves department IDs, but the outer query retrieves employee details. The two queries can use different tables.

---

## 3. IN with a Subquery Returning Multiple Rows

An `IN` subquery can return any number of rows, including one row or multiple rows.

### Example: Employees Working in Departments Having Employees Earning More Than 50000

**Requirement:** Display all employees who belong to departments in which at least one employee earns more than 50000.

### Inner Query

```sql
SELECT DEPT_ID
FROM EMP
WHERE SALARY > 50000;
```

### Inner Query Output

| DEPT_ID |
|---:|
| 24 |
| 22 |
| 110 |
| 24 |

The inner query returns four rows.

Notice that department 24 appears twice because two employees in that department earn more than 50000.

### Outer Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID IN (SELECT DEPT_ID
                  FROM EMP
                  WHERE SALARY > 50000)
ORDER BY DEPT_ID, EMP_ID;
```

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 2 | Prabhakaran | 22 | 45000 |
| 7 | Shashi | 22 | 85000 |
| 8 | Andy | 22 | 28500 |
| 13 | Braven | 22 | 45500 |
| 17 | Pankaj | 22 | 39500 |
| 18 | Janardhan | 22 | 29500 |
| 3 | DEEP | 24 | 55000 |
| 11 | Meghana | 24 | 53000 |
| 15 | Savitha | 24 | 12000 |
| 4 | Ashwin | 110 | 36000 |
| 10 | Adam | 110 | 53000 |
| 19 | Sardhar | 110 | 29500 |
| 20 | Jinnath | 110 | 9500 |

### Explanation

The inner query returns:

`24, 22, 110, 24`

The outer query checks whether each employee's DEPT_ID belongs to this returned set.

The repeated value 24 does not cause employees in department 24 to appear twice.

**Important:** `IN` checks membership. Duplicate values in the subquery result do not duplicate rows in the outer query.

---

## 4. IN with a Subquery Returning One Row

Although `IN` is commonly used with multiple-row subqueries, it can also work when the subquery returns only one row.

### Example: Display Employees Working in the IT Department

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID IN (SELECT DEPT_ID
                  FROM DEPT
                  WHERE DEPT_NAME = 'IT');
```

### Inner Query Output

| DEPT_ID |
|---:|
| 23 |

### Final Output

| EMP_ID | F_NAME | DEPT_ID |
|---:|---|---:|
| 9 | Daniel | 23 |
| 12 | Madavan | 23 |
| 14 | Mamatha | 23 |
| 16 | Mrudul | 23 |

The inner query returns only one department ID. The outer query checks whether each employee's department ID matches that value.

---

## 5. IN with a Subquery Returning No Rows

A subquery can return an empty result when no record satisfies its condition.

### Example

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID IN (SELECT DEPT_ID
                  FROM DEPT
                  WHERE DEPT_NAME = 'Research');
```

### Inner Query Output

No rows are returned because the DEPT table does not contain a department named Research.

### Outer Query Behavior

The `IN` operator checks whether an employee's department ID matches any value returned by the subquery.

Because the subquery returns no values, no employee can match.

**Final Output:** No rows returned.

---

## 6. NOT IN Operator with a Subquery

The `NOT IN` operator checks whether a value does not match any value returned by the subquery.

It is used when we want to exclude records belonging to the values returned by the inner query.

### Syntax

```sql
SELECT column_names
FROM table_name
WHERE column_name NOT IN
      (SELECT column_name
       FROM table_name
       WHERE condition);
```

### Example 1: Display Employees Who Do Not Work in IT, Shipping or Accounting Departments

**Requirement:** Display employees who do not work in departments named IT, Shipping or Acc.

### Step 1: Write the Inner Query

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_NAME IN ('IT', 'Shipping', 'Acc');
```

### Step 2: Inner Query Output

| DEPT_ID |
|---:|
| 22 |
| 23 |
| 110 |

### Step 3: Write the Outer Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID NOT IN (SELECT DEPT_ID
                      FROM DEPT
                      WHERE DEPT_NAME IN ('IT', 'Shipping', 'Acc'))
ORDER BY DEPT_ID, EMP_ID;
```

### Step 4: Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 1 | Akash | 21 | 34000 |
| 3 | DEEP | 24 | 55000 |
| 11 | Meghana | 24 | 53000 |
| 15 | Savitha | 24 | 12000 |
| 5 | John | 25 | 18000 |

### Explanation

The inner query returns department IDs 22, 23 and 110.

The outer query excludes employees belonging to those departments.

Therefore, employees working in departments 21, 24 and 25 are displayed.

---

## 7. NOT IN with a Subquery Returning Multiple Rows

### Example: Display Employees Who Do Not Belong to Departments Having Employees Earning More Than 50000

**Requirement:** Find departments in which at least one employee earns more than 50000, then display employees who do not belong to those departments.

### Inner Query

```sql
SELECT DEPT_ID
FROM EMP
WHERE SALARY > 50000;
```

### Inner Query Output

| DEPT_ID |
|---:|
| 24 |
| 22 |
| 110 |
| 24 |

### Outer Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID NOT IN (SELECT DEPT_ID
                      FROM EMP
                      WHERE SALARY > 50000)
ORDER BY DEPT_ID, EMP_ID;
```

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 1 | Akash | 21 | 34000 |
| 9 | Daniel | 23 | 12000 |
| 12 | Madavan | 23 | 25000 |
| 14 | Mamatha | 23 | 46000 |
| 16 | Mrudul | 23 | 19500 |
| 5 | John | 25 | 18000 |

### Explanation

The inner query returns:

`24, 22, 110, 24`

The outer query excludes employees whose department ID matches any of these values.

The remaining department IDs are 21, 23 and 25.

All employees in those departments are displayed.

---

## 8. NOT IN with a Subquery Returning One Row

`NOT IN` can also be used when the inner query returns only one value.

### Example: Display Employees Who Do Not Work in the IT Department

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID NOT IN (SELECT DEPT_ID
                      FROM DEPT
                      WHERE DEPT_NAME = 'IT')
ORDER BY EMP_ID;
```

### Inner Query Output

| DEPT_ID |
|---:|
| 23 |

### Final Output

| EMP_ID | F_NAME | DEPT_ID |
|---:|---|---:|
| 1 | Akash | 21 |
| 2 | Prabhakaran | 22 |
| 3 | DEEP | 24 |
| 4 | Ashwin | 110 |
| 5 | John | 25 |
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

### Explanation

The inner query returns department ID 23.

The outer query excludes employees whose department ID is 23.

The remaining 15 employees are displayed.

---

## 9. NOT IN with a Subquery Returning No Rows

When a subquery returns no rows, `NOT IN` evaluates to TRUE for every non-NULL outer value.

### Example

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID NOT IN (SELECT DEPT_ID
                      FROM DEPT
                      WHERE DEPT_NAME = 'Research')
ORDER BY EMP_ID;
```

### Inner Query Output

No rows are returned because Research does not exist in the DEPT table.

### Outer Query Behavior

The condition becomes equivalent to:

```sql
WHERE DEPT_ID NOT IN (empty result)
```

Every non-NULL DEPT_ID satisfies this condition.

All 19 employee records are returned because every EMP.DEPT_ID in the given records is non-NULL.

**Important Difference:**

| IN with Empty Subquery | NOT IN with Empty Subquery |
|---|---|
| Returns no matching rows. | Returns all outer rows having non-NULL comparison values. |
| No value can match an empty set. | No value is excluded by an empty set. |

---

## 10. Important Difference Between IN and NOT IN

| IN | NOT IN |
|---|---|
| Checks whether a value matches at least one returned value. | Checks whether a value does not match any returned value. |
| Includes matching records. | Excludes matching records. |
| With an empty subquery, the condition is FALSE. | With an empty subquery, the condition is TRUE for non-NULL outer values. |
| Can be affected by NULL values in the subquery. | Can be especially dangerous when the subquery returns NULL. |

### Simple Comparison

Assume the inner query returns:

```text
22
23
110
```

For an employee whose DEPT_ID is 22:

- `DEPT_ID IN (22, 23, 110)` → TRUE.
- `DEPT_ID NOT IN (22, 23, 110)` → FALSE.

For an employee whose DEPT_ID is 24:

- `DEPT_ID IN (22, 23, 110)` → FALSE.
- `DEPT_ID NOT IN (22, 23, 110)` → TRUE.

---

## 11. Understanding NULL with IN and NOT IN

NULL is an important concept when working with `IN` and `NOT IN`.

SQL uses three logical outcomes:

1. TRUE
2. FALSE
3. UNKNOWN

NULL represents a missing or unknown value. It is not equal to zero, an empty string or another NULL.

### 11.1 NULL in an IN List

Consider:

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID IN (22, 23, NULL);
```

The condition checks whether DEPT_ID equals 22, 23 or NULL.

- Employees in department 22 satisfy the condition.
- Employees in department 23 satisfy the condition.
- Employees in other departments do not match 22 or 23.
- Comparing a department ID with NULL produces UNKNOWN.

The WHERE clause retains only rows where the condition is TRUE.

Therefore, employees in departments 22 and 23 are returned.

### 11.2 NULL in a NOT IN List

Consider:

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID NOT IN (22, 23, NULL);
```

This condition means:

```sql
DEPT_ID <> 22
AND DEPT_ID <> 23
AND DEPT_ID <> NULL
```

The final comparison with NULL evaluates to UNKNOWN for a non-NULL department ID.

Because the complete condition cannot become TRUE, no rows are returned.

**Final Output:** No rows returned.

### 11.3 A Practical Example Using the Existing Tables

The DEPT table contains a NULL value in `MANAGER_ID` for the Contracting department.

Check the inner query:

```sql
SELECT MANAGER_ID
FROM DEPT;
```

The result includes:

| MANAGER_ID |
|---:|
| 300 |
| 301 |
| 302 |
| 303 |
| 304 |
| 305 |
| 306 |
| NULL |
| 307 |

Now consider:

```sql
SELECT EMP_ID, F_NAME, MANAGER_ID
FROM EMP
WHERE MANAGER_ID NOT IN (SELECT MANAGER_ID
                         FROM DEPT);
```

The inner query returns a NULL value.

For any outer manager ID, the `NOT IN` comparison cannot become TRUE because the comparison against NULL is UNKNOWN.

Therefore, this query returns no rows.

### 11.4 How to Avoid the NULL Problem

If the requirement is to exclude values returned by the subquery, but NULL values should not participate in the comparison, filter them out inside the subquery.

```sql
SELECT EMP_ID, F_NAME, MANAGER_ID
FROM EMP
WHERE MANAGER_ID NOT IN (SELECT MANAGER_ID
                         FROM DEPT
                         WHERE MANAGER_ID IS NOT NULL);
```

Now the inner query returns only:

```text
300
301
302
303
304
305
306
307
```

The NULL value is excluded before the `NOT IN` comparison.

The outer query can now compare its manager IDs against the remaining values.

**Important:** Filtering NULL values is correct only when ignoring those NULL values matches the actual requirement.

---

## 12. Using DISTINCT with IN and NOT IN

The `DISTINCT` keyword removes duplicate values from a query result.

It can be used inside an `IN` or `NOT IN` subquery.

However, it is not required for the membership test because duplicate values do not change the result.

### Example 1: IN Without DISTINCT

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID IN (SELECT DEPT_ID
                  FROM EMP
                  WHERE SALARY > 50000);
```

Inner query output:

| DEPT_ID |
|---:|
| 24 |
| 22 |
| 110 |
| 24 |

### Example 2: IN with DISTINCT

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID IN (SELECT DISTINCT DEPT_ID
                  FROM EMP
                  WHERE SALARY > 50000);
```

Inner query output:

| DEPT_ID |
|---:|
| 22 |
| 24 |
| 110 |

Both outer queries return the same matching employees.

### Explanation

- Without DISTINCT, the inner query returns repeated department IDs.
- With DISTINCT, repeated department IDs are removed.
- `IN` checks whether a value belongs to the returned set.
- Repeated values do not change membership.

**Remember:** Use `DISTINCT` when you need unique values for readability or another reason. It is not necessary just to make `IN` work.

---

## 13. Using Multiple Conditions Inside an IN Subquery

A subquery can contain multiple conditions using `AND`, `OR`, comparison operators and other SQL conditions.

### Example: Employees Working in Departments Where Employees Earn More Than 40000 and Have a Job ID Beginning with A

**Requirement:** Find department IDs of employees whose salary is greater than 40000 and whose JOB_ID begins with `A`. Then display all employees in those departments.

### Inner Query

```sql
SELECT DEPT_ID
FROM EMP
WHERE SALARY > 40000
AND JOB_ID LIKE 'A%';
```

### Inner Query Output

| DEPT_ID |
|---:|
| 22 |
| 24 |

Explanation:

- Prabhakaran belongs to department 22, earns 45000 and has job ID AD_VP.
- DEEP belongs to department 24, earns 55000 and has job ID AD_VP.

The inner query returns department IDs 22 and 24.

### Outer Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, JOB_ID, SALARY
FROM EMP
WHERE DEPT_ID IN (SELECT DEPT_ID
                  FROM EMP
                  WHERE SALARY > 40000
                  AND JOB_ID LIKE 'A%')
ORDER BY DEPT_ID, EMP_ID;
```

### Final Output

| EMP_ID | F_NAME | DEPT_ID | JOB_ID | SALARY |
|---:|---|---:|---|---:|
| 2 | Prabhakaran | 22 | AD_VP | 45000 |
| 7 | Shashi | 22 | ST_MAN | 85000 |
| 8 | Andy | 22 | ST_CLERK | 28500 |
| 13 | Braven | 22 | SA_REP | 45500 |
| 17 | Pankaj | 22 | MD_MAN | 39500 |
| 18 | Janardhan | 22 | MD_REP | 29500 |
| 3 | DEEP | 24 | AD_VP | 55000 |
| 11 | Meghana | 24 | ST_CLERK | 53000 |
| 15 | Savitha | 24 | SA_REP | 12000 |

### Explanation

The inner query identifies departments 22 and 24.

The outer query retrieves every employee in those departments, not only the employees who satisfied the inner query conditions.

This is an important difference between the inner query's filtering conditions and the outer query's filtering conditions.

---

## 14. Using IN and NOT IN with Aggregate Functions

A subquery can use aggregate functions such as `COUNT()`, `SUM()`, `AVG()`, `MIN()` and `MAX()`.

The aggregate result can be used to identify values for the outer query.

### Example 1: Employees Working in Departments Having More Than Three Employees

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID IN (SELECT DEPT_ID
                  FROM EMP
                  GROUP BY DEPT_ID
                  HAVING COUNT(*) > 3)
ORDER BY DEPT_ID, EMP_ID;
```

### Inner Query Output

| DEPT_ID |
|---:|
| 22 |
| 23 |
| 110 |

Explanation:

- Department 22 has 6 employees.
- Department 23 has 4 employees.
- Department 110 has 4 employees.

These departments satisfy `HAVING COUNT(*) > 3`.

### Outer Query

The outer query retrieves every employee whose department ID belongs to the inner query result.

### Example 2: Employees Not Working in Departments Having More Than Three Employees

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID NOT IN (SELECT DEPT_ID
                      FROM EMP
                      GROUP BY DEPT_ID
                      HAVING COUNT(*) > 3)
ORDER BY DEPT_ID, EMP_ID;
```

### Final Output

| EMP_ID | F_NAME | DEPT_ID |
|---:|---|---:|
| 1 | Akash | 21 |
| 3 | DEEP | 24 |
| 11 | Meghana | 24 |
| 15 | Savitha | 24 |
| 5 | John | 25 |

### Explanation

The inner query identifies departments having more than three employees.

The outer query excludes those department IDs and displays employees from the remaining departments.

---

## 15. Using IN and NOT IN with the BETWEEN Operator

The `BETWEEN` operator can be used inside the subquery to filter a range of values.

### Example: Employees Working in Departments Where Employees Earn Between 20000 and 40000

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID IN (SELECT DEPT_ID
                  FROM EMP
                  WHERE SALARY BETWEEN 20000 AND 40000)
ORDER BY DEPT_ID, EMP_ID;
```

### Inner Query Output

| DEPT_ID |
|---:|
| 21 |
| 110 |
| 23 |
| 22 |
| 110 |
| 22 |

The inner query identifies department IDs 21, 110, 23 and 22.

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 2 | Prabhakaran | 22 | 45000 |
| 7 | Shashi | 22 | 85000 |
| 8 | Andy | 22 | 28500 |
| 13 | Braven | 22 | 45500 |
| 17 | Pankaj | 22 | 39500 |
| 18 | Janardhan | 22 | 29500 |
| 9 | Daniel | 23 | 12000 |
| 12 | Madavan | 23 | 25000 |
| 14 | Mamatha | 23 | 46000 |
| 16 | Mrudul | 23 | 19500 |
| 1 | Akash | 21 | 34000 |
| 4 | Ashwin | 110 | 36000 |
| 10 | Adam | 110 | 53000 |
| 19 | Sardhar | 110 | 29500 |
| 20 | Jinnath | 110 | 9500 |

### Explanation

The inner query selects employees earning between 20000 and 40000, including both boundary values.

It returns their department IDs.

The outer query retrieves all employees belonging to those departments, even if their own salaries are outside the specified range.

---

## 16. IN and NOT IN with Multiple Conditions in the Outer Query

The outer query can also contain additional conditions.

### Example: Employees in Selected Departments Whose Salary Is Greater Than 30000

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID IN (SELECT DEPT_ID
                  FROM DEPT
                  WHERE DEPT_NAME IN ('IT', 'Shipping', 'Acc'))
AND SALARY > 30000
ORDER BY DEPT_ID, EMP_ID;
```

### Inner Query Output

| DEPT_ID |
|---:|
| 22 |
| 23 |
| 110 |

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 2 | Prabhakaran | 22 | 45000 |
| 7 | Shashi | 22 | 85000 |
| 13 | Braven | 22 | 45500 |
| 17 | Pankaj | 22 | 39500 |
| 4 | Ashwin | 110 | 36000 |
| 10 | Adam | 110 | 53000 |

### Explanation

Two conditions are applied in the outer query:

1. The employee's department must belong to the departments returned by the inner query.
2. The employee's salary must be greater than 30000.

Both conditions must be TRUE because they are connected using `AND`.

---

## 17. Difference Between IN and EXISTS

Both `IN` and `EXISTS` can be used to check whether related records are available.

However, their working approaches are different.

| IN | EXISTS |
|---|---|
| Checks whether a value matches a value returned by a subquery. | Checks whether the subquery returns at least one row. |
| Commonly compares a column with a list of returned values. | Commonly uses a correlated condition to check matching rows. |
| The selected subquery column provides the values to compare. | The subquery's selected values are generally not important; row existence matters. |
| NULL values can affect `NOT IN` significantly. | `NOT EXISTS` avoids the specific NULL problem associated with `NOT IN`. |

### IN Example

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID IN (SELECT DEPT_ID
                  FROM DEPT
                  WHERE DEPT_NAME = 'IT');
```

### EXISTS Example

```sql
SELECT E.EMP_ID, E.F_NAME, E.DEPT_ID
FROM EMP E
WHERE EXISTS (SELECT 1
              FROM DEPT D
              WHERE D.DEPT_ID = E.DEPT_ID
              AND D.DEPT_NAME = 'IT');
```

Both queries retrieve employees belonging to the IT department.

The EXISTS example uses aliases:

- `E` represents the outer EMP table.
- `D` represents the inner DEPT table.

The inner query checks whether a matching department record exists for each outer employee.

**Important:** `EXISTS` and `NOT EXISTS` are covered separately in the EXISTS and NOT EXISTS topic.

---

## 18. Common Mistakes with IN and NOT IN

### Mistake 1: Using More Than One Column in a Single-Column IN Comparison

Incorrect:

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE DEPT_ID IN (SELECT DEPT_ID, DEPT_NAME
                  FROM DEPT);
```

The outer query compares one column, `DEPT_ID`, with the subquery result.

However, the subquery returns two columns.

This produces an error because the number of columns does not match.

Correct:

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE DEPT_ID IN (SELECT DEPT_ID
                  FROM DEPT);
```

### Mistake 2: Forgetting the Parentheses Around the Subquery

Incorrect:

```sql
WHERE DEPT_ID IN SELECT DEPT_ID FROM DEPT
```

Correct:

```sql
WHERE DEPT_ID IN (SELECT DEPT_ID FROM DEPT)
```

A subquery used with `IN` must be enclosed in parentheses.

### Mistake 3: Using NOT IN Without Checking for NULL

If the subquery returns NULL, the result may not be what you expect.

Check whether the inner query can return NULL before using `NOT IN`.

### Mistake 4: Assuming the Outer Query Uses the Inner Query's Conditions

The inner query and outer query have separate conditions.

The inner query may identify departments based on salary, while the outer query retrieves every employee in those departments.

Do not assume that the outer query automatically applies the inner query's salary condition to every employee.

### Mistake 5: Thinking DISTINCT Is Always Required

`IN` and `NOT IN` work even when the subquery returns duplicate values.

Use `DISTINCT` only when unique values are actually needed.

---

## 19. Practice Questions

Use only the existing EMP and DEPT tables.

### Basic Level

1. Display employees working in the IT department using an IN subquery.
2. Display employees who do not work in the IT department using NOT IN.
3. Display employees working in departments named Shipping and Acc.
4. Display employees who do not work in departments named Shipping and Acc.
5. Display employees whose department IDs match department IDs in the DEPT table.
6. Display employees whose department IDs do not match department IDs of departments named Admin.

### Intermediate Level

7. Display employees working in departments where at least one employee earns more than 50000.
8. Display employees who do not belong to departments where at least one employee earns more than 50000.
9. Display employees working in departments having more than three employees.
10. Display employees not working in departments having more than three employees.
11. Display employees working in departments where at least one employee earns between 20000 and 40000.
12. Display employees working in departments where at least one employee has a JOB_ID beginning with A.
13. Display employees in selected departments whose salary is greater than 30000.
14. Display employees in departments where the average salary is greater than 30000.

### Advanced Understanding

15. Explain why duplicate values returned by an IN subquery do not duplicate outer query records.
16. What happens when an IN subquery returns no rows?
17. What happens when a NOT IN subquery returns no rows?
18. Why can NOT IN return no rows when the inner query contains NULL?
19. How can NULL values be excluded from a NOT IN subquery?
20. Can IN work when a subquery returns only one row?
21. Can IN work when a subquery returns multiple rows?
22. Why must a single-column IN comparison use a one-column subquery?
23. What is the difference between IN and EXISTS?
24. What is the difference between NOT IN and NOT EXISTS?
25. Is DISTINCT required inside every IN subquery? Explain.

---

## 20. Summary

### IN

- Checks whether a value matches at least one value returned by the subquery.
- Can work with one returned value or multiple returned values.
- Can work with duplicate values.
- Returns no matching rows when the subquery is empty.

### NOT IN

- Checks whether a value does not match any value returned by the subquery.
- Excludes matching values.
- Can work with one returned value or multiple returned values.
- Returns all outer rows with non-NULL comparison values when the subquery is empty.
- Must be used carefully when the subquery can return NULL.

### Important Points

1. `IN` is used for matching values.
2. `NOT IN` is used for excluding matching values.
3. A subquery used in a single-column `IN` or `NOT IN` comparison must return one column.
4. Duplicate values do not change membership results.
5. `DISTINCT` is optional for membership testing.
6. The inner and outer queries can use different tables.
7. The inner query can contain conditions, aggregate functions, `GROUP BY` and `HAVING`.
8. The outer query can contain additional conditions using `AND` and `OR`.
9. NULL values can make `NOT IN` behave unexpectedly.
10. Use `IS NOT NULL` inside the subquery when excluding NULL values is appropriate.
11. `IN` and `EXISTS` are different ways of checking matching records.

**Main concept:** Use `IN` when the requirement is to include records matching one or more values returned by a subquery. Use `NOT IN` when the requirement is to exclude those values, while carefully handling NULL.
