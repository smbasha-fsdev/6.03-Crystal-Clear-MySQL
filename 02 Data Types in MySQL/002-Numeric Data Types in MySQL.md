# Numeric Data Types in MySQL

## 1. What are Numeric Data Types?

**Numeric data types** are used to store numerical values in MySQL.

They support different kinds of numerical information, such as:

- Whole numbers
- Positive and negative numbers
- Decimal numbers
- Approximate floating-point numbers
- Binary bit values

For example:

```text
Age             → 25
Salary          → 25000.50
Temperature     → 36.5
Population      → 5000000
Permissions     → 10101010
```

MySQL provides different numeric data types depending on the required range, precision, accuracy and storage.

---

## 2. Classification of Numeric Data Types

MySQL numeric data types are divided into the following categories:

```text
                  NUMERIC DATA TYPES
                         |
          +--------------+--------------+
          |              |              |
       INTEGER        FIXED-POINT    FLOATING-POINT
        TYPES           TYPES           TYPES
          |              |              |
       TINYINT        DECIMAL          FLOAT
       SMALLINT       NUMERIC          DOUBLE
       MEDIUMINT
       INT
       BIGINT
                         |
                         |
                    BIT DATA TYPE
```

### Complete list

| Category | Data Types |
|---|---|
| Integer | TINYINT, SMALLINT, MEDIUMINT, INT, INTEGER, BIGINT |
| Fixed-point | DECIMAL, NUMERIC, DEC, FIXED |
| Floating-point | FLOAT, DOUBLE, REAL, DOUBLE PRECISION |
| Bit-value | BIT |

We will understand each category in detail.

---

## 3. Integer Data Types

Integer data types are used to store **whole numbers without fractional parts**.

MySQL provides five main integer types:

1. TINYINT
2. SMALLINT
3. MEDIUMINT
4. INT / INTEGER
5. BIGINT

### 3.1 TINYINT

`TINYINT` is used to store very small integer values.

**Syntax:**

```sql
column_name TINYINT;
```

**Example:**

```sql
CREATE TABLE tinyint_demo
(
    Age TINYINT
);
```

**Storage:** 1 byte.

| Type | Minimum Value | Maximum Value |
|---|---:|---:|
| Signed TINYINT | -128 | 127 |
| Unsigned TINYINT | 0 | 255 |

### 3.2 SMALLINT

`SMALLINT` is used to store small integer values.

**Syntax:**

```sql
column_name SMALLINT;
```

**Example:**

```sql
CREATE TABLE smallint_demo
(
    Population SMALLINT
);
```

**Storage:** 2 bytes.

| Type | Minimum Value | Maximum Value |
|---|---:|---:|
| Signed SMALLINT | -32768 | 32767 |
| Unsigned SMALLINT | 0 | 65535 |

### 3.3 MEDIUMINT

`MEDIUMINT` is used to store medium-sized integer values.

**Syntax:**

```sql
column_name MEDIUMINT;
```

**Example:**

```sql
CREATE TABLE mediumint_demo
(
    TotalStudents MEDIUMINT
);
```

**Storage:** 3 bytes.

| Type | Minimum Value | Maximum Value |
|---|---:|---:|
| Signed MEDIUMINT | -8388608 | 8388607 |
| Unsigned MEDIUMINT | 0 | 16777215 |

### 3.4 INT / INTEGER

`INT` is used to store standard integer values.

**Syntax:**

```sql
column_name INT;
```

**Example:**

```sql
CREATE TABLE int_demo
(
    EmployeeId INT
);
```

**Storage:** 4 bytes.

| Type | Minimum Value | Maximum Value |
|---|---:|---:|
| Signed INT | -2147483648 | 2147483647 |
| Unsigned INT | 0 | 4294967295 |

**Important:** `INTEGER` is a synonym for `INT`.

Both declarations represent the same data type.

```sql
EmployeeId INT;

EmployeeId INTEGER;
```

### 3.5 BIGINT

`BIGINT` is used to store very large integer values.

**Syntax:**

```sql
column_name BIGINT;
```

**Example:**

```sql
CREATE TABLE bigint_demo
(
    Population BIGINT
);
```

**Storage:** 8 bytes.

