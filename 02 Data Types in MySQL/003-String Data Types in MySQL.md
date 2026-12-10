# String Data Types in MySQL

## 1. Introduction to String Data Types

String data types are used to store text, characters, symbols, and binary data in MySQL.

Examples:

- Student names
- Employee names
- Email addresses
- Phone numbers
- Addresses
- Descriptions
- Documents
- Images and files stored as binary data
- Fixed lists of permitted values

MySQL provides different string data types depending on whether the data is character-based or byte-based, and whether the length is fixed or variable.

## 2. Classification of String Data Types

MySQL string data types can be classified into the following groups.

### 2.1 Character String Types

These types store character data.

1. CHAR
2. VARCHAR
3. TINYTEXT
4. TEXT
5. MEDIUMTEXT
6. LONGTEXT
7. ENUM
8. SET

### 2.2 Binary String Types

These types store binary byte data rather than ordinary character strings.

1. BINARY
2. VARBINARY
3. TINYBLOB
4. BLOB
5. MEDIUMBLOB
6. LONGBLOB

### 2.3 Important Difference

| Character string | Binary string |
|---|---|
| Stores character data | Stores byte data |
| Uses a character set | Uses the binary character set |
| Uses a collation for comparison and sorting | Compares and sorts using byte values |
| Examples: CHAR, VARCHAR, TEXT | Examples: BINARY, VARBINARY, BLOB |

**Important:** Character string lengths are generally specified in characters, whereas binary string lengths are specified in bytes.

## 3. CHAR Data Type

### Definition

CHAR stands for Character.

It is a fixed-length character string data type used to store character values of a specified length.

### Syntax

```sql
CHAR(M)
```

Here:

- CHAR represents the data type.
- M represents the declared length.
- The permitted length is 0 to 255 characters.
- If M is omitted, the default length is 1.

### Example

```sql
CREATE TABLE students
(
    gender CHAR(1),
    country_code CHAR(3)
);
```

Insert records:

```sql
INSERT INTO students VALUES
('M', 'IND'),
('F', 'USA');
```

Retrieve records:

```sql
SELECT * FROM students;
```

**Output**

| gender | country_code |
|---|---|
| M | IND |
| F | USA |

### Important Characteristics of CHAR

1. CHAR is a fixed-length data type.
2. It can store up to 255 characters.
3. MySQL right-pads stored CHAR values with spaces to the declared length.
4. Trailing spaces are normally removed when CHAR values are retrieved.
5. CHAR is useful when values have a consistent length.
6. The declared length is measured in characters, not bytes.

### Example: CHAR with Fixed Length

```sql
CREATE TABLE char_demo
(
    name CHAR(10)
);

INSERT INTO char_demo VALUES ('Basha');

SELECT name, LENGTH(name), CHAR_LENGTH(name)
FROM char_demo;
```

The stored value is padded to the declared length internally. In normal retrieval, trailing spaces are removed from CHAR values.

**Expected result in the default SQL mode**

| name | LENGTH(name) | CHAR_LENGTH(name) |
|---|---:|---:|
| Basha | 5 | 5 |

### Where is CHAR Used?

- Gender codes
- Country codes
- Fixed-length identifiers
- Short status codes
- Other values whose lengths are consistent

## 4. VARCHAR Data Type

### Definition

VARCHAR stands for Variable Character.

It is a variable-length character string data type used to store values whose lengths can vary.

### Syntax

```sql
VARCHAR(M)
```

Here:

- VARCHAR represents the data type.
- M represents the maximum permitted length in characters.
- The declared length can range from 0 to 65,535, subject to row-size and character-set limitations.

### Example

```sql
CREATE TABLE employees
(
    employee_name VARCHAR(50),
    email VARCHAR(100),
    city VARCHAR(30)
);
```

Insert records:

```sql
INSERT INTO employees VALUES
('Basha', 'basha@gmail.com', 'Bangalore'),
('Ravi Kumar', 'ravi@gmail.com', 'Hyderabad');
```

Retrieve records:

```sql
SELECT * FROM employees;
```

**Output**

| employee_name | email | city |
|---|---|---|
| Basha | basha@gmail.com | Bangalore |
| Ravi Kumar | ravi@gmail.com | Hyderabad |

### Important Characteristics of VARCHAR

