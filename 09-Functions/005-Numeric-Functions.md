# Numeric Functions in MySQL

## 1. Introduction

Numeric Functions are built-in MySQL functions used to perform mathematical calculations and operations on numeric values.

They help us perform operations such as:

- Finding absolute values.
- Performing addition-related mathematical calculations.
- Rounding numbers.
- Finding square roots and powers.
- Performing logarithmic calculations.
- Performing trigonometric calculations.
- Generating random numbers.
- Working with numeric remainders.
- Counting bits in numeric values.
- Calculating numeric checksums.

Numeric Functions are commonly used with integer, decimal, and floating-point values.

## 2. General Syntax

```sql
SELECT numeric_function(argument1, argument2, ...);
```

Numeric functions can also be applied to table columns.

```sql
SELECT numeric_function(column_name)
FROM table_name;
```

## 3. Practical Table for Examples

We will create a sample table and use it for practical examples.

### Step 1: Create a table

```sql
CREATE TABLE NumericDemo (
    emp_id INT,
    emp_name VARCHAR(50),
    salary DECIMAL(10,2),
    bonus DECIMAL(10,2),
    experience INT
);
```

### Step 2: Insert records

```sql
INSERT INTO NumericDemo VALUES
(1, 'Rahul', 25000.50, 2500.50, 2),
(2, 'Priya', 35000.75, 3500.25, 4),
(3, 'Arjun', 45000.25, 4500.75, 6),
(4, 'Sneha', 55000.80, 5500.20, 8),
(5, 'Kiran', 65000.60, 6500.40, 10);
```

### Step 3: Retrieve records

```sql
SELECT *
FROM NumericDemo;
```

**Expected Output:**

| emp_id | emp_name | salary | bonus | experience |
|---:|---|---:|---:|---:|
| 1 | Rahul | 25000.50 | 2500.50 | 2 |
| 2 | Priya | 35000.75 | 3500.25 | 4 |
| 3 | Arjun | 45000.25 | 4500.75 | 6 |
| 4 | Sneha | 55000.80 | 5500.20 | 8 |
| 5 | Kiran | 65000.60 | 6500.40 | 10 |

---

## 4. ABS() Function

**Definition:**

`ABS()` returns the absolute value of a number.

An absolute value is the non-negative value of a number, without considering its positive or negative sign.

**Syntax:**

```sql
ABS(number);
```

**Example 1: Positive number**

```sql
SELECT ABS(25);
```

**Output:**

| ABS(25) |
|---:|
| 25 |

**Example 2: Negative number**

```sql
SELECT ABS(-25);
```

**Output:**

| ABS(-25) |
|---:|
| 25 |

**Example 3: Decimal number**

```sql
SELECT ABS(-25.75);
```

**Output:**

| ABS(-25.75) |
|---:|
| 25.75 |

## 5. CEIL() Function

**Definition:**

`CEIL()` returns the smallest integer that is greater than or equal to the given number.

**Syntax:**

```sql
CEIL(number);
```

**Example 1:**

```sql
SELECT CEIL(10.25);
```

**Output:**

| CEIL(10.25) |
|---:|
| 11 |

**Example 2:**

```sql
SELECT CEIL(10.75);
```

**Output:**

| CEIL(10.75) |
|---:|
| 11 |

**Example 3: Negative number**

```sql
SELECT CEIL(-10.25);
```

**Output:**

| CEIL(-10.25) |
|---:|
| -10 |

**Important:** `CEILING()` is a synonym for `CEIL()`.

## 6. FLOOR() Function

**Definition:**

`FLOOR()` returns the largest integer that is less than or equal to the given number.

**Syntax:**

```sql
FLOOR(number);
```

**Example 1:**

```sql
SELECT FLOOR(10.75);
```

**Output:**

| FLOOR(10.75) |
|---:|
| 10 |

**Example 2:**

```sql
SELECT FLOOR(10.25);
```

**Output:**

| FLOOR(10.25) |
|---:|
| 10 |

**Example 3: Negative number**

```sql
SELECT FLOOR(-10.25);
```

**Output:**

| FLOOR(-10.25) |
|---:|
| -11 |

## 7. ROUND() Function

**Definition:**

`ROUND()` rounds a number to the specified number of decimal places.

**Syntax:**

```sql
ROUND(number);
```