| Type | Minimum Value | Maximum Value |
|---|---:|---:|
| Signed BIGINT | -9223372036854775808 | 9223372036854775807 |
| Unsigned BIGINT | 0 | 18446744073709551615 |

### 3.6 Comparison of Integer Data Types

| Data Type | Storage | Signed Minimum | Signed Maximum |
|---|---:|---:|---:|
| TINYINT | 1 byte | -128 | 127 |
| SMALLINT | 2 bytes | -32768 | 32767 |
| MEDIUMINT | 3 bytes | -8388608 | 8388607 |
| INT | 4 bytes | -2147483648 | 2147483647 |
| BIGINT | 8 bytes | -9223372036854775808 | 9223372036854775807 |

### Integer Data Type Memory Trick

```text
TINYINT    → 1 BYTE
SMALLINT   → 2 BYTES
MEDIUMINT  → 3 BYTES
INT        → 4 BYTES
BIGINT     → 8 BYTES
```

Remember:

> As the integer data type increases in size, its storage requirement and supported range increase.

---

## 4. Signed and Unsigned Integer Types

Integer types support two important attributes:

1. SIGNED
2. UNSIGNED

### 4.1 SIGNED

A signed integer can store:

- Negative values
- Zero
- Positive values

Example:

```sql
CREATE TABLE signed_demo
(
    Number INT SIGNED
);
```

Insert:

```sql
INSERT INTO signed_demo
VALUES (-100), (0), (100);
```

Check:

```sql
SELECT * FROM signed_demo;
```

**Output:**

| Number |
|---:|
| -100 |
| 0 |
| 100 |

Integer types are signed by default in MySQL.

Therefore:

```sql
Number INT;
```

and

```sql
Number INT SIGNED;
```

have the same signed behavior.

### 4.2 UNSIGNED

An unsigned integer can store:

- Zero
- Positive values

It cannot store negative values.

Example:

```sql
CREATE TABLE unsigned_demo
(
    Number INT UNSIGNED
);
```

Insert:

```sql
INSERT INTO unsigned_demo
VALUES (0), (100), (4294967295);
```

Check:

```sql
SELECT * FROM unsigned_demo;
```

**Output:**

| Number |
|---:|
| 0 |
| 100 |
| 4294967295 |

### 4.3 Difference Between SIGNED and UNSIGNED

| Signed | Unsigned |
|---|---|
| Allows negative values | Does not allow negative values |
| Allows zero | Allows zero |
| Allows positive values | Allows positive values |
| Uses a range containing negative and positive values | Uses a range containing zero and positive values |

**Important:** For the same integer type, `UNSIGNED` increases the maximum positive value because negative values are not included in its range.

### Example with Different Integer Types

```sql
CREATE TABLE product
(
    ProductId INT UNSIGNED,
    Quantity SMALLINT UNSIGNED,
    Age TINYINT UNSIGNED
);
```

Here:

- `ProductId` cannot be negative.
- `Quantity` cannot be negative.
- `Age` cannot be negative.

**Note:** MySQL 8.4 deprecates the `UNSIGNED` attribute for DECIMAL, FLOAT and DOUBLE columns. For these types, use an appropriate `CHECK` constraint when nonnegative values are required.

---

## 5. Fixed-Point Data Types – DECIMAL and NUMERIC

Fixed-point data types are used to store **exact numeric values**, including fractional values.

MySQL provides:

1. DECIMAL
2. NUMERIC

`NUMERIC` is a synonym for `DECIMAL`.

### 5.1 DECIMAL

`DECIMAL` is used to store exact numeric values.

It is especially useful for:

- Salary
- Account balances
- Product prices
- Tax amounts
- Financial calculations

**Syntax:**

```sql
column_name DECIMAL(M,D);
```

Where:

- `M` = Precision (total number of digits).
- `D` = Scale (number of digits after the decimal point).

### Example

```sql
CREATE TABLE employee_salary
(
    Salary DECIMAL(10,2)
);
```

Here:

- Precision = 10.
- Scale = 2.
- Maximum digits before the decimal point = 8.
- Maximum digits after the decimal point = 2.

Example values:

```text
25000.50
5000.75
12345678.99
```

### 5.2 NUMERIC

`NUMERIC` is another name for `DECIMAL`.

Example:

```sql
CREATE TABLE numeric_demo
(
    Amount NUMERIC(10,2)
);
```

