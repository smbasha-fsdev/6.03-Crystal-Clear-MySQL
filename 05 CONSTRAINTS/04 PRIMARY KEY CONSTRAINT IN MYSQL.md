# PRIMARY KEY CONSTRAINT IN MYSQL

## 1. What is a PRIMARY KEY?

A **PRIMARY KEY** is a constraint used to uniquely identify each record in a table.

- It does not allow duplicate values.
- It does not allow NULL values.
- Every table can have only one PRIMARY KEY constraint.
- A PRIMARY KEY can contain one column or multiple columns.
- A PRIMARY KEY helps identify a particular record in a table.

**Example:**

Consider a student table:

| student_id | student_name | age |
|---|---|---:|
| 101 | Ravi | 22 |
| 102 | Kumar | 23 |
| 103 | Raju | 24 |

Here, `student_id` uniquely identifies each student.

Therefore, we can define `student_id` as the PRIMARY KEY.

## 2. Syntax of PRIMARY KEY

### Column-Level Syntax

```sql
CREATE TABLE table_name
(
    column1 datatype PRIMARY KEY,
    column2 datatype,
    column3 datatype
);
```

### Table-Level Syntax

```sql
CREATE TABLE table_name
(
    column1 datatype,
    column2 datatype,
    column3 datatype,
    PRIMARY KEY (column1)
);
```

Both syntaxes create a PRIMARY KEY on the specified column.

## 3. Creating a Table with PRIMARY KEY

**Query:**

```sql
CREATE TABLE student
(
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    age INT
);
```

**Explanation:**

- `CREATE TABLE student` creates a table named student.
- `student_id INT PRIMARY KEY` creates an integer column and defines it as the PRIMARY KEY.
- `student_name VARCHAR(50)` stores the student's name.
- `age INT` stores the student's age.

**Output:**

```text
Query OK, 0 rows affected
```

## 4. Inserting Records into a Table with PRIMARY KEY

### Example 1: Inserting Valid Records

**Query:**

```sql
INSERT INTO student VALUES
(101, 'Ravi', 22),
(102, 'Kumar', 23),
(103, 'Raju', 24);
```

**Explanation:**

- Each student has a different `student_id`.
- All PRIMARY KEY values are unique.
- No PRIMARY KEY value is NULL.

Therefore, MySQL allows these records.

**Output:**

```text
Query OK, 3 rows affected
```

**Verify the Records:**

```sql
SELECT * FROM student;
```

**Output:**

| student_id | student_name | age |
|---|---|---:|
| 101 | Ravi | 22 |
| 102 | Kumar | 23 |
| 103 | Raju | 24 |

### Example 2: Inserting a Duplicate PRIMARY KEY Value

**Query:**

```sql
INSERT INTO student VALUES (101, 'Suresh', 25);
```

**Explanation:**

- The value `101` already exists in the `student_id` column.
- A PRIMARY KEY does not allow duplicate values.
- Therefore, MySQL rejects this record.

**Output:**

```text
ERROR 1062 (23000): Duplicate entry '101' for key 'student.PRIMARY'
```

### Example 3: Inserting a NULL Value into a PRIMARY KEY Column

**Query:**

```sql
INSERT INTO student VALUES (NULL, 'Manoj', 26);
```

**Explanation:**

- The `student_id` column is defined as a PRIMARY KEY.
- A PRIMARY KEY does not allow NULL values.
- Therefore, MySQL rejects this record.

**Output:**

```text
ERROR 1048 (23000): Column 'student_id' cannot be null
```

## 5. Creating a PRIMARY KEY Using Table-Level Syntax

We can also define a PRIMARY KEY separately after declaring all the columns.

**Query:**

```sql
CREATE TABLE employee
(
    employee_id INT,
    employee_name VARCHAR(50),
    salary DECIMAL(10,2),
    PRIMARY KEY (employee_id)
);
```

**Explanation:**

- `employee_id`, `employee_name`, and `salary` are the table columns.
- `PRIMARY KEY (employee_id)` defines `employee_id` as the PRIMARY KEY.
- The PRIMARY KEY ensures that every employee has a unique, non-NULL employee ID.

**Output:**

```text
Query OK, 0 rows affected
```

## 6. What is a COMPOSITE PRIMARY KEY?

A **COMPOSITE PRIMARY KEY** is a PRIMARY KEY created using two or more columns together.

