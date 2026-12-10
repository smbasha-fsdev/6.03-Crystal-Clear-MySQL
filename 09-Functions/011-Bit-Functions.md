# Bit Functions in MySQL

## 1. Introduction

Bit functions in MySQL perform operations on binary representations of numbers. They work with individual bits rather than treating values only as ordinary decimal numbers.

A bit can have one of two values:

- `0` – OFF
- `1` – ON

Bit functions are useful in situations such as:

- Checking whether a particular bit is set.
- Combining multiple flags into one value.
- Turning individual bits ON or OFF.
- Reversing bits.
- Working with binary data and bit masks.

MySQL provides several bit functions and operators.

## 2. Binary Number Representation

Before learning bit functions, understand how decimal numbers are represented in binary.

Binary is a number system that uses only two digits: `0` and `1`.

| Decimal | Binary |
|---:|---:|
| 0 | 0000 |
| 1 | 0001 |
| 2 | 0010 |
| 3 | 0011 |
| 4 | 0100 |
| 5 | 0101 |
| 6 | 0110 |
| 7 | 0111 |
| 8 | 1000 |
| 9 | 1001 |
| 10 | 1010 |
| 15 | 1111 |

For example:

- Decimal `5` = Binary `0101`
- Decimal `3` = Binary `0011`

Bitwise operations compare or modify corresponding positions in these binary representations.

## 3. Bitwise AND Operator (&)

### Definition

The bitwise AND operator (`&`) compares corresponding bits of two numbers.

A result bit is `1` only when both corresponding bits are `1`. Otherwise, the result bit is `0`.

### Syntax

```sql
SELECT number1 & number2;
```

### Truth Table

| Bit 1 | Bit 2 | Result |
|---:|---:|---:|
| 0 | 0 | 0 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

### Example

```sql
SELECT 5 & 3 AS result;
```

Binary calculation:

```text
  0101   (5)
& 0011   (3)
------
  0001   (1)
```

**Output**

| result |
|---:|
| 1 |

### Explanation

1. Decimal `5` is represented as binary `0101`.
2. Decimal `3` is represented as binary `0011`.
3. Compare each corresponding bit.
4. Only the rightmost position contains `1` in both numbers.
5. The binary result is `0001`, which equals decimal `1`.

## 4. Bitwise OR Operator (|)

### Definition

The bitwise OR operator (`|`) compares corresponding bits of two numbers.

A result bit is `1` when at least one of the corresponding bits is `1`. The result is `0` only when both bits are `0`.

### Syntax

```sql
SELECT number1 | number2;
```

### Truth Table

| Bit 1 | Bit 2 | Result |
|---:|---:|---:|
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 1 |

### Example

```sql
SELECT 5 | 3 AS result;
```

Binary calculation:

```text
  0101   (5)
| 0011   (3)
------
  0111   (7)
```

**Output**

| result |
|---:|
| 7 |

### Explanation

1. Decimal `5` is binary `0101`.
2. Decimal `3` is binary `0011`.
3. Compare corresponding bits.
4. Every position containing at least one `1` produces `1`.
5. The binary result is `0111`, which equals decimal `7`.

## 5. Bitwise XOR Operator (^)

### Definition

The bitwise XOR (exclusive OR) operator (`^`) compares corresponding bits of two numbers.

A result bit is `1` when the two corresponding bits are different. It is `0` when they are the same.

### Syntax

```sql
SELECT number1 ^ number2;
```

### Truth Table

| Bit 1 | Bit 2 | Result |
|---:|---:|---:|
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |

### Example

```sql
SELECT 5 ^ 3 AS result;
```

Binary calculation:

```text
  0101   (5)
^ 0011   (3)
------
  0110   (6)
```

**Output**

| result |
|---:|
| 6 |

### Explanation

1. Decimal `5` is binary `0101`.
2. Decimal `3` is binary `0011`.
3. Compare each corresponding bit.
4. Different bits produce `1`; identical bits produce `0`.
5. The binary result is `0110`, which equals decimal `6`.

## 6. Bitwise NOT Operator (~)

### Definition

The bitwise NOT operator (`~`) reverses every bit in a number.

- `0` becomes `1`.
- `1` becomes `0`.

### Syntax

```sql
SELECT ~number;
```

### Example

```sql
SELECT ~5 AS result;
```

For MySQL's 64-bit bitwise integer representation:

```text
Input:   0000...00000101
NOT:     1111...11111010
```

**Output**

| result |
|---:|
| -6 |

### Explanation

1. The input number `5` is represented using a 64-bit integer representation.
2. Its bits are inverted.
3. The resulting bit pattern represents `-6` in signed two's-complement notation.

**Important:** The result of bitwise NOT may look different from a simple four-bit inversion because MySQL performs integer bitwise operations using 64-bit values.

## 7. Left Shift Operator (<<)

### Definition

The left shift operator (`<<`) shifts the bits of a number to the left by a specified number of positions.

The empty positions on the right are filled with zeros.

### Syntax

```sql
SELECT number << shift_count;
```

### Example

```sql
SELECT 5 << 1 AS result;
```

Binary calculation:

```text
Before: 0101
Shift:  1 position left
After:  1010
```

**Output**

| result |
|---:|
| 10 |

### Explanation

1. Decimal `5` is binary `0101`.
2. Shift the bits one position to the left.
3. Fill the rightmost empty position with `0`.
4. The result is binary `1010`.
5. Binary `1010` equals decimal `10`.

### Another Example

```sql
SELECT 5 << 2 AS result;
```

**Output**

| result |
|---:|
| 20 |

The bits are shifted two positions to the left.

## 8. Right Shift Operator (>>)

### Definition

The right shift operator (`>>`) shifts the bits of a number to the right by a specified number of positions.

The empty positions on the left are filled with zeros.

### Syntax

```sql
SELECT number >> shift_count;
```

### Example

```sql
SELECT 5 >> 1 AS result;
```

Binary calculation:

```text
Before: 0101
Shift:  1 position right
After:  0010
```

**Output**

| result |
|---:|
| 2 |

### Explanation

1. Decimal `5` is binary `0101`.
2. Shift the bits one position to the right.
3. Fill the leftmost empty position with `0`.
4. The result is binary `0010`.
5. Binary `0010` equals decimal `2`.

### Another Example

```sql
SELECT 20 >> 2 AS result;
```

**Output**

| result |
|---:|
| 5 |

## 9. BIT_COUNT() Function

### Definition

The `BIT_COUNT()` function returns the number of bits that are set to `1` in the binary representation of a number.

It counts the number of ON bits.

### Syntax

```sql
SELECT BIT_COUNT(number);
```

### Example 1: Positive Number

```sql
SELECT BIT_COUNT(5) AS total_set_bits;
```

Binary representation:

```text
5 = 0101
```

There are two `1` bits.

**Output**

| total_set_bits |
|---:|
| 2 |

### Example 2: Another Number

```sql
SELECT BIT_COUNT(15) AS total_set_bits;
```

Binary representation:

```text
15 = 1111
```

There are four `1` bits.

**Output**

| total_set_bits |
|---:|
| 4 |

### Example 3: Zero

```sql
SELECT BIT_COUNT(0) AS total_set_bits;
```

**Output**

| total_set_bits |
|---:|
| 0 |

### Important Point

For negative integers, `BIT_COUNT()` counts the `1` bits in the 64-bit representation of the integer.

For example:

```sql
SELECT BIT_COUNT(-1) AS total_set_bits;
```

**Output**

| total_set_bits |
|---:|
| 64 |

## 10. BIN() Function

### Definition

The `BIN()` function converts an integer into its binary string representation.

### Syntax

```sql
SELECT BIN(number);
```

### Example

```sql
SELECT BIN(10) AS binary_value;
```

**Output**

| binary_value |
|---|
| 1010 |

### More Examples

```sql
SELECT
    BIN(5) AS value_5,
    BIN(8) AS value_8,
    BIN(15) AS value_15;
```

**Output**

| value_5 | value_8 | value_15 |
|---|---|---|
| 101 | 1000 | 1111 |

### Important Point

`BIN()` returns a binary string representation. It is useful for viewing how a number is represented in binary.

## 11. OCT() Function

### Definition

The `OCT()` function converts an integer into its octal representation.

Octal is a number system that uses digits from `0` to `7`.

### Syntax

```sql
SELECT OCT(number);
```

### Example

```sql
SELECT OCT(10) AS octal_value;
```

**Output**

| octal_value |
|---|
| 12 |

### More Examples

```sql
SELECT
    OCT(8) AS value_8,
    OCT(10) AS value_10,
    OCT(15) AS value_15;
```

**Output**