It has the same behavior as:

```sql
CREATE TABLE decimal_demo
(
    Amount DECIMAL(10,2)
);
```

### 5.3 DEC and FIXED

MySQL also supports these synonyms:

- `DEC`
- `FIXED`

They are synonyms for `DECIMAL`.

Examples:

```sql
Amount DECIMAL(10,2);

Amount NUMERIC(10,2);

Amount DEC(10,2);

Amount FIXED(10,2);
```

All four declarations represent the DECIMAL data type.

### 5.4 Precision and Scale

Consider:

```sql
Salary DECIMAL(7,2);
```

Here:

- `7` is Precision.
- `2` is Scale.

The total number of digits is 7.

The number of digits after the decimal point is 2.

Therefore, the maximum number of digits before the decimal point is 5.

Examples:

| Value | Valid? | Explanation |
|---|---|---|
| 123.45 | Yes | 5 digits in total |
| 12345.67 | Yes | 7 digits in total |
| 12.3 | Yes | Fits the defined precision and scale |
| 123456.78 | No | Exceeds the allowed precision |
| 123.456 | Converted to scale 2 | Excess fractional digits are adjusted |

### 5.5 Maximum Precision and Scale

In MySQL:

- Maximum DECIMAL precision = 65 digits.
- Maximum DECIMAL scale = 30 digits.
- If `M` is omitted, the default precision is 10.
- If `D` is omitted, the default scale is 0.

Examples:

```sql
Amount DECIMAL;
```

Equivalent to:

```sql
Amount DECIMAL(10,0);
```

Another example:

```sql
Amount DECIMAL(8);
```

Equivalent to:

```sql
Amount DECIMAL(8,0);
```

### 5.6 Important DECIMAL Examples

```sql
CREATE TABLE decimal_examples
(
    Amount1 DECIMAL,
    Amount2 DECIMAL(8),
    Amount3 DECIMAL(8,2),
    Amount4 DECIMAL(10,4)
);
```

| Column | Effective Definition | Meaning |
|---|---|---|
| Amount1 | DECIMAL(10,0) | 10 digits, no fractional digits |
| Amount2 | DECIMAL(8,0) | 8 digits, no fractional digits |
| Amount3 | DECIMAL(8,2) | 8 total digits, 2 fractional digits |
| Amount4 | DECIMAL(10,4) | 10 total digits, 4 fractional digits |

### 5.7 Important Point About DECIMAL

`DECIMAL` stores exact numeric values.

For example:

```sql
SELECT 0.10 + 0.20;
```

The result is:

```text
0.30
```

For financial calculations, DECIMAL is generally preferred over FLOAT and DOUBLE because it avoids the binary floating-point approximation associated with those types.

---

## 6. Floating-Point Data Types – FLOAT and DOUBLE

Floating-point data types store **approximate numeric values**.

MySQL provides:

1. FLOAT
2. DOUBLE

They are useful when a wide numerical range is required and approximate precision is acceptable.

### 6.1 FLOAT

`FLOAT` stores single-precision floating-point values.

**Syntax:**

```sql
column_name FLOAT;
```

**Example:**

```sql
CREATE TABLE float_demo
(
    Temperature FLOAT
);
```

Insert:

```sql
INSERT INTO float_demo
VALUES (36.5);
```

Check:

```sql
SELECT * FROM float_demo;
```

**Storage:** 4 bytes.

Approximate precision: 7 decimal digits.

### 6.2 DOUBLE

`DOUBLE` stores double-precision floating-point values.

**Syntax:**

```sql
column_name DOUBLE;
```

**Example:**

```sql
CREATE TABLE double_demo
(
    ScientificValue DOUBLE
);
```

Insert:

```sql
INSERT INTO double_demo
VALUES (123456789.123456);
```

Check:

```sql
SELECT * FROM double_demo;
```

**Storage:** 8 bytes.

Approximate precision: 15 decimal digits.

### 6.3 Difference Between FLOAT and DOUBLE

| Feature | FLOAT | DOUBLE |
|---|---|---|
| Precision | Single precision | Double precision |
| Storage | 4 bytes | 8 bytes |
| Approximate decimal precision | 7 digits | 15 digits |
| Range | Smaller | Much larger |
| Accuracy | Lower | Higher |

