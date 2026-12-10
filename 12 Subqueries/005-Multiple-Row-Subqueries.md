# 12.5 Multiple-Row Subqueries

## 1. What Is a Multiple-Row Subquery?

A **Multiple-Row Subquery** is a subquery that returns more than one row from the inner query.

The outer query uses the values returned by the inner query to retrieve the required records.

In simple words:

1. The inner query retrieves multiple rows.
2. The inner query returns multiple values.
3. The outer query compares its values with the returned values.
4. The outer query displays the matching records.

### Basic Syntax

```sql
SELECT column_names
FROM table_name
WHERE column_name multiple_row_operator
      (SELECT column_name
       FROM table_name
       WHERE condition);
```

Common multiple-row operators are:

- `IN`
- `NOT IN`
- `ANY`
- `SOME`
- `ALL`

We will understand each operator with practical examples.

### Important Difference

A single-row subquery returns one row, whereas a multiple-row subquery returns more than one row.

| Single-Row Subquery | Multiple-Row Subquery |
|---|---|
| Returns one row. | Returns multiple rows. |
| Commonly uses `=`, `>`, `<`, `>=`, `<=`, `<>`, `!=`. | Commonly uses `IN`, `NOT IN`, `ANY`, `SOME`, `ALL`. |
| Scalar comparison expects at most one row. | Multiple returned values are handled by multiple-row operators. |

**Remember:** Multiple-row describes the number of rows returned by the inner query. It does not mean that the inner query must return multiple columns.

---

## 2. Understanding a Multiple-Row Subquery with a Simple Example

### Question

Display employees whose salary matches the salary of any employee working in department 23.

### Step 1: Understand the Requirement

We need to find all employees whose salary matches one of the salaries earned by employees in department 23.

First, we need to retrieve the salaries of employees working in department 23.

### Step 2: Write the Inner Query

```sql
SELECT SALARY
FROM EMP
WHERE DEPT_ID = 23;
```

### Step 3: Execute the Inner Query

Department 23 contains the following employees:

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 9 | Daniel | 12000 |
| 12 | Madavan | 25000 |
| 14 | Mamatha | 46000 |
| 16 | Mrudul | 19500 |

### Inner Query Output

| SALARY |
|---:|
| 12000 |
| 25000 |
| 46000 |
| 19500 |

The inner query returns four rows and one column.

### Step 4: Understand the Outer Query

The outer query must find employees whose salary matches any of the four returned values.

We use `IN` because it checks whether a value matches any value in the returned list.

### Step 5: Complete Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY IN (SELECT SALARY
                 FROM EMP
                 WHERE DEPT_ID = 23);
```

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 9 | Daniel | 23 | 12000 |
| 12 | Madavan | 23 | 25000 |
| 14 | Mamatha | 23 | 46000 |
| 15 | Savitha | 24 | 12000 |
| 16 | Mrudul | 23 | 19500 |

### Explanation

The inner query returns:

`12000, 25000, 46000, 19500`

The outer query checks every employee's salary against these values.

- Daniel earns 12000, so he matches.
- Madavan earns 25000, so he matches.
- Mamatha earns 46000, so she matches.
- Savitha earns 12000, so she also matches, even though she works in department 24.
- Mrudul earns 19500, so he matches.

**Important:** The outer query does not restrict employees to department 23. It displays employees from any department whose salary matches a value returned by the inner query.

---

## 3. Multiple-Row Subquery Using the IN Operator

The `IN` operator checks whether a value matches any one of the values returned by a subquery.

It is useful when the inner query returns multiple rows.

### Syntax

```sql
SELECT column_names
FROM table_name
WHERE column_name IN
      (SELECT column_name
       FROM table_name
       WHERE condition);
```

### Example 1: Employees Working in Departments Having Employees Earning More Than 50000

**Question:** Display employees who work in departments where at least one employee earns more than 50000.

### Step 1: Write the Inner Query

```sql
SELECT DEPT_ID
FROM EMP
WHERE SALARY > 50000;
```

### Step 2: Inner Query Output

| DEPT_ID |
|---:|
| 24 |
| 22 |
| 110 |
| 24 |
| 110 |

The inner query returns five rows.

The department IDs are:

`24, 22, 110, 24, 110`

Some department IDs are repeated because multiple employees in those departments earn more than 50000.

### Step 3: Understand the Outer Query

We need all employees belonging to department 22, 24 or 110.

The `IN` operator checks whether an employee's department ID matches any of the returned department IDs.

### Step 4: Complete Query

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

1. The inner query finds department IDs of employees earning more than 50000.
2. The returned department IDs are 24, 22 and 110, with repeated values.
3. `IN` checks whether each employee's department ID matches any returned value.
4. All employees belonging to those departments are displayed.

**Remember:** `IN` does not require every value in the returned list to be different. Repeated values do not change the matching result.

### Example 2: Employees Whose Salary Matches Any Salary in Department 24

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY IN (SELECT SALARY
                 FROM EMP
                 WHERE DEPT_ID = 24);
```

