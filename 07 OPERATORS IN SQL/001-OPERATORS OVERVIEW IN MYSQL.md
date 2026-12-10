# Operators Overview in MySQL

## 1. What are Operators in SQL?

**Operators** are symbols or keywords used in SQL to perform operations on data or to check conditions.

In simple words:

> **Operators tell MySQL what operation to perform on the data.**

For example:

```sql
SELECT SALARY + 1000
FROM EMP;
```

Here:

- `SALARY` → Column containing employee salary.
- `+` → Operator.
- `1000` → Value.

MySQL takes each employee's salary and adds 1000 to it.

## 2. Why do we need Operators?

Operators are needed when we want SQL to work with data.

For example, we may want to:

- Add an amount to an employee's salary.
- Subtract an amount from a salary.
- Multiply or divide numeric values.
- Compare two values.
- Combine text values.
- Check whether a value falls within a range.
- Check whether a value is present in a list.
- Check whether a column contains NULL.
- Search for a particular text pattern.
- Combine multiple conditions.

Without operators, SQL would have limited ability to perform these operations and comparisons.

## 3. Simple Example

Suppose an employee has:

```text
SALARY = 34000
```

If we write:

```sql
SELECT 34000 + 1000 AS TOTAL_SALARY;
```

### Output

| TOTAL_SALARY |
|---:|
| 35000 |

### Explanation

MySQL performs the following calculation:

```text
34000 + 1000
      |
      v
    35000
```

Here, `+` is the arithmetic operator.

## 4. Types of Operators

SQL operators can be understood through two broad groups.

### 1. Symbolic Operators

These operators are represented using symbols.

Examples:

```text
+
-
*
/
%
=
>
<
>=
<=
!=
<>
```

Some examples:

- `+` → Addition
- `-` → Subtraction
- `*` → Multiplication
- `/` → Division
- `%` → Modulus (remainder)
- `=` → Equal to
- `>` → Greater than
- `<` → Less than
- `>=` → Greater than or equal to
- `<=` → Less than or equal to
- `!=` and `<>` → Not equal to

### 2. Keyword-Based Operators

Some operators are represented using SQL keywords.

Examples:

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

These keywords are used to check values and combine conditions.

**Important MySQL distinction:**

- `DISTINCT` is a `SELECT` modifier used to eliminate duplicate rows. It is not technically a comparison operator.
- `CONCAT()` is a MySQL function used to join strings.
- In MySQL's default SQL mode, `||` means logical OR, not string concatenation. String concatenation will be covered separately.

## 5. Easy Understanding

Think of an operator as an instruction given to MySQL.

### Example 1: Addition

```sql
SELECT 34000 + 1000 AS RESULT;
```

Here:

- `+` tells MySQL to add the values.

### Example 2: Comparison

```sql
SELECT *
FROM EMP
WHERE SALARY > 30000;
```

Here:

- `>` tells MySQL to check whether the salary is greater than 30000.

### Example 3: Equality

```sql
SELECT *
FROM EMP
WHERE F_NAME = 'Akash';
```

Here:

- `=` tells MySQL to check whether the first name is equal to `Akash`.

## 6. Quick Classification

```text
                  OPERATORS IN SQL
                         |
              ┌──────────┴──────────┐
              |                     |
       Symbolic Operators    Keyword-Based Operators
              |                     |
        +  -  *  /                 BETWEEN
        %  =  >  <                 NOT BETWEEN
        >=  <=                     IN
        !=  <>                     NOT IN
                                  IS NULL
                                  IS NOT NULL
                                  LIKE
                                  NOT LIKE
                                  AND
                                  OR
                                  NOT
```

## 7. Important Points

1. Operators are used to perform operations and check conditions in SQL.
2. Symbolic operators are represented using symbols.
3. Keyword-based operators use SQL keywords.
4. Arithmetic operators perform mathematical calculations.
5. Relational operators compare values.
6. Logical operators combine or reverse conditions.
7. Individual operators will be explained separately with syntax, practical queries, explanations, and outputs.
8. MySQL-specific behaviour will be covered wherever it differs from Oracle SQL.

## 8. Quick Revision

| Topic | Meaning |
|---|---|
| Operator | Symbol or keyword used to perform an operation or check a condition |
| Symbolic Operators | Operators represented using symbols |
| Keyword-Based Operators | Operators represented using keywords |
| Arithmetic Operators | Perform mathematical calculations |
| Relational Operators | Compare values |
| Logical Operators | Combine or reverse conditions |
| DISTINCT | SELECT modifier used to eliminate duplicate rows |
| CONCAT() | MySQL function used to combine strings |