Or:

```sql
ROUND(number, decimal_places);
```

**Example 1: Round to the nearest integer**

```sql
SELECT ROUND(15.6);
```

**Output:**

| ROUND(15.6) |
|---:|
| 16 |

**Example 2: Round to two decimal places**

```sql
SELECT ROUND(125.6789, 2);
```

**Output:**

| ROUND(125.6789, 2) |
|---:|
| 125.68 |

**Example 3: Round to one decimal place**

```sql
SELECT ROUND(125.6789, 1);
```

**Output:**

| ROUND(125.6789, 1) |
|---:|
| 125.7 |

**Example 4: Round to the nearest ten**

```sql
SELECT ROUND(125.6789, -1);
```

**Output:**

| ROUND(125.6789, -1) |
|---:|
| 130 |

**Important:**

- Positive decimal places round to the right of the decimal point.
- Negative decimal places round to the left of the decimal point.
- If decimal places are omitted, the number is rounded to an integer.
- Rounding behavior for approximate floating-point values can differ from exact decimal values.

## 8. TRUNCATE() Function

**Definition:**

`TRUNCATE()` removes digits after the specified decimal position without rounding the number.

**Syntax:**

```sql
TRUNCATE(number, decimal_places);
```

**Example 1:**

```sql
SELECT TRUNCATE(125.6789, 2);
```

**Output:**

| TRUNCATE(125.6789, 2) |
|---:|
| 125.67 |

**Example 2:**

```sql
SELECT TRUNCATE(125.6789, 1);
```

**Output:**

| TRUNCATE(125.6789, 1) |
|---:|
| 125.6 |

**Example 3:**

```sql
SELECT TRUNCATE(125.6789, 0);
```

**Output:**

| TRUNCATE(125.6789, 0) |
|---:|
| 125 |

**Example 4: Negative decimal places**

```sql
SELECT TRUNCATE(125.6789, -1);
```

**Output:**

| TRUNCATE(125.6789, -1) |
|---:|
| 120 |

**Difference between ROUND() and TRUNCATE():**

| ROUND() | TRUNCATE() |
|---|---|
| Rounds a number. | Removes digits without rounding. |
| Changes the retained digit when rounding is required. | Keeps the retained digits unchanged. |
| Example: `ROUND(125.678, 2)` returns `125.68`. | Example: `TRUNCATE(125.678, 2)` returns `125.67`. |

## 9. SIGN() Function

**Definition:**

`SIGN()` returns the sign of a number.

**Return Values:**

| Return Value | Meaning |
|---:|---|
| -1 | Negative number. |
| 0 | Zero. |
| 1 | Positive number. |

**Syntax:**

```sql
SIGN(number);
```

**Example 1:**

```sql
SELECT SIGN(25);
```

**Output:**

| SIGN(25) |
|---:|
| 1 |

**Example 2:**

```sql
SELECT SIGN(-25);
```

**Output:**

| SIGN(-25) |
|---:|
| -1 |

**Example 3:**

```sql
SELECT SIGN(0);
```

**Output:**

| SIGN(0) |
|---:|
| 0 |

## 10. MOD() Function

**Definition:**

`MOD()` returns the remainder after dividing one number by another.

**Syntax:**

```sql
MOD(dividend, divisor);
```

**Example 1:**

```sql
SELECT MOD(10, 3);
```

**Output:**

| MOD(10, 3) |
|---:|
| 1 |

**Explanation:**

- Dividend = 10.
- Divisor = 3.
- 10 divided by 3 gives quotient 3 and remainder 1.
- Therefore, the result is 1.

**Example 2:**

```sql
SELECT MOD(20, 5);
```

**Output:**

| MOD(20, 5) |
|---:|
| 0 |

**Example 3:**

```sql
SELECT MOD(17, 4);
```

**Output:**

| MOD(17, 4) |
|---:|
| 1 |

**Important:** `%` is the modulo operator and performs the same basic remainder operation.

## 11. SQRT() Function

**Definition:**

`SQRT()` returns the square root of a number.

The square root of a number is a value that, when multiplied by itself, gives the original number.

**Syntax:**

```sql
SQRT(number);
```

**Example 1:**

```sql
SELECT SQRT(25);
```

**Output:**

| SQRT(25) |
|---:|
| 5 |

