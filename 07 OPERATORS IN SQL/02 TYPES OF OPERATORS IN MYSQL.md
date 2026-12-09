# Types of Operators in MySQL

## 1. Introduction

Let's understand the types of operators from absolute zero.

Imagine you are giving instructions to MySQL.

For example:

```sql
SALARY + 1000
```

You are telling MySQL:

> Take the salary and add 1000.

Here, `+` is an **operator**.

Operators can be classified into two broad groups based on how they are represented:

```text
OPERATORS
   |
   |--- 1. Symbolic Operators
   |
   |--- 2. Keyword-Based Operators
```

Let's understand each type.

## 2. Symbolic Operators

### What does Symbolic mean?

**Symbolic** simply means that an operator is represented using a symbol.

For example:

```text
+
-
*
/
>
<
=
>=
<=
!=
<>
```

These are symbols, so they are called symbolic operators.

In this topic, we can understand symbolic operators through three groups.

### A. Arithmetic Operators

Arithmetic operators are used to perform mathematical calculations.

They are:

| Operator | Operation |
|---|---|
| `+` | Addition |
| `-` | Subtraction |
| `*` | Multiplication |
| `/` | Division |
| `%` | Modulus (remainder) |

Think about normal mathematics:

```text
10 + 5
10 - 5
10 * 5
10 / 5
10 % 3
```

The same calculations can be performed in SQL.

**Example:**

```sql
SELECT SALARY + 1000
FROM EMP;
```

Here:

- `SALARY` represents the employee's salary.
- `+` is the arithmetic operator.
- `1000` is the value added to the salary.

MySQL calculates the result for each employee.

### B. Relational Operators

Relational operators are used when we want to compare two values.

They are:

| Operator | Meaning |
|---|---|
| `=` | Equal to |
| `>` | Greater than |
| `<` | Less than |
| `>=` | Greater than or equal to |
| `<=` | Less than or equal to |
| `!=` | Not equal to |
| `<>` | Not equal to |

**Example:**

```sql
SELECT *
FROM EMP
WHERE SALARY > 30000;
```

This means:

> Retrieve employees whose salary is greater than 30000.

MySQL compares the salary of each employee with 30000 and returns the matching rows.

**Important:** Both `!=` and `<>` represent not equal to in MySQL.

### C. Concatenation

Concatenation means joining two or more strings or values together.

In Oracle SQL, the concatenation operator is:

```text
||
```

For example, Oracle supports:

```sql
SELECT F_NAME || L_NAME
FROM EMP;
```

However, MySQL has different default behaviour.

**In MySQL, use the `CONCAT()` function to join strings.**

Example:

```sql
SELECT CONCAT(F_NAME, L_NAME) AS FULL_NAME
FROM EMP;
```

Suppose:

```text
F_NAME = Akash
L_NAME = Pandey
```

Result:

```text
AkashPandey
```

If we want a space between the first name and last name:

```sql
SELECT CONCAT(F_NAME, ' ', L_NAME) AS FULL_NAME
FROM EMP;
```

Result:

```text
Akash Pandey
```

**MySQL-specific point:**

In MySQL's default SQL mode:

- `||` means logical OR.
- `CONCAT()` is used for string concatenation.
- If the `PIPES_AS_CONCAT` SQL mode is enabled, `||` behaves as a concatenation operator.

We will study concatenation separately in the upcoming Concatenation topic.

## 3. Keyword-Based Operators

Now comes the second broad group.

Some SQL operators are represented using words or keywords instead of symbols.

For example:

```sql
BETWEEN
```

```sql
IN
```

```sql
LIKE
```

These are commonly studied as keyword-based operators.

The topics covered in this group include:

```text
BETWEEN
NOT BETWEEN
IN
NOT IN
IS NULL
IS NOT NULL
LIKE
NOT LIKE
AND
OR
NOT
```

### Why are they called Keyword-Based Operators?

Because these SQL keywords help perform operations or check conditions.

For example:

**BETWEEN**

```sql
SELECT *
FROM EMP
WHERE SALARY BETWEEN 10000 AND 30000;
```

Here, `BETWEEN` checks whether the employee's salary falls within the specified range.

