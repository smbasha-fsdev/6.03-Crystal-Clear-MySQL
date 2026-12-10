# Arithmetic Operators in MySQL

## 1. What are Arithmetic Operators?

**Arithmetic operators** are used to perform mathematical calculations on numeric values.

In simple words:

> Arithmetic operators help us perform mathematical operations such as addition, subtraction, multiplication, division, and finding the remainder.

For example:

```sql
SELECT 10 + 5 AS RESULT;
```

### Output

| RESULT |
|---:|
| 15 |

Here:
- `10` is the first operand.
- `+` is the arithmetic operator.
- `5` is the second operand.
- `15` is the result.

## 2. Types of Arithmetic Operators

MySQL supports the following arithmetic operators:

| Operator | Name | Purpose |
|---|---|---|
| `+` | Addition | Adds two values |
| `-` | Subtraction | Subtracts one value from another |
| `*` | Multiplication | Multiplies two values |
| `/` | Division | Divides one value by another |
| `%` | Modulus | Returns the remainder |

MySQL also supports `DIV` for integer division. We will cover it separately in this file.

## 3. Addition Operator (+)

### Definition

The addition operator (`+`) is used to add two numeric values.

### Syntax

```sql
SELECT value1 + value2;
```

### Example 1: Adding Two Numbers

```sql
SELECT 10 + 20 AS RESULT;
```

### Output

| RESULT |
|---:|
| 30 |

### Explanation

- `10` is the first value.
- `+` is the addition operator.
- `20` is the second value.
- MySQL adds both values.
- The result is `30`.

### Example 2: Adding an Amount to Employee Salary

```sql
SELECT EMP_ID, F_NAME, SALARY,
       SALARY + 1000 AS UPDATED_SALARY
FROM EMP;
```

### Explanation

- `EMP_ID` displays the employee ID.
- `F_NAME` displays the employee first name.
- `SALARY` displays the original salary.
- `SALARY + 1000` adds 1000 to the salary.
- `UPDATED_SALARY` is the alias given to the calculated column.
- The original salary stored in the table is not changed.

### Sample Output

| EMP_ID | F_NAME | SALARY | UPDATED_SALARY |
|---:|---|---:|---:|
| 1 | Akash | 34000.00 | 35000.00 |
| 2 | Prabhakaran | 45000.00 | 46000.00 |
| 3 | DEEP | 55000.00 | 56000.00 |
| 4 | Ashwin | 36000.00 | 37000.00 |
| 5 | John | 18000.00 | 19000.00 |

The query returns all 19 employees; only the first five rows are shown here.

## 4. Subtraction Operator (-)

### Definition

The subtraction operator (`-`) is used to subtract one numeric value from another.

### Syntax

```sql
SELECT value1 - value2;
```

### Example 1: Subtracting Two Numbers

```sql
SELECT 50 - 20 AS RESULT;
```

### Output

| RESULT |
|---:|
| 30 |

### Explanation

- `50` is the first value.
- `-` is the subtraction operator.
- `20` is the second value.
- MySQL subtracts 20 from 50.
- The result is `30`.

### Example 2: Calculating Salary After Deduction

```sql
SELECT EMP_ID, F_NAME, SALARY,
       SALARY - 2000 AS SALARY_AFTER_DEDUCTION
FROM EMP;
```

### Explanation

- `SALARY` displays the original employee salary.
- `SALARY - 2000` subtracts 2000 from each employee's salary.
- `SALARY_AFTER_DEDUCTION` is the alias for the calculated result.
- This query only displays a calculated value; it does not update the table.

### Sample Output

| EMP_ID | F_NAME | SALARY | SALARY_AFTER_DEDUCTION |
|---:|---|---:|---:|
| 1 | Akash | 34000.00 | 32000.00 |
| 2 | Prabhakaran | 45000.00 | 43000.00 |
| 3 | DEEP | 55000.00 | 53000.00 |
| 4 | Ashwin | 36000.00 | 34000.00 |
| 5 | John | 18000.00 | 16000.00 |

The query returns all 19 employees; only the first five rows are shown here.

## 5. Multiplication Operator (*)

### Definition

The multiplication operator (`*`) is used to multiply two numeric values.

### Syntax

```sql
SELECT value1 * value2;
```

### Example 1: Multiplying Two Numbers

```sql
SELECT 10 * 5 AS RESULT;
```

### Output

| RESULT |
|---:|
| 50 |

### Explanation