**Example 2:**

```sql
SELECT SQRT(64);
```

**Output:**

| SQRT(64) |
|---:|
| 8 |

**Example 3:**

```sql
SELECT SQRT(2);
```

**Output:**

| SQRT(2) |
|---:|
| 1.4142135623730951 |

**Important:** For a negative argument, `SQRT()` returns `NULL`.

## 12. POW() Function

**Definition:**

`POW()` returns the value of one number raised to the power of another number.

**Syntax:**

```sql
POW(base, exponent);
```

**Example 1:**

```sql
SELECT POW(2, 3);
```

**Output:**

| POW(2, 3) |
|---:|
| 8 |

**Explanation:**

\[
2^3 = 2 \times 2 \times 2 = 8
\]

**Example 2:**

```sql
SELECT POW(5, 2);
```

**Output:**

| POW(5, 2) |
|---:|
| 25 |

**Important:** `POWER()` is a synonym for `POW()`.

## 13. EXP() Function

**Definition:**

`EXP()` returns the value of the mathematical constant \(e\) raised to the specified power.

Here, \(e\) is approximately 2.71828.

**Syntax:**

```sql
EXP(number);
```

**Example 1:**

```sql
SELECT EXP(1);
```

**Output:**

| EXP(1) |
|---:|
| 2.718281828459045 |

**Example 2:**

```sql
SELECT EXP(2);
```

**Output:**

| EXP(2) |
|---:|
| 7.38905609893065 |

**Explanation:**

\[
EXP(2) = e^2
\]

## 14. LOG() Function

**Definition:**

`LOG()` returns the natural logarithm of a number when one argument is supplied.

When two arguments are supplied, it returns the logarithm of the second argument using the first argument as the base.

**Syntax:**

```sql
LOG(number);
```

Or:

```sql
LOG(base, number);
```

**Example 1: Natural logarithm**

```sql
SELECT LOG(10);
```

**Output:**

| LOG(10) |
|---:|
| 2.302585092994046 |

**Example 2: Logarithm with base 2**

```sql
SELECT LOG(2, 8);
```

**Output:**

| LOG(2, 8) |
|---:|
| 3 |

**Explanation:**

\[
2^3 = 8
\]

Therefore, the logarithm of 8 with base 2 is 3.

## 15. LN() Function

**Definition:**

`LN()` returns the natural logarithm of a number.

The natural logarithm uses the mathematical constant \(e\) as its base.

**Syntax:**

```sql
LN(number);
```

**Example:**

```sql
SELECT LN(10);
```

**Output:**

| LN(10) |
|---:|
| 2.302585092994046 |

**Important:** `LN()` is equivalent to the one-argument form of `LOG()`.

## 16. LOG10() Function

**Definition:**

`LOG10()` returns the logarithm of a number with base 10.

**Syntax:**

```sql
LOG10(number);
```

**Example 1:**

```sql
SELECT LOG10(100);
```

**Output:**

| LOG10(100) |
|---:|
| 2 |

**Explanation:**

\[
10^2 = 100
\]

**Example 2:**

```sql
SELECT LOG10(1000);
```

**Output:**

| LOG10(1000) |
|---:|
| 3 |

## 17. LOG2() Function

**Definition:**

`LOG2()` returns the logarithm of a number with base 2.

**Syntax:**

```sql
LOG2(number);
```

**Example 1:**

```sql
SELECT LOG2(8);
```

**Output:**

| LOG2(8) |
|---:|
| 3 |

**Example 2:**

```sql
SELECT LOG2(16);
```

**Output:**

| LOG2(16) |
|---:|
| 4 |

## 18. PI() Function

**Definition:**

`PI()` returns the mathematical constant pi.

The approximate value of pi is 3.141592653589793.

**Syntax:**

```sql
PI();
```

**Example:**

```sql
SELECT PI();
```

**Output:**

| PI() |
|---:|
| 3.141592653589793 |

## 19. DEGREES() Function

**Definition:**

`DEGREES()` converts an angle from radians into degrees.

**Syntax:**

```sql
DEGREES(radians);
```

**Example 1:**

```sql
SELECT DEGREES(PI());
```

**Output:**

| DEGREES(PI()) |
|---:|
| 180 |

**Example 2:**

```sql
SELECT DEGREES(PI() / 2);
```