**IN**

```sql
SELECT *
FROM EMP
WHERE DEPT_ID IN (21, 22, 23);
```

Here, `IN` checks whether the department ID matches any one of the given values.

**LIKE**

```sql
SELECT *
FROM EMP
WHERE F_NAME LIKE 'A%';
```

Here, `LIKE` checks whether the first name starts with the letter A.

**AND**

```sql
SELECT *
FROM EMP
WHERE SALARY > 30000
AND DEPT_ID = 22;
```

Here, `AND` combines two conditions. Both conditions must be true for a row to be returned.

**OR**

```sql
SELECT *
FROM EMP
WHERE DEPT_ID = 21
OR DEPT_ID = 22;
```

Here, `OR` combines two conditions. At least one condition must be true for a row to be returned.

**NOT**

```sql
SELECT *
FROM EMP
WHERE NOT DEPT_ID = 22;
```

Here, `NOT` reverses the condition.

It returns employees whose department ID is not equal to 22.

## 4. Very Simple Difference

Think like this:

### Symbolic Operators

MySQL sees a symbol:

```text
+  -  *  /
=  >  <
>=  <=
!=  <>
```

### Keyword-Based Operators

MySQL sees a keyword:

```text
BETWEEN
NOT BETWEEN
IN
NOT IN
IS NULL
IS NOT NULL
LIKE
NOT LIKE
AND
OR
NOT
```

## 5. Important MySQL Clarifications

### 1. DISTINCT

`DISTINCT` is often included in beginner SQL operator classifications.

However, technically, `DISTINCT` is a `SELECT` modifier used to eliminate duplicate rows from the result. It is not a comparison operator.

Example:

```sql
SELECT DISTINCT DEPT_ID
FROM EMP;
```

### 2. NOT LIKE

`NOT LIKE` is the negated form of `LIKE`. It is useful for retrieving values that do not match a specified pattern.

### 3. String Concatenation

Oracle uses `||` by default for string concatenation.

MySQL uses `CONCAT()` by default.

### 4. AND, OR and NOT

These are logical operators because they combine conditions or reverse a condition.

## 6. Complete Classification

```text
                    OPERATORS IN MYSQL
                            |
              ┌─────────────┴─────────────┐
              |                           |
       SYMBOLIC OPERATORS        KEYWORD-BASED OPERATORS
              |                           |
       ┌──────┼────────┐          BETWEEN
       |      |        |          NOT BETWEEN
   Arithmetic Relational          IN
       |      |                   NOT IN
   + - * / %  =                    IS NULL
              >                    IS NOT NULL
              <                    LIKE
              >=                   NOT LIKE
              <=                   AND
              !=                   OR
              <>                   NOT
```

**Note:** String concatenation is handled using `CONCAT()` in MySQL by default. `DISTINCT` is a SELECT modifier, not a comparison operator.

## 7. One Important Point

Don't confuse the operator classification with individual operators.

For example:

```text
Symbolic Operators
       |
       |--- Arithmetic Operators
       |          |
       |          |--- +
       |          |--- -
       |          |--- *
       |          |--- /
       |          |--- %
       |
       |--- Relational Operators
                  |
                  |--- =
                  |--- >
                  |--- <
                  |--- >=
                  |--- <=
                  |--- !=
                  |--- <>
```

Similarly:

```text
Keyword-Based Operators
       |
       |--- BETWEEN
       |--- NOT BETWEEN
       |--- IN
       |--- NOT IN
       |--- IS NULL
       |--- IS NOT NULL
       |--- LIKE
       |--- NOT LIKE
       |--- AND
       |--- OR
       |--- NOT
```

We will study each individual operator separately with definitions, syntax, practical SQL queries, explanations, and outputs.

## 8. Easy Memory Trick

Remember:

**Symbolic = Symbols**

```text
+  -  *  /  %  =  >  <  >=  <=  !=  <>
```

**Keyword-Based = Words**

```text
BETWEEN
IN
LIKE
AND
OR
NOT
IS NULL
```

**MySQL String Concatenation = CONCAT()**

```sql
CONCAT(F_NAME, ' ', L_NAME)
```

This completes the basic classification of operators in MySQL.