When multiple columns form a PRIMARY KEY:

- Each individual column may contain duplicate values.
- The combination of all PRIMARY KEY columns must be unique.
- The PRIMARY KEY columns cannot contain NULL values.

**Example:**

Consider a `student_course` table.

A student can enroll in multiple courses, and each course can have multiple students.

We can identify each enrollment using the combination of `student_id` and `course_id`.

### Creating a Table with COMPOSITE PRIMARY KEY

**Query:**

```sql
CREATE TABLE student_course
(
    student_id INT,
    course_id INT,
    course_name VARCHAR(50),
    PRIMARY KEY (student_id, course_id)
);
```

**Explanation:**

- `student_id` identifies the student.
- `course_id` identifies the course.
- `PRIMARY KEY (student_id, course_id)` creates a composite PRIMARY KEY.
- The combination of both columns must be unique.

### Inserting Records

**Query:**

```sql
INSERT INTO student_course VALUES
(101, 1, 'Java'),
(101, 2, 'Python'),
(102, 1, 'Java'),
(102, 3, 'MySQL');
```

**Output:**

```text
Query OK, 4 rows affected
```

**Verify the Records:**

```sql
SELECT * FROM student_course;
```

**Output:**

| student_id | course_id | course_name |
|---|---:|---|
| 101 | 1 | Java |
| 101 | 2 | Python |
| 102 | 1 | Java |
| 102 | 3 | MySQL |

**Understanding the Composite PRIMARY KEY:**

- `student_id = 101` appears more than once. This is allowed.
- `course_id = 1` appears more than once. This is also allowed.
- The combination `(101, 1)` appears only once.

Therefore, all four records are valid.

### Example: Inserting a Duplicate Combination

**Query:**

```sql
INSERT INTO student_course VALUES
(101, 1, 'Java');
```

**Explanation:**

The combination `(101, 1)` already exists.

Therefore, MySQL rejects the duplicate combination.

**Output:**

```text
ERROR 1062 (23000): Duplicate entry '101-1' for key 'student_course.PRIMARY'
```

## 7. Adding a PRIMARY KEY to an Existing Table

We can add a PRIMARY KEY to an existing table using the `ALTER TABLE` command.

**Syntax:**

```sql
ALTER TABLE table_name
ADD PRIMARY KEY (column_name);
```

**Example:**

First, create a table without a PRIMARY KEY.

```sql
CREATE TABLE department
(
    department_id INT,
    department_name VARCHAR(50),
    location VARCHAR(50)
);
```

Insert records:

```sql
INSERT INTO department VALUES
(1, 'HR', 'Bangalore'),
(2, 'IT', 'Hyderabad'),
(3, 'Finance', 'Chennai');
```

Now, add a PRIMARY KEY.

```sql
ALTER TABLE department
ADD PRIMARY KEY (department_id);
```

**Explanation:**

- `ALTER TABLE department` modifies the existing department table.
- `ADD PRIMARY KEY (department_id)` defines `department_id` as the PRIMARY KEY.
- MySQL checks whether the existing values are unique and non-NULL before adding the constraint.

**Output:**

```text
Query OK, 0 rows affected
```

**Important:** If the existing column contains duplicate or NULL values, MySQL will not allow the PRIMARY KEY to be added until those values are corrected.

## 8. Dropping a PRIMARY KEY

We can remove a PRIMARY KEY from a table using `ALTER TABLE`.

**Syntax:**

```sql
ALTER TABLE table_name
DROP PRIMARY KEY;
```

**Example:**

```sql
ALTER TABLE department
DROP PRIMARY KEY;
```

**Explanation:**

- `ALTER TABLE department` modifies the department table.
- `DROP PRIMARY KEY` removes the PRIMARY KEY constraint.
- The `department_id` column remains in the table.
- Only its PRIMARY KEY constraint is removed.

**Output:**

```text
Query OK, 0 rows affected
```

**Important:** If the PRIMARY KEY is referenced by a foreign key in another table, you may need to remove or modify that foreign key first.

## 9. Checking the PRIMARY KEY of a Table

We can use the following commands to inspect the table structure and its indexes.

### Method 1: Using DESCRIBE

**Query:**

```sql
DESCRIBE student;
```

**Output:**

