# Conversion Functions in MySQL

## 1. Introduction

Conversion functions in MySQL are used to convert a value from one data type into another data type.

For example:
- Converting a string into an integer.
- Converting a number into a string.
- Converting a string into a date.
- Converting a date into a formatted string.
- Converting values into binary representations.

Conversion is useful when values of different data types need to be compared, calculated, stored, or displayed in a required format.

MySQL supports explicit conversion using functions such as `CAST()` and `CONVERT()`. MySQL also performs implicit type conversion in certain expressions.

## 2. CAST() Function

### Definition

The `CAST()` function converts an expression from one data type into another specified data type.

### Syntax

```sql
CAST(expression AS data_type)
```

### Example 1: Convert a String into an Integer

```sql
SELECT CAST('125' AS SIGNED) AS Result;
```

**Output:**

| Result |
|---:|
| 125 |

**Explanation:**
- `'125'` is supplied as a string.
- `SIGNED` specifies a signed integer type.
- `CAST()` converts the string value into an integer value.

### Example 2: Convert an Integer into a Character String

```sql
SELECT CAST(125 AS CHAR) AS Result;
```

**Output:**

| Result |
|---|
| 125 |

**Explanation:**
- `125` is supplied as a numeric value.
- `CHAR` specifies a character string type.
- The result is returned as a string.

### Example 3: Convert a Value into DECIMAL

```sql
SELECT CAST('125.75' AS DECIMAL(10,2)) AS Result;
```

**Output:**

| Result |
|---:|
| 125.75 |

**Explanation:**
- `DECIMAL(10,2)` specifies a decimal value.
- `10` is the maximum number of digits.
- `2` specifies the number of digits after the decimal point.
- The string is converted into a decimal value.

### Example 4: Convert a String into DATE

```sql
SELECT CAST('2026-12-09' AS DATE) AS Result;
```

**Output:**

| Result |
|---|
| 2026-12-09 |

**Explanation:**
- The supplied value is a date written as a string.
- `DATE` specifies the required data type.
- MySQL converts the value into a date.

### Example 5: Convert a String into DATETIME

```sql
SELECT CAST('2026-12-09 10:30:45' AS DATETIME) AS Result;
```

**Output:**

| Result |
|---|
| 2026-12-09 10:30:45 |

**Explanation:**
- `DATETIME` stores both date and time.
- The supplied string contains a date and time.
- `CAST()` converts it into a DATETIME value.

### Example 6: Convert a Value into TIME

```sql
SELECT CAST('10:30:45' AS TIME) AS Result;
```

**Output:**

| Result |
|---|
| 10:30:45 |

**Explanation:**
- `TIME` represents a time value.
- MySQL converts the supplied string into a TIME value.

## 3. CONVERT() Function

### Definition

The `CONVERT()` function converts an expression from one data type into another specified data type.

It can also convert a string between character sets using its character-set syntax.

### Syntax

```sql
CONVERT(expression, data_type)
```

### Example 1: Convert a String into an Integer

```sql
SELECT CONVERT('250', SIGNED) AS Result;
```

**Output:**

| Result |
|---:|
| 250 |

**Explanation:**
- The first argument is the value to convert.
- The second argument specifies the target data type.
- `SIGNED` converts the value into a signed integer.

### Example 2: Convert a Number into a Character String

```sql
SELECT CONVERT(250, CHAR) AS Result;
```

**Output:**

| Result |
|---|
| 250 |

### Example 3: Convert a String into a DATE

```sql
SELECT CONVERT('2026-12-09', DATE) AS Result;
```

**Output:**

| Result |
|---|
| 2026-12-09 |

### Example 4: Convert a String Using a Character Set

```sql
SELECT CONVERT('MySQL' USING utf8mb4) AS Result;
```

**Output:**

| Result |
|---|
| MySQL |

**Explanation:**
- `USING utf8mb4` specifies the character set for the resulting string.
- This syntax is used for character-set conversion, not ordinary data-type conversion.

## 4. CAST() vs CONVERT()

Both functions can convert values into another data type.

| CAST() | CONVERT() |
|---|---|
| Uses `CAST(expression AS type)` syntax. | Uses `CONVERT(expression, type)` syntax. |
| Converts an expression into a specified data type. | Converts an expression into a specified data type. |
| Does not provide the `USING charset` form. | Supports `CONVERT(expression USING charset)`. |

**Example:**

```sql
SELECT
    CAST('100' AS SIGNED) AS Cast_Result,
    CONVERT('100', SIGNED) AS Convert_Result;
```

**Output:**

| Cast_Result | Convert_Result |
|---:|---:|
| 100 | 100 |

## 5. BINARY Operator and Binary String Conversion

### Definition

The `BINARY` operator converts an expression into a binary string.

It can also affect string comparisons by making them byte-oriented and case-sensitive.

### Syntax

```sql
BINARY expression
```