**Inner Query Output:**

| SALARY |
|---:|
| 55000 |
| 53000 |
| 12000 |

**Final Output:**

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 3 | DEEP | 55000 |
| 11 | Meghana | 53000 |
| 15 | Savitha | 12000 |

The outer query retrieves employees whose salary matches any salary returned by the inner query.

---

## 4. Multiple-Row Subquery Using the NOT IN Operator

The `NOT IN` operator checks whether a value does not match any value returned by the inner query.

It is useful when we want to exclude records matching the returned values.

### Syntax

```sql
SELECT column_names
FROM table_name
WHERE column_name NOT IN
      (SELECT column_name
       FROM table_name
       WHERE condition);
```

### Example 1: Employees Whose Salary Does Not Match Any Salary in Department 23

**Question:** Display employees whose salary does not match the salary of any employee working in department 23.

### Step 1: Write the Inner Query

```sql
SELECT SALARY
FROM EMP
WHERE DEPT_ID = 23;
```

### Inner Query Output

| SALARY |
|---:|
| 12000 |
| 25000 |
| 46000 |
| 19500 |

### Step 2: Understand the Outer Query

We need employees whose salaries are different from all four returned values.

### Step 3: Complete Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY NOT IN (SELECT SALARY
                     FROM EMP
                     WHERE DEPT_ID = 23)
ORDER BY EMP_ID;
```

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 1 | Akash | 21 | 34000 |
| 2 | Prabhakaran | 22 | 45000 |
| 3 | DEEP | 24 | 55000 |
| 4 | Ashwin | 110 | 36000 |
| 5 | John | 25 | 18000 |
| 7 | Shashi | 22 | 85000 |
| 8 | Andy | 22 | 28500 |
| 10 | Adam | 110 | 53000 |
| 11 | Meghana | 24 | 53000 |
| 13 | Braven | 22 | 45500 |
| 17 | Pankaj | 22 | 39500 |
| 18 | Janardhan | 22 | 29500 |
| 19 | Sardhar | 110 | 29500 |
| 20 | Jinnath | 110 | 9500 |

### Explanation

The inner query returns four salary values.

The outer query excludes employees whose salary is equal to any of those values.

Notice that Daniel, Madavan, Mamatha, Mrudul and Savitha are not included because their salaries match one of the returned values.

### Example 2: Employees Who Do Not Work in Departments Having Employees Earning More Than 50000

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID NOT IN (SELECT DEPT_ID
                      FROM EMP
                      WHERE SALARY > 50000)
ORDER BY EMP_ID;
```

**Inner Query Output:**

| DEPT_ID |
|---:|
| 24 |
| 22 |
| 110 |
| 24 |
| 110 |

**Final Output:**

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 1 | Akash | 21 | 34000 |
| 5 | John | 25 | 18000 |
| 9 | Daniel | 23 | 12000 |
| 12 | Madavan | 23 | 25000 |
| 14 | Mamatha | 23 | 46000 |
| 15 | Savitha | 24 | 12000 |
| 16 | Mrudul | 23 | 19500 |

**Explanation:**

The inner query identifies departments 22, 24 and 110.

The outer query excludes employees belonging to those departments.

The remaining employees belong to departments 21, 23 and 25.

### Important Difference Between IN and NOT IN

| IN | NOT IN |
|---|---|
| Includes matching values. | Excludes matching values. |
| Checks whether a value matches any returned value. | Checks whether a value differs from all returned values. |
| Useful for filtering matching records. | Useful for filtering non-matching records. |

### Important NULL Behavior of NOT IN

Be careful when the inner query can return `NULL`.

For example, consider:

```sql
SELECT EMP_ID
FROM EMP
WHERE DEPT_ID NOT IN (SELECT MANAGER_ID
                      FROM DEPT);
```