**Output:**

| DEGREES(PI() / 2) |
|---:|
| 90 |

## 20. RADIANS() Function

**Definition:**

`RADIANS()` converts an angle from degrees into radians.

**Syntax:**

```sql
RADIANS(degrees);
```

**Example 1:**

```sql
SELECT RADIANS(180);
```

**Output:**

| RADIANS(180) |
|---:|
| 3.141592653589793 |

**Example 2:**

```sql
SELECT RADIANS(90);
```

**Output:**

| RADIANS(90) |
|---:|
| 1.5707963267948966 |

## 21. SIN() Function

**Definition:**

`SIN()` returns the sine of an angle supplied in radians.

**Syntax:**

```sql
SIN(radians);
```

**Example 1:**

```sql
SELECT SIN(0);
```

**Output:**

| SIN(0) |
|---:|
| 0 |

**Example 2:**

```sql
SELECT SIN(PI() / 2);
```

**Output:**

| SIN(PI() / 2) |
|---:|
| 1 |

**Important:** The argument must be in radians, not degrees.

## 22. COS() Function

**Definition:**

`COS()` returns the cosine of an angle supplied in radians.

**Syntax:**

```sql
COS(radians);
```

**Example 1:**

```sql
SELECT COS(0);
```

**Output:**

| COS(0) |
|---:|
| 1 |

**Example 2:**

```sql
SELECT COS(PI());
```

**Output:**

| COS(PI()) |
|---:|
| -1 |

## 23. TAN() Function

**Definition:**

`TAN()` returns the tangent of an angle supplied in radians.

**Syntax:**

```sql
TAN(radians);
```

**Example 1:**

```sql
SELECT TAN(0);
```

**Output:**

| TAN(0) |
|---:|
| 0 |

**Example 2:**

```sql
SELECT TAN(PI() / 4);
```

**Output:**

| TAN(PI() / 4) |
|---:|
| 1 |

## 24. ACOS() Function

**Definition:**

`ACOS()` returns the inverse cosine of a number.

The returned value is an angle in radians.

**Syntax:**

```sql
ACOS(number);
```

**Example:**

```sql
SELECT ACOS(1);
```

**Output:**

| ACOS(1) |
|---:|
| 0 |

**Important:** The input must be between -1 and 1. Otherwise, the function returns `NULL`.

## 25. ASIN() Function

**Definition:**

`ASIN()` returns the inverse sine of a number.

The returned value is an angle in radians.

**Syntax:**

```sql
ASIN(number);
```

**Example:**

```sql
SELECT ASIN(1);
```

**Output:**

| ASIN(1) |
|---:|
| 1.5707963267948966 |

**Important:** The input must be between -1 and 1. Otherwise, the function returns `NULL`.

## 26. ATAN() Function

**Definition:**

`ATAN()` returns the inverse tangent of a number.

The returned value is an angle in radians.

**Syntax:**

```sql
ATAN(number);
```

**Example:**

```sql
SELECT ATAN(1);
```

**Output:**

| ATAN(1) |
|---:|
| 0.7853981633974483 |

This is approximately 45 degrees.

**Important:** MySQL also supports a two-argument form of `ATAN()`.

```sql
ATAN(Y, X);
```

It calculates the angle using the two supplied values.

## 27. ATAN2() Function

**Definition:**

`ATAN2()` returns the angle in radians between the positive x-axis and the point represented by the supplied coordinates.

**Syntax:**

```sql
ATAN2(Y, X);
```

**Example:**

```sql
SELECT ATAN2(1, 1);
```

**Output:**

| ATAN2(1, 1) |
|---:|
| 0.7853981633974483 |

This is approximately 45 degrees.

**Important:** `ATAN(Y, X)` and `ATAN2(Y, X)` are equivalent in MySQL.

## 28. COT() Function

**Definition:**

`COT()` returns the cotangent of an angle supplied in radians.

Cotangent is the reciprocal of tangent.

**Syntax:**

```sql
COT(radians);
```

**Example:**

```sql
SELECT COT(PI() / 4);
```

**Output:**

| COT(PI() / 4) |
|---:|
| 1 |

**Important:** `COT(0)` is undefined mathematically, so MySQL returns `NULL` with a warning.

## 29. RAND() Function

**Definition:**

