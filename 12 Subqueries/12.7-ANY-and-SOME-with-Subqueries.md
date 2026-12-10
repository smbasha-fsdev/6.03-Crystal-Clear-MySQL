# 12.7 ANY and SOME with Subqueries

## 1. Introduction

`ANY` and `SOME` are comparison operators used with subqueries in MySQL.

They are useful when the inner query returns multiple values and we want to compare an outer query value against those returned values.

- `ANY` means the comparison must be TRUE for at least one value returned by the subquery.
- `SOME` has exactly the same meaning as `ANY`.

In simple words:

**ANY / SOME = At least one comparison must be TRUE.**

### Example

Assume the inner query returns these salaries:

```text
12000
19500
25000
46000
```

Suppose the outer query checks this condition:

```sql
SALARY > ANY (12000, 19500, 25000, 46000)
```

An employee's salary must be greater than at least one of the returned salaries.

The employee does not need to earn more than all four salaries.

This is the main concept behind `ANY` and `SOME`.

---

## 2. Syntax of ANY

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

The inner query can return multiple rows, and the outer query compares its value against the returned values.

---

## 3. Understanding How ANY Works

Let's understand the comparison process using simple values.

Assume the inner query returns:

```text
10000
20000
30000
```

Suppose the outer query checks the value `25000`.

### Example 1: Greater Than ANY

```sql
25000 > ANY (10000, 20000, 30000)
```

MySQL evaluates the comparison against the returned values:

| Comparison | Result |
|---|---|
| 25000 > 10000 | TRUE |
| 25000 > 20000 | TRUE |
| 25000 > 30000 | FALSE |

At least one comparison is TRUE.

Therefore, the overall condition is TRUE.

### Example 2: Less Than ANY

```sql
25000 < ANY (10000, 20000, 30000)
```

| Comparison | Result |
|---|---|
| 25000 < 10000 | FALSE |
| 25000 < 20000 | FALSE |
| 25000 < 30000 | TRUE |

At least one comparison is TRUE.

Therefore, the overall condition is TRUE.

### Example 3: Greater Than ANY When No Comparison Is TRUE

```sql
5000 > ANY (10000, 20000, 30000)
```

| Comparison | Result |
|---|---|
| 5000 > 10000 | FALSE |
| 5000 > 20000 | FALSE |
| 5000 > 30000 | FALSE |

No comparison is TRUE.

Therefore, the overall condition is FALSE.

**Remember:** ANY does not require every comparison to be TRUE. At least one TRUE comparison is sufficient.

---

## 4. ANY with the Greater Than (>) Operator

The `>` operator with `ANY` checks whether the outer value is greater than at least one value returned by the inner query.

### Example: Employees Earning More Than ANY Employee in Department 23

**Requirement:** Display employees whose salary is greater than the salary of at least one employee working in department 23.

### Step 1: Understand the Requirement

First, retrieve the salaries of employees working in department 23.

Then compare every employee's salary against those returned salaries.

### Step 2: Write the Inner Query

```sql
SELECT SALARY
FROM EMP
WHERE DEPT_ID = 23;
```

### Step 3: Inner Query Output

| EMP_ID | SALARY |
|---:|---:|
| 9 | 12000 |
| 12 | 25000 |
| 14 | 46000 |
| 16 | 19500 |

The inner query returns four salaries:

`12000, 25000, 46000, 19500`

### Step 4: Understand the Comparison

```sql
SALARY > ANY (12000, 25000, 46000, 19500)
```

An employee must earn more than at least one of these salaries.

For example, consider an employee earning 18000:

| Comparison | Result |
|---|---|
| 18000 > 12000 | TRUE |
| 18000 > 25000 | FALSE |
| 18000 > 46000 | FALSE |
| 18000 > 19500 | FALSE |

Although three comparisons are FALSE, one comparison is TRUE.

Therefore, 18000 satisfies the `> ANY` condition.

### Step 5: Complete Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY > ANY (SELECT SALARY
                    FROM EMP
                    WHERE DEPT_ID = 23)