1. VARCHAR is a variable-length data type.
2. It stores character values up to the declared maximum length.
3. It does not pad values to the declared maximum length.
4. It normally retains trailing spaces.
5. Its length is measured in characters.
6. Its effective maximum size depends on the maximum row size and the character set.
7. MySQL uses a one-byte or two-byte length prefix to store the actual value length.

### Where is VARCHAR Used?

- Student names
- Employee names
- Email addresses
- Phone numbers
- City names
- Addresses
- Usernames
- Other variable-length text values

## 5. Difference Between CHAR and VARCHAR

| CHAR | VARCHAR |
|---|---|
| Fixed-length character string | Variable-length character string |
| Declared length is 0 to 255 | Declared length can be up to 65,535, subject to limitations |
| Right-pads stored values with spaces | Does not pad values to the declared maximum length |
| Trailing spaces are normally removed when retrieved | Trailing spaces are normally retained |
| Uses fixed declared length | Uses actual value length plus a length prefix |
| Suitable for consistently sized values | Suitable for values of varying lengths |

### Example

```sql
CREATE TABLE string_comparison
(
    fixed_value CHAR(10),
    variable_value VARCHAR(10)
);

INSERT INTO string_comparison VALUES
('Basha', 'Basha');

SELECT * FROM string_comparison;
```

Both columns display:

| fixed_value | variable_value |
|---|---|
| Basha | Basha |

The displayed result looks identical, but their storage and trailing-space behavior are different.

### When Should We Use CHAR and VARCHAR?

Use CHAR when the values have a consistent length.

Example:

```sql
country_code CHAR(3)
```

Use VARCHAR when the values have different lengths.

Example:

```sql
student_name VARCHAR(50)
```

## 6. BINARY Data Type

### Definition

BINARY is a fixed-length binary string data type.

It stores binary byte strings rather than ordinary character strings.

### Syntax

```sql
BINARY(M)
```

Here:

- M represents the length in bytes.
- If M is omitted, the default length is 1 byte.

### Example

```sql
CREATE TABLE binary_demo
(
    code BINARY(5)
);

INSERT INTO binary_demo VALUES ('ABC');

SELECT code, HEX(code), LENGTH(code)
FROM binary_demo;
```

**Expected output**

| code | HEX(code) | LENGTH(code) |
|---|---|---:|
| ABC | 4142430000 | 5 |

BINARY values are right-padded with zero bytes (`0x00`) to the declared length.

### Important Characteristics

1. BINARY is fixed-length.
2. Its length is measured in bytes.
3. It stores binary byte strings.
4. Values are padded with zero bytes when necessary.
5. Comparisons and sorting are based on byte values.

### Where is BINARY Used?

- Fixed-length binary codes
- Binary identifiers
- Certain cryptographic or application-specific binary values

## 7. VARBINARY Data Type

### Definition

VARBINARY is a variable-length binary string data type.

It stores binary byte strings without padding them to the maximum declared length.

### Syntax

```sql
VARBINARY(M)
```

Here M represents the maximum length in bytes.

### Example

```sql
CREATE TABLE varbinary_demo
(
    code VARBINARY(10)
);

INSERT INTO varbinary_demo VALUES ('ABC');

SELECT code, HEX(code), LENGTH(code)
FROM varbinary_demo;
```

**Output**

| code | HEX(code) | LENGTH(code) |
|---|---|---:|
| ABC | 414243 | 3 |

### Important Characteristics

1. VARBINARY is variable-length.
2. Its length is measured in bytes.
3. It does not pad values to the maximum declared length.
4. It uses binary byte comparison.
5. Its maximum declared length is subject to MySQL's row-size and other limitations.

## 8. Difference Between BINARY and VARBINARY

| BINARY | VARBINARY |
|---|---|
| Fixed-length binary string | Variable-length binary string |
| Length is measured in bytes | Length is measured in bytes |
| Pads values with zero bytes | Does not pad values to the maximum length |
| Default length is 1 byte | Length must be specified |
| Suitable for fixed-size binary values | Suitable for variable-size binary values |

## 9. TEXT Data Types

### Definition

TEXT data types are used to store large amounts of character data.

They are useful when the text value can be much larger than a typical CHAR or VARCHAR value.

MySQL provides four TEXT data types:

1. TINYTEXT
2. TEXT
3. MEDIUMTEXT
4. LONGTEXT

### 9.1 TINYTEXT

**Definition:** TINYTEXT is used to store relatively small text values.

Maximum size: 255 bytes.

