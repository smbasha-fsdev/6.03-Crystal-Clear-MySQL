# String Functions in MySQL

## 1. Introduction

String Functions are used to perform operations on character strings.

A string is a sequence of characters, such as a name, address, email address, or any other text value.

MySQL provides many built-in String Functions to perform operations such as:

- Converting strings into uppercase and lowercase.
- Combining multiple strings.
- Finding the length of a string.
- Extracting a portion of a string.
- Searching for a character or substring.
- Replacing characters or words.
- Removing unwanted spaces.
- Padding strings with specified characters.
- Reversing strings.
- Comparing strings.
- Matching strings against patterns.
- Encoding and decoding string values.

## 2. General Syntax

```sql
SELECT string_function(argument1, argument2, ...);
```

String functions can also be applied to table columns.

```sql
SELECT string_function(column_name)
FROM table_name;
```

**Explanation:**

- `SELECT` retrieves the result.
- `string_function()` specifies the function to execute.
- `argument1`, `argument2`, etc. are the values supplied to the function.
- `column_name` represents a table column containing string values.
- `table_name` represents the source table.

## 3. Practical Table for Examples

We will create a sample table and use it for the practical examples in this document.

### Step 1: Create a table

```sql
CREATE TABLE StringDemo (
    emp_id INT,
    emp_name VARCHAR(50),
    city VARCHAR(50),
    email VARCHAR(100)
);
```

### Step 2: Insert records

```sql
INSERT INTO StringDemo VALUES
(1, 'Rahul Sharma', 'Bangalore', 'rahul@gmail.com'),
(2, 'Priya Reddy', 'Hyderabad', 'priya@gmail.com'),
(3, 'Arjun Kumar', 'Chennai', 'arjun@gmail.com'),
(4, 'Sneha Rao', 'Mumbai', 'sneha@gmail.com'),
(5, 'Kiran Kumar', 'Bangalore', 'kiran@gmail.com');
```

### Step 3: Retrieve records

```sql
SELECT *
FROM StringDemo;
```

**Expected Output:**

| emp_id | emp_name | city | email |
|---:|---|---|---|
| 1 | Rahul Sharma | Bangalore | rahul@gmail.com |
| 2 | Priya Reddy | Hyderabad | priya@gmail.com |
| 3 | Arjun Kumar | Chennai | arjun@gmail.com |
| 4 | Sneha Rao | Mumbai | sneha@gmail.com |
| 5 | Kiran Kumar | Bangalore | kiran@gmail.com |

---

## 4. UPPER() Function

**Definition:**

`UPPER()` converts all lowercase letters in a string into uppercase letters.

**Syntax:**

```sql
UPPER(string);
```

**Example 1:**

```sql
SELECT UPPER('mysql');
```

**Output:**

| UPPER('mysql') |
|---|
| MYSQL |

**Example 2:**

```sql
SELECT emp_name, UPPER(emp_name) AS uppercase_name
FROM StringDemo;
```

**Expected Output:**

| emp_name | uppercase_name |
|---|---|
| Rahul Sharma | RAHUL SHARMA |
| Priya Reddy | PRIYA REDDY |
| Arjun Kumar | ARJUN KUMAR |
| Sneha Rao | SNEHA RAO |
| Kiran Kumar | KIRAN KUMAR |

**Important:** `UCASE()` is a synonym for `UPPER()`.

## 5. LOWER() Function

**Definition:**

`LOWER()` converts all uppercase letters in a string into lowercase letters.

**Syntax:**

```sql
LOWER(string);
```

**Example 1:**

```sql
SELECT LOWER('MYSQL DATABASE');
```

**Output:**

| LOWER('MYSQL DATABASE') |
|---|
| mysql database |

**Example 2:**

```sql
SELECT emp_name, LOWER(emp_name) AS lowercase_name
FROM StringDemo;
```

**Expected Output:**

| emp_name | lowercase_name |
|---|---|
| Rahul Sharma | rahul sharma |
| Priya Reddy | priya reddy |
| Arjun Kumar | arjun kumar |
| Sneha Rao | sneha rao |
| Kiran Kumar | kiran kumar |

**Important:** `LCASE()` is a synonym for `LOWER()`.

## 6. CONCAT() Function

**Definition:**

`CONCAT()` combines two or more strings and returns them as a single string.

**Syntax:**

```sql
CONCAT(string1, string2, string3, ...);
```

**Example 1:**

```sql
SELECT CONCAT('My', 'SQL');
```

**Output:**

| CONCAT('My', 'SQL') |
|---|
| MySQL |

**Example 2:**

```sql
SELECT CONCAT('Hello', ' ', 'World');
```

**Output:**

| CONCAT('Hello', ' ', 'World') |
|---|
| Hello World |

**Example 3:**

```sql
SELECT CONCAT(emp_name, ' - ', city) AS employee_details
FROM StringDemo;
```

**Expected Output:**

| employee_details |
|---|
| Rahul Sharma - Bangalore |
| Priya Reddy - Hyderabad |
| Arjun Kumar - Chennai |
| Sneha Rao - Mumbai |
| Kiran Kumar - Bangalore |

**Important:**

- `CONCAT()` accepts one or more arguments.
- If any argument is `NULL`, the entire result is `NULL`.
- Numeric arguments are converted into their string representation.

Example:

```sql
SELECT CONCAT('Employee ID: ', 101);
```

**Output:**

| CONCAT('Employee ID: ', 101) |
|---|
| Employee ID: 101 |

## 7. CONCAT_WS() Function

**Definition:**

`CONCAT_WS()` means Concatenate With Separator.

It combines multiple strings using a specified separator between them.

**Syntax:**

```sql
CONCAT_WS(separator, string1, string2, ...);
```

**Example 1:**

```sql
SELECT CONCAT_WS('-', '2026', '12', '09');
```

**Output:**

| CONCAT_WS('-', '2026', '12', '09') |
|---|
| 2026-12-09 |

**Example 2:**

```sql
SELECT CONCAT_WS(' ', 'Shaik', 'Mahaboob', 'Basha');
```

**Output:**

| CONCAT_WS(' ', 'Shaik', 'Mahaboob', 'Basha') |
|---|
| Shaik Mahaboob Basha |

**Example 3:**