### 6.4 DOUBLE PRECISION

`DOUBLE PRECISION` is a synonym for `DOUBLE`.

Example:

```sql
CREATE TABLE precision_demo
(
    Value DOUBLE PRECISION
);
```

### 6.5 REAL

`REAL` is also supported.

By default, MySQL treats `REAL` as a synonym for `DOUBLE`.

However, when the `REAL_AS_FLOAT` SQL mode is enabled, `REAL` is treated as a synonym for `FLOAT`.

Example:

```sql
CREATE TABLE real_demo
(
    Value REAL
);
```

Check the SQL mode:

```sql
SELECT @@sql_mode;
```

### 6.6 FLOAT(P)

MySQL also supports a floating-point declaration using precision `P`.

```sql
Value FLOAT(P);
```

Here `P` represents binary precision.

- If `P` is from 0 to 24, MySQL selects FLOAT.
- If `P` is from 25 to 53, MySQL selects DOUBLE.

This form is provided for compatibility with ODBC.

### 6.7 Important Note About FLOAT(M,D) and DOUBLE(M,D)

Older MySQL syntax permits declarations such as:

```sql
Value FLOAT(7,2);

Value DOUBLE(10,2);
```

However, these display precision and scale forms are deprecated in MySQL 8.4.

Prefer:

```sql
Value FLOAT;

Value DOUBLE;
```

Use `DECIMAL(M,D)` when an exact number of decimal places is required.

---

## 7. BIT Data Type

`BIT` is used to store bit values.

A bit can have one of two values:

```text
0
1
```

### Syntax

```sql
column_name BIT(M);
```

Where:

- `M` represents the number of bits.
- Minimum length = 1.
- Maximum length = 64.
- Default length = 1 when omitted.

### Example 1 – BIT(1)

```sql
CREATE TABLE bit_demo
(
    IsActive BIT(1)
);
```

Insert:

```sql
INSERT INTO bit_demo
VALUES (b'1'), (b'0');
```

Check:

```sql
SELECT IsActive + 0 AS IsActive
FROM bit_demo;
```

**Output:**

| IsActive |
|---:|
| 1 |
| 0 |

### Example 2 – BIT(8)

```sql
CREATE TABLE permission_demo
(
    Permissions BIT(8)
);
```

Insert:

```sql
INSERT INTO permission_demo
VALUES (b'10101010');
```

Check:

```sql
SELECT BIN(Permissions + 0) AS BinaryValue
FROM permission_demo;
```

**Output:**

| BinaryValue |
|---|
| 10101010 |

### Important Points

- `BIT(M)` stores bit values.
- `M` can be from 1 to 64.
- The default length is 1.
- BIT values are useful for compact binary flags and bit-oriented operations.

---

## 8. BOOL and BOOLEAN

MySQL supports:

- `BOOL`
- `BOOLEAN`

Both are synonyms for `TINYINT(1)`.

**Important:** MySQL does not implement a separate native Boolean storage type.

Example:

```sql
CREATE TABLE user_status
(
    IsActive BOOLEAN
);
```

Insert:

```sql
INSERT INTO user_status
VALUES (TRUE), (FALSE);
```

Check:

```sql
SELECT * FROM user_status;
```

The values are stored as:

| IsActive |
|---:|
| 1 |
| 0 |

### Important Points

- `TRUE` is an alias for `1`.
- `FALSE` is an alias for `0`.
- Zero is considered false.
- Nonzero numeric values are considered true in Boolean contexts.
- The column is still based on TINYINT(1).

Example:

```sql
SELECT
    IF(0, 'TRUE', 'FALSE') AS Result1,
    IF(1, 'TRUE', 'FALSE') AS Result2,
    IF(2, 'TRUE', 'FALSE') AS Result3;
```

**Output:**

| Result1 | Result2 | Result3 |
|---|---|---|
| FALSE | TRUE | TRUE |

**Note:** `BOOLEAN` does not automatically restrict a column to only 0 and 1. If only these two values are allowed, use a CHECK constraint.

Example:

```sql
CREATE TABLE account_status
(
    IsActive BOOLEAN,
    CHECK (IsActive IN (0,1))
);
```

---

## 9. SERIAL Data Type

MySQL provides `SERIAL` as an alias for:

```sql
BIGINT UNSIGNED NOT NULL AUTO_INCREMENT UNIQUE
```

Example:

```sql
CREATE TABLE serial_demo
(
    Id SERIAL,
    Name VARCHAR(50)
);
```

This is equivalent to:

```sql
CREATE TABLE serial_demo
(
    Id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT UNIQUE,
    Name VARCHAR(50)
);
```

Here:

- `BIGINT` is the integer type.
- `UNSIGNED` prevents negative values.
- `NOT NULL` prevents NULL values.
- `AUTO_INCREMENT` automatically generates successive values.
- `UNIQUE` prevents duplicate values.

**Important:** `SERIAL` is a type alias with additional column attributes. It is not a separate numeric storage type.

---

## 10. Numeric Type Attributes

MySQL supports several attributes that affect numeric column definitions.

### 10.1 UNSIGNED

Prevents negative values for integer columns.

Example:

```sql
Age TINYINT UNSIGNED;
```

### 10.2 SIGNED

Allows negative and positive integer values.

Example:

```sql
Temperature INT SIGNED;
```

Integer columns are signed by default.

### 10.3 ZEROFILL

`ZEROFILL` displays numeric values padded with leading zeros to the specified display width.

Example:

```sql
CREATE TABLE zerofill_demo
(
    Number INT(5) ZEROFILL
);
```

Insert:

```sql
INSERT INTO zerofill_demo
VALUES (25);
```

A display may look like:

```text
00025
```

**Important MySQL 8.4 notes:**

- `ZEROFILL` is deprecated.
- Using `ZEROFILL` automatically makes the column `UNSIGNED`.
- Integer display width is deprecated.
- Display width does not change the numeric range or storage size.

Prefer formatting numbers when displaying them rather than using `ZEROFILL`.

For example:

```sql
SELECT LPAD(CAST(25 AS CHAR), 5, '0') AS FormattedNumber;
```

Output:

| FormattedNumber |
|---|
| 00025 |

### 10.4 AUTO_INCREMENT

`AUTO_INCREMENT` automatically generates a value when a new row is inserted without an explicit value for that column.

Example:

```sql
CREATE TABLE employee_id_demo
(
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(50)
);
```

Insert:

```sql
INSERT INTO employee_id_demo(Name)
VALUES ('Basha'), ('Rahul'), ('John');
```

Check:

```sql
SELECT * FROM employee_id_demo;
```

Example output:

| Id | Name |
|---:|---|
| 1 | Basha |
| 2 | Rahul |
| 3 | John |

The generated numbers depend on the table's current AUTO_INCREMENT counter.

---

## 11. Difference Between Exact and Approximate Numeric Types

This is one of the most important concepts in MySQL.

Numeric values are broadly divided into:

1. Exact-value types
2. Approximate-value types

### Exact-Value Types

These preserve exact numeric values.

Examples:

- Integer types
- DECIMAL
- NUMERIC

### Approximate-Value Types

These use floating-point representation.

Examples:

- FLOAT
- DOUBLE
- REAL (normally DOUBLE)

### Comparison

| Feature | Exact Value | Approximate Value |
|---|---|---|
| Types | INT, BIGINT, DECIMAL | FLOAT, DOUBLE |
| Accuracy | Exact within permitted range and scale | Approximate |
| Fractional values | DECIMAL supports them | FLOAT and DOUBLE support them |
| Financial calculations | Prefer DECIMAL | Generally avoid for exact monetary calculations |
| Scientific calculations | Can be used where suitable | Often useful |

### Example

```sql
SELECT
    0.10 + 0.20 AS ExactResult,
    0.10E0 + 0.20E0 AS ApproximateResult;
```

The first expression uses exact-value numeric literals.

The second uses approximate floating-point numeric literals.

Floating-point calculations can produce results that differ slightly from the expected decimal representation.

---

## 12. Numeric Data Type Storage Summary

| Data Type | Storage |
|---|---:|
| TINYINT | 1 byte |
| SMALLINT | 2 bytes |
| MEDIUMINT | 3 bytes |
| INT / INTEGER | 4 bytes |
| BIGINT | 8 bytes |
| FLOAT | 4 bytes |
| DOUBLE | 8 bytes |
| DECIMAL | Variable, based on precision and scale |
| BIT | Based on number of bits |