```sql
CREATE TABLE tinytext_demo
(
    description TINYTEXT
);

INSERT INTO tinytext_demo
VALUES ('MySQL is a relational database management system.');

SELECT * FROM tinytext_demo;
```

### 9.2 TEXT

**Definition:** TEXT is used to store text values up to 65,535 bytes.

```sql
CREATE TABLE text_demo
(
    article TEXT
);

INSERT INTO text_demo
VALUES ('MySQL supports different data types and SQL operations.');

SELECT * FROM text_demo;
```

### 9.3 MEDIUMTEXT

**Definition:** MEDIUMTEXT is used to store larger text values.

Maximum size: 16,777,215 bytes.

```sql
CREATE TABLE mediumtext_demo
(
    document_content MEDIUMTEXT
);
```

### 9.4 LONGTEXT

**Definition:** LONGTEXT is used to store very large text values.

Maximum size: 4,294,967,295 bytes (4 GB).

```sql
CREATE TABLE longtext_demo
(
    book_content LONGTEXT
);
```

### TEXT Data Type Comparison

| Data type | Maximum size in bytes |
|---|---:|
| TINYTEXT | 255 bytes |
| TEXT | 65,535 bytes |
| MEDIUMTEXT | 16,777,215 bytes |
| LONGTEXT | 4,294,967,295 bytes |

**Important points:**

1. These types store character strings.
2. The effective number of characters depends on the character set.
3. Multibyte characters require more than one byte.
4. TEXT values use variable-length storage.
5. TEXT columns cannot have DEFAULT values in MySQL 8.4.
6. Indexes on TEXT columns require a prefix length.
7. Very large values can also be limited by packet size, memory, and other server constraints.

## 10. BLOB Data Types

### Definition

BLOB stands for Binary Large Object.

BLOB data types are used to store large amounts of binary data.

Examples:

- Images
- Audio files
- Video files
- PDF files
- Other binary documents

MySQL provides four BLOB data types:

1. TINYBLOB
2. BLOB
3. MEDIUMBLOB
4. LONGBLOB

### 10.1 TINYBLOB

Maximum size: 255 bytes.

```sql
CREATE TABLE tinyblob_demo
(
    file_data TINYBLOB
);
```

### 10.2 BLOB

Maximum size: 65,535 bytes.

```sql
CREATE TABLE blob_demo
(
    image_data BLOB
);
```

### 10.3 MEDIUMBLOB

Maximum size: 16,777,215 bytes.

```sql
CREATE TABLE mediumblob_demo
(
    audio_data MEDIUMBLOB
);
```

### 10.4 LONGBLOB

Maximum size: 4,294,967,295 bytes (4 GB).

```sql
CREATE TABLE longblob_demo
(
    video_data LONGBLOB
);
```

### BLOB Data Type Comparison

| Data type | Maximum size in bytes |
|---|---:|
| TINYBLOB | 255 bytes |
| BLOB | 65,535 bytes |
| MEDIUMBLOB | 16,777,215 bytes |
| LONGBLOB | 4,294,967,295 bytes |

### Important Characteristics of BLOB

1. BLOB stores binary byte strings.
2. It uses the binary character set and collation.
3. Comparisons and sorting are based on byte values.
4. BLOB values are variable-length.
5. Indexes on BLOB columns require a prefix length.
6. BLOB columns cannot have DEFAULT values in MySQL 8.4.
7. The practical maximum value may be limited by server and client packet settings.

## 11. Difference Between TEXT and BLOB

| TEXT | BLOB |
|---|---|
| Stores character strings | Stores binary byte strings |
| Uses a character set | Uses the binary character set |
| Uses a collation for comparison and sorting | Uses byte values for comparison and sorting |
| Length limits are based on bytes, with effective character capacity depending on character set | Length limits are based on bytes |
| Examples: articles and descriptions | Examples: images and files |

### TEXT Family and BLOB Family Comparison

| TEXT type | Corresponding BLOB type | Maximum size |
|---|---|---:|
| TINYTEXT | TINYBLOB | 255 bytes |
| TEXT | BLOB | 65,535 bytes |
| MEDIUMTEXT | MEDIUMBLOB | 16,777,215 bytes |
| LONGTEXT | LONGBLOB | 4,294,967,295 bytes |

## 12. ENUM Data Type

### Definition

ENUM stands for Enumeration.

It is a string data type that allows a column to store only one value from a predefined list of permitted values.