```sql
SELECT CONCAT_WS(' | ', emp_name, city, email) AS employee_details
FROM StringDemo;
```

**Expected Output:**

| employee_details |
|---|
| Rahul Sharma \| Bangalore \| rahul@gmail.com |
| Priya Reddy \| Hyderabad \| priya@gmail.com |
| Arjun Kumar \| Chennai \| arjun@gmail.com |
| Sneha Rao \| Mumbai \| sneha@gmail.com |
| Kiran Kumar \| Bangalore \| kiran@gmail.com |

**Important:**

- The first argument is the separator.
- `CONCAT_WS()` skips `NULL` values after the separator.
- It does not skip empty strings.
- If the separator itself is `NULL`, the result is `NULL`.

**Difference between CONCAT() and CONCAT_WS():**

| CONCAT() | CONCAT_WS() |
|---|---|
| Combines strings without automatically inserting a separator. | Combines strings using a specified separator. |
| No separator argument is required. | The first argument is the separator. |
| Any NULL argument makes the result NULL. | NULL string arguments after the separator are skipped. |

## 8. CHAR_LENGTH() Function

**Definition:**

`CHAR_LENGTH()` returns the number of characters in a string.

**Syntax:**

```sql
CHAR_LENGTH(string);
```

**Example:**

```sql
SELECT CHAR_LENGTH('MySQL');
```

**Output:**

| CHAR_LENGTH('MySQL') |
|---:|
| 5 |

**Example using a table:**

```sql
SELECT emp_name, CHAR_LENGTH(emp_name) AS name_length
FROM StringDemo;
```

**Expected Output:**

| emp_name | name_length |
|---|---:|
| Rahul Sharma | 12 |
| Priya Reddy | 11 |
| Arjun Kumar | 10 |
| Sneha Rao | 9 |
| Kiran Kumar | 10 |

**Important:** `CHARACTER_LENGTH()` is a synonym for `CHAR_LENGTH()`.

## 9. LENGTH() Function

**Definition:**

`LENGTH()` returns the length of a string in bytes, not necessarily the number of characters.

**Syntax:**

```sql
LENGTH(string);
```

**Example 1:**

```sql
SELECT LENGTH('MySQL');
```

**Output:**

| LENGTH('MySQL') |
|---:|
| 5 |

**Example 2: Comparing LENGTH() and CHAR_LENGTH()**

```sql
SELECT
    LENGTH('Hello') AS byte_length,
    CHAR_LENGTH('Hello') AS character_length;
```

**Output:**

| byte_length | character_length |
|---:|---:|
| 5 | 5 |

**Example 3: Multibyte Characters**

```sql
SELECT
    LENGTH('海豚') AS byte_length,
    CHAR_LENGTH('海豚') AS character_length;
```

**Expected Output with utf8mb4:**

| byte_length | character_length |
|---:|---:|
| 6 | 2 |

**Explanation:**

- The string contains two Chinese characters.
- Each character occupies three bytes in UTF-8.
- `LENGTH()` returns 6 bytes.
- `CHAR_LENGTH()` returns 2 characters.

**Important:** `OCTET_LENGTH()` is a synonym for `LENGTH()`.

**Difference between LENGTH() and CHAR_LENGTH():**

| LENGTH() | CHAR_LENGTH() |
|---|---|
| Returns the length in bytes. | Returns the number of characters. |
| Multibyte characters can occupy multiple bytes. | Each character counts as one character. |
| Synonym: `OCTET_LENGTH()`. | Synonyms: `CHARACTER_LENGTH()`. |

## 10. TRIM() Function

**Definition:**

`TRIM()` removes unwanted characters from the beginning and end of a string.

By default, it removes leading and trailing spaces.

**Syntax:**

```sql
TRIM(string);
```

To remove a specified character:

```sql
TRIM(BOTH character FROM string);
```

**Example 1:**

```sql
SELECT TRIM('  MySQL  ');
```

**Output:**

| TRIM('  MySQL  ') |
|---|
| MySQL |

**Example 2: Remove a specified character from both sides**

```sql
SELECT TRIM(BOTH 'x' FROM 'xxxMySQLxxx');
```

**Output:**

| TRIM(BOTH 'x' FROM 'xxxMySQLxxx') |
|---|
| MySQL |

**Example 3: Remove characters only from the beginning**

```sql
SELECT TRIM(LEADING 'x' FROM 'xxxMySQLxxx');
```

**Output:**

| TRIM(LEADING 'x' FROM 'xxxMySQLxxx') |
|---|
| MySQLxxx |

**Example 4: Remove characters only from the end**

```sql
SELECT TRIM(TRAILING 'x' FROM 'xxxMySQLxxx');
```

**Output:**

| TRIM(TRAILING 'x' FROM 'xxxMySQLxxx') |
|---|
| xxxMySQL |

**Important:**

- `BOTH` removes characters from both sides.
- `LEADING` removes characters from the beginning.
- `TRAILING` removes characters from the end.
- If the direction is omitted, `BOTH` is assumed.
- If the removal string is omitted, spaces are removed.

## 11. LTRIM() Function

**Definition:**

`LTRIM()` removes spaces from the beginning (left side) of a string.

**Syntax:**

```sql
LTRIM(string);
```

**Example:**

```sql
SELECT LTRIM('   MySQL');
```

**Output:**

| LTRIM('   MySQL') |
|---|
| MySQL |

## 12. RTRIM() Function

**Definition:**

`RTRIM()` removes spaces from the end (right side) of a string.

**Syntax:**

```sql
RTRIM(string);
```

**Example:**

```sql
SELECT RTRIM('MySQL   ');
```

**Output:**

| RTRIM('MySQL   ') |
|---|
| MySQL |

**Difference between TRIM(), LTRIM(), and RTRIM():**

| Function | Purpose |
|---|---|
| `TRIM()` | Removes leading and trailing spaces or specified characters. |
| `LTRIM()` | Removes leading spaces. |
| `RTRIM()` | Removes trailing spaces. |

## 13. LEFT() Function

**Definition:**

`LEFT()` returns a specified number of characters from the left side of a string.

**Syntax:**

```sql
LEFT(string, length);
```

**Example 1:**

```sql
SELECT LEFT('MySQL Database', 5);
```

**Output:**

| LEFT('MySQL Database', 5) |
|---|
| MySQL |