**Important:** DECIMAL storage is not a fixed 4-byte or 8-byte size. It depends on the number of integer and fractional digits.

---

## 13. Out-of-Range Values and Overflow

An out-of-range value occurs when a value exceeds the permitted range of a numeric column.

For example, signed TINYINT supports:

```text
-128 to 127
```

Therefore, 200 is outside its permitted range.

Example:

```sql
CREATE TABLE range_demo
(
    Number TINYINT
);
```

Valid insertion:

```sql
INSERT INTO range_demo
VALUES (100);
```

Invalid-range example:

```sql
INSERT INTO range_demo
VALUES (200);
```

The behavior depends on the SQL mode and statement context.

- In strict SQL mode, MySQL generally rejects out-of-range values with an error.
- In non-strict mode, MySQL can adjust the value to the nearest permitted endpoint and issue a warning.

Check the SQL mode:

```sql
SELECT @@sql_mode;
```

Check warnings after a statement:

```sql
SHOW WARNINGS;
```

**Important:** Do not depend on automatic adjustment of out-of-range values. Choose an appropriate data type and validate values before inserting them.

---

## 14. Practical Example – Using Different Numeric Types

Let's create a table that uses different numeric data types.

### Program

```sql
CREATE TABLE numeric_employee
(
    EmployeeId INT UNSIGNED,
    Age TINYINT UNSIGNED,
    Experience SMALLINT UNSIGNED,
    Salary DECIMAL(10,2),
    Performance FLOAT,
    Distance DOUBLE,
    IsActive BOOLEAN,
    Permissions BIT(8)
);
```

### Insert Records

```sql
INSERT INTO numeric_employee
VALUES
(
    101,
    25,
    3,
    35000.50,
    95.5,
    12345.678901,
    TRUE,
    b'10101010'
);
```

### Retrieve Records

```sql
SELECT
    EmployeeId,
    Age,
    Experience,
    Salary,
    Performance,
    Distance,
    IsActive,
    BIN(Permissions + 0) AS Permissions
FROM numeric_employee;
```

### Explanation

| Column | Data Type | Purpose |
|---|---|---|
| EmployeeId | INT UNSIGNED | Positive employee ID |
| Age | TINYINT UNSIGNED | Age |
| Experience | SMALLINT UNSIGNED | Years of experience |
| Salary | DECIMAL(10,2) | Exact salary |
| Performance | FLOAT | Approximate numeric value |
| Distance | DOUBLE | Double-precision value |
| IsActive | BOOLEAN | Boolean-style flag |
| Permissions | BIT(8) | Eight-bit value |

---

## 15. Important MySQL Numeric Data Type Deprecations

When learning MySQL, we must distinguish between supported syntax and recommended modern usage.

| Feature | MySQL 8.4 Status | Recommended Approach |
|---|---|---|
| Integer display width such as INT(5) | Deprecated | Use INT without display width |
| ZEROFILL | Deprecated | Format using LPAD or application logic |
| FLOAT(M,D) | Deprecated | Use FLOAT |
| DOUBLE(M,D) | Deprecated | Use DOUBLE |
| UNSIGNED on DECIMAL | Deprecated | Use CHECK constraints when necessary |
| UNSIGNED on FLOAT and DOUBLE | Deprecated | Use CHECK constraints when necessary |

**Note:** Deprecated does not mean the feature has already been removed. It means it should not be used in new designs because future versions may remove it.

---

## 16. Interview Questions

### Q1. What are numeric data types in MySQL?

Numeric data types are used to store numerical values such as whole numbers, decimal values and bit values.

### Q2. What are the five integer data types in MySQL?

TINYINT, SMALLINT, MEDIUMINT, INT and BIGINT.

### Q3. How many bytes does INT occupy?

INT occupies 4 bytes.

### Q4. What is the difference between SIGNED and UNSIGNED?

SIGNED supports negative and positive values, whereas UNSIGNED supports zero and positive values only.

### Q5. What is DECIMAL?

DECIMAL is an exact fixed-point numeric data type.

### Q6. What is the difference between precision and scale?

Precision is the total number of digits, whereas scale is the number of digits after the decimal point.

### Q7. What is the difference between DECIMAL and FLOAT?

DECIMAL stores exact numeric values, whereas FLOAT stores approximate numeric values.