### Example 1: Binary String Comparison

```sql
SELECT
    'mysql' = 'MySQL' AS Normal_Comparison,
    BINARY 'mysql' = BINARY 'MySQL' AS Binary_Comparison;
```

**Output under a case-insensitive default collation:**

| Normal_Comparison | Binary_Comparison |
|---:|---:|
| 1 | 0 |

**Explanation:**
- The first comparison follows the collation rules.
- A case-insensitive collation treats these strings as equal.
- `BINARY` makes the comparison case-sensitive.
- Therefore, the second comparison returns `0`.

**Important:** The `BINARY` operator is deprecated as of MySQL 8.0.27. For case-sensitive comparisons, an appropriate case-sensitive or binary collation is generally preferred.

## 6. CONVERT() with Character Sets

### Definition

Character-set conversion changes the character encoding of a string.

MySQL provides the following syntax:

```sql
CONVERT(expression USING charset_name)
```

### Example

```sql
SELECT CONVERT('Database' USING utf8mb4) AS Result;
```

**Output:**

| Result |
|---|
| Database |

**Explanation:**
- The expression is the string to convert.
- `utf8mb4` specifies the target character set.
- The returned string uses the specified character set.

## 7. Implicit Type Conversion

### Definition

Implicit type conversion occurs when MySQL automatically converts a value from one data type into another during an expression or comparison.

The programmer does not need to write an explicit conversion function.

### Example 1: String and Number Addition

```sql
SELECT '100' + 50 AS Result;
```

**Output:**

| Result |
|---:|
| 150 |

**Explanation:**
- `'100'` is supplied as a string.
- `50` is a numeric value.
- MySQL converts the numeric-looking string into a number for the arithmetic operation.
- The addition produces `150`.

### Example 2: Numeric String Comparison

```sql
SELECT 100 = '100' AS Result;
```

**Output:**

| Result |
|---:|
| 1 |

**Explanation:**
- One value is numeric and the other is a string.
- MySQL performs type conversion according to its comparison rules.
- The values compare as equal in this example.

### Important Note

Implicit conversion depends on the expression and the data types involved. It can sometimes produce unexpected results.

For predictable queries, use explicit conversion with `CAST()` or `CONVERT()`.

## 8. SIGNED and UNSIGNED Conversion

MySQL supports signed and unsigned integer conversion.

### SIGNED

Converts a value into a signed integer.

```sql
SELECT CAST('-125' AS SIGNED) AS Result;
```

**Output:**

| Result |
|---:|
| -125 |

### UNSIGNED

Converts a value into an unsigned integer.

```sql
SELECT CAST('125' AS UNSIGNED) AS Result;
```

**Output:**

| Result |
|---:|
| 125 |

**Explanation:**
- `SIGNED` supports positive and negative integer values.
- `UNSIGNED` represents non-negative integer values.
- The valid range depends on the integer type and its signedness.

## 9. DECIMAL Conversion

### Definition

`DECIMAL` conversion changes a value into a fixed-point decimal number.

### Syntax

```sql
CAST(expression AS DECIMAL(M,D))
```

Where:
- `M` represents the maximum number of digits.
- `D` represents the number of digits after the decimal point.

### Example

```sql
SELECT CAST('123.456' AS DECIMAL(8,2)) AS Result;
```

**Output:**

| Result |
|---:|
| 123.46 |

**Explanation:**
- The target decimal type allows eight digits in total.
- Two digits are allowed after the decimal point.
- The value is converted to the specified scale.
- The fractional part is rounded to two decimal places.

## 10. DATE and DATETIME Conversion

MySQL can convert valid date and date-time strings into temporal data types.

### Example 1: DATE

```sql
SELECT CAST('2026-12-09' AS DATE) AS Result;
```

**Output:**

| Result |
|---|
| 2026-12-09 |

### Example 2: DATETIME

```sql
SELECT CAST('2026-12-09 14:25:30' AS DATETIME) AS Result;
```

**Output:**

| Result |
|---|
| 2026-12-09 14:25:30 |

### Example 3: TIME

```sql
SELECT CAST('14:25:30' AS TIME) AS Result;
```

**Output:**

| Result |
|---|
| 14:25:30 |

**Important:** Invalid or incomplete date and time values can produce warnings, errors, or adjusted values depending on the expression and SQL mode. Always supply valid values in the expected format.

## 11. Conversion Using DATE_FORMAT()

### Definition

`DATE_FORMAT()` formats a date or datetime value as a string according to the specified format.

It is useful when a date needs to be displayed in a particular format.

### Syntax

```sql
DATE_FORMAT(date, format)
```

### Example

```sql
SELECT DATE_FORMAT('2026-12-09', '%d-%m-%Y') AS Result;
```

**Output:**

| Result |
|---|
| 09-12-2026 |

**Explanation:**
- `%d` represents the day.
- `%m` represents the month.
- `%Y` represents the four-digit year.
- The function returns the formatted date as a string.