| Field | Type | Null | Key | Default | Extra |
|---|---|---|---|---|---|
| student_id | int | NO | PRI | NULL | |
| student_name | varchar(50) | YES | | NULL | |
| age | int | YES | | NULL | |

**Explanation:**

- `Field` displays the column name.
- `Type` displays the data type.
- `Null` indicates whether NULL values are allowed.
- `Key` displays `PRI` for a PRIMARY KEY column.
- `Default` displays the default value.
- `Extra` displays additional column information.

### Method 2: Using SHOW CREATE TABLE

**Query:**

```sql
SHOW CREATE TABLE student;
```

**Output (formatted for readability):**

```sql
CREATE TABLE `student` (
    `student_id` int NOT NULL,
    `student_name` varchar(50) DEFAULT NULL,
    `age` int DEFAULT NULL,
    PRIMARY KEY (`student_id`)
);
```

This command displays the table's CREATE TABLE definition, including its PRIMARY KEY.

### Method 3: Using SHOW INDEX

**Query:**

```sql
SHOW INDEX FROM student;
```

This command displays the indexes defined on the student table. The PRIMARY KEY is shown with `Key_name` as `PRIMARY`.

## 10. Difference Between PRIMARY KEY and UNIQUE

| PRIMARY KEY | UNIQUE |
|---|---|
| Uniquely identifies each record. | Ensures that values are unique. |
| Does not allow duplicate values. | Does not allow duplicate non-NULL values. |
| Does not allow NULL values. | Allows multiple NULL values in a nullable single-column unique index. |
| Only one PRIMARY KEY is allowed per table. | Multiple UNIQUE constraints are allowed per table. |
| Creates a unique index. | Creates a unique index. |
| Can contain multiple columns. | Can also contain multiple columns. |

## 11. Important Points to Remember

1. PRIMARY KEY uniquely identifies every record in a table.
2. PRIMARY KEY does not allow duplicate values.
3. PRIMARY KEY does not allow NULL values.
4. A table can have only one PRIMARY KEY constraint.
5. A PRIMARY KEY can be created at the column level or table level.
6. A PRIMARY KEY can contain one column or multiple columns.
7. A PRIMARY KEY containing multiple columns is called a COMPOSITE PRIMARY KEY.
8. Individual columns in a composite PRIMARY KEY can contain duplicate values, but their combined values must be unique.
9. We can add a PRIMARY KEY to an existing table using `ALTER TABLE`.
10. We can remove a PRIMARY KEY using `ALTER TABLE ... DROP PRIMARY KEY`.
11. We can inspect PRIMARY KEY information using `DESCRIBE`, `SHOW CREATE TABLE`, and `SHOW INDEX`.

## 12. Quick Revision

**Q1. What is a PRIMARY KEY?**

A PRIMARY KEY is a constraint that uniquely identifies each record in a table.

**Q2. Does a PRIMARY KEY allow duplicate values?**

No. A PRIMARY KEY does not allow duplicate values.

**Q3. Does a PRIMARY KEY allow NULL values?**

No. A PRIMARY KEY does not allow NULL values.

**Q4. How many PRIMARY KEY constraints can a table have?**

A table can have only one PRIMARY KEY constraint.

**Q5. What is a COMPOSITE PRIMARY KEY?**

A PRIMARY KEY created using two or more columns together is called a COMPOSITE PRIMARY KEY.

**Q6. Can individual columns of a COMPOSITE PRIMARY KEY contain duplicate values?**

Yes. Individual columns can contain duplicate values, but the complete combination must be unique.

**Q7. Can we add a PRIMARY KEY to an existing table?**

Yes. We can use `ALTER TABLE ... ADD PRIMARY KEY`.

**Q8. How can we remove a PRIMARY KEY?**

We can use `ALTER TABLE ... DROP PRIMARY KEY`.

**Q9. What is the difference between PRIMARY KEY and UNIQUE?**

PRIMARY KEY does not allow NULL values and only one PRIMARY KEY is allowed per table. UNIQUE ensures uniqueness and multiple UNIQUE constraints can exist in a table.

**Q10. Which command displays PRIMARY KEY information?**

We can use `DESCRIBE`, `SHOW CREATE TABLE`, or `SHOW INDEX`.

---

**Reference:** MySQL 8.4 Reference Manual – PRIMARY KEY and UNIQUE Indexes, and ALTER TABLE Statement.