### Q8. What is the difference between FLOAT and DOUBLE?

FLOAT uses single precision and occupies 4 bytes. DOUBLE uses double precision and occupies 8 bytes.

### Q9. What is the maximum precision of DECIMAL in MySQL?

65 digits.

### Q10. What is the maximum scale of DECIMAL in MySQL?

30 digits.

### Q11. What is BIT in MySQL?

BIT is a data type used to store bit values. It supports lengths from 1 to 64 bits.

### Q12. What is BOOLEAN in MySQL?

BOOLEAN is a synonym for TINYINT(1). TRUE is represented by 1 and FALSE by 0.

### Q13. What is SERIAL in MySQL?

SERIAL is an alias for BIGINT UNSIGNED NOT NULL AUTO_INCREMENT UNIQUE.

### Q14. What is ZEROFILL?

ZEROFILL is a deprecated numeric attribute that pads displayed values with leading zeros.

### Q15. What is AUTO_INCREMENT?

AUTO_INCREMENT automatically generates successive values for a column when new records are inserted without specifying that value.

### Q16. Which numeric data type is suitable for salary?

DECIMAL is generally suitable because it stores exact decimal values.

### Q17. Which numeric type is suitable for scientific approximate calculations?

FLOAT or DOUBLE can be used depending on the required range and precision.

### Q18. What happens when a value exceeds the permitted numeric range?

The behavior depends on the SQL mode. Strict mode generally produces an error, while non-strict mode can adjust the value and generate a warning.

---

## 17. Practice Questions

1. What are numeric data types?
2. Explain all five integer data types.
3. What is the storage size of each integer type?
4. What are signed and unsigned integer types?
5. What is the difference between INT and BIGINT?
6. What is the difference between DECIMAL and NUMERIC?
7. Explain precision and scale with examples.
8. What is the maximum precision and scale of DECIMAL?
9. Explain FLOAT and DOUBLE.
10. What is the difference between exact and approximate numeric values?
11. What is BIT(M)?
12. What is the difference between BOOL and BOOLEAN?
13. What is SERIAL?
14. What is ZEROFILL?
15. What is AUTO_INCREMENT?
16. What is an out-of-range value?
17. What is the difference between FLOAT(P) and FLOAT(M,D)?
18. Which numeric type is appropriate for monetary values?
19. Explain numeric data type storage requirements.
20. Which numeric features are deprecated in MySQL 8.4?

---

## 18. Final Revision

```text
                    NUMERIC DATA TYPES
                            |
        +-------------------+-------------------+
        |                   |                   |
     INTEGER            FIXED-POINT        FLOATING-POINT
       TYPES               TYPES                TYPES
        |                   |                   |
    TINYINT              DECIMAL               FLOAT
    SMALLINT             NUMERIC               DOUBLE
    MEDIUMINT            DEC                   REAL
    INT                  FIXED                 DOUBLE PRECISION
    INTEGER
    BIGINT
                            |
                            |
                         BIT(M)
```

### Remember

- **Integer** → Whole numbers.
- **DECIMAL / NUMERIC** → Exact numeric values.
- **FLOAT / DOUBLE** → Approximate numeric values.
- **BIT** → Binary bit values.
- **BOOLEAN** → TINYINT(1) synonym.
- **SERIAL** → BIGINT UNSIGNED with additional column attributes.

---

## Official References

1. MySQL 8.4 Reference Manual – Numeric Data Types  
   https://dev.mysql.com/doc/refman/8.4/en/numeric-types.html

2. Integer Types  
   https://dev.mysql.com/doc/refman/8.4/en/integer-types.html

3. Fixed-Point Types – DECIMAL and NUMERIC  
   https://dev.mysql.com/doc/refman/8.4/en/fixed-point-types.html

4. Floating-Point Types – FLOAT and DOUBLE  
   https://dev.mysql.com/doc/refman/8.4/en/floating-point-types.html

5. BIT Data Type  
   https://dev.mysql.com/doc/refman/8.4/en/bit-type.html

6. Numeric Type Attributes  
   https://dev.mysql.com/doc/refman/8.4/en/numeric-type-attributes.html

7. Out-of-Range and Overflow Handling  
   https://dev.mysql.com/doc/refman/8.4/en/out-of-range-and-overflow.html