- `10` is the first value.
- `*` is the multiplication operator.
- `5` is the second value.
- MySQL multiplies both values.
- The result is `50`.

### Example 2: Calculating Annual Salary

Suppose we want to calculate the annual salary by multiplying the monthly salary by 12.

```sql
SELECT EMP_ID, F_NAME, SALARY,
       SALARY * 12 AS ANNUAL_SALARY
FROM EMP;
```

### Explanation

- `SALARY` contains the monthly salary.
- `* 12` multiplies the salary by 12.
- `ANNUAL_SALARY` is the alias for the calculated column.
- The original table values are not changed.

### Sample Output

| EMP_ID | F_NAME | SALARY | ANNUAL_SALARY |
|---:|---|---:|---:|
| 1 | Akash | 34000.00 | 408000.00 |
| 2 | Prabhakaran | 45000.00 | 540000.00 |
| 3 | DEEP | 55000.00 | 660000.00 |
| 4 | Ashwin | 36000.00 | 432000.00 |
| 5 | John | 18000.00 | 216000.00 |

The query returns all 19 employees; only the first five rows are shown here.

## 6. Division Operator (/)

### Definition

The division operator (`/`) is used to divide one numeric value by another.

### Syntax

```sql
SELECT value1 / value2;
```

### Example 1: Dividing Two Numbers

```sql
SELECT 100 / 5 AS RESULT;
```

### Output

| RESULT |
|---:|
| 20.0000 |

### Explanation

- `100` is the dividend.
- `/` is the division operator.
- `5` is the divisor.
- MySQL divides 100 by 5.
- The result is `20`.

### Example 2: Calculating Monthly Salary from Annual Salary

Suppose the annual salary is 480000 and we want to calculate the monthly salary.

```sql
SELECT 480000 / 12 AS MONTHLY_SALARY;
```

### Output

| MONTHLY_SALARY |
|---:|
| 40000.0000 |

### Example 3: Dividing Employee Salary

```sql
SELECT EMP_ID, F_NAME, SALARY,
       SALARY / 2 AS HALF_SALARY
FROM EMP;
```

### Explanation

- `SALARY` displays the original salary.
- `/ 2` divides each employee's salary by 2.
- `HALF_SALARY` is the alias for the calculated result.

### Sample Output

| EMP_ID | F_NAME | SALARY | HALF_SALARY |
|---:|---|---:|---:|
| 1 | Akash | 34000.00 | 17000.0000 |
| 2 | Prabhakaran | 45000.00 | 22500.0000 |
| 3 | DEEP | 55000.00 | 27500.0000 |
| 4 | Ashwin | 36000.00 | 18000.0000 |
| 5 | John | 18000.00 | 9000.0000 |

The query returns all 19 employees; only the first five rows are shown here.

### Important Point: Division by Zero

In MySQL, division by zero returns `NULL` in a normal query. It also generates a warning.

Example:

```sql
SELECT 10 / 0 AS RESULT;
```

### Output

| RESULT |
|---|
| NULL |

Do not use zero as the divisor when performing division calculations.

## 7. Modulus Operator (%)

### Definition

The modulus operator (`%`) returns the remainder after dividing one numeric value by another.

### Syntax

```sql
SELECT value1 % value2;
```

### Example 1: Finding the Remainder

```sql
SELECT 10 % 3 AS RESULT;
```

### Output

| RESULT |
|---:|
| 1 |

### Explanation

When 10 is divided by 3:

```text
10 ÷ 3

Quotient  = 3
Remainder = 1
```

Therefore:

```text
10 % 3 = 1
```

### Example 2: Checking Even and Odd Employee IDs

```sql
SELECT EMP_ID,
       EMP_ID % 2 AS REMAINDER
FROM EMP;
```

### Explanation

- `EMP_ID` displays the employee ID.
- `% 2` divides the employee ID by 2 and returns the remainder.
- `REMAINDER` is the alias for the calculated column.

If the remainder is:
- `0` → The number is even.
- `1` → The number is odd.

### Sample Output

| EMP_ID | REMAINDER |
|---:|---:|
| 1 | 1 |
| 2 | 0 |
| 3 | 1 |
| 4 | 0 |
| 5 | 1 |
| 7 | 1 |
| 8 | 0 |

