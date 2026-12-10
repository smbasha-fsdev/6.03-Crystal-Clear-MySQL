# 12.8 ALL with Subqueries

## 1. Introduction

`ALL` is a comparison operator used with subqueries in MySQL.

It is used when we want to compare an outer query value against **every value** returned by an inner query.

In simple words:

**ALL = Every comparison must be TRUE.**

For example, suppose an inner query returns these salaries:

```text
12000
20000
30000
```

Consider this condition:

```sql
SALARY > ALL (12000, 20000, 30000)
```

An employee's salary must be greater than all three salaries.

The salary must be greater than:

- 12000
- 20000
- 30000

If even one comparison is FALSE, the overall condition is not TRUE.

This is the main concept behind `ALL`.

## 2. Syntax of ALL

```sql
SELECT column_names
FROM table_name
WHERE column_name comparison_operator ALL
      (SELECT column_name
       FROM table_name
       WHERE condition);
```

The comparison operators that can be used with `ALL` are:

- `=`
- `<>`
- `!=`
- `>`
- `<`
- `>=`
- `<=`

The inner query can return multiple rows.

The outer query compares its value against every value returned by the inner query.

## 3. Understanding How ALL Works

Assume the inner query returns:

```text
10000
20000
30000
```

Suppose the outer query checks the value `25000`.

### Example 1: Greater Than ALL

```sql
25000 > ALL (10000, 20000, 30000)
```

| Comparison | Result |
|---|---|
| 25000 > 10000 | TRUE |
| 25000 > 20000 | TRUE |
| 25000 > 30000 | FALSE |

Not every comparison is TRUE.

Therefore, the overall condition is FALSE.

### Example 2: Less Than ALL

```sql
25000 < ALL (10000, 20000, 30000)
```

| Comparison | Result |
|---|---|
| 25000 < 10000 | FALSE |
| 25000 < 20000 | FALSE |
| 25000 < 30000 | TRUE |

Not every comparison is TRUE.

Therefore, the overall condition is FALSE.

### Example 3: Greater Than ALL When Every Comparison Is TRUE

```sql
35000 > ALL (10000, 20000, 30000)
```

| Comparison | Result |
|---|---|
| 35000 > 10000 | TRUE |
| 35000 > 20000 | TRUE |
| 35000 > 30000 | TRUE |

Every comparison is TRUE.

Therefore, the overall condition is TRUE.

**Remember:** ALL requires every comparison to be TRUE. One FALSE comparison is enough to make the overall condition FALSE.

## 4. ALL with the Greater Than (>) Operator

The `> ALL` condition checks whether the outer value is greater than every value returned by the inner query.

### Example: Employees Earning More Than Every Employee in Department 23

**Requirement:** Display employees whose salary is greater than the salary of every employee working in department 23.

### Step 1: Understand the Requirement

First, retrieve all salaries of employees working in department 23.

Then compare every employee's salary against every salary returned by the inner query.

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

The inner query returns:

`12000, 25000, 46000, 19500`

### Step 4: Understand the Comparison

```sql
SALARY > ALL (12000, 25000, 46000, 19500)
```

Consider an employee earning 55000.

| Comparison | Result |
|---|---|
| 55000 > 12000 | TRUE |
| 55000 > 25000 | TRUE |
| 55000 > 46000 | TRUE |
| 55000 > 19500 | TRUE |

Every comparison is TRUE.

Therefore, the employee satisfies the condition.

Now consider an employee earning 45000.

The comparison `45000 > 46000` is FALSE.

Therefore, the employee does not satisfy the condition.

### Step 5: Complete Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY > ALL (SELECT SALARY
                    FROM EMP
                    WHERE DEPT_ID = 23)
ORDER BY EMP_ID;
```

### Step 6: Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 3 | DEEP | 24 | 55000 |
| 7 | Shashi | 22 | 85000 |
| 10 | Adam | 110 | 53000 |
| 11 | Meghana | 24 | 53000 |

### Explanation

The highest salary returned by the inner query is 46000.

For this particular comparison:

```sql
SALARY > ALL (subquery)
```

is equivalent to:

```sql
SALARY > 46000
```

Why?

If an employee earns more than the highest returned salary, the employee automatically earns more than every returned salary.

Therefore, only employees earning more than 46000 are displayed.

## 5. ALL with the Less Than (<) Operator

The `< ALL` condition checks whether the outer value is less than every value returned by the inner query.

### Example: Employees Earning Less Than Every Employee in Department 23

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY < ALL (SELECT SALARY
                    FROM EMP
                    WHERE DEPT_ID = 23)
ORDER BY EMP_ID;
```

