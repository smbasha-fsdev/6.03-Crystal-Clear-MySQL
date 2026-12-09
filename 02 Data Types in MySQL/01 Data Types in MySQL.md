# Data Types in MySQL

## 1. What are Data Types in MySQL?

A **data type** specifies the kind of data that can be stored in a column of a database table.

Whenever we create a table in MySQL, we must define the columns and their corresponding data types.

For example:

```sql
CREATE TABLE student
(
    Id INT,
    Name VARCHAR(50),
    DateOfBirth DATE,
    Marks DECIMAL(5,2)
);
```

Here:

- `Id` stores integer values.
- `Name` stores character/string values.
- `DateOfBirth` stores date values.
- `Marks` stores exact numeric values, including fractional values.

Therefore:

> A data type defines the kind of values a column can store and determines how MySQL handles those values.

---

## 2. Why Do We Need Data Types?

Data types are important because they help MySQL understand:

1. What kind of information a column should store.
2. What values are permitted in a column.
3. How values are represented and stored.
4. How much storage space may be required.
5. How values can be compared, calculated and processed.

### Example

Consider an employee table:

```sql
CREATE TABLE employee
(
    EmployeeId INT,
    EmployeeName VARCHAR(50),
    Salary DECIMAL(10,2),
    JoiningDate DATE,
    LoginTime TIME
);
```

Each column has a suitable data type.

| Column | Data Type | Purpose |
|---|---|---|
| EmployeeId | INT | Integer identifier |
| EmployeeName | VARCHAR(50) | Employee name |
| Salary | DECIMAL(10,2) | Exact decimal amount |
| JoiningDate | DATE | Date information |
| LoginTime | TIME | Time information |

If we choose inappropriate data types, we may encounter problems with storage, accuracy, validation and data processing.

---

## 3. Complete Classification of MySQL Data Types

MySQL data types are broadly organized into the following five categories:

```text
                         MYSQL DATA TYPES
                                |
          +---------------------+---------------------+
          |                     |                     |
       NUMERIC               STRING              DATE AND TIME
          |                     |                     |
     Integer Types        Character Types        DATE
     Fixed-Point Types    Binary String Types     TIME
     Floating-Point       TEXT Types               DATETIME
     BIT                  BLOB Types               TIMESTAMP
                          ENUM                     YEAR
                          SET
          |
          +---------------------+
          |                     |
       SPATIAL                JSON
       DATA TYPES             DATA TYPE
```

The five major categories are:

1. Numeric Data Types
2. String Data Types
3. Date and Time Data Types
4. Spatial Data Types
5. JSON Data Type

We will study every category and its individual data types in detail.

---

## 4. Numeric Data Types

**Numeric data types** are used to store numerical values.

MySQL numeric types are classified into the following groups:

### A. Integer Types

Integer types store whole-number values.

MySQL provides five main integer types:

| Data Type | Description |
|---|---|
| TINYINT | Very small integer |
| SMALLINT | Small integer |
| MEDIUMINT | Medium-sized integer |
| INT / INTEGER | Standard integer |
| BIGINT | Large integer |

Examples of integer values:

```text
10
25
100
500
-200
```

These types support signed and unsigned forms.

Example:

```sql
Age INT;

ProductQuantity SMALLINT;

Population BIGINT;
```

We will study their storage requirements, ranges, signed and unsigned values, and practical usage separately.

### B. Fixed-Point Types

Fixed-point types store exact numeric values.

MySQL provides:

- `DECIMAL`
- `NUMERIC`

`NUMERIC` is a synonym for `DECIMAL` in MySQL.

Example:

```sql
Salary DECIMAL(10,2);
```

Values:

```text
25000.50
5000.75
125.25
```

These types are particularly useful for monetary values and calculations where exact decimal representation is important.

### C. Floating-Point Types

Floating-point types store approximate numeric values.

MySQL provides:

- `FLOAT`
- `DOUBLE`

Examples:

```sql
Temperature FLOAT;

ScientificValue DOUBLE;
```