**Example 2:**

```sql
SELECT emp_name, LEFT(emp_name, 5) AS first_five_characters
FROM StringDemo;
```

**Expected Output:**

| emp_name | first_five_characters |
|---|---|
| Rahul Sharma | Rahul |
| Priya Reddy | Priya |
| Arjun Kumar | Arjun |
| Sneha Rao | Sneha |
| Kiran Kumar | Kiran |

## 14. RIGHT() Function

**Definition:**

`RIGHT()` returns a specified number of characters from the right side of a string.

**Syntax:**

```sql
RIGHT(string, length);
```

**Example:**

```sql
SELECT RIGHT('MySQL Database', 8);
```

**Output:**

| RIGHT('MySQL Database', 8) |
|---|
| Database |

## 15. SUBSTRING() Function

**Definition:**

`SUBSTRING()` extracts a portion of a string from a specified starting position.

It can optionally accept a length to specify the number of characters to extract.

**Syntax:**

```sql
SUBSTRING(string, position);
```

Or:

```sql
SUBSTRING(string, position, length);
```

**Important:** MySQL string positions start from 1, not 0.

**Example 1: Extract from a starting position**

```sql
SELECT SUBSTRING('MySQL Database', 7);
```

**Output:**

| SUBSTRING('MySQL Database', 7) |
|---|
| Database |

**Example 2: Extract a specified number of characters**

```sql
SELECT SUBSTRING('MySQL Database', 1, 5);
```

**Output:**

| SUBSTRING('MySQL Database', 1, 5) |
|---|
| MySQL |

**Example 3: Using a negative position**

```sql
SELECT SUBSTRING('MySQL', -3);
```

**Output:**

| SUBSTRING('MySQL', -3) |
|---|
| SQL |

A negative position counts from the end of the string.

**Example 4: Using FROM and FOR syntax**

```sql
SELECT SUBSTRING('MySQL Database' FROM 7 FOR 8);
```

**Output:**

| SUBSTRING('MySQL Database' FROM 7 FOR 8) |
|---|
| Database |

**Important:**

- `SUBSTR()` is a synonym for `SUBSTRING()`.
- `MID()` is also a synonym for `SUBSTRING()`.
- Position numbering starts at 1.
- A position of 0 returns an empty string.
- A negative position counts from the end.
- A length less than 1 returns an empty string.

## 16. SUBSTRING_INDEX() Function

**Definition:**

`SUBSTRING_INDEX()` returns a portion of a string based on the number of occurrences of a specified delimiter.

**Syntax:**

```sql
SUBSTRING_INDEX(string, delimiter, count);
```

**Example 1: Positive count**

```sql
SELECT SUBSTRING_INDEX('www.mysql.com', '.', 2);
```

**Output:**

| SUBSTRING_INDEX('www.mysql.com', '.', 2) |
|---|
| www.mysql |

**Explanation:**

- The delimiter is `.`.
- The positive count is `2`.
- MySQL returns everything before the second delimiter, counting from the left.

**Example 2: Negative count**

```sql
SELECT SUBSTRING_INDEX('www.mysql.com', '.', -2);
```

**Output:**

| SUBSTRING_INDEX('www.mysql.com', '.', -2) |
|---|
| mysql.com |

**Explanation:**

- A negative count starts counting from the right.
- MySQL returns the portion after the selected delimiter boundary.

**Example 3: Extract the email domain**

```sql
SELECT
    email,
    SUBSTRING_INDEX(email, '@', -1) AS email_domain
FROM StringDemo;
```

**Expected Output:**

| email | email_domain |
|---|---|
| rahul@gmail.com | gmail.com |
| priya@gmail.com | gmail.com |
| arjun@gmail.com | gmail.com |
| sneha@gmail.com | gmail.com |
| kiran@gmail.com | gmail.com |

## 17. INSTR() Function

**Definition:**

`INSTR()` returns the position of the first occurrence of a substring inside another string.

**Syntax:**

```sql
INSTR(string, substring);
```

**Example 1:**

```sql
SELECT INSTR('MySQL Database', 'Database');
```

**Output:**

| INSTR('MySQL Database', 'Database') |
|---:|
| 7 |

**Example 2:**

```sql
SELECT INSTR('MySQL', 'SQL');
```

**Output:**

| INSTR('MySQL', 'SQL') |
|---:|
| 3 |

**Important:**

- Position numbering starts at 1.
- If the substring is not found, the function returns 0.
- If an argument is `NULL`, the result is `NULL`.

## 18. LOCATE() Function

**Definition:**

`LOCATE()` returns the position of the first occurrence of a substring inside another string.

**Syntax:**

```sql
LOCATE(substring, string);
```

It also supports an optional starting position:

```sql
LOCATE(substring, string, start_position);
```

**Example 1:**

```sql
SELECT LOCATE('SQL', 'MySQL Database');
```

**Output:**

| LOCATE('SQL', 'MySQL Database') |
|---:|
| 3 |

**Example 2:**

```sql
SELECT LOCATE('a', 'banana', 3);
```

**Output:**

| LOCATE('a', 'banana', 3) |
|---:|
| 4 |

**Important:**

- `POSITION(substring IN string)` is a synonym for the two-argument form of `LOCATE()`.
- `INSTR(string, substring)` uses the reverse argument order compared with `LOCATE()`.
- If the substring is not found, the result is 0.

## 19. INSERT() String Function

**Definition:**

`INSERT()` replaces a specified portion of a string with another string.

This is a string function. Do not confuse it with the SQL `INSERT` statement used to add table records.

**Syntax:**

```sql
INSERT(original_string, position, length, replacement_string);
```

**Example 1:**

```sql
SELECT INSERT('Quadratic', 3, 4, 'What');
```

**Output:**

| INSERT('Quadratic', 3, 4, 'What') |
|---|
| QuWhattic |

**Explanation:**

- Original string: `Quadratic`
- Starting position: `3`
- Number of characters to replace: `4`
- Replacement string: `What`
- Final result: `QuWhattic`

**Example 2:**

```sql
SELECT INSERT('MySQL', 3, 2, 'XX');
```

**Output:**

| INSERT('MySQL', 3, 2, 'XX') |
|---|
| MyXXL |

## 20. REPLACE() Function

**Definition:**