| value_8 | value_10 | value_15 |
|---|---|---|
| 10 | 12 | 17 |

## 12. HEX() Function

### Definition

The `HEX()` function returns the hexadecimal representation of a number or string.

Hexadecimal is a number system that uses sixteen symbols:

```text
0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F
```

### Syntax

```sql
SELECT HEX(value);
```

### Example 1: Integer

```sql
SELECT HEX(255) AS hexadecimal_value;
```

**Output**

| hexadecimal_value |
|---|
| FF |

### Example 2: String

```sql
SELECT HEX('ABC') AS hexadecimal_value;
```

**Output**

| hexadecimal_value |
|---|
| 414243 |

### Explanation

When a string is passed to `HEX()`, MySQL returns the hexadecimal representation of its bytes.

For the string `ABC`:

| Character | Hexadecimal ASCII value |
|---|---|
| A | 41 |
| B | 42 |
| C | 43 |

Therefore, the result is `414243`.

## 13. Practical Example: Using Bitwise Operators Together

Consider the following query:

```sql
SELECT
    5 & 3 AS bitwise_and,
    5 | 3 AS bitwise_or,
    5 ^ 3 AS bitwise_xor,
    ~5 AS bitwise_not,
    5 << 1 AS left_shift,
    5 >> 1 AS right_shift;
```

**Output**

| bitwise_and | bitwise_or | bitwise_xor | bitwise_not | left_shift | right_shift |
|---:|---:|---:|---:|---:|---:|
| 1 | 7 | 6 | -6 | 10 | 2 |

This query demonstrates six bitwise operations in one statement.

## 14. Bit Functions and Operators Summary

| Name | Type | Purpose |
|---|---|---|
| `&` | Operator | Performs bitwise AND |
| `|` | Operator | Performs bitwise OR |
| `^` | Operator | Performs bitwise XOR |
| `~` | Operator | Inverts all bits |
| `<<` | Operator | Shifts bits to the left |
| `>>` | Operator | Shifts bits to the right |
| `BIT_COUNT()` | Function | Counts the number of set bits |
| `BIN()` | Function | Converts an integer to binary |
| `OCT()` | Function | Converts an integer to octal |
| `HEX()` | Function | Converts a number or string to hexadecimal |

## 15. Important Interview Questions

**1. What are bit functions in MySQL?**

Bit functions perform operations on individual bits of numeric or binary values.

**2. What is the difference between bitwise AND and bitwise OR?**

- Bitwise AND (`&`) returns `1` only when both corresponding bits are `1`.
- Bitwise OR (`|`) returns `1` when at least one corresponding bit is `1`.

**3. What is the purpose of the XOR operator?**

The XOR operator (`^`) returns `1` when corresponding bits are different.

**4. What does the bitwise NOT operator do?**

The NOT operator (`~`) reverses all bits: `0` becomes `1`, and `1` becomes `0`.

**5. What is the difference between left shift and right shift?**

- Left shift (`<<`) moves bits towards the left.
- Right shift (`>>`) moves bits towards the right.

**6. What is the purpose of BIT_COUNT()?**

It counts the number of bits set to `1` in the integer representation of a value.

**7. What is the purpose of BIN()?**

It converts an integer into its binary string representation.

**8. What is the purpose of OCT()?**

It converts an integer into its octal representation.

**9. What is the purpose of HEX()?**

It returns the hexadecimal representation of a number or string.

**10. What is a bit mask?**

A bit mask is a value whose binary bits are used to check, set, clear, or toggle particular bits in another value.

**11. Where are bitwise operations used in practical applications?**

They are commonly used in permission flags, status flags, configuration settings, and compact data representations.

## 16. Important Notes

1. Bitwise operators work on individual bits rather than ordinary decimal digits.
2. MySQL supports bitwise AND, OR, XOR, NOT, left shift, and right shift operators.
3. `BIT_COUNT()` counts the bits set to `1`.
4. `BIN()`, `OCT()`, and `HEX()` provide different number-system representations.
5. Bitwise integer operations use 64-bit unsigned integer values for their bit-level calculations.
6. Bitwise operators and logical operators are different. For example, `&` is bitwise AND, whereas `AND` is logical AND.
7. The `|` operator is bitwise OR, whereas `OR` is logical OR.
8. Bit functions and operators are especially useful when working with flags and binary representations.

**Reference:** MySQL 8.4 Reference Manual – Bit Functions and Operators.
