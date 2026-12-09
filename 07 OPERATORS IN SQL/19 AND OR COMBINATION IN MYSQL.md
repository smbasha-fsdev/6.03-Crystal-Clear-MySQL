# 19 – AND-OR Combination in MySQL

## What Is AND-OR Combination?

In MySQL, we can combine the logical operators `AND` and `OR` in a single SQL query to filter records based on multiple conditions.

- `AND` returns TRUE only when all combined conditions are TRUE.
- `OR` returns TRUE when at least one combined condition is TRUE.

When both operators are used in the same query, **AND has higher precedence than OR**.

This means MySQL evaluates the `AND` conditions before the `OR` conditions unless parentheses specify a different grouping.

---

## 1. AND-OR Combination Without Parentheses

### Example

Display employees who belong to department 20 and have a salary greater than 20000, or employees whose salary is greater than 30000.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID = 20
AND SALARY > 20000
OR SALARY > 30000;
```

### How MySQL Evaluates This Query

Because `AND` has higher precedence than `OR`, MySQL evaluates the query as:

```sql
(DEPT_ID = 20 AND SALARY > 20000)
OR SALARY > 30000
```

There are two groups of conditions:

**Group 1:**

```sql
DEPT_ID = 20 AND SALARY > 20000
```

Both conditions must be TRUE.

**Group 2:**

```sql
SALARY > 30000
```

This condition must be TRUE.

An employee is selected if either Group 1 or Group 2 is TRUE.

---

## 2. AND-OR Combination With Parentheses

Parentheses are used to group conditions and explicitly control the evaluation order.

### Example

Display employees who belong to department 20 and whose salary is greater than 20000 or less than 10000.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID = 20
AND (SALARY > 20000 OR SALARY < 10000);
```

### How MySQL Evaluates This Query

First, MySQL evaluates the conditions inside parentheses:

```sql
(SALARY > 20000 OR SALARY < 10000)
```

An employee's salary must satisfy at least one of these conditions.

Then MySQL combines that result with:

```sql
DEPT_ID = 20
```

Therefore, the employee must:

1. Belong to department 20.
2. Have a salary greater than 20000 or less than 10000.

Both the department condition and the grouped salary condition must be TRUE.

---

## 3. Difference Between Queries With and Without Parentheses

Consider the following two queries.

### Query 1: Without Parentheses

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID = 20
AND SALARY > 20000
OR SALARY < 10000;
```

MySQL evaluates this as:

```sql
(DEPT_ID = 20 AND SALARY > 20000)
OR SALARY < 10000
```

This query selects:

- Employees in department 20 with salary greater than 20000.
- Employees with salary less than 10000, regardless of their department.

### Query 2: With Parentheses

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID = 20
AND (SALARY > 20000 OR SALARY < 10000);
```

MySQL evaluates the salary conditions together first.

This query selects:

- Employees in department 20 with salary greater than 20000.
- Employees in department 20 with salary less than 10000.

### Important Difference

| Without parentheses | With parentheses |
|---|---|
| `AND` is evaluated before `OR`. | Parentheses group the salary conditions first. |
| Employees with salary less than 10000 can belong to any department. | Employees must belong to department 20. |
| The department condition applies only to the first AND group. | The department condition applies to the entire grouped salary condition. |

**Conclusion:** Parentheses can change the meaning and the records returned by a query.

---

## 4. AND-OR Combination With Three Conditions

We can combine multiple `AND` and `OR` conditions in one query.

### Example

Display employees who belong to department 20 and have a salary greater than 20000, or employees who belong to department 30 and have a salary greater than 30000.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE (DEPT_ID = 20 AND SALARY > 20000)
OR (DEPT_ID = 30 AND SALARY > 30000);
```

### Explanation

The query contains two groups.

**First group:**

```sql
DEPT_ID = 20 AND SALARY > 20000
```

Both conditions must be TRUE.

**Second group:**

```sql
DEPT_ID = 30 AND SALARY > 30000
```

Both conditions must be TRUE.

The `OR` operator combines the two groups. An employee is selected if either complete group is TRUE.

---

## 5. AND-OR Combination With BETWEEN

We can combine `AND` and `OR` with the `BETWEEN` operator.

### Example

Display employees who belong to department 20 and have a salary between 10000 and 20000, or employees who belong to department 30 and have a salary between 25000 and 35000.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE (DEPT_ID = 20 AND SALARY BETWEEN 10000 AND 20000)
OR (DEPT_ID = 30 AND SALARY BETWEEN 25000 AND 35000);
```

### Explanation

The query checks two groups:

1. Department 20 with salary between 10000 and 20000.
2. Department 30 with salary between 25000 and 35000.

Both conditions inside each group must be TRUE.

At least one complete group must be TRUE.

**Important:** `BETWEEN` includes both boundary values.

---

## 6. AND-OR Combination With IN

We can combine `AND` and `OR` with the `IN` operator.

### Example

