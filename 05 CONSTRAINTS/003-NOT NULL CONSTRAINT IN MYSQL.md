# NOT NULL Constraint in MySQL

## 1. Introduction

**Definition:**

The NOT NULL constraint ensures that a column cannot store NULL values.

In simple words, it makes entering a value mandatory for a particular column.

**Purpose:**

To prevent missing values in columns where data is required.

**Example:**

Consider a student registration system.

Every student must have a name. Therefore, the `name` column can be declared with the NOT NULL constraint.

## 2. Syntax of NOT NULL Constraint

The NOT NULL constraint is specified directly in the column definition.

**Syntax:**

```sql
CREATE TABLE table_name (
    column_name datatype NOT NULL
);
```

**Example:**

```sql
CREATE TABLE student (
    student_id INT,
    name VARCHAR(50) NOT NULL,
    age INT
);
```

**Explanation:**

- `student` is the table name.
- `student_id` stores the student ID.
- `name` stores the student's name.
- `NOT NULL` ensures that the name cannot be NULL.
- `age` stores the student's age.

**Important:**

Unlike UNIQUE and PRIMARY KEY, NOT NULL is a column attribute and is not declared as a separate table-level constraint in MySQL.

## 3. Inserting Records into a Table with NOT NULL

Consider the following table:

```sql
CREATE TABLE student (
    student_id INT,
    name VARCHAR(50) NOT NULL,
    age INT
);
```

### Query 1: Insert a record with all values

```sql
INSERT INTO student
VALUES (1, 'Ravi', 22);
```

**Output:**

```text
Query OK, 1 row affected
```

**Explanation:**

The insertion succeeds because a value is provided for the `name` column.

### Query 2: Insert a record with a NULL name

```sql
INSERT INTO student
VALUES (2, NULL, 23);
```

**Output:**

```text
ERROR 1048 (23000): Column 'name' cannot be null
```

**Explanation:**

- The `name` column has the NOT NULL constraint.
- The query attempts to insert NULL into that column.
- MySQL rejects the insertion.

### Query 3: Insert a record without specifying the name column

```sql
INSERT INTO student (student_id, age)
VALUES (3, 24);
```

**Output:**

```text
ERROR 1364 (HY000): Field 'name' doesn't have a default value
```

**Explanation:**

- The `name` column is omitted from the INSERT statement.
- It is defined as NOT NULL.
- No default value is available.
- Therefore, MySQL rejects the insertion in strict SQL mode.

**Important:** In non-strict SQL modes, MySQL may use an implicit default value for a NOT NULL column without an explicit default. This behavior should not be relied upon.

### Query 4: Insert a record with an empty string

```sql
INSERT INTO student
VALUES (4, '', 25);
```

**Output:**

```text
Query OK, 1 row affected
```

**Explanation:**

An empty string (`''`) is not the same as NULL.

- NULL means the value is absent or unknown.
- An empty string is a string containing zero characters.

Therefore, the NOT NULL constraint allows an empty string.

### Query 5: Display all successfully inserted records

```sql
SELECT * FROM student;
```

**Output:**

| student_id | name | age |
|---:|---|---:|
| 1 | Ravi | 22 |
| 4 | | 25 |

Only the first and fourth INSERT statements succeeded.

## 4. Difference Between NULL and Empty String

| NULL | Empty String |
|---|---|
| Represents the absence of a value. | Represents a string containing zero characters. |
| Is not an ordinary string value. | Is a valid string value. |
| Not permitted in a NOT NULL column. | Permitted in a NOT NULL character column. |
| Can be checked using IS NULL. | Can be compared with `= ''`. |

**Example:**

```sql
SELECT *
FROM student
WHERE name IS NULL;
```

This checks for NULL values.

```sql
SELECT *
FROM student
WHERE name = '';
```

This checks for empty strings.

## 5. Adding NOT NULL to an Existing Table

The NOT NULL attribute can be added to an existing column using ALTER TABLE with MODIFY COLUMN.

**Syntax:**

```sql
ALTER TABLE table_name
MODIFY COLUMN column_name datatype NOT NULL;
```

**Example:**

Create a table without NOT NULL:

```sql
CREATE TABLE employee (
    employee_id INT,
    name VARCHAR(50),
    salary DECIMAL(10,2)
);
```

Add NOT NULL to the name column:

```sql
ALTER TABLE employee
MODIFY COLUMN name VARCHAR(50) NOT NULL;
```

**Explanation:**

- `ALTER TABLE employee` specifies the existing table.
- `MODIFY COLUMN name` specifies the column to modify.
- `VARCHAR(50)` specifies the column data type.
- `NOT NULL` prevents NULL values.

