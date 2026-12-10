# 18 – OR Operator in MySQL

## What Is the OR Operator?

The **OR operator** is a logical operator used to combine two or more conditions in a SQL query.

In simple words, `OR` returns TRUE when **at least one of the specified conditions is TRUE**.

Unlike the `AND` operator, which requires all conditions to be TRUE, the `OR` operator requires only one condition to be TRUE.

The `OR` operator is commonly used with the `WHERE` clause to filter records based on alternative conditions.

---

## 1. Syntax of OR Operator

```sql
SELECT column_name
FROM table_name
WHERE condition1
OR condition2;
```

We can also combine more than two conditions:

```sql
SELECT column_name
FROM table_name
WHERE condition1
OR condition2
OR condition3;
```

**Explanation:**

- `OR` combines multiple conditions.
- If at least one condition is TRUE, the complete expression is TRUE.
- If all conditions are FALSE, the complete expression is FALSE.
- If no condition is TRUE but at least one condition is UNKNOWN, the complete expression is UNKNOWN.

---

## 2. OR Operator with Two Conditions

We can use `OR` to filter records based on alternative conditions.

### Example

Display employees who belong to department 20 or department 30.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID = 20
OR DEPT_ID = 30;
```

### Explanation

The query checks two conditions:

1. `DEPT_ID = 20` checks whether the employee belongs to department 20.
2. `DEPT_ID = 30` checks whether the employee belongs to department 30.

If either condition is TRUE, the employee is displayed.

---

## 3. OR Operator with Three Conditions

We can combine three or more conditions using `OR`.

### Example

Display employees whose department ID is 20, 30, or 40.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID = 20
OR DEPT_ID = 30
OR DEPT_ID = 40;
```

### Explanation

MySQL checks all three conditions.

An employee is selected if at least one of the following is TRUE:

- Department ID is 20.
- Department ID is 30.
- Department ID is 40.

---

## 4. OR Operator with Comparison Operators

We can use `OR` with comparison operators such as:

- `=`
- `!=`
- `<>`
- `>`
- `<`
- `>=`
- `<=`

### Example

Display employees whose salary is less than 10000 or greater than 30000.

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY < 10000
OR SALARY > 30000;
```

### Explanation

- `SALARY < 10000` selects employees whose salary is less than 10000.
- `SALARY > 30000` selects employees whose salary is greater than 30000.
- An employee is selected if either condition is TRUE.

**Note:** The boundary values 10000 and 30000 are excluded because the query uses `<` and `>`.

---

## 5. OR Operator with BETWEEN

We can combine `OR` with the `BETWEEN` operator.

### Example

Display employees whose salary is between 10000 and 15000 or between 25000 and 35000.

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY BETWEEN 10000 AND 15000
OR SALARY BETWEEN 25000 AND 35000;
```

### Explanation

The query checks two salary ranges:

1. `SALARY BETWEEN 10000 AND 15000`
2. `SALARY BETWEEN 25000 AND 35000`

An employee is displayed if the salary falls within either range.

**Important:** `BETWEEN` includes both boundary values.

---

## 6. OR Operator with IN

We can combine `OR` with the `IN` operator.

### Example

Display employees who belong to department 20 or 30, or whose salary is greater than 30000.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID IN (20, 30)
OR SALARY > 30000;
```

### Explanation

- `DEPT_ID IN (20, 30)` checks whether the department ID is 20 or 30.
- `SALARY > 30000` checks whether the salary is greater than 30000.
- An employee is selected if at least one condition is TRUE.

---

## 7. OR Operator with LIKE

We can combine `OR` with the `LIKE` operator to search for records matching alternative string patterns.

### Example

Display employees whose first name starts with A or whose first name starts with J.

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE F_NAME LIKE 'A%'
OR F_NAME LIKE 'J%';
```

### Explanation

1. `F_NAME LIKE 'A%'` checks whether the first name starts with A.
2. `F_NAME LIKE 'J%'` checks whether the first name starts with J.
3. If either condition is TRUE, the employee is displayed.

---

## 8. OR Operator with IS NULL and IS NOT NULL

We can use `OR` with NULL-checking conditions.

### Example 1: Using IS NULL

Display employees whose commission percentage or manager ID is NULL.

```sql
SELECT EMP_ID, F_NAME, COMMISSION_PCT, MANAGER_ID
FROM EMP
WHERE COMMISSION_PCT IS NULL
OR MANAGER_ID IS NULL;
```

### Explanation

An employee is displayed if:

- Commission percentage is NULL, or
- Manager ID is NULL.

Only one of these conditions needs to be TRUE.

### Example 2: Using IS NOT NULL

Display employees whose commission percentage or manager ID is not NULL.

```sql
SELECT EMP_ID, F_NAME, COMMISSION_PCT, MANAGER_ID
FROM EMP
WHERE COMMISSION_PCT IS NOT NULL
OR MANAGER_ID IS NOT NULL;
```

### Explanation

An employee is displayed if at least one of the two columns contains a non-NULL value.

---

## 9. OR Operator with NOT

We can combine `OR` with the `NOT` logical operator.

### Example