`RAND()` returns a random floating-point value between 0 and 1.

The generated value is greater than or equal to 0 and less than 1.

**Syntax:**

```sql
RAND();
```

Or:

```sql
RAND(seed);
```

**Example 1: Generate a random number**

```sql
SELECT RAND();
```

**Output:**

The result changes between executions. For example:

| RAND() |
|---:|
| 0.734562 |

This is an illustrative result, not a fixed output.

**Example 2: Generate a repeatable random sequence using a seed**

```sql
SELECT RAND(10);
```

**Output:**

The same seed produces a repeatable sequence when used under the same conditions.

**Example 3: Generate a random integer from 1 to 100**

```sql
SELECT FLOOR(1 + RAND() * 100) AS random_number;
```

**Output:**

The result is a randomly generated integer between 1 and 100.

**Example 4: Retrieve records in random order**

```sql
SELECT *
FROM NumericDemo
ORDER BY RAND();
```

**Explanation:**

- `RAND()` generates random values.
- `ORDER BY` sorts the records using those random values.
- Therefore, the records appear in a random order.

**Important:** `RAND()` is not suitable for cryptographic security. Use a cryptographically secure random function when security is required.

## 30. DIV Operator

**Definition:**

`DIV` performs integer division.

It returns the integer quotient of a division operation.

**Syntax:**

```sql
number1 DIV number2;
```

**Example 1:**

```sql
SELECT 10 DIV 3;
```

**Output:**

| 10 DIV 3 |
|---:|
| 3 |

**Example 2:**

```sql
SELECT 20 DIV 5;
```

**Output:**

| 20 DIV 5 |
|---:|
| 4 |

**Example 3:**

```sql
SELECT 17 DIV 4;
```

**Output:**

| 17 DIV 4 |
|---:|
| 4 |

## 31. Arithmetic Operators

MySQL also supports arithmetic operators for numeric calculations.

| Operator | Purpose | Example | Result |
|---|---|---|---:|
| `+` | Addition | `10 + 5` | 15 |
| `-` | Subtraction | `10 - 5` | 5 |
| `*` | Multiplication | `10 * 5` | 50 |
| `/` | Division | `10 / 5` | 2 |
| `%` | Modulo | `10 % 3` | 1 |
| `MOD()` | Remainder function | `MOD(10, 3)` | 1 |
| `DIV` | Integer division | `10 DIV 3` | 3 |

**Example:**

```sql
SELECT
    10 + 5 AS addition,
    10 - 5 AS subtraction,
    10 * 5 AS multiplication,
    10 / 5 AS division,
    10 % 3 AS remainder,
    10 DIV 3 AS integer_division;
```

**Output:**

| addition | subtraction | multiplication | division | remainder | integer_division |
|---:|---:|---:|---:|---:|---:|
| 15 | 5 | 50 | 2 | 1 | 3 |

**Important:** Division by zero normally produces `NULL` and a warning in MySQL. Do not assume it returns zero.

## 32. BIT_COUNT() Function

**Definition:**

`BIT_COUNT()` returns the number of bits set to 1 in the binary representation of a number.

**Syntax:**

```sql
BIT_COUNT(number);
```

**Example 1:**

```sql
SELECT BIT_COUNT(7);
```

**Output:**

| BIT_COUNT(7) |
|---:|
| 3 |

**Explanation:**

The binary representation of 7 is:

```text
111
```

There are three bits set to 1.

**Example 2:**

```sql
SELECT BIT_COUNT(10);
```

**Output:**

| BIT_COUNT(10) |
|---:|
| 2 |

**Explanation:**

The binary representation of 10 is:

```text
1010
```

There are two bits set to 1.

## 33. CRC32() Function

**Definition:**

`CRC32()` calculates a 32-bit cyclic redundancy check value for a string and returns an unsigned integer.

It is commonly used for error detection and checking whether data has changed.

**Syntax:**

```sql
CRC32(string);
```

**Example:**

```sql
SELECT CRC32('MySQL');
```

**Output:**

| CRC32('MySQL') |
|---:|
| 3259397556 |

**Important:**

- CRC32 is a checksum, not an encryption function.
- It is not designed to protect passwords or sensitive data.
- Different strings can produce the same CRC32 value.

## 34. Numeric Functions with Table Columns