### Example 3: Retrieving Even Employee IDs

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE EMP_ID % 2 = 0;
```

### Explanation

- `EMP_ID % 2` calculates the remainder after dividing the employee ID by 2.
- `= 0` checks whether the remainder is zero.
- Only employees with even employee IDs are returned.

### Sample Output

| EMP_ID | F_NAME |
|---:|---|
| 2 | Prabhakaran |
| 4 | Ashwin |
| 8 | Andy |
| 10 | Adam |
| 12 | Madavan |
| 14 | Mamatha |
| 16 | Mrudul |
| 18 | Janardhan |
| 20 | Jinnath |

## 8. Integer Division Operator (DIV)

### Definition

The `DIV` operator performs integer division. It returns the integer quotient and discards the fractional part.

### Syntax

```sql
SELECT value1 DIV value2;
```

### Example

```sql
SELECT 10 DIV 3 AS RESULT;
```

### Output

| RESULT |
|---:|
| 3 |

### Explanation

Normal division:

```sql
SELECT 10 / 3 AS RESULT;
```

Result:

```text
3.3333
```

Integer division:

```sql
SELECT 10 DIV 3 AS RESULT;
```

Result:

```text
3
```

**Difference:**

- `/` returns a division result that can contain a fractional part.
- `DIV` returns the integer quotient.

## 9. Difference Between / and DIV

| `/` Operator | `DIV` Operator |
|---|---|
| Performs normal division | Performs integer division |
| Can return a fractional result | Returns an integer quotient |
| Example: `10 / 3` | Example: `10 DIV 3` |
| Result: `3.3333` | Result: `3` |

## 10. Arithmetic Operators with NULL Values

In MySQL, arithmetic operations involving `NULL` generally return `NULL`.

Example:

```sql
SELECT NULL + 100 AS RESULT;
```

### Output

| RESULT |
|---|
| NULL |

Another example:

```sql
SELECT EMP_ID, COMMISSION_PCT,
       COMMISSION_PCT + 0.10 AS UPDATED_COMMISSION
FROM EMP;
```

If `COMMISSION_PCT` is `NULL`, the calculated result is also `NULL`.

**Important:** `NULL` does not mean zero. It represents a missing or unknown value.

## 11. Operator Precedence

When multiple arithmetic operators are used in the same expression, MySQL follows operator precedence rules.

For example:

```sql
SELECT 10 + 5 * 2 AS RESULT;
```

### Output

| RESULT |
|---:|
| 20 |

### Explanation

Multiplication has higher precedence than addition.

First:

```text
5 * 2 = 10
```

Then:

```text
10 + 10 = 20
```

If we use parentheses:

```sql
SELECT (10 + 5) * 2 AS RESULT;
```

### Output

| RESULT |
|---:|
| 30 |

Parentheses change the order of calculation.

## 12. Quick Revision

| Operator | Name | Example | Result |
|---|---|---|---:|
| `+` | Addition | `10 + 5` | 15 |
| `-` | Subtraction | `10 - 5` | 5 |
| `*` | Multiplication | `10 * 5` | 50 |
| `/` | Division | `10 / 5` | 2 |
| `%` | Modulus | `10 % 3` | 1 |
| `DIV` | Integer Division | `10 DIV 3` | 3 |

## 13. Important Interview Questions

**1. What are arithmetic operators in MySQL?**

Arithmetic operators are used to perform mathematical calculations such as addition, subtraction, multiplication, division, and modulus.

**2. How many basic arithmetic operators are there?**

There are five basic arithmetic operators: `+`, `-`, `*`, `/`, and `%`.

**3. What is the purpose of the modulus operator?**

The modulus operator returns the remainder after division.

**4. What is the difference between `/` and `DIV`?**

`/` performs normal division, while `DIV` performs integer division and returns the integer quotient.

**5. What happens when we divide a number by zero?**

In a normal MySQL query, division by zero returns `NULL` and produces a warning.

**6. What happens when an arithmetic operation involves NULL?**

The result is generally `NULL`.

**7. Do arithmetic operators permanently change the table values?**

No. Arithmetic operators used in a `SELECT` statement calculate and display results. They do not permanently modify the stored values.

**8. Can we use arithmetic operators with columns?**

Yes. For example:

```sql
SELECT SALARY + 1000
FROM EMP;
```

This performs the calculation for every employee.

**9. How can we retrieve even employee IDs?**

```sql
SELECT EMP_ID
FROM EMP
WHERE EMP_ID % 2 = 0;
```

**10. How can we retrieve odd employee IDs?**

```sql
SELECT EMP_ID
FROM EMP
WHERE EMP_ID % 2 != 0;
```

This completes Arithmetic Operators in MySQL.