### Syntax

```sql
ENUM('value1', 'value2', 'value3')
```

### Example

```sql
CREATE TABLE employees_enum
(
    employee_id INT,
    employee_name VARCHAR(50),
    status ENUM('Active', 'Inactive', 'On Leave')
);
```

Insert records:

```sql
INSERT INTO employees_enum VALUES
(1, 'Basha', 'Active'),
(2, 'Ravi', 'Inactive'),
(3, 'Kiran', 'On Leave');
```

Retrieve records:

```sql
SELECT * FROM employees_enum;
```

**Output**

| employee_id | employee_name | status |
|---:|---|---|
| 1 | Basha | Active |
| 2 | Ravi | Inactive |
| 3 | Kiran | On Leave |

### Important Characteristics of ENUM

1. ENUM stores one value from a predefined list.
2. It cannot store multiple permitted values in one column.
3. MySQL represents ENUM values internally using numeric indexes.
4. The first permitted value has index 1.
5. The second permitted value has index 2, and so on.
6. ENUM can contain a maximum of 65,535 distinct elements.
7. ENUM can also allow NULL if the column definition permits it.
8. Invalid values can produce errors or special error-value behavior depending on SQL mode.

### Understanding ENUM Numeric Indexes

```sql
CREATE TABLE colors
(
    color ENUM('Red', 'Green', 'Blue')
);

INSERT INTO colors VALUES
('Red'),
('Green'),
('Blue');

SELECT color, color + 0 AS enum_index
FROM colors;
```

**Output**

| color | enum_index |
|---|---:|
| Red | 1 |
| Green | 2 |
| Blue | 3 |

The numeric values represent the ENUM indexes, not the original text values.

### Where is ENUM Used?

- Status values
- Fixed categories
- Predefined types
- Small lists of mutually exclusive options

**Design consideration:** ENUM is convenient for small, stable lists. If permitted values change frequently or need additional information, a separate reference table with a foreign key may be a better design.

## 13. SET Data Type

### Definition

SET is a string data type that allows a column to store zero or more values selected from a predefined list.

Unlike ENUM, SET can store multiple permitted values in one column.

### Syntax

```sql
SET('value1', 'value2', 'value3')
```

### Example

```sql
CREATE TABLE employees_set
(
    employee_id INT,
    employee_name VARCHAR(50),
    skills SET('Java', 'Python', 'MySQL', 'Angular')
);
```

Insert records:

```sql
INSERT INTO employees_set VALUES
(1, 'Basha', 'Java,MySQL'),
(2, 'Ravi', 'Python,Angular'),
(3, 'Kiran', 'Java,Python,MySQL');
```

Retrieve records:

```sql
SELECT * FROM employees_set;
```

**Output**

| employee_id | employee_name | skills |
|---:|---|---|
| 1 | Basha | Java,MySQL |
| 2 | Ravi | Python,Angular |
| 3 | Kiran | Java,Python,MySQL |

### Important Characteristics of SET

1. SET allows zero or more values from a predefined list.
2. It can store multiple permitted values in one column.
3. MySQL represents SET values internally using a bit-oriented numeric representation.
4. A SET column can have a maximum of 64 distinct members.
5. The displayed values follow the order in which members are defined, not necessarily the order supplied during insertion.
6. Duplicate members in an inserted list are not stored as repeated values.
7. Invalid values can cause errors or warnings depending on SQL mode.

### Example: SET Numeric Representation

```sql
CREATE TABLE set_demo
(
    skills SET('Java', 'Python', 'MySQL')
);

INSERT INTO set_demo VALUES
('Java'),
('Python'),
('Java,MySQL'),
('Java,Python,MySQL');
```

Retrieve the stored values and their numeric representation:

```sql
SELECT skills, skills + 0 AS set_value
FROM set_demo;
```

**Output**

| skills | set_value |
|---|---:|
| Java | 1 |
| Python | 2 |
| Java,MySQL | 5 |
| Java,Python,MySQL | 7 |

The first member represents bit 1, the second member bit 2, and the third member bit 4. Combinations are represented by adding the corresponding bit values.

### Where is SET Used?

- Multiple selected categories
- Multiple permitted tags
- Small predefined collections of options

**Design consideration:** SET is useful for a small, fixed collection. For frequently changing or relational data, a separate child table and a many-to-many relationship are generally more flexible.

## 14. Difference Between ENUM and SET