The `DEPT.MANAGER_ID` column contains a `NULL` value for the Contracting department.

When a `NOT IN` list contains `NULL`, comparisons that would otherwise be true can evaluate to UNKNOWN. This can cause the query to return no rows or fewer rows than expected.

**Important:** Before using `NOT IN`, check whether the inner query can return `NULL`.

A common way to avoid this issue is to exclude NULL values inside the subquery:

```sql
SELECT EMP_ID
FROM EMP
WHERE DEPT_ID NOT IN (SELECT MANAGER_ID
                      FROM DEPT
                      WHERE MANAGER_ID IS NOT NULL);
```

This is appropriate when excluding NULL values matches the requirement.

---

## 5. Multiple-Row Subquery Using the ANY Operator

The `ANY` operator compares one value with the values returned by a subquery.

The condition becomes TRUE if the comparison is TRUE for **at least one value** returned by the inner query.

In simple words:

**ANY means at least one.**

### Syntax

```sql
SELECT column_names
FROM table_name
WHERE column_name comparison_operator ANY
      (SELECT column_name
       FROM table_name
       WHERE condition);
```

The comparison operator can be:

- `=`
- `<>`
- `!=`
- `>`
- `<`
- `>=`
- `<=`

Let's understand how it works.

### Example 1: Employees Earning More Than ANY Employee in Department 23

**Question:** Display employees whose salary is greater than the salary of at least one employee working in department 23.

### Step 1: Write the Inner Query

```sql
SELECT SALARY
FROM EMP
WHERE DEPT_ID = 23;
```

### Inner Query Output

| SALARY |
|---:|
| 12000 |
| 25000 |
| 46000 |
| 19500 |

### Step 2: Understand the ANY Condition

The condition is:

```sql
SALARY > ANY (12000, 25000, 46000, 19500)
```

This means the employee's salary must be greater than at least one of these values.

For example, consider an employee earning 18000.

- 18000 is greater than 12000: TRUE.
- 18000 is greater than 25000: FALSE.
- 18000 is greater than 46000: FALSE.
- 18000 is greater than 19500: FALSE.

At least one comparison is TRUE, so the overall `> ANY` condition is TRUE.

For this particular example, `SALARY > ANY` is equivalent to checking whether the salary is greater than the smallest value returned by the subquery.

The smallest value is 12000.

### Step 3: Complete Query

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > ANY (SELECT SALARY
                    FROM EMP
                    WHERE DEPT_ID = 23)
ORDER BY EMP_ID;
```

### Final Output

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
| 17 | Pankaj | 39500 |
| 18 | Janardhan | 29500 |
| 19 | Sardhar | 29500 |

**Correction to check:** The above result must exclude employee 5? John earns 18000, which is greater than 12000, so John is included. It must also exclude Daniel and Savitha, who earn exactly 12000, and Jinnath, who earns 9500. The table above correctly contains 16 rows? Count the listed rows: 15. The missing matching employee is Mrudul, whose salary is 19500 and is greater than 12000. The complete correct output is:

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

### Explanation

The inner query returns four salaries.

The `> ANY` condition becomes TRUE when the outer salary is greater than at least one of those salaries.

Because 12000 is the smallest returned value, any salary greater than 12000 satisfies this particular condition.

---

## 6. Understanding ANY with Different Comparison Operators

The `ANY` operator can be used with different comparison operators.

Let's understand the meaning of each combination.

Assume the inner query returns:

`12000, 19500, 25000, 46000`

| Condition | Meaning |
|---|---|
| `SALARY = ANY (...)` | Salary equals at least one returned value. |
| `SALARY <> ANY (...)` | Salary differs from at least one returned value. |
| `SALARY > ANY (...)` | Salary is greater than at least one returned value. |
| `SALARY < ANY (...)` | Salary is less than at least one returned value. |
| `SALARY >= ANY (...)` | Salary is greater than or equal to at least one returned value. |
| `SALARY <= ANY (...)` | Salary is less than or equal to at least one returned value. |

### Important: <> ANY Is Not the Same as NOT IN

Consider:

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY <> ANY (SELECT SALARY
                     FROM EMP
                     WHERE DEPT_ID = 23);
```

This condition means that the salary must differ from at least one value returned by the inner query.

It does not mean that the salary must differ from every returned value.

For example, salary 12000 is equal to one returned value, but it differs from 19500, 25000 and 46000. Therefore, it satisfies `<> ANY`.