### Inner Query Output

| EMP_ID | SALARY |
|---:|---:|
| 9 | 12000 |
| 12 | 25000 |
| 14 | 46000 |
| 16 | 19500 |

### Understanding the Condition

```sql
SALARY < ALL (12000, 25000, 46000, 19500)
```

Consider an employee earning 9500.

| Comparison | Result |
|---|---|
| 9500 < 12000 | TRUE |
| 9500 < 25000 | TRUE |
| 9500 < 46000 | TRUE |
| 9500 < 19500 | TRUE |

Every comparison is TRUE.

Therefore, the employee satisfies the condition.

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 20 | Jinnath | 110 | 9500 |

### Explanation

The smallest salary returned by the inner query is 12000.

For this particular comparison:

```sql
SALARY < ALL (subquery)
```

is equivalent to:

```sql
SALARY < 12000
```

Only Jinnath earns less than every salary returned by the inner query.

## 6. ALL with the Greater Than or Equal To (>=) Operator

The `>= ALL` condition checks whether the outer value is greater than or equal to every returned value.

### Example: Employees Earning Greater Than or Equal to Every Employee in Department 23

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY >= ALL (SELECT SALARY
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
SALARY >= ALL (12000, 25000, 46000, 19500)
```

The highest returned salary is 46000.

The outer salary must be greater than or equal to every returned salary.

Therefore, the condition is equivalent to:

```sql
SALARY >= 46000
```

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 3 | DEEP | 24 | 55000 |
| 7 | Shashi | 22 | 85000 |
| 10 | Adam | 110 | 53000 |
| 11 | Meghana | 24 | 53000 |
| 14 | Mamatha | 23 | 46000 |

Mamatha is included because her salary is exactly 46000, and the operator is `>=`.

## 7. ALL with the Less Than or Equal To (<=) Operator

The `<= ALL` condition checks whether the outer value is less than or equal to every returned value.

### Example: Employees Earning Less Than or Equal to Every Employee in Department 23

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY <= ALL (SELECT SALARY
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
SALARY <= ALL (12000, 25000, 46000, 19500)
```

The smallest returned salary is 12000.

The outer salary must be less than or equal to every returned salary.

Therefore, the condition is equivalent to:

```sql
SALARY <= 12000
```

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 9 | Daniel | 23 | 12000 |
| 15 | Savitha | 24 | 12000 |
| 20 | Jinnath | 110 | 9500 |

Daniel and Savitha are included because their salaries equal the smallest returned salary.

## 8. ALL with the Equal To (=) Operator

The `= ALL` condition checks whether the outer value equals every value returned by the inner query.

This is different from `= ANY`.

### Example: Employees Whose Salary Equals Every Salary in Department 23

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY = ALL (SELECT SALARY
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
SALARY = ALL (12000, 25000, 46000, 19500)
```

For the condition to be TRUE, an employee's salary must equal all four values.

No single salary can equal all four different values simultaneously.

### Final Output

No rows are returned.

### Important Difference

- `= ANY` means equal to at least one returned value.
- `= ALL` means equal to every returned value.

## 9. ALL with the Not Equal To (<>) Operator

The `<> ALL` condition checks whether the outer value is different from every value returned by the inner query.

This has the same matching behavior as `NOT IN` when NULL values are absent from the subquery result.

### Example: Employees Whose Salary Is Different from Every Salary in Department 23

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY <> ALL (SELECT SALARY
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
SALARY <> ALL (12000, 25000, 46000, 19500)
```

Consider an employee earning 34000.

| Comparison | Result |
|---|---|
| 34000 <> 12000 | TRUE |
| 34000 <> 25000 | TRUE |
| 34000 <> 46000 | TRUE |
| 34000 <> 19500 | TRUE |

Every comparison is TRUE.

Therefore, the employee satisfies the condition.

Now consider an employee earning 12000.

One comparison is:

```sql
12000 <> 12000
```

This is FALSE.

Therefore, the employee does not satisfy `<> ALL`.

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
| 13 | Braven | 45500 |
| 17 | Pankaj | 39500 |
| 18 | Janardhan | 29500 |
| 19 | Sardhar | 29500 |
| 20 | Jinnath | 9500 |

These are the employees whose salaries do not match any of the four salaries returned by the inner query.

## 10. Difference Between ANY and ALL

This is one of the most important concepts in subqueries.

Assume the inner query returns:

`12000, 20000, 30000`

Consider an outer value of 25000.

| Condition | Comparisons | Overall Result |
|---|---|---|
| `25000 > ANY (...)` | TRUE, TRUE, FALSE | TRUE |
| `25000 > ALL (...)` | TRUE, TRUE, FALSE | FALSE |
| `25000 < ANY (...)` | FALSE, FALSE, TRUE | TRUE |
| `25000 < ALL (...)` | FALSE, FALSE, TRUE | FALSE |

### Main Difference

| ANY | ALL |
|---|---|
| At least one comparison must be TRUE. | Every comparison must be TRUE. |
| One TRUE is sufficient. | One FALSE makes the result FALSE, unless an UNKNOWN affects the result. |
| Used for at-least-one matching conditions. | Used for every-value matching conditions. |

### Easy Way to Remember

- ANY = At least one.
- ALL = Every one.

## 11. Relationship Between ALL and Aggregate Functions

For non-NULL numeric values returned by the inner query, certain ALL comparisons can be understood using `MIN()` and `MAX()`.

| ALL Condition | Equivalent Boundary Comparison |
|---|---|
| `SALARY > ALL (subquery)` | `SALARY > MAX(subquery)` |
| `SALARY >= ALL (subquery)` | `SALARY >= MAX(subquery)` |
| `SALARY < ALL (subquery)` | `SALARY < MIN(subquery)` |
| `SALARY <= ALL (subquery)` | `SALARY <= MIN(subquery)` |

These equivalences are useful for understanding numeric comparisons.

### Example: Using ALL

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > ALL (SELECT SALARY
                    FROM EMP
                    WHERE DEPT_ID = 23)
ORDER BY EMP_ID;
```

### Equivalent Query Using MAX()

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > (SELECT MAX(SALARY)
                FROM EMP
                WHERE DEPT_ID = 23)
ORDER BY EMP_ID;
```

Both queries return:

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 3 | DEEP | 55000 |
| 7 | Shashi | 85000 |
| 10 | Adam | 53000 |
| 11 | Meghana | 53000 |

### Why Are They Equivalent Here?

The inner query returns four non-NULL salaries.

The maximum salary is 46000.

If an employee earns more than 46000, the employee necessarily earns more than every salary in the inner query.

**Important:** Do not apply these shortcuts blindly when NULL values or empty result sets are involved. Understand the original ALL condition and the behavior of the aggregate function.

## 12. ALL with Aggregate Functions in the Inner Query

An inner query can use aggregate functions such as `AVG()`, `MIN()`, `MAX()` and `SUM()`.

### Example: Employees Earning More Than Every Department's Average Salary

**Requirement:** Calculate the average salary of every department and display employees whose salary is greater than all department averages.

### Step 1: Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP
GROUP BY DEPT_ID;
```

### Step 2: Inner Query Output

| DEPT_ID | AVG(SALARY) |
|---:|---:|
| 21 | 34000.0000 |
| 22 | 45500.0000 |
| 23 | 25625.0000 |
| 24 | 40000.0000 |
| 25 | 18000.0000 |
| 110 | 32000.0000 |

### Step 3: Outer Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY > ALL (SELECT AVG(SALARY)
                    FROM EMP
                    GROUP BY DEPT_ID)
ORDER BY EMP_ID;
```

### Step 4: Understand the Condition

The highest department average is 45500.

Therefore, an employee's salary must be greater than 45500.

### Step 5: Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 3 | DEEP | 24 | 55000 |
| 7 | Shashi | 22 | 85000 |
| 10 | Adam | 110 | 53000 |
| 11 | Meghana | 24 | 53000 |
| 14 | Mamatha | 23 | 46000 |

Correction to the boundary: Mamatha's salary of 46000 is greater than the maximum department average of 45500, so she is included.

## 13. ALL with Multiple Conditions in the Inner Query

The inner query can contain multiple conditions using `AND`, `OR`, `LIKE`, `BETWEEN` and other SQL conditions.

### Example: Employees Earning More Than Every Employee Whose Job ID Begins with A

```sql
SELECT EMP_ID, F_NAME, JOB_ID, SALARY
FROM EMP
WHERE SALARY > ALL (SELECT SALARY
                    FROM EMP
                    WHERE JOB_ID LIKE 'A%')
ORDER BY EMP_ID;
```

### Inner Query Output

| EMP_ID | JOB_ID | SALARY |
|---:|---|---:|
| 1 | AD_PRES | 34000 |
| 2 | AD_VP | 45000 |
| 3 | AD_VP | 55000 |
| 16 | AD_ASST | 19500 |

The highest returned salary is 55000.

The outer query therefore checks:

```sql
SALARY > 55000
```

### Final Output

| EMP_ID | F_NAME | JOB_ID | SALARY |
|---:|---|---|---:|
| 7 | Shashi | ST_MAN | 85000 |

Only Shashi earns more than every employee whose JOB_ID begins with A.

## 14. ALL with an Empty Subquery

An inner query can return no rows.

When `ALL` is used with an empty subquery, the condition evaluates to TRUE.

This is an important difference from ANY.

### Example

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > ALL (SELECT SALARY
                    FROM EMP
                    WHERE DEPT_ID = 999)
ORDER BY EMP_ID;
```

### Inner Query Output

No rows are returned because department 999 does not exist in EMP.

### Outer Query Behavior

The outer query checks whether an employee's salary is greater than every value returned by the inner query.

There are no returned values that can make the comparison FALSE.

Therefore, the ALL condition evaluates to TRUE.

### Final Output

All 19 employees are returned.

### Important

For an empty subquery:

- `= ALL` evaluates to TRUE.
- `<> ALL` evaluates to TRUE.
- `> ALL` evaluates to TRUE.
- `< ALL` evaluates to TRUE.
- `>= ALL` evaluates to TRUE.
- `<= ALL` evaluates to TRUE.

In general, ALL over an empty set is TRUE.

## 15. Understanding NULL with ALL

NULL represents an unknown or missing value.

A comparison involving NULL can evaluate to UNKNOWN.

This affects the behavior of ALL.

### Example 1: ALL with a NULL in the Returned Values

Consider:

```sql
10000 > ALL (5000, NULL)
```

| Comparison | Result |
|---|---|
| 10000 > 5000 | TRUE |
| 10000 > NULL | UNKNOWN |

Not every comparison is TRUE.

One comparison is UNKNOWN.

Therefore, the overall result is UNKNOWN.

A WHERE clause does not retain rows when the condition is UNKNOWN.

### Example 2: ALL with a FALSE Comparison and a NULL Comparison

```sql
10000 > ALL (20000, NULL)
```

| Comparison | Result |
|---|---|
| 10000 > 20000 | FALSE |
| 10000 > NULL | UNKNOWN |

At least one comparison is FALSE.

Therefore, the overall result is FALSE.

### Important Behavior

| Comparison Results | ALL Result |
|---|---|
| Every comparison TRUE | TRUE |
| At least one FALSE | FALSE |
| No FALSE, but at least one UNKNOWN | UNKNOWN |

**Remember:** ALL requires every comparison to be TRUE. A NULL comparison can prevent the condition from evaluating to TRUE.

## 16. Difference Between <> ALL and NOT IN

`<> ALL` and `NOT IN` have the same matching behavior.

### Query 1: Using <> ALL

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY <> ALL (SELECT SALARY
                     FROM EMP
                     WHERE DEPT_ID = 23)
ORDER BY EMP_ID;
```

### Query 2: Using NOT IN

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY NOT IN (SELECT SALARY
                     FROM EMP
                     WHERE DEPT_ID = 23)
ORDER BY EMP_ID;
```

Both queries return the same 14 employees for the given data.

### Why?

`<> ALL` means the outer value must be different from every returned value.

`NOT IN` means the outer value must not match any returned value.

Both conditions require the outer value not to equal any value returned by the inner query.

### Important NULL Warning

If the inner query returns NULL, `NOT IN` and `<> ALL` can evaluate to UNKNOWN for values that do not match any known returned value.

Therefore, those rows are not retained by the WHERE clause.

## 17. Understanding the Difference Between ANY and ALL with Actual EMP Records

Use department 23 salaries:

`12000, 25000, 46000, 19500`

Consider the following outer salaries:

| Outer Salary | `> ANY` | `> ALL` | `< ANY` | `< ALL` |
|---:|---|---|---|---|
| 9500 | FALSE | FALSE | TRUE | TRUE |
| 12000 | FALSE | FALSE | TRUE | FALSE |
| 18000 | TRUE | FALSE | TRUE | FALSE |
| 25000 | TRUE | FALSE | TRUE | FALSE |
| 46000 | TRUE | FALSE | FALSE | FALSE |
| 55000 | TRUE | TRUE | FALSE | FALSE |

This table demonstrates the difference between comparing against at least one value and comparing against every value.

## 18. Common Mistakes with ALL

### Mistake 1: Thinking ALL Means At Least One

Incorrect understanding:

```sql
SALARY > ALL (subquery)
```

means salary must be greater than at least one returned value.

Correct understanding:

The salary must be greater than every returned value.

### Mistake 2: Confusing > ALL with > ANY

- `> ANY` compares against at least one value.
- `> ALL` compares against every value.

### Mistake 3: Confusing = ALL with IN

`IN` checks whether a value matches at least one returned value.

`= ALL` requires it to match every returned value.

### Mistake 4: Ignoring Empty Subqueries

An ALL condition with an empty subquery evaluates to TRUE.

This can cause a query to return more rows than expected.

### Mistake 5: Ignoring NULL Values

NULL can cause comparisons to evaluate to UNKNOWN.

Always consider whether the inner query can return NULL.

### Mistake 6: Forgetting Parentheses

Incorrect:

```sql
WHERE SALARY > ALL SELECT SALARY FROM EMP
```

Correct:

```sql
WHERE SALARY > ALL (SELECT SALARY
                    FROM EMP);
```

The subquery must be enclosed in parentheses.

## 19. Practice Questions

Use only the existing EMP and DEPT tables and their original records.

### Basic Level

1. Display employees earning more than every employee in department 23.
2. Display employees earning less than every employee in department 23.
3. Display employees earning greater than or equal to every employee in department 23.
4. Display employees earning less than or equal to every employee in department 23.
5. Display employees whose salary equals every salary in department 23.
6. Display employees whose salary differs from every salary in department 23.

### Intermediate Level

7. Display employees earning more than every employee whose JOB_ID begins with A.
8. Display employees earning less than every employee whose JOB_ID begins with S.
9. Display employees earning more than every department's average salary.
10. Display employees earning less than every department's minimum salary.
11. Display employees earning more than every employee in department 22.
12. Display employees earning less than every employee in department 24.

### Understanding and Interview Questions

13. What is the meaning of ALL in MySQL?
14. Which comparison operators can be used with ALL?
15. What is the difference between ANY and ALL?
16. What is the difference between `= ALL` and `= ANY`?
17. What is the difference between `<> ALL` and `<> ANY`?
18. What is the relationship between `<> ALL` and `NOT IN`?
19. What happens when ALL is used with an empty subquery?
20. What happens when the subquery returns NULL?
21. Can ALL be used with aggregate functions?
22. How can `> ALL` be understood using `MAX()`?
23. How can `< ALL` be understood using `MIN()`?

## 20. Summary

### ALL

- Used with a subquery.
- Compares an outer value against every value returned by the inner query.
- Requires every comparison to be TRUE.
- Can be used with `=`, `<>`, `!=`, `>`, `<`, `>=` and `<=`.
- Returns TRUE when the inner query is empty.
- Can produce UNKNOWN when NULL values affect the comparisons.

### Important Points to Remember

1. ALL means every comparison must be TRUE.
2. `> ALL` means greater than every returned value.
3. `< ALL` means less than every returned value.
4. `= ALL` means equal to every returned value.
5. `<> ALL` means different from every returned value.
6. `<> ALL` has the same matching behavior as `NOT IN`.
7. `> ALL` can be understood using the maximum returned value when the returned values are non-NULL.
8. `< ALL` can be understood using the minimum returned value when the returned values are non-NULL.
9. ALL with an empty subquery evaluates to TRUE.
10. NULL values can cause the overall result to become UNKNOWN.

**Main concept:** Use ALL when the requirement is to compare an outer query value against every value returned by an inner query.