| ENUM | SET |
|---|---|
| Stores one value from a predefined list | Stores zero or more values from a predefined list |
| Only one member can be selected | Multiple members can be selected |
| Maximum 65,535 members | Maximum 64 members |
| Internally represented by numeric indexes | Internally represented using bit values |
| Example: employment status | Example: employee skills |

## 15. Character Set in MySQL

### Definition

A character set is a collection of characters that a computer system can represent and encode.

It determines how characters are represented as bytes.

Examples of characters:

- A, B, C
- 1, 2, 3
- @, #, $
- Indian-language characters
- Chinese characters
- Emoji

### Common Character Sets

| Character set | Description |
|---|---|
| ascii | Supports ASCII characters |
| latin1 | Supports Western European characters |
| utf8mb3 | Supports up to three-byte UTF-8 characters |
| utf8mb4 | Supports one- to four-byte UTF-8 characters |

### Why Do We Need Character Sets?

Different languages and symbols require different character representations.

For example, a database storing only English text may need fewer character representations than a database storing English, Telugu, Hindi, Chinese, and emoji.

The character set determines which characters can be represented and how they are encoded.

### Checking the Server Character Set

```sql
SHOW VARIABLES LIKE 'character_set%';
```

### Checking the Database Character Set

```sql
SELECT
    SCHEMA_NAME,
    DEFAULT_CHARACTER_SET_NAME,
    DEFAULT_COLLATION_NAME
FROM INFORMATION_SCHEMA.SCHEMATA;
```

### Creating a Database with utf8mb4

```sql
CREATE DATABASE company_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_0900_ai_ci;
```

### Creating a Table with utf8mb4

```sql
CREATE TABLE students_charset
(
    student_name VARCHAR(100)
)
CHARACTER SET utf8mb4
COLLATE utf8mb4_0900_ai_ci;
```

**Important:** In MySQL 8.4, utf8mb4 is the recommended default character set for general Unicode support. The name `utf8` is a deprecated alias for `utf8mb3`; use `utf8mb4` when full UTF-8 support is required.

## 16. Collation in MySQL

### Definition

Collation is a set of rules used to compare and sort character strings.

It determines how string comparisons behave, including aspects such as:

- Case sensitivity
- Accent sensitivity
- Sorting order
- Character comparison rules

### Common Collation Suffixes

| Suffix | Meaning |
|---|---|
| `_ci` | Case-insensitive |
| `_cs` | Case-sensitive |
| `_ai` | Accent-insensitive |
| `_as` | Accent-sensitive |
| `_bin` | Binary collation |

The actual availability and behavior of a collation depend on the character set and collation implementation.

### Example: Case-Insensitive Comparison

```sql
CREATE TABLE collation_demo
(
    name VARCHAR(30)
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_0900_ai_ci
);

INSERT INTO collation_demo VALUES
('Basha'),
('Ravi'),
('Kiran');

SELECT * FROM collation_demo
WHERE name = 'BASHA';
```

A case-insensitive collation allows the comparison to match `Basha` with `BASHA`.

### Example: Case-Sensitive Comparison

```sql
CREATE TABLE case_sensitive_demo
(
    name VARCHAR(30)
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_0900_as_cs
);

INSERT INTO case_sensitive_demo VALUES
('Basha'),
('Ravi');

SELECT * FROM case_sensitive_demo
WHERE name = 'BASHA';
```

With this case-sensitive collation, `BASHA` does not match `Basha`.

### Checking Available Collations

```sql
SHOW COLLATION;
```

### Checking a Particular Character Set

```sql
SHOW CHARACTER SET;
```

### Difference Between Character Set and Collation

| Character set | Collation |
|---|---|
| Defines the characters that can be represented | Defines how character strings are compared and sorted |
| Controls character encoding | Controls comparison and sorting rules |
| Example: utf8mb4 | Example: utf8mb4_0900_ai_ci |

## 17. Character Length and Byte Length

A character and a byte are not always the same.

A character may require one or more bytes depending on the character set.

### LENGTH()

Returns the length of a string in bytes.

### CHAR_LENGTH()

Returns the length of a string in characters.

### Example

```sql
SELECT
    'Basha' AS name,
    LENGTH('Basha') AS byte_length,
    CHAR_LENGTH('Basha') AS character_length;
```

**Output**

| name | byte_length | character_length |
|---|---:|---:|
| Basha | 5 | 5 |