**Important:**

When modifying a column, specify its existing data type and preserve any other attributes that must remain, such as DEFAULT, COMMENT, or other relevant column properties.

If the column already contains NULL values, MySQL cannot successfully apply NOT NULL until those values are corrected.

## 6. Removing NOT NULL from an Existing Table

The NOT NULL attribute can be removed using ALTER TABLE with MODIFY COLUMN.

**Syntax:**

```sql
ALTER TABLE table_name
MODIFY COLUMN column_name datatype NULL;
```

**Example:**

```sql
ALTER TABLE employee
MODIFY COLUMN name VARCHAR(50) NULL;
```

**Explanation:**

- `ALTER TABLE employee` specifies the table.
- `MODIFY COLUMN name` specifies the column.
- `VARCHAR(50)` preserves the column data type.
- `NULL` allows the column to store NULL values.

After this modification, the `name` column can contain NULL.

## 7. Checking Whether a Column Allows NULL

We can use DESCRIBE or SHOW COLUMNS to check whether a column permits NULL values.

**Example:**

```sql
DESCRIBE employee;
```

**Explanation:**

The output contains a column named `Null`.

| Field | Type | Null | Key |
|---|---|---|---|
| employee_id | int | YES | |
| name | varchar(50) | YES | |
| salary | decimal(10,2) | YES | |

Interpretation:

- `YES` means the column allows NULL values.
- `NO` means the column does not allow NULL values.

## 8. NOT NULL with DEFAULT

NOT NULL and DEFAULT can be used together.

NOT NULL prevents NULL values, while DEFAULT provides a predefined value when the column is omitted from an INSERT statement.

**Example:**

```sql
CREATE TABLE employee (
    employee_id INT,
    name VARCHAR(50) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Active'
);
```

Insert a record without specifying the status:

```sql
INSERT INTO employee (employee_id, name)
VALUES (1, 'Ravi');
```

**Output:**

```text
Query OK, 1 row affected
```

Display the record:

```sql
SELECT * FROM employee;
```

**Output:**

| employee_id | name | status |
|---:|---|---|
| 1 | Ravi | Active |

**Explanation:**

- `status` is declared NOT NULL.
- Its default value is `Active`.
- Since the INSERT statement omits the status column, MySQL supplies the default value.

**Important:**

A DEFAULT value does not automatically replace an explicitly supplied NULL. Inserting NULL into a NOT NULL column still causes an error in strict SQL mode.

## 9. Important Points to Remember

1. NOT NULL prevents NULL values in a column.
2. It makes a column value mandatory.
3. NOT NULL is declared directly in the column definition.
4. A NOT NULL column can store an empty string if it is a character column.
5. NULL and an empty string are different.
6. A NOT NULL column can be combined with DEFAULT.
7. Adding NOT NULL to an existing column requires checking existing data.
8. ALTER TABLE with MODIFY COLUMN can be used to add or remove NOT NULL.
9. The column's data type and other required attributes should be preserved when modifying it.
10. DESCRIBE displays whether a column allows NULL.
11. In strict SQL mode, omitting a NOT NULL column without a default value causes an error.
12. A NOT NULL column cannot contain NULL even when a DEFAULT value is defined.

## 10. Difference Between UNIQUE and NOT NULL

| UNIQUE | NOT NULL |
|---|---|
| Prevents duplicate key values. | Prevents NULL values. |
| Multiple NULL values are allowed if the column permits NULL. | NULL values are not allowed. |
| Can be applied to one or multiple columns. | Applied to individual column definitions. |
| A table can have multiple UNIQUE constraints. | Multiple columns can have NOT NULL. |
| Does not automatically prevent NULL values. | Does not prevent duplicate values. |

## 11. Quick Revision

| Requirement | SQL |
|---|---|
| Create a NOT NULL column | `name VARCHAR(50) NOT NULL` |
| Add NOT NULL to an existing column | `ALTER TABLE employee MODIFY COLUMN name VARCHAR(50) NOT NULL;` |
| Allow NULL in an existing column | `ALTER TABLE employee MODIFY COLUMN name VARCHAR(50) NULL;` |
| Check column NULL settings | `DESCRIBE employee;` |
| Check for NULL values | `SELECT * FROM employee WHERE name IS NULL;` |
| Check for empty strings | `SELECT * FROM employee WHERE name = '';` |

**Final Revision:**

- NOT NULL = Prevents NULL values.
- Empty string = Not the same as NULL.
- DEFAULT = Supplies a predefined value when a column is omitted.
- MODIFY COLUMN = Changes the column definition.
- DESCRIBE = Displays whether a column allows NULL.