To exclude every matching value, use `NOT IN` or the equivalent `<> ALL` when NULL behavior is properly handled.

---

## 7. Multiple-Row Subquery Using the SOME Operator

The `SOME` operator works the same way as `ANY` in MySQL.

Both mean that the comparison must be TRUE for at least one value returned by the subquery.

### Syntax

```sql
SELECT column_names
FROM table_name
WHERE column_name comparison_operator SOME
      (SELECT column_name
       FROM table_name
       WHERE condition);
```

### Example: Employees Earning More Than SOME Employees in Department 23

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > SOME (SELECT SALARY
                     FROM EMP
                     WHERE DEPT_ID = 23)
ORDER BY EMP_ID;
```

### Inner Query Output

| SALARY |
|---:|
| 12000 |
| 25000 |
| 46000 |
| 19500 |

### Explanation

The condition means that an employee's salary must be greater than at least one salary returned by the inner query.

This is the same condition as `> ANY`.

### Final Output

The result is the same as the `> ANY` example:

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

**Remember:**

- `ANY` means at least one.
- `SOME` means at least one.
- Both operators have the same meaning in MySQL.

---

## 8. Multiple-Row Subquery Using the ALL Operator

The `ALL` operator compares one value with every value returned by the inner query.

The condition becomes TRUE only when the comparison is TRUE for **all values** returned by the subquery.

In simple words:

**ALL means every value.**

### Syntax

```sql
SELECT column_names
FROM table_name
WHERE column_name comparison_operator ALL
      (SELECT column_name
       FROM table_name
       WHERE condition);
```

### Example 1: Employees Earning More Than ALL Employees in Department 23

**Question:** Display employees whose salary is greater than the salary of every employee working in department 23.

### Step 1: Write the Inner Query

```sql
SELECT SALARY
FROM EMP
WHERE DEPT_ID = 23;
```

### Inner Query Output

| SALARY |
|---:|
| 12000 |
| 25000 |
| 46000 |
| 19500 |

### Step 2: Understand the ALL Condition

The condition is:

```sql
SALARY > ALL (12000, 25000, 46000, 19500)
```

This means the employee's salary must be greater than every returned salary.

For example, consider an employee earning 45000.

- 45000 is greater than 12000: TRUE.
- 45000 is greater than 25000: TRUE.
- 45000 is greater than 46000: FALSE.
- 45000 is greater than 19500: TRUE.

Because one comparison is FALSE, the overall `> ALL` condition is FALSE.

An employee must earn more than 46000 to satisfy this condition.

### Step 3: Complete Query

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > ALL (SELECT SALARY
                    FROM EMP
                    WHERE DEPT_ID = 23)
ORDER BY EMP_ID;
```

### Final Output

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 3 | DEEP | 55000 |
| 7 | Shashi | 85000 |
| 10 | Adam | 53000 |
| 11 | Meghana | 53000 |

### Explanation

- The inner query returns four salaries.
- The `> ALL` condition requires the outer salary to be greater than all four.
- The largest returned salary is 46000.
- Therefore, employees earning more than 46000 are displayed.

### Example 2: Employees Earning Less Than ALL Employees in Department 23

**Question:** Display employees whose salary is less than the salary of every employee working in department 23.

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY < ALL (SELECT SALARY
                    FROM EMP
                    WHERE DEPT_ID = 23);
```

### Inner Query Output

| SALARY |
|---:|
| 12000 |
| 25000 |
| 46000 |
| 19500 |

### Explanation

The condition is:

```sql
SALARY < ALL (12000, 25000, 46000, 19500)
```

An employee's salary must be less than every returned value.

The smallest returned salary is 12000.

Therefore, the employee's salary must be less than 12000.

### Final Output

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 20 | Jinnath | 9500 |

---

## 9. Understanding ALL with Different Comparison Operators

Assume the inner query returns:

`12000, 19500, 25000, 46000`

| Condition | Meaning |
|---|---|
| `SALARY = ALL (...)` | Salary must equal every returned value. |
| `SALARY <> ALL (...)` | Salary must differ from every returned value. |
| `SALARY > ALL (...)` | Salary must be greater than every returned value. |
| `SALARY < ALL (...)` | Salary must be less than every returned value. |
| `SALARY >= ALL (...)` | Salary must be greater than or equal to every returned value. |
| `SALARY <= ALL (...)` | Salary must be less than or equal to every returned value. |

### Important: = ALL

Consider:

```sql
WHERE SALARY = ALL (SELECT SALARY
                    FROM EMP
                    WHERE DEPT_ID = 23);