They are useful for values where approximate numerical representation is acceptable.

**Important:** Floating-point values are not always exact. For applications requiring exact decimal values, consider `DECIMAL`.

### D. BIT Data Type

`BIT` is used to store bit values.

Example:

```sql
CREATE TABLE user_settings
(
    IsActive BIT(1),
    Permissions BIT(8)
);
```

A `BIT` column can represent binary values.

We will study its syntax, permitted length, storage and operations separately.

---

## 5. String Data Types

String data types are used to store character data and binary string data.

MySQL provides several string data types.

### A. CHAR

`CHAR` stores fixed-length character strings.

Example:

```sql
Gender CHAR(10);
```

### B. VARCHAR

`VARCHAR` stores variable-length character strings.

Example:

```sql
EmployeeName VARCHAR(100);
```

### C. BINARY

`BINARY` stores fixed-length binary strings.

Example:

```sql
Code BINARY(8);
```

### D. VARBINARY

`VARBINARY` stores variable-length binary strings.

Example:

```sql
FileCode VARBINARY(100);
```

### E. TEXT Family

The TEXT family is used to store large amounts of character data.

MySQL provides four TEXT types:

| Data Type | Description |
|---|---|
| TINYTEXT | Very small text |
| TEXT | Text |
| MEDIUMTEXT | Medium-sized text |
| LONGTEXT | Very large text |

Example:

```sql
Description TEXT;

ArticleContent LONGTEXT;
```

### F. BLOB Family

BLOB stands for **Binary Large Object**.

BLOB types are used to store large binary data.

MySQL provides four BLOB types:

| Data Type | Description |
|---|---|
| TINYBLOB | Very small binary data |
| BLOB | Binary data |
| MEDIUMBLOB | Medium-sized binary data |
| LONGBLOB | Very large binary data |

Example:

```sql
DocumentData BLOB;

ImageData LONGBLOB;
```

### G. ENUM

`ENUM` is used when a column should accept one value from a predefined list of values.

Example:

```sql
CREATE TABLE employee_status
(
    Status ENUM('Active', 'Inactive', 'On Leave')
);
```

A row can contain one of the listed values.

### H. SET

`SET` is used when a column can contain zero or more values selected from a predefined list.

Example:

```sql
CREATE TABLE employee_skills
(
    Skills SET('Java', 'Python', 'MySQL', 'Angular')
);
```

A row can contain multiple permitted values.

---

## 6. Date and Time Data Types

Date and time data types are used to store date-related and time-related information.

MySQL provides five main temporal data types:

| Data Type | Purpose |
|---|---|
| DATE | Stores date only |
| TIME | Stores time or time interval |
| DATETIME | Stores date and time |
| TIMESTAMP | Stores date and time with time-zone conversion behavior |
| YEAR | Stores year values |

### A. DATE

Stores date information.

Example:

```sql
DateOfBirth DATE;
```

Standard display format:

```text
YYYY-MM-DD
```

Example:

```text
2000-05-29
```

### B. TIME

Stores time values and can also represent time intervals.

Example:

```sql
LoginTime TIME;
```

Example value:

```text
10:30:45
```

### C. DATETIME

Stores both date and time.

Example:

```sql
JoiningDateTime DATETIME;
```

Example value:

```text
2026-12-09 10:30:45
```

### D. TIMESTAMP

Stores date and time values using UTC-based internal representation, with conversion according to the session time zone when reading and writing values.

Example:

```sql
CreatedAt TIMESTAMP;
```

### E. YEAR

Stores year values.

Example:

```sql
BirthYear YEAR;
```

Example value:

```text
2000
```

**Important:** `TIME`, `DATETIME` and `TIMESTAMP` can support fractional seconds precision up to six digits.

We will compare all five types, their ranges, formats, storage and behavior in detail.

---

## 7. JSON Data Type

JSON stands for **JavaScript Object Notation**.

MySQL provides a native `JSON` data type to store JSON documents.

JSON data can contain:

- Objects
- Arrays
- Strings
- Numbers
- Boolean values
- Null values

### Example: JSON Object

```json
{
    "id": 101,
    "name": "Basha",
    "course": "Java",
    "active": true
}
```

### Creating a Table with JSON

```sql
CREATE TABLE student_details
(
    Id INT,
    StudentInfo JSON
);
```

### Inserting JSON Data

```sql
INSERT INTO student_details
VALUES
(
    101,
    '{"name":"Basha","course":"Java","active":true}'
);
```

MySQL validates JSON documents stored in a JSON column and provides functions and operators to work with their contents.

We will study JSON creation, insertion, extraction, modification, searching and JSON functions separately.

---

## 8. Spatial Data Types

Spatial data types are used to store geometric and geographic information.

They are useful in applications involving:

- Maps
- Locations
- GPS information
- Routes
- Geographic boundaries
- Spatial calculations

MySQL provides the following spatial data types:

| Data Type | Description |
|---|---|
| GEOMETRY | General geometry value |
| POINT | A single point |
| LINESTRING | A sequence of connected points |
| POLYGON | A polygonal area |
| MULTIPOINT | Multiple points |
| MULTILINESTRING | Multiple line strings |
| MULTIPOLYGON | Multiple polygons |
| GEOMETRYCOLLECTION | Collection of geometry values |

### Examples

A `POINT` can represent a location:

```text
POINT(77.5946 12.9716)
```

A `LINESTRING` can represent a route made up of connected points.

A `POLYGON` can represent an enclosed geographical area.

We will study spatial data types, geometry formats, spatial functions and spatial indexes separately.

---

## 9. Important Concepts Related to Data Types

Apart from learning individual data types, we must understand the following concepts.

### A. Signed and Unsigned

Integer types can be defined as signed or unsigned.

**Signed:**

Allows negative values, zero and positive values.

Example:

```sql
Age INT;
```

**Unsigned:**

Allows zero and positive values only.

Example:

```sql
ProductQuantity INT UNSIGNED;
```

### B. Storage Requirements

Different data types require different amounts of storage.

For example:

- `TINYINT` uses 1 byte.
- `SMALLINT` uses 2 bytes.
- `MEDIUMINT` uses 3 bytes.
- `INT` uses 4 bytes.
- `BIGINT` uses 8 bytes.

Other data types have their own storage requirements, which we will examine separately.

### C. Character Sets and Collations

Character sets determine how character data is encoded.

Collations determine how character strings are compared and sorted.

These concepts are particularly important when working with `CHAR`, `VARCHAR` and TEXT data types.

### D. NULL and NOT NULL

`NULL` represents the absence of a value or an unknown value.

`NOT NULL` specifies that a column must not contain `NULL`.

Example:

```sql
CREATE TABLE employee
(
    Id INT NOT NULL,
    Name VARCHAR(50) NULL
);
```

**Important:** `NULL` is not a data type. It is a value state that can be permitted or restricted by column definitions.

### E. Default Values

A default value is automatically used when an INSERT statement does not provide a value for a column, subject to the column definition and SQL mode.

Example:

```sql
CREATE TABLE employee
(
    Id INT,
    Status VARCHAR(20) DEFAULT 'Active'
);
```

### F. Choosing the Correct Data Type

We should choose a data type based on:

1. The kind of information being stored.
2. The permitted range of values.
3. Required precision and accuracy.
4. Storage requirements.
5. Expected operations and comparisons.

Example:

| Information | Suitable Data Type |
|---|---|
| Age | INT |
| Employee Name | VARCHAR |
| Salary | DECIMAL |
| Date of Birth | DATE |
| Login Time | TIME |
| Profile Information | JSON |
| Geographic Location | POINT |

---

## 10. Difference Between MySQL Data Type Categories

| Category | Purpose | Examples |
|---|---|---|
| Numeric | Store numbers | INT, DECIMAL, FLOAT |
| String | Store characters and binary data | CHAR, VARCHAR, BLOB |
| Date and Time | Store temporal values | DATE, TIME, DATETIME |
| JSON | Store JSON documents | JSON |
| Spatial | Store geometric information | POINT, POLYGON |