`REPLACE()` replaces all occurrences of a specified substring with another substring.

**Syntax:**

```sql
REPLACE(original_string, old_string, new_string);
```

**Example 1:**

```sql
SELECT REPLACE('Hello World', 'World', 'MySQL');
```

**Output:**

| REPLACE('Hello World', 'World', 'MySQL') |
|---|
| Hello MySQL |

**Example 2:**

```sql
SELECT REPLACE('banana', 'a', 'o');
```

**Output:**

| REPLACE('banana', 'a', 'o') |
|---|
| bonono |

**Important:** `REPLACE()` performs a case-sensitive match when searching for the substring to replace.

## 21. REPEAT() Function

**Definition:**

`REPEAT()` repeats a string the specified number of times.

**Syntax:**

```sql
REPEAT(string, count);
```

**Example 1:**

```sql
SELECT REPEAT('MySQL', 3);
```

**Output:**

| REPEAT('MySQL', 3) |
|---|
| MySQLMySQLMySQL |

**Example 2:**

```sql
SELECT REPEAT('*', 5);
```

**Output:**

| REPEAT('*', 5) |
|---|
| ***** |

**Important:**

- If the count is less than 1, the result is an empty string.
- If an argument is `NULL`, the result is `NULL`.

## 22. REVERSE() Function

**Definition:**

`REVERSE()` reverses the order of characters in a string.

**Syntax:**

```sql
REVERSE(string);
```

**Example 1:**

```sql
SELECT REVERSE('MySQL');
```

**Output:**

| REVERSE('MySQL') |
|---|
| LQSyM |

**Example 2:**

```sql
SELECT emp_name, REVERSE(emp_name) AS reversed_name
FROM StringDemo;
```

**Expected Output:**

| emp_name | reversed_name |
|---|---|
| Rahul Sharma | amrahS luhaR |
| Priya Reddy | yddeR ayirP |
| Arjun Kumar | ramuK nujrA |
| Sneha Rao | oaR ahenS |
| Kiran Kumar | ramuK nariK |

## 23. LPAD() Function

**Definition:**

`LPAD()` adds characters to the left side of a string until it reaches the specified length.

**Syntax:**

```sql
LPAD(string, length, padding_string);
```

**Example 1:**

```sql
SELECT LPAD('MySQL', 8, '*');
```

**Output:**

| LPAD('MySQL', 8, '*') |
|---|
| ***MySQL |

**Example 2:**

```sql
SELECT LPAD('123', 6, '0');
```

**Output:**

| LPAD('123', 6, '0') |
|---|
| 000123 |

**Important:** If the original string is longer than the requested length, `LPAD()` truncates it to the requested length.

## 24. RPAD() Function

**Definition:**

`RPAD()` adds characters to the right side of a string until it reaches the specified length.

**Syntax:**

```sql
RPAD(string, length, padding_string);
```

**Example 1:**

```sql
SELECT RPAD('MySQL', 8, '*');
```

**Output:**

| RPAD('MySQL', 8, '*') |
|---|
| MySQL*** |

**Example 2:**

```sql
SELECT RPAD('123', 6, '0');
```

**Output:**

| RPAD('123', 6, '0') |
|---|
| 123000 |

**Important:** If the original string is longer than the requested length, `RPAD()` truncates it to the requested length.

## 25. SPACE() Function

**Definition:**

`SPACE()` returns a string containing the specified number of space characters.

**Syntax:**

```sql
SPACE(number);
```

**Example:**

```sql
SELECT CONCAT('Hello', SPACE(3), 'World') AS result;
```

**Output:**

| result |
|---|
| Hello   World |

There are three spaces between `Hello` and `World`.

## 26. STRCMP() Function

**Definition:**

`STRCMP()` compares two strings lexicographically and returns a numeric result.

**Syntax:**

```sql
STRCMP(string1, string2);
```

**Return Values:**

| Return Value | Meaning |
|---:|---|
| -1 | First string is smaller than the second string. |
| 0 | Both strings are equal. |
| 1 | First string is greater than the second string. |

**Example 1:**

```sql
SELECT STRCMP('Apple', 'Banana');
```

**Output:**

| STRCMP('Apple', 'Banana') |
|---:|
| -1 |

**Example 2:**

```sql
SELECT STRCMP('MySQL', 'MySQL');
```

**Output:**

| STRCMP('MySQL', 'MySQL') |
|---:|
| 0 |

**Example 3:**

```sql
SELECT STRCMP('Orange', 'Apple');
```

**Output:**

| STRCMP('Orange', 'Apple') |
|---:|
| 1 |

**Important:** String comparison behavior depends on the applicable character set and collation. Do not assume every string comparison is case-sensitive.

## 27. ASCII() Function

**Definition:**

`ASCII()` returns the numeric value of the leftmost character in a string.

**Syntax:**

```sql
ASCII(string);
```

**Example 1:**

```sql
SELECT ASCII('A');
```

**Output:**

| ASCII('A') |
|---:|
| 65 |

**Example 2:**

```sql
SELECT ASCII('a');
```

**Output:**

| ASCII('a') |
|---:|
| 97 |

**Example 3:**

```sql
SELECT ASCII('Hello');
```

**Output:**

| ASCII('Hello') |
|---:|
| 72 |

**Important:** `ASCII()` returns 0 for an empty string and `NULL` for a `NULL` argument. It is designed for 8-bit character values.

## 28. CHAR() Function

**Definition:**

`CHAR()` returns a string containing characters corresponding to the supplied integer character codes.

**Syntax:**

```sql
CHAR(number1, number2, ...);
```

**Example:**

```sql
SELECT CHAR(65, 66, 67);
```

**Output:**

| CHAR(65, 66, 67) |
|---|
| ABC |

**Important:** The interpretation of integer values depends on the character-set and binary-string behavior. For numeric character codes, use an appropriate character set when working with non-ASCII text.

## 29. ORD() Function

**Definition:**

`ORD()` returns a numeric code for the leftmost character of a string.

For a multibyte character, it calculates a value using the numeric values of its constituent bytes.

**Syntax:**

```sql
ORD(string);
```

**Example:**

```sql
SELECT ORD('A');
```

**Output:**

| ORD('A') |
|---:|
| 65 |

For a single-byte character, `ORD()` returns the same value as `ASCII()`.