**Important:** `DATE_FORMAT()` is a formatting function, not a general-purpose data-type conversion function.

## 12. Conversion Using STR_TO_DATE()

### Definition

`STR_TO_DATE()` converts a string into a DATE or DATETIME value using a specified format.

### Syntax

```sql
STR_TO_DATE(string, format)
```

### Example

```sql
SELECT STR_TO_DATE('09-12-2026', '%d-%m-%Y') AS Result;
```

**Output:**

| Result |
|---|
| 2026-12-09 |

**Explanation:**
- The first argument contains the date as a string.
- The second argument describes the format of the input string.
- `%d` represents the day.
- `%m` represents the month.
- `%Y` represents the four-digit year.
- MySQL interprets the string according to the supplied format.

**Difference:**
- `DATE_FORMAT()` converts a date into a formatted string.
- `STR_TO_DATE()` interprets a formatted string as a date or datetime value.

## 13. Common Conversion Data Types

The following are commonly used target types with `CAST()` and `CONVERT()`.

| Target type | Purpose |
|---|---|
| `CHAR` | Character string |
| `BINARY` | Binary string type |
| `SIGNED` | Signed integer |
| `UNSIGNED` | Unsigned integer |
| `DECIMAL(M,D)` | Fixed-point decimal |
| `DATE` | Date value |
| `DATETIME` | Date and time value |
| `TIME` | Time value |
| `JSON` | JSON value |
| `YEAR` | Year value |

**Important:** The accepted target types and conversion behavior depend on MySQL syntax and version. Do not assume every MySQL column type can be used directly as a `CAST()` target.

## 14. Important Differences

| Function or operation | Purpose |
|---|---|
| `CAST()` | Converts a value into a specified data type. |
| `CONVERT()` | Converts a value into a specified data type or character set. |
| `DATE_FORMAT()` | Formats a date as a string. |
| `STR_TO_DATE()` | Converts a formatted string into a date or datetime value. |
| Implicit conversion | MySQL automatically converts values during expressions. |
| `BINARY` | Produces binary string behavior and affects comparisons. |

## 15. Important Points to Remember

1. `CAST()` and `CONVERT()` perform explicit type conversion.
2. `CAST()` uses the `AS` keyword to specify the target type.
3. `CONVERT()` uses a comma between the expression and target type.
4. `CONVERT()` also supports character-set conversion with `USING`.
5. `SIGNED` converts a value into a signed integer.
6. `UNSIGNED` converts a value into an unsigned integer.
7. `DECIMAL(M,D)` specifies precision and scale.
8. MySQL performs implicit type conversion in certain expressions.
9. `DATE_FORMAT()` returns a formatted string.
10. `STR_TO_DATE()` interprets a formatted string as a date or datetime value.
11. Invalid conversions may produce warnings or errors depending on the context and SQL mode.
12. Explicit conversion is generally easier to understand and control than relying on implicit conversion.

## 16. Interview Questions

**1. What are conversion functions in MySQL?**

Conversion functions change a value from one data type into another data type.

**2. What is the purpose of CAST()?**

`CAST()` converts an expression into a specified data type.

**3. What is the syntax of CAST()?**

```sql
CAST(expression AS data_type)
```

**4. What is the purpose of CONVERT()?**

`CONVERT()` converts an expression into a specified data type or character set.

**5. What is the difference between CAST() and CONVERT()?**

Both support data-type conversion. `CONVERT()` additionally supports character-set conversion using `USING`.

**6. What is implicit type conversion?**

Implicit conversion occurs when MySQL automatically converts values during an expression or comparison.

**7. What is explicit type conversion?**

Explicit conversion occurs when the programmer specifies the conversion using functions such as `CAST()` or `CONVERT()`.

**8. What is the purpose of SIGNED?**

It converts a value into a signed integer representation.

**9. What is the purpose of UNSIGNED?**

It converts a value into an unsigned integer representation.

**10. What is DECIMAL(M,D)?**

It specifies a fixed-point decimal type where `M` is the maximum number of digits and `D` is the number of digits after the decimal point.

**11. What is the difference between DATE_FORMAT() and STR_TO_DATE()?**

`DATE_FORMAT()` converts a date into a formatted string, whereas `STR_TO_DATE()` interprets a formatted string as a date or datetime value.

**12. Can MySQL automatically convert a string into a number?**

Yes. MySQL can perform implicit conversion in numeric expressions when the string can be interpreted as a number.

**13. Why should explicit conversion be preferred when necessary?**

It makes the intended data type clear and helps avoid unexpected results caused by implicit conversion.

**14. Does CAST() modify the original column value?**

No. `CAST()` returns a converted expression result. It does not permanently modify the original column value.

**15. What happens when a value cannot be converted properly?**

The result may be adjusted, produce a warning, or generate an error depending on the conversion, expression, and SQL mode.