Numeric functions can be applied directly to table columns.

### Example 1: Calculate total salary and bonus

```sql
SELECT
    emp_name,
    salary,
    bonus,
    salary + bonus AS total_amount
FROM NumericDemo;
```

**Expected Output:**

| emp_name | salary | bonus | total_amount |
|---|---:|---:|---:|
| Rahul | 25000.50 | 2500.50 | 27501.00 |
| Priya | 35000.75 | 3500.25 | 38501.00 |
| Arjun | 45000.25 | 4500.75 | 49501.00 |
| Sneha | 55000.80 | 5500.20 | 60501.00 |
| Kiran | 65000.60 | 6500.40 | 71501.00 |

### Example 2: Round salary values

```sql
SELECT
    emp_name,
    salary,
    ROUND(salary) AS rounded_salary
FROM NumericDemo;
```

**Expected Output:**

| emp_name | salary | rounded_salary |
|---|---:|---:|
| Rahul | 25000.50 | 25001 |
| Priya | 35000.75 | 35001 |
| Arjun | 45000.25 | 45000 |
| Sneha | 55000.80 | 55001 |
| Kiran | 65000.60 | 65001 |

### Example 3: Find the absolute difference between salary and bonus

```sql
SELECT
    emp_name,
    ABS(salary - bonus) AS salary_difference
FROM NumericDemo;
```

**Expected Output:**

| emp_name | salary_difference |
|---|---:|
| Rahul | 22500.00 |
| Priya | 31500.50 |
| Arjun | 40500.50 |
| Sneha | 49500.60 |
| Kiran | 58500.20 |

### Example 4: Calculate the square of experience

```sql
SELECT
    emp_name,
    experience,
    POW(experience, 2) AS experience_square
FROM NumericDemo;
```

**Expected Output:**

| emp_name | experience | experience_square |
|---|---:|---:|
| Rahul | 2 | 4 |
| Priya | 4 | 16 |
| Arjun | 6 | 36 |
| Sneha | 8 | 64 |
| Kiran | 10 | 100 |

### Example 5: Find the remainder of experience divided by 3

```sql
SELECT
    emp_name,
    experience,
    MOD(experience, 3) AS remainder
FROM NumericDemo;
```

**Expected Output:**

| emp_name | experience | remainder |
|---|---:|---:|
| Rahul | 2 | 2 |
| Priya | 4 | 1 |
| Arjun | 6 | 0 |
| Sneha | 8 | 2 |
| Kiran | 10 | 1 |

---

## 35. Complete MySQL Numeric Function Reference List

The following table consolidates the principal numeric and mathematical functions documented by MySQL.

| No. | Function | Purpose |
|---:|---|---|
| 1 | `ABS()` | Returns the absolute value. |
| 2 | `ACOS()` | Returns the inverse cosine. |
| 3 | `ASIN()` | Returns the inverse sine. |
| 4 | `ATAN()` | Returns the inverse tangent. |
| 5 | `ATAN2()` | Returns the angle based on two coordinates. |
| 6 | `CEIL()` | Returns the smallest integer greater than or equal to a value. |
| 7 | `CEILING()` | Synonym for `CEIL()`. |
| 8 | `CONV()` | Converts a number from one base to another. |
| 9 | `COS()` | Returns the cosine. |
| 10 | `COT()` | Returns the cotangent. |
| 11 | `CRC32()` | Calculates a 32-bit checksum. |
| 12 | `DEGREES()` | Converts radians to degrees. |
| 13 | `EXP()` | Returns e raised to a specified power. |
| 14 | `FLOOR()` | Returns the largest integer less than or equal to a value. |
| 15 | `LN()` | Returns the natural logarithm. |
| 16 | `LOG()` | Returns a logarithm. |
| 17 | `LOG10()` | Returns the base-10 logarithm. |
| 18 | `LOG2()` | Returns the base-2 logarithm. |
| 19 | `MOD()` | Returns the remainder of a division. |
| 20 | `PI()` | Returns the value of pi. |
| 21 | `POW()` | Returns a number raised to a power. |
| 22 | `POWER()` | Synonym for `POW()`. |
| 23 | `RADIANS()` | Converts degrees to radians. |
| 24 | `RAND()` | Returns a random number. |
| 25 | `ROUND()` | Rounds a number. |
| 26 | `SIGN()` | Returns the sign of a number. |
| 27 | `SIN()` | Returns the sine. |
| 28 | `SQRT()` | Returns the square root. |
| 29 | `TAN()` | Returns the tangent. |
| 30 | `TRUNCATE()` | Truncates a number to specified decimal places. |
| 31 | `BIT_COUNT()` | Counts the number of set bits. |