## 30. BIT_LENGTH() Function

**Definition:**

`BIT_LENGTH()` returns the length of a string in bits.

**Syntax:**

```sql
BIT_LENGTH(string);
```

**Example:**

```sql
SELECT BIT_LENGTH('MySQL');
```

**Output:**

| BIT_LENGTH('MySQL') |
|---:|
| 40 |

**Explanation:**

- `MySQL` contains five ASCII characters.
- Each ASCII character occupies one byte.
- One byte contains eight bits.
- Total = 5 × 8 = 40 bits.

## 31. ELT() Function

**Definition:**

`ELT()` returns the string at a specified position from a list of strings.

**Syntax:**

```sql
ELT(position, string1, string2, string3, ...);
```

**Example 1:**

```sql
SELECT ELT(2, 'Java', 'Python', 'MySQL');
```

**Output:**

| ELT(2, 'Java', 'Python', 'MySQL') |
|---|
| Python |

**Example 2:**

```sql
SELECT ELT(3, 'Red', 'Green', 'Blue');
```

**Output:**

| ELT(3, 'Red', 'Green', 'Blue') |
|---|
| Blue |

**Important:** The position starts from 1. If the position is outside the available list or is `NULL`, the result is `NULL`.

## 32. FIELD() Function

**Definition:**

`FIELD()` returns the position of a specified value in a list of values.

**Syntax:**

```sql
FIELD(search_value, value1, value2, value3, ...);
```

**Example 1:**

```sql
SELECT FIELD('Python', 'Java', 'Python', 'MySQL');
```

**Output:**

| FIELD('Python', 'Java', 'Python', 'MySQL') |
|---:|
| 2 |

**Example 2:**

```sql
SELECT FIELD('C', 'Java', 'Python', 'MySQL');
```

**Output:**

| FIELD('C', 'Java', 'Python', 'MySQL') |
|---:|
| 0 |

**Important:**

- If the value is found, its position is returned.
- If the value is not found, 0 is returned.
- If any argument is `NULL`, the result is `NULL`.

## 33. FIND_IN_SET() Function

**Definition:**

`FIND_IN_SET()` searches for a string inside a comma-separated list and returns its position.

**Syntax:**

```sql
FIND_IN_SET(search_string, comma_separated_list);
```

**Example 1:**

```sql
SELECT FIND_IN_SET('Python', 'Java,Python,MySQL');
```

**Output:**

| FIND_IN_SET('Python', 'Java,Python,MySQL') |
|---:|
| 2 |

**Example 2:**

```sql
SELECT FIND_IN_SET('C', 'Java,Python,MySQL');
```

**Output:**

| FIND_IN_SET('C', 'Java,Python,MySQL') |
|---:|
| 0 |

**Important:** The search string must be a single value, not a comma-separated list. If the search string is empty, or the value is not found, the result is 0.

## 34. FORMAT() Function

**Definition:**

`FORMAT()` formats a number with the specified number of decimal places and returns the result as a string.

**Syntax:**

```sql
FORMAT(number, decimal_places);
```

An optional third argument specifies the locale.

**Example 1:**

```sql
SELECT FORMAT(12345.6789, 2);
```

**Output:**

| FORMAT(12345.6789, 2) |
|---|
| 12,345.68 |

**Example 2:**

```sql
SELECT FORMAT(1234567.5, 2, 'de_DE');
```

**Output:**

| FORMAT(1234567.5, 2, 'de_DE') |
|---|
| 1.234.567,50 |

**Important:** `FORMAT()` returns a formatted string, not a numeric value. It is listed with string functions in the MySQL reference.

## 35. HEX() Function

**Definition:**

`HEX()` returns the hexadecimal representation of a number or string.

**Syntax:**

```sql
HEX(value);
```

**Example 1: Numeric value**

```sql
SELECT HEX(255);
```

**Output:**

| HEX(255) |
|---|
| FF |

**Example 2: String value**

```sql
SELECT HEX('ABC');
```

**Output:**

| HEX('ABC') |
|---|
| 414243 |

The hexadecimal values represent the bytes of the string in its character set.

## 36. UNHEX() Function

**Definition:**

`UNHEX()` converts a hexadecimal string into its corresponding binary string.

**Syntax:**

```sql
UNHEX(hexadecimal_string);
```

**Example:**

```sql
SELECT UNHEX('414243');
```

**Output:**

| UNHEX('414243') |
|---|
| ABC |

**Important:** `UNHEX()` is the reverse operation of `HEX()` for suitable byte representations.

## 37. BIN() Function

**Definition:**

`BIN()` returns the binary representation of a number.

**Syntax:**

```sql
BIN(number);
```

**Example:**

```sql
SELECT BIN(12);
```

**Output:**

| BIN(12) |
|---|
| 1100 |

## 38. OCT() Function

**Definition:**

`OCT()` returns the octal representation of a number.

**Syntax:**

```sql
OCT(number);
```

**Example:**

```sql
SELECT OCT(12);
```

**Output:**

| OCT(12) |
|---|
| 14 |

## 39. CONV() Function

**Definition:**

`CONV()` converts a number from one number base to another.

**Syntax:**

```sql
CONV(number, from_base, to_base);
```

**Example 1: Decimal to Binary**

```sql
SELECT CONV(10, 10, 2);
```

**Output:**

| CONV(10, 10, 2) |
|---|
| 1010 |

**Example 2: Decimal to Hexadecimal**

```sql
SELECT CONV(255, 10, 16);
```

**Output:**

| CONV(255, 10, 16) |
|---|
| FF |

**Example 3: Binary to Decimal**

```sql
SELECT CONV('1010', 2, 10);
```

**Output:**

| CONV('1010', 2, 10) |
|---|
| 10 |

## 40. TO_BASE64() Function

**Definition:**

`TO_BASE64()` converts a string into Base64-encoded text.

**Syntax:**

```sql
TO_BASE64(string);
```

**Example:**

```sql
SELECT TO_BASE64('abc');
```

**Output:**

| TO_BASE64('abc') |
|---|
| YWJj |

## 41. FROM_BASE64() Function

**Definition:**

`FROM_BASE64()` decodes a Base64-encoded string and returns the original data.

**Syntax:**

```sql
FROM_BASE64(encoded_string);
```

**Example:**