---

## 11. Practical Example Using Different Data Types

Let's create an employee table using different MySQL data type categories.

### Program

```sql
CREATE TABLE employee
(
    EmployeeId INT,
    EmployeeName VARCHAR(50),
    Salary DECIMAL(10,2),
    JoiningDate DATE,
    LoginTime TIME,
    Profile JSON,
    Location POINT
);
```

### Explanation

| Column | Data Type | Purpose |
|---|---|---|
| EmployeeId | INT | Employee identifier |
| EmployeeName | VARCHAR(50) | Employee name |
| Salary | DECIMAL(10,2) | Exact salary amount |
| JoiningDate | DATE | Joining date |
| LoginTime | TIME | Login time |
| Profile | JSON | JSON information |
| Location | POINT | Spatial location |

### Check the Table Structure

```sql
DESC employee;
```

This displays the structure of the employee table, including its column names, data types, NULL settings, keys and default values.

---

## 12. Important Interview Questions

### Q1. What is a data type in MySQL?

A data type specifies the kind of values that can be stored in a table column.

### Q2. How many major categories of data types does MySQL provide?

MySQL's data types are broadly organized into five categories:

1. Numeric
2. String
3. Date and Time
4. Spatial
5. JSON

### Q3. What are the integer data types in MySQL?

`TINYINT`, `SMALLINT`, `MEDIUMINT`, `INT` and `BIGINT`.

### Q4. What is the difference between DECIMAL and FLOAT?

`DECIMAL` stores exact numeric values, whereas `FLOAT` stores approximate numeric values.

### Q5. What is the difference between CHAR and VARCHAR?

`CHAR` is fixed-length, whereas `VARCHAR` is variable-length.

### Q6. What are the date and time data types in MySQL?

`DATE`, `TIME`, `DATETIME`, `TIMESTAMP` and `YEAR`.

### Q7. What is JSON in MySQL?

JSON is a native data type used to store and process JSON documents.

### Q8. What are spatial data types?

Spatial data types represent geometric and geographic information, such as points, lines and polygons.

### Q9. Is NULL a data type?

No. `NULL` represents the absence of a value or an unknown value.

### Q10. What is the difference between signed and unsigned integer types?

Signed integer types allow negative and positive values, whereas unsigned integer types allow only zero and positive values.

---

## 13. Final Revision

```text
                    MYSQL DATA TYPES
                           |
       +-------------------+-------------------+
       |                   |                   |
     NUMERIC             STRING           DATE & TIME
       |                   |                   |
   TINYINT              CHAR                 DATE
   SMALLINT             VARCHAR              TIME
   MEDIUMINT            BINARY               DATETIME
   INT                  VARBINARY            TIMESTAMP
   BIGINT               TINYTEXT             YEAR
   DECIMAL              TEXT
   NUMERIC              MEDIUMTEXT
   FLOAT                LONGTEXT
   DOUBLE               TINYBLOB
   BIT                  BLOB
                        MEDIUMBLOB
                        LONGBLOB
                        ENUM
                        SET

             +-------------------+
             |                   |
           JSON               SPATIAL
             |                   |
          JSON              GEOMETRY
                            POINT
                            LINESTRING
                            POLYGON
                            MULTIPOINT
                            MULTILINESTRING
                            MULTIPOLYGON
                            GEOMETRYCOLLECTION
```

### Remember

- **Numeric** → Numbers
- **String** → Character and binary data
- **Date and Time** → Dates and times
- **JSON** → JSON documents
- **Spatial** → Geometric and geographic information

**Important:** This file is only the introduction and classification. Every data type and its related concepts will be explained in depth in the following files.

---

## Official Reference

MySQL 8.4 Reference Manual – Chapter 13: Data Types

https://dev.mysql.com/doc/refman/8.4/en/data-types.html