Display employees who belong to department 20 or 30 and have a salary greater than 20000, or employees whose salary is greater than 35000.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE (DEPT_ID IN (20, 30) AND SALARY > 20000)
OR SALARY > 35000;
```

### Explanation

**First group:**

```sql
DEPT_ID IN (20, 30) AND SALARY > 20000
```

The employee must belong to department 20 or 30 and have a salary greater than 20000.

**Second group:**

```sql
SALARY > 35000
```

The employee must have a salary greater than 35000.

The employee is selected if either group is TRUE.

---

## 7. AND-OR Combination With LIKE

We can combine `AND` and `OR` with the `LIKE` operator.

### Example

Display employees whose first name starts with A and last name starts with S, or whose first name starts with J.

```sql
SELECT EMP_ID, F_NAME, L_NAME
FROM EMP
WHERE (F_NAME LIKE 'A%' AND L_NAME LIKE 'S%')
OR F_NAME LIKE 'J%';
```

### Explanation

**First group:**

```sql
F_NAME LIKE 'A%' AND L_NAME LIKE 'S%'
```

Both the first-name and last-name conditions must be TRUE.

**Second group:**

```sql
F_NAME LIKE 'J%'
```

The first name must start with J.

An employee is selected if either group is TRUE.

---

## 8. AND-OR Combination With NULL Conditions

We can combine `AND` and `OR` with `IS NULL` and `IS NOT NULL`.

### Example

Display employees who belong to department 20 and have a NULL commission percentage, or employees whose manager ID is NULL.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, COMMISSION_PCT, MANAGER_ID
FROM EMP
WHERE (DEPT_ID = 20 AND COMMISSION_PCT IS NULL)
OR MANAGER_ID IS NULL;
```

### Explanation

**First group:**

```sql
DEPT_ID = 20 AND COMMISSION_PCT IS NULL
```

Both conditions must be TRUE.

**Second group:**

```sql
MANAGER_ID IS NULL
```

The manager ID must be NULL.

An employee is selected if either group is TRUE.

---

## 9. AND-OR Combination and Operator Precedence

Operator precedence determines the order in which MySQL evaluates operators in an expression.

For the logical operators discussed here:

1. `NOT` is evaluated before `AND`.
2. `AND` is evaluated before `OR`.

### Example

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID = 20
OR DEPT_ID = 30
AND SALARY > 20000;
```

Because `AND` has higher precedence than `OR`, MySQL evaluates the expression as:

```sql
DEPT_ID = 20
OR (DEPT_ID = 30 AND SALARY > 20000)
```

It does not evaluate it as:

```sql
(DEPT_ID = 20 OR DEPT_ID = 30)
AND SALARY > 20000
```

If we want the second interpretation, we must write:

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE (DEPT_ID = 20 OR DEPT_ID = 30)
AND SALARY > 20000;
```

**Important:** Always use parentheses when combining `AND` and `OR` if the intended grouping is not immediately obvious.

---

## 10. Truth Table for AND-OR Combination

The following truth tables explain how `AND` and `OR` behave when combined.

### AND Truth Table

| A | B | A AND B |
|---|---|---|
| TRUE | TRUE | TRUE |
| TRUE | FALSE | FALSE |
| FALSE | TRUE | FALSE |
| FALSE | FALSE | FALSE |
| TRUE | UNKNOWN | UNKNOWN |
| FALSE | UNKNOWN | FALSE |
| UNKNOWN | UNKNOWN | UNKNOWN |

### OR Truth Table

| A | B | A OR B |
|---|---|---|
| TRUE | TRUE | TRUE |
| TRUE | FALSE | TRUE |
| FALSE | TRUE | TRUE |
| FALSE | FALSE | FALSE |
| TRUE | UNKNOWN | TRUE |
| FALSE | UNKNOWN | UNKNOWN |
| UNKNOWN | UNKNOWN | UNKNOWN |

### Example: Combined Expression

```sql
SELECT (TRUE AND FALSE) OR TRUE AS RESULT;
```

**Output**

| RESULT |
|---:|
| 1 |

**Explanation:**

1. `TRUE AND FALSE` evaluates to FALSE.
2. `FALSE OR TRUE` evaluates to TRUE.

Therefore, the final result is TRUE.

---

## 11. Important Rules to Remember

1. `AND` and `OR` are logical operators.
2. `AND` requires all combined conditions to be TRUE.
3. `OR` requires at least one condition to be TRUE.
4. MySQL evaluates `AND` before `OR`.
5. `NOT` has higher precedence than `AND`.
6. Parentheses can change the default evaluation order.
7. Parentheses make complex conditions easier to understand.
8. `AND` and `OR` can be combined with comparison operators.
9. They can also be combined with `BETWEEN`, `IN`, `LIKE`, `IS NULL`, and `IS NOT NULL`.
10. SQL uses TRUE, FALSE, and UNKNOWN.
11. A `WHERE` clause selects only rows where the complete condition evaluates to TRUE.
12. Always use parentheses to make complex logical conditions clear.

---

# Interview Questions

### 1. What is an AND-OR combination in MySQL?

It means using both `AND` and `OR` logical operators in the same SQL condition to filter records based on multiple groups of conditions.

### 2. Which operator has higher precedence: AND or OR?

`AND` has higher precedence than `OR`.

### 3. Which operator has higher precedence: NOT or AND?

`NOT` has higher precedence than `AND`.

### 4. Why do we use parentheses with AND and OR?

Parentheses group conditions and control the order in which conditions are evaluated.

### 5. What happens if we do not use parentheses?

MySQL follows its default operator precedence. It evaluates `AND` before `OR`.

### 6. Can we use AND and OR in the same WHERE clause?

Yes. We can combine both operators in the same `WHERE` clause.

### 7. Can we combine AND and OR with BETWEEN?

Yes. We can use them with one or more `BETWEEN` conditions.

### 8. Can we combine AND and OR with LIKE?

Yes. We can use them to combine multiple pattern-matching conditions.

### 9. What is the difference between AND and OR?

`AND` requires all conditions to be TRUE, whereas `OR` requires at least one condition to be TRUE.

### 10. How can we make a complex WHERE condition easier to understand?

Use parentheses to group related conditions and clearly express the intended logic.

---

# One-Line Revision

> AND-OR combination in MySQL allows multiple logical conditions to be combined in one query. AND has higher precedence than OR, and parentheses can be used to control the evaluation order.