```sql
SELECT FROM_BASE64('YWJj');
```

**Output:**

| FROM_BASE64('YWJj') |
|---|
| abc |

**Combined Example:**

```sql
SELECT
    TO_BASE64('abc') AS encoded_value,
    FROM_BASE64(TO_BASE64('abc')) AS decoded_value;
```

**Expected Output:**

| encoded_value | decoded_value |
|---|---|
| YWJj | abc |

**Important:** Base64 is an encoding method, not encryption. It does not protect confidential information.

## 42. QUOTE() Function

**Definition:**

`QUOTE()` returns a string enclosed in single quotation marks and escapes certain special characters so that the result can be used as a SQL string value.

**Syntax:**

```sql
QUOTE(string);
```

**Example 1:**

```sql
SELECT QUOTE('MySQL');
```

**Output:**

| QUOTE('MySQL') |
|---|
| 'MySQL' |

**Example 2:**

```sql
SELECT QUOTE("Don't");
```

The function returns a quoted and escaped representation of the supplied string.

**Important:** `QUOTE()` is not a replacement for parameterized queries or prepared statements when building SQL applications.

## 43. SOUNDEX() Function

**Definition:**

`SOUNDEX()` returns a phonetic representation of a string. It is used to find words that sound similar.

**Syntax:**

```sql
SOUNDEX(string);
```

**Example:**

```sql
SELECT SOUNDEX('Smith');
```

**Output:**

| SOUNDEX('Smith') |
|---|
| S530 |

**Example 2:**

```sql
SELECT
    SOUNDEX('Smith') AS first_sound,
    SOUNDEX('Smyth') AS second_sound;
```

**Expected Output:**

| first_sound | second_sound |
|---|---|
| S530 | S530 |

**Important:** SOUNDEX has limitations, especially with international names and languages. It should not be treated as a reliable general-purpose similarity algorithm.

## 44. MAKE_SET() Function

**Definition:**

`MAKE_SET()` returns a comma-separated string containing the values whose corresponding bits are set in a number.

**Syntax:**

```sql
MAKE_SET(bits, string1, string2, string3, ...);
```

**Example 1:**

```sql
SELECT MAKE_SET(1, 'Java', 'Python', 'MySQL');
```

**Output:**

| MAKE_SET(1, 'Java', 'Python', 'MySQL') |
|---|
| Java |

**Example 2:**

```sql
SELECT MAKE_SET(5, 'Java', 'Python', 'MySQL');
```

**Output:**

| MAKE_SET(5, 'Java', 'Python', 'MySQL') |
|---|
| Java,MySQL |

**Explanation:**

The binary representation of 5 is `101`.

- Bit 0 selects the first string: `Java`.
- Bit 1 is not set, so `Python` is not selected.
- Bit 2 is set, so `MySQL` is selected.

## 45. EXPORT_SET() Function

**Definition:**

`EXPORT_SET()` returns a string showing whether each selected bit is set or unset.

**Syntax:**

```sql
EXPORT_SET(bits, on_string, off_string);
```

Optional arguments:

```sql
EXPORT_SET(bits, on_string, off_string, separator, number_of_bits);
```

**Example:**

```sql
SELECT EXPORT_SET(5, 'Y', 'N', ',', 4);
```

**Output:**

| EXPORT_SET(5, 'Y', 'N', ',', 4) |
|---|
| Y,N,Y,N |

**Explanation:**

The binary representation of 5 is `0101`.

The function checks the bits from the least significant bit to the higher bits:

- Set bit → `Y`.
- Unset bit → `N`.

## 46. REGEXP_LIKE() Function

**Definition:**

`REGEXP_LIKE()` checks whether a string matches a specified regular expression pattern.

It returns `1` for a match and `0` for no match.

**Syntax:**

```sql
REGEXP_LIKE(expression, pattern);
```

An optional third argument specifies matching behavior.

**Example 1: Check whether a string contains digits**

```sql
SELECT REGEXP_LIKE('Basha123', '[0-9]+') AS result;
```

**Output:**

| result |
|---:|
| 1 |

**Example 2: Check whether a string contains only letters**

```sql
SELECT REGEXP_LIKE('Basha', '^[A-Za-z]+$') AS result;
```

**Output:**

| result |
|---:|
| 1 |

**Example 3: Check a string containing digits only**

```sql
SELECT REGEXP_LIKE('12345', '^[0-9]+$') AS result;
```

**Output:**

| result |
|---:|
| 1 |

## 47. REGEXP_INSTR() Function

**Definition:**

`REGEXP_INSTR()` returns the starting position of a substring that matches a regular expression.

**Syntax:**

```sql
REGEXP_INSTR(expression, pattern);
```

It also supports additional arguments to control the starting position, occurrence, and matching behavior.

**Example:**

```sql
SELECT REGEXP_INSTR('MySQL123', '[0-9]+');
```

**Output:**

| REGEXP_INSTR('MySQL123', '[0-9]+') |
|---:|
| 6 |

The first digit begins at position 6.

## 48. REGEXP_SUBSTR() Function

**Definition:**

`REGEXP_SUBSTR()` returns the substring that matches a regular expression.

**Syntax:**

```sql
REGEXP_SUBSTR(expression, pattern);
```

**Example:**

```sql
SELECT REGEXP_SUBSTR('Employee123', '[0-9]+');
```

**Output:**

| REGEXP_SUBSTR('Employee123', '[0-9]+') |
|---|
| 123 |

## 49. REGEXP_REPLACE() Function

**Definition:**

`REGEXP_REPLACE()` replaces portions of a string that match a regular expression with a specified replacement string.

**Syntax:**

```sql
REGEXP_REPLACE(expression, pattern, replacement);
```

**Example:**

```sql
SELECT REGEXP_REPLACE('Basha123', '[0-9]+', '');
```

**Output:**

| REGEXP_REPLACE('Basha123', '[0-9]+', '') |
|---|
| Basha |

**Explanation:**

- `[0-9]+` matches one or more digits.
- The replacement string is empty.
- The digits are removed from the result.

**Important:** MySQL 8.0 and 8.4 use ICU-based regular-expression support. Regular-expression matching can be controlled using optional match-type arguments.

## 50. LIKE and NOT LIKE Pattern Matching