For this English string, each character uses one byte in the usual UTF-8 representation.

### Example with a Multibyte Character

```sql
SELECT
    '€' AS symbol,
    LENGTH('€') AS byte_length,
    CHAR_LENGTH('€') AS character_length;
```

**Output**

| symbol | byte_length | character_length |
|---|---:|---:|
| € | 3 | 1 |

The euro symbol uses three bytes in UTF-8 but represents one character.

**Important:** `LENGTH()` and `CHAR_LENGTH()` answer different questions. Do not confuse bytes with characters.

## 18. Important String Type Aliases and Related Syntax

MySQL supports several alternative names and compatibility forms.

| Name | Meaning |
|---|---|
| CHARACTER | Synonym for CHAR |
| CHARACTER VARYING | Synonym for VARCHAR |
| NATIONAL CHAR | Uses the national character set |
| NCHAR | Short form of NATIONAL CHAR |
| NATIONAL VARCHAR | National character-set form of VARCHAR |
| NVARCHAR | Short form of NATIONAL VARCHAR |
| CHAR BYTE | Compatibility alias for BINARY |
| CHARSET | Synonym for CHARACTER SET |
| LONG | Compatibility form mapped to MEDIUMTEXT |
| LONG VARCHAR | Compatibility form mapped to MEDIUMTEXT |

Some older character-set attributes, including `ASCII` and `UNICODE`, are deprecated. Prefer explicit `CHARACTER SET` declarations.

## 19. Important Differences Between Character and Binary Types

| CHAR | BINARY |
|---|---|
| Fixed-length character string | Fixed-length byte string |
| Length in characters | Length in bytes |
| Uses a character set and collation | Uses binary character set and collation |
| Pads with spaces | Pads with zero bytes |

| VARCHAR | VARBINARY |
|---|---|
| Variable-length character string | Variable-length byte string |
| Length in characters | Length in bytes |
| Uses a character set and collation | Uses binary character set and collation |
| Does not pad to maximum length | Does not pad to maximum length |

| TEXT | BLOB |
|---|---|
| Stores large character strings | Stores large binary strings |
| Uses a character set and collation | Uses binary character set and collation |
| Example: article content | Example: image data |

## 20. Practical Example Using String Data Types

Create a database:

```sql
CREATE DATABASE string_practice;
```

Select the database:

```sql
USE string_practice;
```

Create a table:

```sql
CREATE TABLE employee_details
(
    employee_id INT,
    employee_name VARCHAR(50),
    gender CHAR(1),
    country_code CHAR(3),
    email VARCHAR(100),
    employee_status ENUM('Active', 'Inactive'),
    skills SET('Java', 'Python', 'MySQL', 'Angular'),
    description TEXT
);
```

Insert records:

```sql
INSERT INTO employee_details VALUES
(
    101,
    'Basha',
    'M',
    'IND',
    'basha@gmail.com',
    'Active',
    'Java,MySQL',
    'Java Full Stack Developer'
),
(
    102,
    'Ravi',
    'M',
    'IND',
    'ravi@gmail.com',
    'Inactive',
    'Python,Angular',
    'Python Developer'
);
```

Retrieve all records:

```sql
SELECT * FROM employee_details;
```

**Output**

| employee_id | employee_name | gender | country_code | email | employee_status | skills | description |
|---:|---|---|---|---|---|---|---|
| 101 | Basha | M | IND | basha@gmail.com | Active | Java,MySQL | Java Full Stack Developer |
| 102 | Ravi | M | IND | ravi@gmail.com | Inactive | Python,Angular | Python Developer |

This example demonstrates how different string data types can be used together in one table.

## 21. Important Points to Remember

1. CHAR is fixed-length character data.
2. VARCHAR is variable-length character data.
3. BINARY is fixed-length binary data.
4. VARBINARY is variable-length binary data.
5. TEXT stores large character strings.
6. BLOB stores large binary strings.
7. ENUM allows one predefined value.
8. SET allows zero or more predefined values.
9. Character string lengths are specified in characters.
10. Binary string lengths are specified in bytes.
11. TEXT and BLOB families have four size categories.
12. Character sets determine character encoding.
13. Collations determine string comparison and sorting rules.
14. utf8mb4 supports full Unicode, including four-byte characters.
15. LENGTH() returns bytes.
16. CHAR_LENGTH() returns characters.
17. TEXT and BLOB columns cannot have DEFAULT values in MySQL 8.4.
18. ENUM and SET are internally represented numerically.
19. BINARY and VARBINARY are different from CHAR and VARCHAR with a `_bin` collation.
20. Select data types according to the actual nature and size of the data.