**Related numeric operations:**

| Operation | Purpose |
|---|---|
| `+` | Addition |
| `-` | Subtraction |
| `*` | Multiplication |
| `/` | Division |
| `%` | Modulo |
| `DIV` | Integer division |

**Classification note:**

- `CONV()` is a number-base conversion function and is also useful when studying string and numeric representations.
- `BIT_COUNT()` is a bit function and is also covered in the context of bit operations.
- `CRC32()` calculates a checksum.
- `DIV`, `%`, and the arithmetic symbols are operators, not ordinary functions.

## 36. Important Differences to Remember

| Functions | Difference |
|---|---|
| `CEIL()` vs `FLOOR()` | Rounds upward to the smallest qualifying integer vs downward to the largest qualifying integer. |
| `ROUND()` vs `TRUNCATE()` | Rounds a number vs removes digits without rounding. |
| `ABS()` vs `SIGN()` | Returns the absolute value vs returns the sign. |
| `MOD()` vs `DIV` | Returns the remainder vs returns the integer quotient. |
| `SQRT()` vs `POW()` | Calculates square root vs calculates a power. |
| `LOG()` vs `LOG10()` | Natural logarithm by default vs base-10 logarithm. |
| `LOG2()` vs `LOG10()` | Base-2 logarithm vs base-10 logarithm. |
| `DEGREES()` vs `RADIANS()` | Converts radians to degrees vs degrees to radians. |
| `SIN()` vs `ASIN()` | Calculates sine vs inverse sine. |
| `COS()` vs `ACOS()` | Calculates cosine vs inverse cosine. |
| `TAN()` vs `ATAN()` | Calculates tangent vs inverse tangent. |
| `POW()` vs `POWER()` | Both perform the same operation. |
| `CEIL()` vs `CEILING()` | Both perform the same operation. |

## 37. Important Notes

1. Numeric functions can be applied to numeric constants and numeric table columns.
2. `ABS()` removes the negative sign from a number.
3. `CEIL()` and `FLOOR()` behave differently for negative numbers.
4. `ROUND()` rounds a number, whereas `TRUNCATE()` removes decimal digits without rounding.
5. `MOD()` returns the remainder of a division.
6. `DIV` performs integer division.
7. Division by zero normally returns `NULL` with a warning.
8. `SQRT()` returns `NULL` for negative input.
9. `ACOS()` and `ASIN()` require values between -1 and 1.
10. Trigonometric functions accept angles in radians.
11. `DEGREES()` and `RADIANS()` are used to convert between degrees and radians.
12. `RAND()` generates a random floating-point value between 0 and 1, excluding 1.
13. `FORMAT()` is documented with string functions because it returns a formatted string.
14. Numeric functions can return integer, decimal, or floating-point results depending on the operation and input types.
15. Exact numeric calculations and approximate floating-point calculations can have different rounding behavior.
16. `CRC32()` is a checksum function, not an encryption or password-hashing function.

## 38. Summary

- Numeric Functions perform mathematical operations on numeric values.
- `ABS()` returns an absolute value.
- `CEIL()` and `FLOOR()` return integer values by rounding in different directions.
- `ROUND()` and `TRUNCATE()` handle decimal places differently.
- `MOD()` returns a remainder, while `DIV` returns an integer quotient.
- `SQRT()` calculates square roots.
- `POW()` and `POWER()` calculate powers.
- `EXP()`, `LOG()`, `LN()`, `LOG10()`, and `LOG2()` perform exponential and logarithmic calculations.
- `PI()`, `DEGREES()`, and `RADIANS()` support mathematical angle calculations.
- `SIN()`, `COS()`, `TAN()`, `ACOS()`, `ASIN()`, `ATAN()`, `ATAN2()`, and `COT()` support trigonometric calculations.
- `RAND()` generates random numbers.
- `BIT_COUNT()` counts set bits.
- `CRC32()` calculates a numeric checksum.