ORDER BY EMP_ID;
```

### Step 6: Final Output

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
| 12 | Madavan | 23 | 25000 |
| 13 | Braven | 22 | 45500 |
| 14 | Mamatha | 23 | 46000 |
| 16 | Mrudul | 23 | 19500 |
| 17 | Pankaj | 22 | 39500 |
| 18 | Janardhan | 22 | 29500 |
| 19 | Sardhar | 110 | 29500 |

### Explanation

The smallest salary returned by the inner query is 12000.

For this particular comparison:

```sql
SALARY > ANY (subquery)
```

is equivalent to:

```sql
SALARY > 12000
```

Why?

If an employee earns more than the smallest returned salary, the employee automatically earns more than at least one value.

Therefore, every employee earning more than 12000 is displayed.

Daniel and Savitha earn exactly 12000, so they are not included. Jinnath earns 9500, so he is also excluded.

---

## 5. ANY with the Less Than (<) Operator

The `< ANY` condition checks whether the outer value is less than at least one value returned by the inner query.

### Example: Employees Earning Less Than ANY Employee in Department 23

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY < ANY (SELECT SALARY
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

### Understanding the Condition

```sql
SALARY < ANY (12000, 25000, 46000, 19500)
```

The employee's salary must be less than at least one returned salary.

For example, consider an employee earning 45000:

| Comparison | Result |
|---|---|
| 45000 < 12000 | FALSE |
| 45000 < 25000 | FALSE |
| 45000 < 46000 | TRUE |
| 45000 < 19500 | FALSE |

At least one comparison is TRUE.

Therefore, 45000 satisfies the condition.

### Final Output

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 1 | Akash | 34000 |
| 2 | Prabhakaran | 45000 |
| 4 | Ashwin | 36000 |
| 5 | John | 18000 |
| 8 | Andy | 28500 |
| 9 | Daniel | 12000 |
| 12 | Madavan | 25000 |
| 13 | Braven | 45500 |
| 15 | Savitha | 12000 |
| 16 | Mrudul | 19500 |
| 17 | Pankaj | 39500 |
| 18 | Janardhan | 29500 |
| 19 | Sardhar | 29500 |
| 20 | Jinnath | 9500 |

### Explanation

The largest salary returned by the inner query is 46000.

For this particular comparison:

```sql
SALARY < ANY (subquery)
```

is equivalent to:

```sql
SALARY < 46000
```

Any salary less than 46000 is less than at least one returned salary.

An employee earning exactly 46000 is not included because the comparison uses `<`, not `<=`.

---

## 6. ANY with the Greater Than or Equal To (>=) Operator

The `>= ANY` condition checks whether the outer value is greater than or equal to at least one returned value.

### Example: Employees Earning Greater Than or Equal to ANY Employee in Department 23

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY >= ANY (SELECT SALARY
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

### Understanding the Condition

```sql
SALARY >= ANY (12000, 25000, 46000, 19500)
```

The smallest returned salary is 12000.

An employee's salary must be greater than or equal to at least one returned salary.

Therefore, the condition is equivalent to:

```sql
SALARY >= 12000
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
| 9 | Daniel | 12000 |
| 10 | Adam | 53000 |
| 11 | Meghana | 53000 |
| 12 | Madavan | 25000 |
| 13 | Braven | 45500 |
| 14 | Mamatha | 46000 |
| 15 | Savitha | 12000 |
| 16 | Mrudul | 19500 |
| 17 | Pankaj | 39500 |
| 18 | Janardhan | 29500 |
| 19 | Sardhar | 29500 |

Jinnath is excluded because his salary is 9500.

---

## 7. ANY with the Less Than or Equal To (<=) Operator

The `<= ANY` condition checks whether the outer value is less than or equal to at least one returned value.