Display employees who do not belong to department 20 or whose salary is greater than 30000.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE NOT DEPT_ID = 20
OR SALARY > 30000;
```

### Explanation

- `NOT DEPT_ID = 20` excludes department 20 by making the condition TRUE for other non-NULL department IDs.
- `SALARY > 30000` checks whether the salary is greater than 30000.
- An employee is selected if either condition is TRUE.

A clearer equivalent form is:

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID <> 20
OR SALARY > 30000;
```

**Important:** If `DEPT_ID` is NULL, `DEPT_ID <> 20` is UNKNOWN, not TRUE. The second condition can still make the complete OR expression TRUE if the salary condition is TRUE.

---

## 10. OR Operator with Parentheses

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

Then MySQL combines the result with:

```sql
SALARY > 20000
```

The employee is selected only if the grouped department condition and salary condition are both TRUE.

**Important:** Parentheses are especially useful when combining `AND` and `OR` because they make the intended logic clear.

---

## 11. OR Operator with NULL Values

SQL uses three-valued logic:

1. TRUE
2. FALSE
3. UNKNOWN

When a comparison involves NULL, the result is generally UNKNOWN.

The `OR` operator follows these rules:

| Condition 1 | Condition 2 | Result |
|---|---|---|
| TRUE | TRUE | TRUE |
| TRUE | FALSE | TRUE |
| FALSE | TRUE | TRUE |
| FALSE | FALSE | FALSE |
| TRUE | UNKNOWN | TRUE |
| UNKNOWN | TRUE | TRUE |
| FALSE | UNKNOWN | UNKNOWN |
| UNKNOWN | FALSE | UNKNOWN |
| UNKNOWN | UNKNOWN | UNKNOWN |

### Example 1: TRUE OR TRUE

```sql
SELECT (10 > 5) OR (20 > 10) AS RESULT;
```

**Output**

| RESULT |
|---:|
| 1 |

Both conditions are TRUE, so the result is TRUE.

### Example 2: TRUE OR FALSE

```sql
SELECT (10 > 5) OR (20 < 10) AS RESULT;
```

**Output**

| RESULT |
|---:|
| 1 |

At least one condition is TRUE, so the result is TRUE.

### Example 3: FALSE OR FALSE

```sql
SELECT (10 < 5) OR (20 < 10) AS RESULT;
```

**Output**

| RESULT |
|---:|
| 0 |

Both conditions are FALSE, so the result is FALSE.

### Example 4: TRUE OR UNKNOWN

```sql
SELECT (10 > 5) OR (NULL = 10) AS RESULT;
```

**Output**

| RESULT |
|---:|
| 1 |

One condition is TRUE. Therefore, the complete expression is TRUE even though the other condition is UNKNOWN.

### Example 5: FALSE OR UNKNOWN

```sql
SELECT (10 < 5) OR (NULL = 10) AS RESULT;
```

**Output**

| RESULT |
|---|
| NULL |

Neither condition is TRUE, and one condition is UNKNOWN. Therefore, the result is UNKNOWN.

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

1. `OR` is a logical operator.
2. It combines two or more conditions.
3. At least one condition must be TRUE for the combined result to be TRUE.
4. It can be used with comparison operators.
5. It can be combined with `BETWEEN`, `IN`, `LIKE`, and NULL-checking conditions.
6. It can be combined with `NOT`.
7. Parentheses can group conditions and control evaluation order.
8. SQL uses TRUE, FALSE, and UNKNOWN.
9. TRUE OR UNKNOWN evaluates to TRUE.
10. FALSE OR UNKNOWN evaluates to UNKNOWN.
11. A `WHERE` clause selects only rows where the condition is TRUE.
12. `AND` and `OR` have different logical behavior.

---

# Interview Questions

### 1. What is the OR operator in MySQL?

`OR` is a logical operator used to combine two or more conditions. It returns TRUE when at least one condition is TRUE.

### 2. What is the syntax of the OR operator?

```sql
SELECT column_name
FROM table_name
WHERE condition1
OR condition2;
```

### 3. Can we combine more than two conditions using OR?

Yes. We can combine multiple conditions using `OR`.

### 4. What happens when one condition is TRUE?

The complete `OR` expression evaluates to TRUE, regardless of whether the other condition is FALSE or UNKNOWN.

### 5. Can we use OR with BETWEEN?

Yes. We can combine multiple `BETWEEN` conditions using `OR`.

### 6. Can we use OR with IN?

Yes. We can combine an `IN` condition with other conditions using `OR`.

### 7. Can we use OR with LIKE?

Yes. We can use `OR` to match alternative string patterns.

### 8. What is the result of TRUE OR UNKNOWN?

The result is TRUE.

### 9. What is the result of FALSE OR UNKNOWN?

The result is UNKNOWN.

### 10. Why do we use parentheses with AND and OR?

Parentheses group conditions and make the intended logical evaluation order clear.

### 11. Does AND have higher precedence than OR in MySQL?

Yes. `AND` has higher precedence than `OR`. Therefore, parentheses are useful when we want to control the evaluation order explicitly.

### 12. What is the difference between AND and OR?

`AND` requires all conditions to be TRUE, whereas `OR` requires at least one condition to be TRUE.

---

# One-Line Revision

> The OR operator in MySQL combines two or more conditions and returns TRUE when at least one specified condition is TRUE.
