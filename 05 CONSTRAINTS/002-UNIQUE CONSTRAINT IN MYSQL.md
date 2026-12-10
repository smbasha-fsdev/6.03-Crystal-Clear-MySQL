# UNIQUE Constraint in MySQL

## 1. Introduction

**Definition:**

The UNIQUE constraint ensures that duplicate values are not allowed in the constrained column or combination of columns.

In simple words, a UNIQUE constraint prevents duplicate key values from being stored in a table.

**Purpose:**

To maintain uniqueness and prevent duplicate data.

**Example:**

Consider a student registration system.

Every student must have a unique email address. Two students should not be able to register using the same email address.

We can use the UNIQUE constraint on the email column to enforce this rule.

## 2. Syntax of UNIQUE Constraint

### 2.1 Column-Level UNIQUE Constraint

A UNIQUE constraint can be declared directly along with a column definition.

**Syntax:**

```sql
CREATE TABLE table_name (
    column_name datatype UNIQUE
);
```

**Example:**

```sql
CREATE TABLE student (
    student_id INT,
    name VARCHAR(50),
    email VARCHAR(100) UNIQUE
);
```

**Explanation:**

- `student` is the table name.
- `student_id` stores the student ID.
- `name` stores the student's name.
- `email` stores the student's email address.
- `UNIQUE` ensures that duplicate non-NULL email values are not allowed.

### 2.2 Table-Level UNIQUE Constraint

A UNIQUE constraint can also be declared separately after defining the columns.

**Syntax:**

```sql
CREATE TABLE table_name (
    column1 datatype,
    column2 datatype,
    CONSTRAINT constraint_name UNIQUE (column_name)
);
```

**Example:**

```sql
CREATE TABLE student (
    student_id INT,
    name VARCHAR(50),
    email VARCHAR(100),
    CONSTRAINT uq_student_email UNIQUE (email)
);
```

**Explanation:**

- `CONSTRAINT` is used to specify a constraint name.
- `uq_student_email` is the user-defined constraint name.
- `UNIQUE (email)` ensures that email values are unique.

**Note:**

The constraint name is optional. If it is not provided, MySQL generates an index name.

## 3. Inserting Records into a Table with UNIQUE

Consider the following table:

```sql
CREATE TABLE student (
    student_id INT,
    name VARCHAR(50),
    email VARCHAR(100) UNIQUE
);
```

### Query 1: Insert the first student record

```sql
INSERT INTO student
VALUES (1, 'Ravi', 'ravi@gmail.com');
```

**Output:**

```text
Query OK, 1 row affected
```

**Explanation:**

The record is inserted successfully because the email address does not already exist.

### Query 2: Insert another student with a different email

```sql
INSERT INTO student
VALUES (2, 'Kumar', 'kumar@gmail.com');
```

**Output:**

```text
Query OK, 1 row affected
```

**Explanation:**

The record is inserted successfully because `kumar@gmail.com` is different from the existing email address.

### Query 3: Insert another student with a duplicate email

```sql
INSERT INTO student
VALUES (3, 'Raju', 'ravi@gmail.com');
```

**Output:**

```text
ERROR 1062 (23000): Duplicate entry 'ravi@gmail.com'
for key 'student.email'
```

**Explanation:**

- The email `ravi@gmail.com` already exists.
- The UNIQUE constraint does not allow another row with the same non-NULL email value.
- Therefore, MySQL rejects the insertion.

### Query 4: Display all records

```sql
SELECT * FROM student;
```

**Output:**

| student_id | name | email |
|---:|---|---|
| 1 | Ravi | ravi@gmail.com |
| 2 | Kumar | kumar@gmail.com |

The third record was not inserted because its email address was already present.

## 4. UNIQUE Constraint Allows Multiple NULL Values

An important feature of the UNIQUE constraint in MySQL is that it allows multiple NULL values in a nullable column.

**Example:**

```sql
CREATE TABLE employee (
    employee_id INT,
    name VARCHAR(50),
    email VARCHAR(100) UNIQUE
);
```

Insert the following records:

```sql
INSERT INTO employee
VALUES (1, 'Ravi', NULL);

INSERT INTO employee
VALUES (2, 'Kumar', NULL);

INSERT INTO employee
VALUES (3, 'Raju', 'raju@gmail.com');
```

