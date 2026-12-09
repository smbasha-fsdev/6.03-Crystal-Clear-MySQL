# Constraints in MySQL

## 1. Introduction

**Definition:**

Constraints are rules applied to columns or tables to control the data that can be stored in a table.

They help maintain the accuracy, validity, and consistency of data in a database.

In simple words, constraints prevent invalid data from being inserted or updated in a table.

### Why Do We Need Constraints?

Consider a student table containing the following information:

| student_id | name | email | age | marks |
|---:|---|---|---:|---:|
| 1 | Ravi | ravi@gmail.com | 22 | 85 |
| 2 | Kumar | kumar@gmail.com | 23 | 90 |

Suppose the following situations occur:

1. Two students are inserted with the same student ID.
2. A student record is inserted without a name.
3. Two students are registered with the same email address.
4. A student is inserted with a negative age.
5. A student is assigned a department ID that does not exist in the department table.

These situations can result in incorrect or inconsistent data.

Constraints help prevent such problems by enforcing predefined rules.

## 2. Types of Constraints in MySQL

The commonly used constraints and column rules covered in this section are:

1. UNIQUE
2. NOT NULL
3. PRIMARY KEY
4. FOREIGN KEY
5. DEFAULT
6. CHECK

Each has a different purpose.

### 2.1 UNIQUE Constraint

**Definition:**

The UNIQUE constraint ensures that duplicate values are not stored in the constrained column or combination of columns.

**Purpose:**

To prevent duplicate values.

**Example:**

Email addresses can be defined as unique so that two students cannot register with the same email address.

### 2.2 NOT NULL Constraint

**Definition:**

The NOT NULL constraint ensures that a column cannot contain NULL values.

**Purpose:**

To make a value mandatory.

**Example:**

A student's name can be declared NOT NULL because every student record must contain a name.

### 2.3 PRIMARY KEY Constraint

**Definition:**

The PRIMARY KEY constraint uniquely identifies each record in a table.

**Purpose:**

To identify every row uniquely.

**Example:**

A student ID can be used as the primary key because each student must have a unique identification number.

**Important:**

- A table can have only one PRIMARY KEY constraint.
- A primary key cannot contain NULL values.
- A primary key can consist of one column or multiple columns.

### 2.4 FOREIGN KEY Constraint

**Definition:**

The FOREIGN KEY constraint establishes a relationship between two tables by referencing a key in another table or the same table.

**Purpose:**

To maintain referential integrity between related tables.

**Example:**

Consider two tables:

**Department table**

| department_id | department_name |
|---:|---|
| 101 | Java |
| 102 | Python |
| 103 | Testing |

**Student table**

| student_id | name | department_id |
|---:|---|---:|
| 1 | Ravi | 101 |
| 2 | Kumar | 102 |
| 3 | Raju | 103 |

Here:

- `department_id` in the Department table identifies a department.
- `department_id` in the Student table refers to the corresponding department.
- The foreign key ensures that a student cannot reference a department that does not exist in the referenced table.

### 2.5 DEFAULT

**Definition:**

DEFAULT specifies a value that MySQL uses for a column when an INSERT statement does not provide a value for that column.

**Purpose:**

To assign a predefined value automatically when a value is omitted.

**Example:**

If a student's status is not provided during insertion, it can automatically receive the default value `Active`.

**Important:**

DEFAULT is commonly taught alongside constraints, but technically, in MySQL, it is a column default-value specification rather than a constraint in the same category as PRIMARY KEY or CHECK.

### 2.6 CHECK Constraint

**Definition:**

The CHECK constraint ensures that values satisfy a specified condition.

**Purpose:**

To restrict the values stored in a column or table.

**Example:**

A student's age must be greater than zero.

A CHECK condition can enforce this rule.

## 3. General Syntax of Constraints

Constraints can be specified while creating a table using the CREATE TABLE statement.

**General Syntax:**

```sql
CREATE TABLE table_name (
    column1 datatype constraint,
    column2 datatype constraint,
    column3 datatype,
    CONSTRAINT constraint_name constraint_type (column_name)
);
```

The exact syntax depends on the type of constraint being created.

Constraints can also be added or modified later using the ALTER TABLE statement, subject to the rules for each constraint type.

## 4. Column-Level and Table-Level Constraints

Constraints can be declared at two levels.

### 4.1 Column-Level Constraints

A column-level constraint is declared along with the column definition.

**Example:**

```sql
CREATE TABLE student (
    student_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);
```

**Explanation:**

- `student_id INT PRIMARY KEY` declares the primary key directly with the column.
- `name VARCHAR(50) NOT NULL` ensures that the name cannot contain NULL.

### 4.2 Table-Level Constraints

A table-level constraint is declared separately after the column definitions.

**Example:**

```sql
CREATE TABLE student (
    student_id INT,
    name VARCHAR(50),
    CONSTRAINT pk_student PRIMARY KEY (student_id)
);
```

**Explanation:**

- First, the columns are declared.
- The PRIMARY KEY constraint is declared separately.
- `pk_student` is the user-defined constraint name.

**Important:**

Some constraints, such as composite primary keys and composite unique constraints, require table-level declarations because they involve multiple columns.

## 5. Difference Between Column-Level and Table-Level Constraints

| Column-Level | Table-Level |
|---|---|
| Declared with a column definition. | Declared separately after column definitions. |
| Commonly used for single-column constraints. | Can be used for single-column or multiple-column constraints. |
| The constraint is associated directly with a column. | The constraint can refer to multiple columns. |

## 6. Important Points to Remember

1. Constraints are rules that control the data stored in database tables.
2. Constraints help maintain data accuracy and consistency.
3. UNIQUE prevents duplicate combinations of values covered by the constraint.
4. NOT NULL prevents NULL values in a column.
5. PRIMARY KEY uniquely identifies each record.
6. FOREIGN KEY establishes and maintains relationships between tables.
7. DEFAULT supplies a predefined value when a column value is omitted.
8. CHECK validates values against a specified condition.
9. Constraints can be declared at the column level or table level.
10. Constraints can be defined during table creation or added later using ALTER TABLE.
11. Constraint behavior can depend on the storage engine and MySQL configuration.
12. In MySQL 8.4, CHECK constraints are enforced by default unless explicitly declared NOT ENFORCED.

## 7. Quick Revision

| Type | Purpose |
|---|---|
| UNIQUE | Prevents duplicate values in the constrained key. |
| NOT NULL | Prevents NULL values. |
| PRIMARY KEY | Uniquely identifies each record. |
| FOREIGN KEY | Maintains relationships between tables. |
| DEFAULT | Supplies a predefined value when a value is omitted. |
| CHECK | Ensures that values satisfy a specified condition. |

**Final Revision:**

- Constraints = Rules applied to table data.
- UNIQUE = No duplicate key values.
- NOT NULL = No NULL values.
- PRIMARY KEY = Unique identification of records.
- FOREIGN KEY = Relationship between tables.
- DEFAULT = Predefined value when omitted.
- CHECK = Condition-based validation.

**Note:** Each constraint will be explained separately in the following documents with syntax, examples, outputs, and practical queries.
