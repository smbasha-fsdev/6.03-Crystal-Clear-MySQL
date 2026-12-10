# 17 – AND Operator in MySQL

## What Is the AND Operator?

The **AND operator** is a logical operator used to combine two or more conditions in a SQL query.

In simple words, `AND` returns records only when **all specified conditions are TRUE**.

If even one condition is FALSE or UNKNOWN, the combined condition does not select that record in a `WHERE` clause.

The `AND` operator is commonly used with the `WHERE` clause to filter records based on multiple conditions.

---

## 1. Syntax of AND Operator

```sql
SELECT column_name
FROM table_name
WHERE condition1
AND condition2;
```

We can also combine more than two conditions:

```sql
SELECT column_name
FROM table_name
WHERE condition1
AND condition2
AND condition3;
```

**Explanation:**

- `AND` combines multiple conditions.
- Every condition must be TRUE for the combined condition to be TRUE.
- If any condition is FALSE, the combined condition is FALSE.
- If no condition is FALSE but at least one condition is UNKNOWN, the combined condition is UNKNOWN.

---

## 2. AND Operator with Two Conditions

We can use `AND` to filter records based on two conditions.

### Example

Display employees whose department ID is 20 and salary is greater than 20000.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID = 20
AND SALARY > 20000;
```

### Explanation

The query checks two conditions:

1. `DEPT_ID = 20` checks whether the employee belongs to department 20.
2. `SALARY > 20000` checks whether the employee's salary is greater than 20000.

Both conditions must be TRUE.

Only employees satisfying both conditions are displayed.

---

## 3. AND Operator with Three Conditions

We can combine three or more conditions using `AND`.

### Example

Display employees who belong to department 20, have a salary greater than 20000, and have a non-NULL manager ID.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY, MANAGER_ID
FROM EMP
WHERE DEPT_ID = 20
AND SALARY > 20000
AND MANAGER_ID IS NOT NULL;
```

### Explanation

MySQL checks all three conditions:

1. Department ID must be 20.
2. Salary must be greater than 20000.
3. Manager ID must not be NULL.

An employee is displayed only when all three conditions are TRUE.

---

## 4. AND Operator with Comparison Operators

We can use `AND` with comparison operators such as:

- `=`
- `!=`
- `<>`
- `>`
- `<`
- `>=`
- `<=`

### Example

Display employees whose salary is greater than 10000 and less than 30000.

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > 10000
AND SALARY < 30000;
```

### Explanation

- `SALARY > 10000` selects salaries greater than 10000.
- `SALARY < 30000` selects salaries less than 30000.
- `AND` requires both conditions to be TRUE.

Therefore, the query selects salaries strictly between 10000 and 30000. The boundary values are excluded.

---

## 5. AND Operator with BETWEEN

We can combine `AND` with the `BETWEEN` operator.

### Example

Display employees whose salary is between 10000 and 30000 and who belong to department 20.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY BETWEEN 10000 AND 30000
AND DEPT_ID = 20;
```

### Explanation

1. `SALARY BETWEEN 10000 AND 30000` checks whether the salary is within the inclusive range.
2. `DEPT_ID = 20` checks whether the employee belongs to department 20.
3. Both conditions must be TRUE.

**Important:** `BETWEEN` includes both boundary values.

---

## 6. AND Operator with IN

We can combine `AND` with the `IN` operator.

### Example

Display employees whose department ID is 20 or 30 and whose salary is greater than 20000.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID IN (20, 30)
AND SALARY > 20000;
```

### Explanation

- `DEPT_ID IN (20, 30)` checks whether the department ID is 20 or 30.
- `SALARY > 20000` checks whether the salary is greater than 20000.
- Both conditions must be TRUE.

---

## 7. AND Operator with LIKE

We can combine `AND` with the `LIKE` operator to search for records satisfying multiple string patterns.

### Example

Display employees whose first name starts with A and whose last name starts with S.

```sql
SELECT EMP_ID, F_NAME, L_NAME
FROM EMP
WHERE F_NAME LIKE 'A%'
AND L_NAME LIKE 'S%';
```

### Explanation

1. `F_NAME LIKE 'A%'` checks whether the first name starts with A.
2. `L_NAME LIKE 'S%'` checks whether the last name starts with S.
3. Both conditions must be TRUE.

---

## 8. AND Operator with IS NULL and IS NOT NULL

We can use `AND` with NULL-checking conditions.

### Example 1: Using IS NULL

Display employees whose commission percentage and manager ID are both NULL.

```sql
SELECT EMP_ID, F_NAME, COMMISSION_PCT, MANAGER_ID
FROM EMP
WHERE COMMISSION_PCT IS NULL
AND MANAGER_ID IS NULL;
```

**Explanation:**

Both columns must contain NULL values for an employee to be selected.

### Example 2: Using IS NOT NULL

Display employees whose commission percentage and manager ID are both not NULL.

```sql
SELECT EMP_ID, F_NAME, COMMISSION_PCT, MANAGER_ID
FROM EMP
WHERE COMMISSION_PCT IS NOT NULL
AND MANAGER_ID IS NOT NULL;
```

**Explanation:**

Both columns must contain non-NULL values for an employee to be selected.

---

## 9. AND Operator with NOT

We can combine `AND` with the `NOT` logical operator.

### Example

Display employees who do not belong to department 20 and whose salary is greater than 20000.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE NOT DEPT_ID = 20
AND SALARY > 20000;
```

### Explanation