## 22. Interview Questions

1. What are string data types in MySQL?
2. How are string data types classified?
3. What is the difference between CHAR and VARCHAR?
4. What is the maximum length of CHAR?
5. What is the maximum declared length of VARCHAR?
6. What is the difference between fixed-length and variable-length data types?
7. What is BINARY?
8. What is VARBINARY?
9. What is the difference between BINARY and VARBINARY?
10. What is TEXT?
11. What are the four TEXT data types?
12. What is the difference between TEXT and BLOB?
13. What are the four BLOB data types?
14. What is the maximum size of MEDIUMTEXT?
15. What is the maximum size of LONGBLOB?
16. What is ENUM?
17. What is SET?
18. What is the difference between ENUM and SET?
19. How many members can an ENUM contain?
20. How many members can a SET contain?
21. What is a character set?
22. What is collation?
23. What is the difference between a character set and a collation?
24. What is utf8mb4?
25. What is the difference between utf8mb3 and utf8mb4?
26. What is a case-insensitive collation?
27. What is a case-sensitive collation?
28. What is a binary collation?
29. What is the difference between LENGTH() and CHAR_LENGTH()?
30. Why can the byte length of a string differ from its character length?
31. Can a TEXT column have a DEFAULT value in MySQL 8.4?
32. Why do BLOB and TEXT indexes require prefix lengths?
33. What happens when a CHAR value is stored with fewer characters than its declared length?
34. Does VARCHAR remove trailing spaces?
35. What is the difference between a binary string and a nonbinary string?

## 23. Practice Questions

1. Create a table with CHAR and VARCHAR columns.
2. Insert values into both columns and compare their behavior.
3. Create a table using BINARY and VARBINARY.
4. Compare the byte lengths of BINARY and VARBINARY values.
5. Create a table with all four TEXT types.
6. Create a table with all four BLOB types.
7. Create a table using ENUM for employee status.
8. Insert permitted and invalid ENUM values and observe the behavior under strict and non-strict SQL modes.
9. Create a table using SET for employee skills.
10. Insert one skill and multiple skills into a SET column.
11. Display the numeric representation of ENUM values.
12. Display the numeric representation of SET values.
13. Create a table using utf8mb4.
14. Create a case-insensitive collation example.
15. Create a case-sensitive collation example.
16. Compare LENGTH() and CHAR_LENGTH() for English and multibyte characters.
17. Identify appropriate string data types for names, email addresses, descriptions, images, and documents.

## 24. Revision Diagram

```text
STRING DATA TYPES
       |
       |-------------------------------|
       |                               |
 CHARACTER STRINGS                BINARY STRINGS
       |                               |
       |                               |
   CHAR                            BINARY
   VARCHAR                         VARBINARY
   TINYTEXT                        TINYBLOB
   TEXT                            BLOB
   MEDIUMTEXT                      MEDIUMBLOB
   LONGTEXT                        LONGBLOB
   ENUM
   SET
```

```text
CHARACTER SET
      |
      |-- Defines character encoding
      |
      |-- Example: utf8mb4

COLLATION
      |
      |-- Defines comparison and sorting rules
      |
      |-- Example: utf8mb4_0900_ai_ci
```

## 25. Official MySQL References

1. String Data Type Syntax:
   https://dev.mysql.com/doc/refman/8.4/en/string-type-syntax.html

2. CHAR and VARCHAR Types:
   https://dev.mysql.com/doc/refman/8.4/en/char.html

3. BINARY and VARBINARY Types:
   https://dev.mysql.com/doc/refman/8.4/en/binary-varbinary.html

4. BLOB and TEXT Types:
   https://dev.mysql.com/doc/refman/8.4/en/blob.html

5. ENUM Type:
   https://dev.mysql.com/doc/refman/8.4/en/enum.html

6. SET Type:
   https://dev.mysql.com/doc/refman/8.4/en/set.html

7. Character Sets and Collations:
   https://dev.mysql.com/doc/refman/8.4/en/charset.html

8. Column Character Set and Collation:
   https://dev.mysql.com/doc/refman/8.4/en/charset-column.html

---

**End of File 03 – String Data Types in MySQL**