```

The condition requires the salary to equal every salary returned by the inner query.

The returned salaries are different:

- 12000
- 19500
- 25000
- 46000

No single salary can equal all four values.

Therefore, the query returns no rows.

### Important: <> ALL

Consider:

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY <> ALL (SELECT SALARY
                     FROM EMP
                     WHERE DEPT_ID = 23);
```

This means the salary must be different from every value returned by the inner query.

When the inner query contains no NULL values, this has the same filtering meaning as:

```sql
WHERE SALARY NOT IN (SELECT SALARY
                     FROM EMP
                     WHERE DEPT_ID = 23);
```

---

## 10. Difference Between ANY, SOME and ALL

| ANY | SOME | ALL |
|---|---|---|
| Means at least one. | Means at least one. | Means every value. |
| The comparison needs to be TRUE for one or more returned values. | The comparison needs to be TRUE for one or more returned values. | The comparison must be TRUE for all returned values. |
| Same meaning as SOME. | Same meaning as ANY. | Requires all comparisons to be TRUE. |

### Simple Example

Assume the inner query returns:

`10000, 20000, 30000`

Consider an outer value of 25000.

**Using > ANY:**

```sql
25000 > ANY (10000, 20000, 30000)
```

- 25000 > 10000: TRUE.
- 25000 > 20000: TRUE.
- 25000 > 30000: FALSE.

At least one comparison is TRUE.

Result: TRUE.

**Using > ALL:**

```sql
25000 > ALL (10000, 20000, 30000)
```

- 25000 > 10000: TRUE.
- 25000 > 20000: TRUE.
- 25000 > 30000: FALSE.

Every comparison must be TRUE.

Result: FALSE.

**Remember:**

- `ANY` needs at least one TRUE comparison.
- `SOME` needs at least one TRUE comparison.
- `ALL` needs every comparison to be TRUE.

---

## 11. Relationship Between IN, ANY, SOME, NOT IN and ALL

Some multiple-row operators have equivalent forms.

When the subquery result contains no NULL values:

| Expression | Equivalent Expression |
|---|---|
| `SALARY IN (subquery)` | `SALARY = ANY (subquery)` |
| `SALARY = ANY (subquery)` | `SALARY = SOME (subquery)` |
| `SALARY NOT IN (subquery)` | `SALARY <> ALL (subquery)` |
| `SALARY <> ALL (subquery)` | `SALARY != ALL (subquery)` |

### Example: IN and = ANY

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY IN (SELECT SALARY
                 FROM EMP
                 WHERE DEPT_ID = 23);
```

Equivalent form:

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY = ANY (SELECT SALARY
                    FROM EMP
                    WHERE DEPT_ID = 23);
```

Both queries retrieve employees whose salaries match at least one salary returned by the inner query.

### Example: NOT IN and <> ALL

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY NOT IN (SELECT SALARY
                     FROM EMP
                     WHERE DEPT_ID = 23);
```

Equivalent form:

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY <> ALL (SELECT SALARY
                     FROM EMP
                     WHERE DEPT_ID = 23);
```

Both queries exclude salaries matching any value returned by the inner query, provided NULL behavior is accounted for.

---

## 12. Important Behavior When a Subquery Returns No Rows

A multiple-row subquery may also return an empty result.

The behavior of `ANY` and `ALL` with an empty result is important.

### Example 1: ANY with an Empty Subquery

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > ANY (SELECT SALARY
                    FROM EMP
                    WHERE DEPT_ID = 999);
```

The inner query returns no rows because department 999 does not exist in EMP.

With an empty subquery, `> ANY` evaluates to FALSE for every outer row.

**Final Output:** No rows returned.

### Example 2: ALL with an Empty Subquery

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > ALL (SELECT SALARY
                    FROM EMP
                    WHERE DEPT_ID = 999);
```

The inner query returns no rows.

With an empty subquery, `> ALL` evaluates to TRUE for every non-NULL outer salary.

All 19 employee records are returned because all salaries in our EMP table are non-NULL.

**Important:**

- `ANY` with an empty result evaluates to FALSE.
- `ALL` with an empty result evaluates to TRUE.

This is an important difference between the two operators.

---

## 13. Common Mistakes in Multiple-Row Subqueries

