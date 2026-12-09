# MySQL Data Types Overview

## 1. What are Data Types in MySQL?

**Data Types** specify the type of values that can be stored in a table column.

When creating a table, we must assign an appropriate data type to each column.

For example:

- Employee number → INT
- Employee name → VARCHAR
- Salary → DECIMAL
- Date of joining → DATE
- Login time → TIME

Data types help MySQL determine how values are stored, processed, and validated.

## 2. Categories of MySQL Data Types

MySQL data types are broadly classified into the following categories:

1. Numeric Data Types
2. String Data Types
3. Date and Time Data Types
4. Spatial Data Types
5. JSON Data Type

## 3. Numeric Data Types

Numeric data types are used to store numbers.

They are broadly classified into:

### 3.1 Integer Data Types

Integer data types store whole numbers without decimal points.

| Data Type | Description |
|---|---|
| TINYINT | Stores small integer values. |
| SMALLINT | Stores small-to-medium integer values. |
| MEDIUMINT | Stores medium-sized integer values. |
| INT or INTEGER | Stores standard integer values. |
| BIGINT | Stores large integer values. |

**Example:**

```sql
CREATE TABLE EMP_NUMERIC (
    EMPNO INT,
    AGE TINYINT,
    EXPERIENCE SMALLINT
);
```

### 3.2 Fixed-Point Data Types

Fixed-point data types are used to store exact numeric values with decimal places.

| Data Type | Description |
|---|---|
| DECIMAL(M,D) | Stores exact decimal values. |
| NUMERIC(M,D) | Synonym for DECIMAL in MySQL. |

**Example:**

```sql
CREATE TABLE EMP_SALARY (
    EMPNO INT,
    SALARY DECIMAL(10,2)
);
```

Here:

- `10` represents the maximum number of digits.
- `2` represents the number of digits after the decimal point.

### 3.3 Floating-Point Data Types

Floating-point data types store approximate numeric values.

| Data Type | Description |
|---|---|
| FLOAT | Stores approximate single-precision values. |
| DOUBLE | Stores approximate double-precision values. |

**Example:**

```sql
CREATE TABLE PRODUCT (
    PRODUCT_ID INT,
    WEIGHT FLOAT,
    MEASUREMENT DOUBLE
);
```

## 4. String Data Types

String data types are used to store characters, words, sentences, and binary data.

They include:

### 4.1 Character and Variable-Length String Types

| Data Type | Description |
|---|---|
| CHAR(M) | Stores fixed-length character strings. |
| VARCHAR(M) | Stores variable-length character strings. |

**Example:**

```sql
CREATE TABLE STUDENT (
    STUDENT_ID INT,
    GRADE CHAR(2),
    STUDENT_NAME VARCHAR(50)
);
```

### 4.2 Text Data Types

Text data types are used to store larger amounts of text.

| Data Type | Description |
|---|---|
| TINYTEXT | Stores small text values. |
| TEXT | Stores text values. |
| MEDIUMTEXT | Stores medium-sized text values. |
| LONGTEXT | Stores large text values. |

**Example:**

```sql
CREATE TABLE ARTICLE (
    ARTICLE_ID INT,
    DESCRIPTION TEXT
);
```

### 4.3 Binary String Data Types

Binary string types store binary data.

| Data Type | Description |
|---|---|
| BINARY(M) | Stores fixed-length binary values. |
| VARBINARY(M) | Stores variable-length binary values. |

### 4.4 BLOB Data Types

BLOB stands for Binary Large Object.

These data types are used to store binary information such as images, files, and other binary content.

| Data Type | Description |
|---|---|
| TINYBLOB | Stores small binary objects. |
| BLOB | Stores binary objects. |
| MEDIUMBLOB | Stores medium-sized binary objects. |
| LONGBLOB | Stores large binary objects. |

## 5. Date and Time Data Types

Date and time data types are used to store date-related and time-related values.

| Data Type | Description | Example |
|---|---|---|
| DATE | Stores a date. | `2026-12-09` |
| TIME | Stores a time. | `14:30:00` |
| DATETIME | Stores date and time. | `2026-12-09 14:30:00` |
| TIMESTAMP | Stores a date and time value with time-zone-related conversion behavior. | `2026-12-09 14:30:00` |
| YEAR | Stores a year value. | `2026` |

**Example:**

```sql
CREATE TABLE EMP_DETAILS (
    EMPNO INT,
    HIREDATE DATE,
    LOGIN_TIME TIME,
    CREATED_AT DATETIME
);
```

## 6. JSON Data Type

The JSON data type is used to store JSON documents.

JSON stands for JavaScript Object Notation.

It is useful when data contains structured key-value information.

**Example:**

```sql
CREATE TABLE EMP_JSON (
    EMPNO INT,
    EMP_DETAILS JSON
);
```

**Example JSON value:**

```json
{
    "name": "ALLEN",
    "job": "SALESMAN",
    "department": 10
}
```

## 7. Spatial Data Types

Spatial data types are used to store geometric and geographic information.

Examples include:

- GEOMETRY
- POINT
- LINESTRING
- POLYGON
- MULTIPOINT
- MULTILINESTRING
- MULTIPOLYGON
- GEOMETRYCOLLECTION

These data types are useful in applications involving maps, geographical locations, routes, and spatial analysis.

## 8. Important Notes

1. Choose a data type based on the nature of the data being stored.
2. Use INT for whole-number values.
3. Use DECIMAL for exact financial and monetary values.
4. Use FLOAT and DOUBLE for approximate numeric values.
5. Use VARCHAR for variable-length character data.
6. Use DATE, TIME, DATETIME, and TIMESTAMP according to the required date and time behavior.
7. Use JSON when storing JSON documents.
8. Use BLOB types when binary data needs to be stored in the database.

## 9. Interview Questions

**Q1. What are data types in MySQL?**

Data types specify the kind of values that can be stored in a table column.

**Q2. What are the major categories of MySQL data types?**

Numeric, String, Date and Time, Spatial, and JSON.

**Q3. Which data type is used to store whole numbers?**

Integer types such as INT, TINYINT, SMALLINT, MEDIUMINT, and BIGINT.

**Q4. Which data type is suitable for storing salary values?**

DECIMAL is generally suitable because it stores exact decimal values.

**Q5. What is the difference between CHAR and VARCHAR?**

CHAR stores fixed-length strings, whereas VARCHAR stores variable-length strings.

**Q6. Which data type is used to store date values?**

DATE.

**Q7. Which data type is used to store date and time together?**

DATETIME or TIMESTAMP, depending on the required behavior.

**Q8. What is BLOB?**

BLOB stands for Binary Large Object. It is used to store binary data.

**Q9. Which data type is used to store JSON documents?**

JSON.

**Q10. What is the difference between FLOAT and DECIMAL?**

FLOAT stores approximate numeric values, whereas DECIMAL stores exact decimal values.