All three INSERT statements succeed.

**Display the records:**

```sql
SELECT * FROM employee;
```

**Output:**

| employee_id | name | email |
|---:|---|---|
| 1 | Ravi | NULL |
| 2 | Kumar | NULL |
| 3 | Raju | raju@gmail.com |

**Explanation:**

- The UNIQUE constraint prevents duplicate non-NULL email values.
- NULL represents the absence of a value.
- MySQL permits multiple NULL values in a UNIQUE column.

**Important:** If the column is also declared NOT NULL, NULL values are not permitted. The NOT NULL constraint will be covered separately.

## 5. UNIQUE Constraint on Multiple Columns

A UNIQUE constraint can be applied to more than one column.

This is called a **Composite UNIQUE Constraint** or **Multi-Column UNIQUE Constraint**.

**Definition:**

A composite UNIQUE constraint ensures that the combination of values across the specified columns is unique.

It does not require every individual column value to be unique.

**Example:**

Consider a student table where the same student name can appear in different courses, but the same student cannot register for the same course more than once.

```sql
CREATE TABLE student_course (
    student_id INT,
    course_name VARCHAR(50),
    CONSTRAINT uq_student_course
    UNIQUE (student_id, course_name)
);
```

### Query 1: Insert a student into Java

```sql
INSERT INTO student_course
VALUES (1, 'Java');
```

**Output:**

```text
Query OK, 1 row affected
```

### Query 2: Insert the same student into Python

```sql
INSERT INTO student_course
VALUES (1, 'Python');
```

**Output:**

```text
Query OK, 1 row affected
```

**Explanation:**

The insertion succeeds because the combination `(1, 'Python')` is different from `(1, 'Java')`.

### Query 3: Insert another student into Java

```sql
INSERT INTO student_course
VALUES (2, 'Java');
```

**Output:**

```text
Query OK, 1 row affected
```

**Explanation:**

The insertion succeeds because the combination `(2, 'Java')` is different from the existing combinations.

### Query 4: Insert the same student into the same course again

```sql
INSERT INTO student_course
VALUES (1, 'Java');
```

**Output:**

```text
ERROR 1062 (23000): Duplicate entry
```

**Explanation:**

The combination `(1, 'Java')` already exists.

Therefore, MySQL rejects the duplicate combination.

### Query 5: Display all records

```sql
SELECT * FROM student_course;
```

**Output:**

| student_id | course_name |
|---:|---|
| 1 | Java |
| 1 | Python |
| 2 | Java |

**Remember:**

In a composite UNIQUE constraint:

- Individual column values can be repeated.
- The complete combination of constrained column values must be unique.

## 6. Adding UNIQUE Constraint to an Existing Table

A UNIQUE constraint can be added after creating a table using the ALTER TABLE statement.

**Syntax:**

```sql
ALTER TABLE table_name
ADD CONSTRAINT constraint_name UNIQUE (column_name);
```

**Example:**

Consider an existing student table:

```sql
CREATE TABLE student (
    student_id INT,
    name VARCHAR(50),
    email VARCHAR(100)
);
```

Add the UNIQUE constraint:

```sql
ALTER TABLE student
ADD CONSTRAINT uq_student_email UNIQUE (email);
```

**Explanation:**

- `ALTER TABLE student` specifies the existing table.
- `ADD CONSTRAINT` adds a new constraint.
- `uq_student_email` is the constraint name.
- `UNIQUE (email)` ensures unique email values.

**Important:**

If duplicate non-NULL values already exist in the column, MySQL cannot create the UNIQUE index successfully. The duplicate data must be corrected first.

## 7. Creating a UNIQUE Index

In MySQL, a UNIQUE constraint is implemented using a UNIQUE index.

We can also create a UNIQUE index directly using CREATE UNIQUE INDEX.

**Syntax:**

```sql
CREATE UNIQUE INDEX index_name
ON table_name (column_name);
```

**Example:**

```sql
CREATE UNIQUE INDEX uq_student_email
ON student (email);
```

**Explanation:**

- `CREATE UNIQUE INDEX` creates a unique index.
- `uq_student_email` is the index name.
- `ON student` specifies the table.
- `(email)` specifies the indexed column.