- `NOT DEPT_ID = 20` excludes employees belonging to department 20.
- `SALARY > 20000` selects employees whose salary is greater than 20000.
- Both conditions must be TRUE.

A clearer equivalent form is:

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID <> 20
AND SALARY > 20000;
```

---

## 10. AND Operator with Parentheses

Parentheses can be used to group conditions and control the order in which logical expressions are evaluated.

### Example

Display employees who belong to department 20 or 30 and whose salary is greater than 20000.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE (DEPT_ID = 20 OR DEPT_ID = 30)
AND SALARY > 20000;
```

### Explanation

First, MySQL evaluates the condition inside parentheses:

```sql
(DEPT_ID = 20 OR DEPT_ID = 30)
```

This checks whether the employee belongs to department 20 or 30.

Then MySQL combines that result with:

```sql
SALARY > 20000
```

The employee is selected only if the grouped department condition and salary condition are both TRUE.

---

## 11. AND Operator with NULL Values

SQL uses three-valued logic:

1. TRUE
2. FALSE
3. UNKNOWN

When a comparison involves NULL, the result is generally UNKNOWN.

The `AND` operator follows these rules:

| Condition 1 | Condition 2 | Result |
|---|---|---|
| TRUE | TRUE | TRUE |
| TRUE | FALSE | FALSE |
| FALSE | TRUE | FALSE |
| FALSE | FALSE | FALSE |
| TRUE | UNKNOWN | UNKNOWN |
| UNKNOWN | TRUE | UNKNOWN |
| FALSE | UNKNOWN | FALSE |
| UNKNOWN | FALSE | FALSE |
| UNKNOWN | UNKNOWN | UNKNOWN |

### Example 1: TRUE AND TRUE

```sql
SELECT (10 > 5) AND (20 > 10) AS RESULT;
```

**Output**

| RESULT |
|---:|
| 1 |

Both conditions are TRUE.

### Example 2: TRUE AND FALSE

```sql
SELECT (10 > 5) AND (20 < 10) AS RESULT;
```

**Output**

| RESULT |
|---:|
| 0 |

One condition is FALSE, so the combined result is FALSE.

### Example 3: TRUE AND UNKNOWN

```sql
SELECT (10 > 5) AND (NULL = 10) AS RESULT;
```

**Output**

| RESULT |
|---|
| NULL |

The first condition is TRUE, and the second condition is UNKNOWN. Therefore, the combined result is UNKNOWN.

### Example 4: FALSE AND UNKNOWN

```sql
SELECT (10 < 5) AND (NULL = 10) AS RESULT;
```

**Output**

| RESULT |
|---:|
| 0 |

One condition is FALSE, so the combined result is FALSE even though the other condition is UNKNOWN.

**Important:** A `WHERE` clause selects only rows for which the complete condition is TRUE. FALSE and UNKNOWN rows are not selected.

---

## 12. Difference Between AND and OR

| AND | OR |
|---|---|
| Combines conditions where all must be TRUE. | Combines conditions where at least one must be TRUE. |
| Returns TRUE only when all conditions are TRUE. | Returns TRUE when at least one condition is TRUE. |
| Example: `SALARY > 10000 AND DEPT_ID = 20` | Example: `SALARY > 10000 OR DEPT_ID = 20` |
| Generally makes filtering more restrictive. | Generally makes filtering less restrictive. |

---

## 13. Important Rules to Remember

1. `AND` is a logical operator.
2. It combines two or more conditions.
3. All conditions must be TRUE for the combined result to be TRUE.
4. It can be used with comparison operators.
5. It can be combined with `BETWEEN`, `IN`, `LIKE`, and NULL-checking conditions.
6. It can be combined with `NOT`.
7. Parentheses can group conditions and control evaluation order.
8. SQL uses TRUE, FALSE, and UNKNOWN.
9. FALSE AND UNKNOWN evaluates to FALSE.
10. TRUE AND UNKNOWN evaluates to UNKNOWN.
11. A `WHERE` clause selects only rows where the condition is TRUE.
12. `AND` and `OR` have different logical behavior.

---

# Interview Questions

### 1. What is the AND operator in MySQL?

`AND` is a logical operator used to combine two or more conditions. All conditions must be TRUE for the combined result to be TRUE.

### 2. What is the syntax of the AND operator?

```sql
SELECT column_name
FROM table_name
WHERE condition1
AND condition2;
```

### 3. Can we combine more than two conditions using AND?

Yes. We can combine multiple conditions using `AND`.

### 4. What happens when one condition is FALSE?

The complete `AND` expression evaluates to FALSE.

### 5. Can we use AND with BETWEEN?

Yes. We can combine a `BETWEEN` condition with other conditions using `AND`.

### 6. Can we use AND with IN?

Yes. We can combine an `IN` condition with other conditions using `AND`.

### 7. Can we use AND with LIKE?

Yes. We can use `AND` to combine multiple pattern-matching conditions.

### 8. What is the result of TRUE AND UNKNOWN?

The result is UNKNOWN.

### 9. What is the result of FALSE AND UNKNOWN?

The result is FALSE.

### 10. Why do we use parentheses with AND and OR?

Parentheses group conditions and make the intended logical evaluation order clear.

### 11. Does AND have higher precedence than OR in MySQL?

Yes. `AND` has higher precedence than `OR`. Parentheses can be used to make the intended order explicit.

### 12. What is the difference between AND and OR?

`AND` requires all conditions to be TRUE, whereas `OR` requires at least one condition to be TRUE.

---

# One-Line Revision

> The AND operator in MySQL combines two or more conditions and returns TRUE only when all specified conditions are TRUE.