### Example: Employees Earning Less Than or Equal to ANY Employee in Department 23

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY <= ANY (SELECT SALARY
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

### Understanding the Condition

```sql
SALARY <= ANY (12000, 25000, 46000, 19500)
```

The largest returned salary is 46000.

For this particular comparison, the condition is equivalent to:

```sql
SALARY <= 46000
```

### Final Output

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 1 | Akash | 34000 |
| 2 | Prabhakaran | 45000 |
| 4 | Ashwin | 36000 |
| 5 | John | 18000 |
| 8 | Andy | 28500 |
| 9 | Daniel | 12000 |
| 12 | Madavan | 25000 |
| 13 | Braven | 45500 |
| 14 | Mamatha | 46000 |
| 15 | Savitha | 12000 |
| 16 | Mrudul | 19500 |
| 17 | Pankaj | 39500 |
| 18 | Janardhan | 29500 |
| 19 | Sardhar | 29500 |
| 20 | Jinnath | 9500 |

DEEP, Shashi, Adam and Meghana are excluded because their salaries are greater than 46000.

---

## 8. ANY with the Equal To (=) Operator

The `= ANY` condition checks whether the outer value equals at least one value returned by the inner query.

This has the same matching behavior as the `IN` operator.

### Example: Employees Whose Salary Matches ANY Salary in Department 23

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY = ANY (SELECT SALARY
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

### Understanding the Condition

```sql
SALARY = ANY (12000, 25000, 46000, 19500)
```

An employee's salary must equal at least one of these values.

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 9 | Daniel | 23 | 12000 |
| 12 | Madavan | 23 | 25000 |
| 14 | Mamatha | 23 | 46000 |
| 15 | Savitha | 24 | 12000 |
| 16 | Mrudul | 23 | 19500 |

### Explanation

The outer query checks every employee's salary against the four returned salaries.

Savitha is also included because her salary is 12000, even though she works in department 24.

The outer query does not restrict the result to department 23.

### Equivalent IN Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY IN (SELECT SALARY
                 FROM EMP
                 WHERE DEPT_ID = 23)
ORDER BY EMP_ID;
```

Both queries return the same matching records.

---

## 9. ANY with the Not Equal To (<>) Operator

This is one of the most important concepts to understand.

The `<> ANY` condition checks whether the outer value is different from at least one value returned by the inner query.

It does not mean that the outer value must be different from every returned value.

### Example: Employees Whose Salary Is Not Equal to ANY Salary in Department 23

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY <> ANY (SELECT SALARY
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

### Understanding the Condition

```sql
SALARY <> ANY (12000, 25000, 46000, 19500)
```

Consider an employee earning 12000.

| Comparison | Result |
|---|---|
| 12000 <> 12000 | FALSE |
| 12000 <> 25000 | TRUE |
| 12000 <> 46000 | TRUE |
| 12000 <> 19500 | TRUE |

Although the first comparison is FALSE, the other comparisons are TRUE.

Therefore, 12000 satisfies `<> ANY`.

This is why `<> ANY` does not exclude every matching salary.

### Final Output

All 19 employees are returned.

### Why Are All 19 Employees Returned?

The inner query contains four different salary values:

- 12000
- 25000
- 46000
- 19500

No employee salary can equal all four values at the same time.

Therefore, every non-NULL salary differs from at least one of the returned values.

As a result, every employee satisfies `<> ANY`.

**Important:** When a subquery returns multiple different values, `<> ANY` can include values that also match one of the returned values.

---

## 10. Difference Between <> ANY and NOT IN

This is a very important interview and practical concept.

Consider the following two queries.

### Query 1: Using <> ANY

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY <> ANY (SELECT SALARY
                     FROM EMP
                     WHERE DEPT_ID = 23);
```

### Query 2: Using NOT IN

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY NOT IN (SELECT SALARY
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

### Difference

| <> ANY | NOT IN |
|---|---|
| Must differ from at least one returned value. | Must differ from every returned value. |
| Can include a value that matches another returned value. | Excludes every value that matches any returned value. |
| Returns all 19 employees for this particular data. | Returns 14 employees for this particular data. |

### NOT IN Final Output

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
| 13 | Braven | 45500 |
| 17 | Pankaj | 39500 |
| 18 | Janardhan | 29500 |
| 19 | Sardhar | 29500 |
| 20 | Jinnath | 9500 |

Daniel, Madavan, Mamatha, Savitha and Mrudul are excluded because their salaries match at least one value returned by the inner query.

### Main Difference to Remember

```sql
SALARY <> ANY (subquery)
```

means:

The salary must be different from at least one returned value.

```sql
SALARY NOT IN (subquery)
```

means:

The salary must not match any returned value.

These conditions are not equivalent.

---

## 11. ANY with the Not Equal To (!=) Operator

In MySQL, `!=` is another operator for not equal to.

It has the same comparison meaning as `<>`.

### Example

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY != ANY (SELECT SALARY
                     FROM EMP
                     WHERE DEPT_ID = 23)
ORDER BY EMP_ID;
```

This query has the same result as:

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY <> ANY (SELECT SALARY
                     FROM EMP
                     WHERE DEPT_ID = 23)
ORDER BY EMP_ID;
```

Both return all 19 employees in the given data because every salary differs from at least one of the four distinct values returned by the inner query.

---

## 12. Understanding ANY with All Comparison Operators

The following table summarizes the meaning of each comparison.

Assume the inner query returns:

`12000, 19500, 25000, 46000`

| Condition | Meaning |
|---|---|
| `SALARY = ANY (...)` | Salary equals at least one returned value. |
| `SALARY <> ANY (...)` | Salary differs from at least one returned value. |
| `SALARY != ANY (...)` | Same meaning as `<> ANY`. |
| `SALARY > ANY (...)` | Salary is greater than at least one returned value. |
| `SALARY < ANY (...)` | Salary is less than at least one returned value. |
| `SALARY >= ANY (...)` | Salary is greater than or equal to at least one returned value. |
| `SALARY <= ANY (...)` | Salary is less than or equal to at least one returned value. |

### Important Shortcut for Numeric Comparisons

When the subquery returns non-NULL numeric values:

| Condition | Equivalent Boundary Comparison |
|---|---|
| `SALARY > ANY (subquery)` | Greater than the minimum returned value. |
| `SALARY >= ANY (subquery)` | Greater than or equal to the minimum returned value. |
| `SALARY < ANY (subquery)` | Less than the maximum returned value. |
| `SALARY <= ANY (subquery)` | Less than or equal to the maximum returned value. |

This shortcut is useful for understanding the results.

However, always understand the original ANY condition first. The shortcut depends on the returned values being comparable non-NULL values.

---

## 13. Using SOME Instead of ANY

`SOME` is a synonym for `ANY` in MySQL.

Both operators have exactly the same meaning.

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
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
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
| 12 | Madavan | 23 | 25000 |
| 13 | Braven | 22 | 45500 |
| 14 | Mamatha | 23 | 46000 |
| 16 | Mrudul | 23 | 19500 |
| 17 | Pankaj | 22 | 39500 |
| 18 | Janardhan | 22 | 29500 |
| 19 | Sardhar | 110 | 29500 |

The result is exactly the same as the `> ANY` query.

### Equivalent Queries

```sql
WHERE SALARY > ANY (subquery)
```

```sql
WHERE SALARY > SOME (subquery)
```

Both conditions have the same meaning.

### Difference Between ANY and SOME

There is no difference in their SQL behavior.

| ANY | SOME |
|---|---|
| At least one comparison must be TRUE. | At least one comparison must be TRUE. |
| Supported in MySQL. | Supported in MySQL. |
| Can be used with comparison operators. | Can be used with comparison operators. |
| Synonym of SOME. | Synonym of ANY. |

---

## 14. ANY with Multiple Conditions in the Inner Query

The inner query can contain multiple conditions using `AND`, `OR`, comparison operators, `LIKE`, `BETWEEN` and other SQL conditions.

### Example: Employees Earning More Than ANY Employee Whose Job ID Begins with A

**Requirement:** Retrieve salaries of employees whose JOB_ID begins with A. Then display employees earning more than at least one of those salaries.

### Inner Query

```sql
SELECT SALARY
FROM EMP
WHERE JOB_ID LIKE 'A%';
```

### Inner Query Output

| EMP_ID | JOB_ID | SALARY |
|---:|---|---:|
| 1 | AD_PRES | 34000 |
| 2 | AD_VP | 45000 |
| 3 | AD_VP | 55000 |
| 16 | AD_ASST | 19500 |

### Outer Query

```sql
SELECT EMP_ID, F_NAME, JOB_ID, SALARY
FROM EMP
WHERE SALARY > ANY (SELECT SALARY
                    FROM EMP
                    WHERE JOB_ID LIKE 'A%')
ORDER BY EMP_ID;
```

### Explanation

The inner query returns:

`34000, 45000, 55000, 19500`

The smallest returned salary is 19500.

Therefore, the `> ANY` condition is satisfied by employees earning more than 19500.

### Final Output

| EMP_ID | F_NAME | JOB_ID | SALARY |
|---:|---|---|---:|
| 1 | Akash | AD_PRES | 34000 |
| 2 | Prabhakaran | AD_VP | 45000 |
| 3 | DEEP | AD_VP | 55000 |
| 4 | Ashwin | IT_PROG | 36000 |
| 7 | Shashi | ST_MAN | 85000 |
| 8 | Andy | ST_CLERK | 28500 |
| 10 | Adam | ST_CLERK | 53000 |
| 11 | Meghana | ST_CLERK | 53000 |
| 12 | Madavan | SA_MAN | 25000 |
| 13 | Braven | SA_REP | 45500 |
| 14 | Mamatha | SA_REP | 46000 |
| 17 | Pankaj | MD_MAN | 39500 |
| 18 | Janardhan | MD_REP | 29500 |
| 19 | Sardhar | AC_MGR | 29500 |

---

## 15. ANY with Aggregate Functions in the Inner Query

The inner query can use aggregate functions.

However, remember that aggregate functions such as `AVG()`, `MIN()` and `MAX()` normally return one row when used without `GROUP BY`.

Using ANY with a single returned value is valid, but the multiple-value comparison becomes more meaningful when the inner query returns several rows.

### Example: Employees Earning More Than ANY Department's Average Salary

**Requirement:** Calculate the average salary of each department and display employees whose salary is greater than at least one department's average salary.

### Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP
GROUP BY DEPT_ID;
```

### Inner Query Output

| AVG(SALARY) |
|---:|
| 34000.0000 |
| 45500.0000 |
| 25625.0000 |
| 40000.0000 |
| 18000.0000 |
| 32000.0000 |

These averages belong to departments 21, 22, 23, 24, 25 and 110 respectively.

### Outer Query

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > ANY (SELECT AVG(SALARY)
                    FROM EMP
                    GROUP BY DEPT_ID)
ORDER BY EMP_ID;
```

### Understanding the Condition

The smallest department average is 18000.

The outer salary must be greater than at least one department average.

Therefore, for this particular data, the condition is equivalent to:

```sql
SALARY > 18000
```

### Final Output

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 1 | Akash | 34000 |
| 2 | Prabhakaran | 45000 |
| 3 | DEEP | 55000 |
| 4 | Ashwin | 36000 |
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

John, Daniel, Savitha and Jinnath are excluded because their salaries are not greater than 18000.

---

## 16. ANY with an Empty Subquery

An inner query may return no rows.

When `ANY` is used with an empty subquery, the condition evaluates to FALSE.

### Example

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > ANY (SELECT SALARY
                    FROM EMP
                    WHERE DEPT_ID = 999);
```

### Inner Query Output

No rows are returned because department 999 does not exist in EMP.

### Outer Query Behavior

The outer query checks whether an employee's salary is greater than at least one value returned by the inner query.

However, the inner query returns no values.

There is no value for which the comparison can be TRUE.

Therefore, `> ANY` evaluates to FALSE.

**Final Output:** No rows returned.

### Important

For an empty subquery:

- `= ANY` evaluates to FALSE.
- `> ANY` evaluates to FALSE.
- `< ANY` evaluates to FALSE.
- `<> ANY` evaluates to FALSE.

In general, ANY over an empty set is FALSE.

---

## 17. Understanding NULL with ANY

NULL represents an unknown or missing value.

When NULL is involved in a comparison, SQL can produce UNKNOWN instead of TRUE or FALSE.

This affects the behavior of ANY.

### Example 1: ANY with a NULL in the Returned Values

Consider this comparison:

```sql
10000 > ANY (20000, NULL)
```

The comparisons are:

| Comparison | Result |
|---|---|
| 10000 > 20000 | FALSE |
| 10000 > NULL | UNKNOWN |

There is no TRUE comparison.

There is also an UNKNOWN comparison.

Therefore, the overall result is UNKNOWN.

A WHERE clause does not retain rows when the condition is UNKNOWN.

### Example 2: ANY with at Least One TRUE and One NULL Comparison

```sql
25000 > ANY (10000, NULL)
```

| Comparison | Result |
|---|---|
| 25000 > 10000 | TRUE |
| 25000 > NULL | UNKNOWN |

At least one comparison is TRUE.

Therefore, the overall ANY condition is TRUE.

### Important Behavior

| Comparison Results | ANY Result |
|---|---|
| At least one TRUE | TRUE |
| All FALSE | FALSE |
| No TRUE, but at least one UNKNOWN | UNKNOWN |

**Remember:** An UNKNOWN comparison does not cancel an already existing TRUE comparison.

---

## 18. Common Mistakes with ANY and SOME

### Mistake 1: Thinking ANY Means Every Value

Incorrect understanding:

```sql
SALARY > ANY (subquery)
```

means salary must be greater than every returned salary.

Correct understanding:

It must be greater than at least one returned salary.

To require a comparison against every returned value, use `ALL`.

### Mistake 2: Confusing ANY with IN

`IN` checks membership.

`= ANY` performs equality comparison against at least one returned value.

They have the same matching behavior.

However, `> ANY` and `< ANY` perform different comparisons and are not equivalent to `IN`.

### Mistake 3: Confusing <> ANY with NOT IN

`<> ANY` means different from at least one returned value.

`NOT IN` means different from every returned value.

These conditions are different.

### Mistake 4: Thinking SOME and ANY Are Different

In MySQL, SOME is a synonym for ANY.

Both have exactly the same meaning.

### Mistake 5: Ignoring NULL Values

If the subquery returns NULL, some comparisons may evaluate to UNKNOWN.

Understand the NULL behavior before interpreting the final output.

### Mistake 6: Forgetting Parentheses

Incorrect:

```sql
WHERE SALARY > ANY SELECT SALARY FROM EMP
```

Correct:

```sql
WHERE SALARY > ANY (SELECT SALARY
                    FROM EMP);
```

The subquery must be enclosed in parentheses.

---

## 19. Practice Questions

Use only the existing EMP and DEPT tables and their original records.

### Basic Level

1. Display employees earning more than ANY employee in department 23.
2. Display employees earning less than ANY employee in department 23.
3. Display employees earning greater than or equal to ANY employee in department 23.
4. Display employees earning less than or equal to ANY employee in department 23.
5. Display employees whose salary equals ANY salary in department 23.
6. Display employees whose salary is not equal to ANY salary in department 23.

### Intermediate Level

7. Display employees earning more than ANY employee whose JOB_ID begins with A.
8. Display employees earning less than ANY employee whose JOB_ID begins with S.
9. Display employees earning more than ANY department average salary.
10. Display employees earning less than ANY department maximum salary.
11. Display employees earning greater than ANY salary in department 22.
12. Display employees earning less than ANY salary in department 24.

### Understanding and Interview Questions

13. What is the meaning of ANY in MySQL?
14. What is the meaning of SOME?
15. What is the difference between ANY and SOME?
16. Which comparison operators can be used with ANY?
17. What is the difference between `= ANY` and `IN`?
18. What is the difference between `<> ANY` and `NOT IN`?
19. What happens when ANY is used with an empty subquery?
20. What happens when the subquery returns NULL?
21. Does ANY require the inner query to return multiple rows?
22. Can ANY be used with aggregate functions?
23. What is the difference between ANY and ALL?

---

## 20. Summary

### ANY

- Used with a subquery.
- Compares an outer value against values returned by the inner query.
- Requires at least one comparison to be TRUE.
- Can be used with `=`, `<>`, `!=`, `>`, `<`, `>=` and `<=`.
- Returns FALSE when the subquery is empty.
- Can produce UNKNOWN when NULL values affect the comparisons.

### SOME

- Is a synonym for ANY in MySQL.
- Has exactly the same behavior as ANY.
- Can be used with the same comparison operators.

### Important Points to Remember

1. ANY means at least one comparison must be TRUE.
2. SOME has the same meaning as ANY.
3. `= ANY` has the same matching behavior as `IN`.
4. `> ANY` checks whether the outer value is greater than at least one returned value.
5. `< ANY` checks whether the outer value is less than at least one returned value.
6. `<> ANY` is not equivalent to `NOT IN`.
7. ANY with an empty subquery evaluates to FALSE.
8. NULL can cause comparisons to evaluate to UNKNOWN.
9. A TRUE comparison is sufficient for ANY to evaluate to TRUE, even if another comparison is UNKNOWN.
10. ANY can be used with subqueries containing aggregate functions.

**Main concept:** Use ANY or SOME when the requirement is to compare an outer value against multiple values returned by an inner query and the condition needs to be TRUE for at least one of those values.