The index prevents duplicate non-NULL email values.

**Important:**

In MySQL, UNIQUE constraints and UNIQUE indexes are closely related: a UNIQUE constraint is enforced by a unique index.

## 8. Dropping a UNIQUE Constraint

A UNIQUE constraint can be removed using ALTER TABLE with DROP INDEX.

**Syntax:**

```sql
ALTER TABLE table_name
DROP INDEX index_name;
```

**Example:**

```sql
ALTER TABLE student
DROP INDEX uq_student_email;
```

**Explanation:**

- `ALTER TABLE student` specifies the table.
- `DROP INDEX` removes the unique index.
- `uq_student_email` is the index name.

After removing the unique index, the column is no longer protected by that particular uniqueness rule.

**Important:**

In MySQL, UNIQUE constraints are implemented as indexes. Therefore, use DROP INDEX to remove a UNIQUE constraint. Do not use the DROP CONSTRAINT syntax for this purpose.

## 9. Checking UNIQUE Constraints and Indexes

We can use SHOW INDEX to display the indexes defined on a table.

**Syntax:**

```sql
SHOW INDEX FROM table_name;
```

**Example:**

```sql
SHOW INDEX FROM student;
```

This displays information about the indexes on the student table.

Important output columns include:

| Column | Meaning |
|---|---|
| `Key_name` | Name of the index |
| `Non_unique` | 0 indicates a unique index; 1 indicates a non-unique index |
| `Column_name` | Name of the indexed column |
| `Seq_in_index` | Position of the column in the index |

For a UNIQUE index, `Non_unique` is `0`.

## 10. Important Points to Remember

1. UNIQUE prevents duplicate key values.
2. A table can have multiple UNIQUE constraints.
3. A UNIQUE constraint can be applied to one column or multiple columns.
4. A UNIQUE column can contain multiple NULL values if NULL is permitted.
5. A UNIQUE constraint is different from a PRIMARY KEY.
6. A composite UNIQUE constraint checks the combination of specified columns.
7. UNIQUE constraints can be created during table creation.
8. UNIQUE constraints can be added later using ALTER TABLE.
9. CREATE UNIQUE INDEX can also be used to create uniqueness enforcement.
10. In MySQL, a UNIQUE constraint is implemented using a UNIQUE index.
11. Duplicate existing values prevent the creation of a UNIQUE index.
12. A UNIQUE index can be removed using ALTER TABLE with DROP INDEX.
13. String uniqueness comparisons depend on the column's collation.
14. A UNIQUE constraint does not automatically make a column NOT NULL.

## 11. Difference Between UNIQUE and PRIMARY KEY

| UNIQUE | PRIMARY KEY |
|---|---|
| Prevents duplicate key values. | Uniquely identifies each record. |
| A table can have multiple UNIQUE constraints. | A table can have only one PRIMARY KEY. |
| Permits multiple NULL values when the column allows NULL. | Does not permit NULL values. |
| Can be applied to one or multiple columns. | Can be applied to one or multiple columns. |
| Implemented using a UNIQUE index. | Implemented using a PRIMARY KEY index. |

## 12. Quick Revision

| Requirement | SQL |
|---|---|
| Create a column-level UNIQUE constraint | `email VARCHAR(100) UNIQUE` |
| Create a table-level UNIQUE constraint | `CONSTRAINT uq_email UNIQUE (email)` |
| Add UNIQUE to an existing table | `ALTER TABLE student ADD CONSTRAINT uq_email UNIQUE (email);` |
| Create a UNIQUE index | `CREATE UNIQUE INDEX uq_email ON student (email);` |
| Display indexes | `SHOW INDEX FROM student;` |
| Remove a UNIQUE index | `ALTER TABLE student DROP INDEX uq_email;` |

**Final Revision:**

- UNIQUE = Prevents duplicate key values.
- Multiple UNIQUE constraints = Allowed in one table.
- Multiple NULL values = Allowed when the column permits NULL.
- Composite UNIQUE = Ensures uniqueness of a combination of columns.
- UNIQUE INDEX = Implements uniqueness enforcement in MySQL.
- DROP INDEX = Removes the UNIQUE index.