`LIKE` and `NOT LIKE` are string comparison operators rather than ordinary function calls. They are included here because they are important for string searching.

### A. LIKE Operator

**Definition:**

`LIKE` checks whether a string matches a specified pattern.

**Wildcards:**

| Wildcard | Meaning |
|---|---|
| `%` | Matches zero or more characters. |
| `_` | Matches exactly one character. |

**Example 1: Names starting with R**

```sql
SELECT *
FROM StringDemo
WHERE emp_name LIKE 'R%';
```

**Expected Output:**

| emp_id | emp_name | city | email |
|---:|---|---|---|
| 1 | Rahul Sharma | Bangalore | rahul@gmail.com |

**Example 2: Names ending with a**

```sql
SELECT *
FROM StringDemo
WHERE emp_name LIKE '%a';
```

**Expected Output:**

| emp_id | emp_name | city | email |
|---:|---|---|---|
| 4 | Sneha Rao | Mumbai | sneha@gmail.com |

### B. NOT LIKE Operator

**Definition:**

`NOT LIKE` returns rows whose values do not match the specified pattern.

**Example:**

```sql
SELECT *
FROM StringDemo
WHERE emp_name NOT LIKE 'R%';
```

**Expected Output:**

| emp_id | emp_name | city | email |
|---:|---|---|---|
| 2 | Priya Reddy | Hyderabad | priya@gmail.com |
| 3 | Arjun Kumar | Chennai | arjun@gmail.com |
| 4 | Sneha Rao | Mumbai | sneha@gmail.com |
| 5 | Kiran Kumar | Bangalore | kiran@gmail.com |

**Important:** Whether `LIKE` is case-sensitive depends on the applicable collation. An explicit binary comparison or case-sensitive collation can change the result.

## 51. REGEXP and RLIKE Operators

`REGEXP` and `RLIKE` are operators that test whether a string matches a regular expression.

**Example:**

```sql
SELECT *
FROM StringDemo
WHERE emp_name REGEXP '^R';
```

**Expected Output:**

| emp_id | emp_name | city | email |
|---:|---|---|---|
| 1 | Rahul Sharma | Bangalore | rahul@gmail.com |

`RLIKE` is a synonym for `REGEXP`.

`NOT REGEXP` checks that a string does not match a regular expression.

## 52. LOAD_FILE() Function

**Definition:**

`LOAD_FILE()` reads a file from the MySQL server host and returns its contents as a string.

**Syntax:**

```sql
LOAD_FILE(file_name);
```

**Example:**

```sql
SELECT LOAD_FILE('/path/to/example.txt');
```

**Important Requirements:**

- The file must exist on the MySQL server host.
- An absolute file path must be supplied.
- The MySQL account must have the `FILE` privilege.
- The file must be readable by the MySQL server process.
- The file size must be below the applicable `max_allowed_packet` limit.
- The `secure_file_priv` configuration can restrict permitted file locations.

This function may return `NULL` if the file cannot be read or the requirements are not satisfied.

Use only files and server paths that you are authorized to access.

## 53. WEIGHT_STRING() Function

**Definition:**

`WEIGHT_STRING()` returns a binary string representing the comparison weight of a string.

It is mainly useful for understanding how MySQL compares strings according to character sets and collations.

**Syntax:**

```sql
WEIGHT_STRING(string);
```

**Example:**

```sql
SELECT HEX(WEIGHT_STRING('MySQL')) AS comparison_weight;
```

**Output:**

The exact hexadecimal output depends on the character set, collation, and MySQL version being used.

**Important:** `WEIGHT_STRING()` is an advanced function. It is primarily useful for collation and string-comparison analysis, not ordinary application string manipulation.

---

## 54. Complete MySQL String Function Reference List

The following table provides a consolidated reference of the string functions and operators documented in the MySQL 8.4 String Functions and Operators reference.

| No. | Function / Operator | Purpose |
|---:|---|---|
| 1 | `ASCII()` | Returns the numeric value of the leftmost character. |
| 2 | `BIN()` | Returns the binary representation of a number. |
| 3 | `BIT_LENGTH()` | Returns the number of bits in a string. |
| 4 | `CHAR()` | Returns characters corresponding to supplied integer values. |
| 5 | `CHAR_LENGTH()` | Returns the number of characters. |
| 6 | `CHARACTER_LENGTH()` | Synonym for `CHAR_LENGTH()`. |
| 7 | `CONCAT()` | Combines strings. |
| 8 | `CONCAT_WS()` | Combines strings using a separator. |
| 9 | `ELT()` | Returns a string at a specified position. |
| 10 | `EXPORT_SET()` | Converts set and unset bits into strings. |
| 11 | `FIELD()` | Returns the position of a value in a list. |
| 12 | `FIND_IN_SET()` | Finds a value in a comma-separated list. |
| 13 | `FORMAT()` | Formats a number as a string. |
| 14 | `FROM_BASE64()` | Decodes Base64 data. |
| 15 | `HEX()` | Returns a hexadecimal representation. |
| 16 | `INSERT()` | Replaces a specified portion of a string. |
| 17 | `INSTR()` | Finds the position of a substring. |
| 18 | `LCASE()` | Synonym for `LOWER()`. |
| 19 | `LEFT()` | Returns leftmost characters. |
| 20 | `LENGTH()` | Returns string length in bytes. |
| 21 | `LIKE` | Performs pattern matching. |
| 22 | `LOAD_FILE()` | Reads a server-side file. |
| 23 | `LOCATE()` | Finds the position of a substring. |
| 24 | `LOWER()` | Converts a string to lowercase. |
| 25 | `LPAD()` | Adds padding to the left. |
| 26 | `LTRIM()` | Removes leading spaces. |
| 27 | `MAKE_SET()` | Returns strings selected by set bits. |
| 28 | `MATCH() ... AGAINST()` | Performs full-text searching. |
| 29 | `MID()` | Synonym for `SUBSTRING()`. |
| 30 | `NOT LIKE` | Negates pattern matching. |
| 31 | `NOT REGEXP` | Negates regular-expression matching. |
| 32 | `OCT()` | Returns the octal representation of a number. |
| 33 | `OCTET_LENGTH()` | Synonym for `LENGTH()`. |
| 34 | `ORD()` | Returns the numeric code of the leftmost character. |
| 35 | `POSITION()` | Synonym for the two-argument `LOCATE()` form. |
| 36 | `QUOTE()` | Returns a quoted and escaped string representation. |
| 37 | `REGEXP` | Performs regular-expression matching. |
| 38 | `REGEXP_INSTR()` | Finds the position of a regular-expression match. |
| 39 | `REGEXP_LIKE()` | Tests regular-expression matching. |
| 40 | `REGEXP_REPLACE()` | Replaces regular-expression matches. |
| 41 | `REGEXP_SUBSTR()` | Extracts a regular-expression match. |
| 42 | `REPEAT()` | Repeats a string. |
| 43 | `REPLACE()` | Replaces occurrences of a substring. |
| 44 | `REVERSE()` | Reverses a string. |
| 45 | `RIGHT()` | Returns rightmost characters. |
| 46 | `RLIKE` | Synonym for `REGEXP`. |
| 47 | `RPAD()` | Adds padding to the right. |
| 48 | `RTRIM()` | Removes trailing spaces. |
| 49 | `SOUNDEX()` | Returns a phonetic representation. |
| 50 | `SOUNDS LIKE` | Performs phonetic comparison. |
| 51 | `SPACE()` | Returns a string containing spaces. |
| 52 | `STRCMP()` | Compares two strings. |
| 53 | `SUBSTR()` | Synonym for `SUBSTRING()`. |
| 54 | `SUBSTRING()` | Extracts a portion of a string. |
| 55 | `SUBSTRING_INDEX()` | Extracts a substring using a delimiter. |
| 56 | `TO_BASE64()` | Encodes a value using Base64. |
| 57 | `TRIM()` | Removes leading and trailing characters or spaces. |
| 58 | `UCASE()` | Synonym for `UPPER()`. |
| 59 | `UNHEX()` | Converts hexadecimal text into a binary string. |
| 60 | `UPPER()` | Converts a string to uppercase. |
| 61 | `WEIGHT_STRING()` | Returns a string's comparison-weight representation. |