### Mistake 1: Using = with a Multiple-Row Result

Incorrect:

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE DEPT_ID = (SELECT DEPT_ID
                 FROM DEPT
                 WHERE DEPT_NAME = 'Admin');
```

The inner query returns department IDs 20 and 26.

The `=` operator expects one scalar value in this comparison.

MySQL raises an error because the subquery returns more than one row.

Correct:

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE DEPT_ID IN (SELECT DEPT_ID
                  FROM DEPT
                  WHERE DEPT_NAME = 'Admin');
```

### Mistake 2: Confusing ANY with ALL

`ANY` means at least one comparison must be TRUE.

`ALL` means every comparison must be TRUE.

They do not have the same meaning.

### Mistake 3: Confusing <> ANY with NOT IN

`<> ANY` means different from at least one returned value.

`NOT IN` means different from every returned value.

These are not equivalent.

### Mistake 4: Ignoring NULL in NOT IN

If the inner query returns NULL, `NOT IN` can produce UNKNOWN instead of TRUE.

Always check whether the subquery can return NULL.

### Mistake 5: Assuming Duplicate Values Change IN

The `IN` operator checks membership.

Duplicate values in the returned list do not change whether a value matches.

### Mistake 6: Assuming Multiple-Row Means Multiple Columns

A multiple-row subquery may return only one column.

For example:

```sql
SELECT SALARY
FROM EMP
WHERE DEPT_ID = 23;
```

This returns one column and multiple rows.

The number of columns and the number of rows are separate concepts.

---

## 14. Practice Questions

Try to solve these questions using multiple-row subqueries.

### Basic Level

1. Display employees whose salary matches any salary earned in department 23.
2. Display employees whose salary matches any salary earned in department 24.
3. Display employees whose salary does not match any salary earned in department 23.
4. Display employees whose department IDs exist in the DEPT table.
5. Display employees whose department IDs are not present among the department IDs of employees earning more than 50000.

### Intermediate Level

6. Display employees whose salary is greater than ANY salary earned in department 23.
7. Display employees whose salary is less than ANY salary earned in department 23.
8. Display employees whose salary is greater than ALL salaries earned in department 23.
9. Display employees whose salary is less than ALL salaries earned in department 23.
10. Display employees whose salary is equal to ANY salary earned in department 23.
11. Display employees whose salary is not equal to ALL salaries earned in department 23.

### Understanding and Interview Questions

12. What is a multiple-row subquery?
13. What is the difference between single-row and multiple-row subqueries?
14. What is the difference between `IN` and `NOT IN`?
15. What is the difference between `ANY` and `ALL`?
16. What is the difference between `ANY` and `SOME`?
17. Why does `= ANY` have the same matching behavior as `IN`?
18. Why is `<> ANY` different from `NOT IN`?
19. What happens when `NOT IN` receives a NULL value from the subquery?
20. What happens when `ANY` is used with an empty subquery?
21. What happens when `ALL` is used with an empty subquery?
22. Can a multiple-row subquery return only one column?
23. Can a multiple-row subquery return more than one column?

---

## 15. Summary

A multiple-row subquery returns more than one row from the inner query.

The following operators are commonly used:

| Operator | Meaning |
|---|---|
| `IN` | Matches at least one returned value. |
| `NOT IN` | Does not match any returned value. |
| `ANY` | Comparison must be TRUE for at least one value. |
| `SOME` | Same meaning as ANY. |
| `ALL` | Comparison must be TRUE for every returned value. |

### Important Points to Remember

1. A multiple-row subquery returns more than one row.
2. `IN` checks whether a value matches any returned value.
3. `NOT IN` excludes matching values.
4. `ANY` means at least one comparison must be TRUE.
5. `SOME` has the same meaning as `ANY`.
6. `ALL` means every comparison must be TRUE.
7. `IN` and `= ANY` have equivalent matching behavior.
8. `NOT IN` and `<> ALL` have equivalent filtering behavior when NULL values are handled appropriately.
9. Be careful when using `NOT IN` with a subquery that may return NULL.
10. `ANY` with an empty subquery evaluates to FALSE.
11. `ALL` with an empty subquery evaluates to TRUE.
12. The number of rows and number of columns returned by a subquery are different properties.

**Main concept:** When an inner query returns multiple values, use an appropriate multiple-row operator to compare those values with the outer query. Understand whether the requirement is to match at least one value, exclude all matching values, or satisfy a condition against every returned value.