**Classification note:**

- `LIKE`, `NOT LIKE`, `REGEXP`, `RLIKE`, `NOT REGEXP`, and `SOUNDS LIKE` are operators, not ordinary function calls.
- `MATCH() ... AGAINST()` is the full-text search construct and is explained in detail in the Full-Text Search topic.
- `FORMAT()` is included in the MySQL string-function reference even though it formats numeric input.
- `BIN()`, `HEX()`, `OCT()`, and `CONV()` are number-representation or conversion-related functions. They are included here for reference, but their related conversion behavior should also be understood in the relevant topics.

## 55. Important Differences to Remember

| Function | Difference |
|---|---|
| `LENGTH()` vs `CHAR_LENGTH()` | Bytes vs characters. |
| `UPPER()` vs `LOWER()` | Converts to uppercase vs lowercase. |
| `CONCAT()` vs `CONCAT_WS()` | Combines without a specified separator vs combines with a separator. |
| `TRIM()` vs `LTRIM()` vs `RTRIM()` | Removes both sides vs leading spaces vs trailing spaces. |
| `LEFT()` vs `RIGHT()` | Extracts from the beginning vs the end. |
| `SUBSTRING()` vs `SUBSTRING_INDEX()` | Extracts using position and length vs extracts using a delimiter and count. |
| `INSTR()` vs `LOCATE()` | Same basic search purpose but their first two arguments are reversed. |
| `INSERT()` function vs `INSERT` statement | Replaces part of a string vs inserts records into a table. |
| `REPLACE()` vs `INSERT()` | Replaces matching occurrences vs replaces a specified position and length. |
| `HEX()` vs `UNHEX()` | Converts to hexadecimal representation vs converts hexadecimal text into binary data. |
| `TO_BASE64()` vs `FROM_BASE64()` | Encodes vs decodes Base64 data. |
| `LIKE` vs `REGEXP` | Simple wildcard matching vs regular-expression matching. |
| `CHAR()` vs `ASCII()` | Produces characters from integer codes vs returns a numeric value for the leftmost character. |

## 56. Important Notes

1. String positions in MySQL generally start from 1.
2. `LENGTH()` returns bytes, whereas `CHAR_LENGTH()` returns characters.
3. Most string functions return `NULL` when a required argument is `NULL`; individual functions have their own rules.
4. `CONCAT()` returns `NULL` if any argument is `NULL`.
5. `CONCAT_WS()` skips `NULL` string arguments after its separator.
6. `SUBSTRING()` supports negative starting positions.
7. `LEFT()` and `RIGHT()` extract characters from the respective ends of a string.
8. `REPLACE()` performs a case-sensitive search for the substring being replaced.
9. The result of `UPPER()` and `LOWER()` depends on character-set support. These functions do not perform case conversion on binary strings in the same way as nonbinary text.
10. String comparison and pattern matching depend on character sets and collations.
11. `LIKE` uses `%` and `_` as wildcard characters.
12. Regular-expression functions in MySQL 8.0 and 8.4 use ICU-based regular-expression support.
13. `FORMAT()` returns a string, even though it accepts a numeric value.
14. `TO_BASE64()` is encoding, not encryption.
15. `LOAD_FILE()` reads files from the server host, not automatically from the computer running the MySQL client.
16. String-valued function results can be affected by the `max_allowed_packet` system variable.
17. When working with Unicode text, choose an appropriate character set such as `utf8mb4`.

## 57. Summary

- String Functions manipulate and process character strings.
- `UPPER()` converts text into uppercase.
- `LOWER()` converts text into lowercase.
- `CONCAT()` and `CONCAT_WS()` combine strings.
- `LENGTH()` and `CHAR_LENGTH()` calculate byte length and character length.
- `TRIM()`, `LTRIM()`, and `RTRIM()` remove unwanted spaces or characters.
- `LEFT()`, `RIGHT()`, and `SUBSTRING()` extract parts of strings.
- `INSTR()` and `LOCATE()` search for substrings.
- `INSERT()` and `REPLACE()` modify string values.
- `REPEAT()` repeats strings, and `REVERSE()` reverses strings.
- `LPAD()` and `RPAD()` add padding.
- MySQL also provides encoding, decoding, phonetic, comparison, and regular-expression functionality.
- String operators such as `LIKE` and `REGEXP` are important for searching and matching text.

