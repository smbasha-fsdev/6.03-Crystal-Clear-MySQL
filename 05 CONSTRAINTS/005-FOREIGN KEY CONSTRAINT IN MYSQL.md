# FOREIGN KEY CONSTRAINT IN MYSQL

## 1. What is a FOREIGN KEY?

A **FOREIGN KEY** is a constraint used to establish a relationship between two tables.

It ensures that a value entered in the child table matches an existing referenced value in the parent table, subject to the foreign key's NULL rules.

A FOREIGN KEY helps maintain **referential integrity** between related tables.

- The table containing the referenced key is called the **parent table**.
- The table containing the FOREIGN KEY is called the **child table**.
- The FOREIGN KEY references a PRIMARY KEY or a suitable UNIQUE key in the parent table.
- A FOREIGN KEY prevents inserting a non-NULL value that does not exist in the referenced parent key.
- A FOREIGN KEY can also control what happens when referenced parent records are updated or deleted.

## 2. Why Do We Need a FOREIGN KEY?

Consider two tables:

**department table**

| department_id | department_name |
|---:|---|
| 1 | HR |
| 2 | IT |
| 3 | Finance |

**employee table**

| employee_id | employee_name | department_id |
|---:|---|---:|
| 101 | Ravi | 1 |
| 102 | Kumar | 2 |
| 103 | Raju | 3 |

Here:

- `department` is the parent table.
- `employee` is the child table.
- `department_id` in the employee table is the FOREIGN KEY.
- `department_id` in the department table is the referenced key.

If an employee belongs to department `1`, that department must exist in the parent table.

Without a FOREIGN KEY, an employee record could refer to a department that does not exist.

## 3. Syntax of FOREIGN KEY

### Table-Level Syntax

```sql
CREATE TABLE child_table
(
    column1 datatype,
    column2 datatype,
    FOREIGN KEY (column_name)
        REFERENCES parent_table (parent_column)
);
```

### Named FOREIGN KEY Syntax

```sql
CREATE TABLE child_table
(
    column1 datatype,
    column2 datatype,
    CONSTRAINT constraint_name
        FOREIGN KEY (column_name)
        REFERENCES parent_table (parent_column)
);
```

The second syntax allows us to provide a name to the FOREIGN KEY constraint.

## 4. Creating a Parent Table

First, create the parent table.

**Query:**

```sql
CREATE TABLE department
(
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);
```

**Explanation:**

- `department_id` uniquely identifies each department.
- It is defined as the PRIMARY KEY.
- `department_name` stores the department name.

**Output:**

```text
Query OK, 0 rows affected
```

## 5. Creating a Child Table with FOREIGN KEY

Now, create the employee table.

**Query:**

```sql
CREATE TABLE employee
(
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department_id INT,
    FOREIGN KEY (department_id)
        REFERENCES department(department_id)
);
```

**Explanation:**

- `employee_id` is the PRIMARY KEY of the employee table.
- `employee_name` stores the employee name.
- `department_id` stores the department to which the employee belongs.
- `FOREIGN KEY (department_id)` defines the FOREIGN KEY column.
- `REFERENCES department(department_id)` connects it to the parent table's referenced column.

**Output:**

```text
Query OK, 0 rows affected
```

**Important:** Create the parent table before creating the child table.

For this example, both tables use the InnoDB storage engine, which supports foreign key constraints.

## 6. Inserting Records into the Parent Table

We must insert the parent records before inserting child records that reference them.

**Query:**

```sql
INSERT INTO department VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance');
```

**Output:**

```text
Query OK, 3 rows affected
```

Verify the records:

```sql
SELECT * FROM department;
```

**Output:**

| department_id | department_name |
|---:|---|
| 1 | HR |
| 2 | IT |
| 3 | Finance |

## 7. Inserting Valid Records into the Child Table

**Query:**

```sql
INSERT INTO employee VALUES
(101, 'Ravi', 1),
(102, 'Kumar', 2),
(103, 'Raju', 3);
```

**Explanation:**

- Ravi refers to department `1`.
- Kumar refers to department `2`.
- Raju refers to department `3`.
- All three department IDs exist in the parent table.

Therefore, MySQL allows these records.

**Output:**

```text
Query OK, 3 rows affected
```

Verify the records:

```sql
SELECT * FROM employee;
```

**Output:**

| employee_id | employee_name | department_id |
|---:|---|---:|
| 101 | Ravi | 1 |
| 102 | Kumar | 2 |
| 103 | Raju | 3 |

## 8. Inserting an Invalid FOREIGN KEY Value

What happens if we insert a department ID that does not exist in the parent table?

**Query:**

```sql
INSERT INTO employee VALUES
(104, 'Manoj', 10);
```

**Explanation:**

- The value `10` is supplied as the employee's department ID.
- Department ID `10` does not exist in the department table.
- The FOREIGN KEY prevents this invalid reference.

**Output:**

```text
ERROR 1452 (23000): Cannot add or update a child row: a foreign key constraint fails
```

Therefore, MySQL rejects the record.

## 9. Inserting NULL into a FOREIGN KEY Column

A FOREIGN KEY column can contain NULL values if the column is nullable.

**Query:**

```sql
INSERT INTO employee VALUES
(105, 'Suresh', NULL);
```

**Explanation:**

- The `department_id` column was not declared as NOT NULL.
- Therefore, it allows NULL.
- A NULL FOREIGN KEY value does not need to match a parent record.

**Output:**

```text
Query OK, 1 row affected
```

**Important:** If a FOREIGN KEY consists of multiple columns, MySQL does not require a matching parent row when at least one component of the child key is NULL.

## 10. Naming a FOREIGN KEY Constraint

We can assign a name to a FOREIGN KEY constraint using the `CONSTRAINT` keyword.

**Query:**

```sql
CREATE TABLE project
(
    project_id INT PRIMARY KEY,
    project_name VARCHAR(50),
    department_id INT,
    CONSTRAINT fk_project_department
        FOREIGN KEY (department_id)
        REFERENCES department(department_id)
);
```

**Explanation:**

- `fk_project_department` is the name of the FOREIGN KEY constraint.
- `department_id` is the FOREIGN KEY column.
- It references `department_id` in the department table.

**Output:**

```text
Query OK, 0 rows affected
```

Naming constraints makes them easier to identify when modifying or dropping them.

## 11. Adding a FOREIGN KEY to an Existing Table

We can add a FOREIGN KEY to an existing table using `ALTER TABLE`.

**Syntax:**

```sql
ALTER TABLE child_table
ADD CONSTRAINT constraint_name
FOREIGN KEY (child_column)
REFERENCES parent_table(parent_column);
```

**Example:**

First, create a child table without a FOREIGN KEY.

```sql
CREATE TABLE orders
(
    order_id INT PRIMARY KEY,
    order_name VARCHAR(50),
    department_id INT
);
```

Insert records with valid department IDs:

```sql
INSERT INTO orders VALUES
(1, 'Order A', 1),
(2, 'Order B', 2),
(3, 'Order C', 3);
```

Now add the FOREIGN KEY.

```sql
ALTER TABLE orders
ADD CONSTRAINT fk_orders_department
FOREIGN KEY (department_id)
REFERENCES department(department_id);
```

**Explanation:**

- `ALTER TABLE orders` modifies the existing table.
- `ADD CONSTRAINT fk_orders_department` adds a named constraint.
- `FOREIGN KEY (department_id)` identifies the child column.
- `REFERENCES department(department_id)` specifies the parent table and referenced column.

**Output:**

```text
Query OK, 3 rows affected
```

**Important:** Before adding a FOREIGN KEY, existing non-NULL child values must have matching parent values. Otherwise, MySQL will reject the constraint.

## 12. ON DELETE and ON UPDATE Actions

A FOREIGN KEY can define what happens when a referenced parent record is deleted or updated.

MySQL supports these referential actions:

1. RESTRICT
2. NO ACTION
3. CASCADE
4. SET NULL
5. SET DEFAULT

The behavior depends on the selected action and the storage engine. In InnoDB, NO ACTION is treated as RESTRICT, and SET DEFAULT is not supported as an effective referential action.

### 12.1 ON DELETE RESTRICT

RESTRICT prevents deleting a parent record while matching child records exist.

**Example:**

```sql
CREATE TABLE employee_restrict
(
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department_id INT,
    CONSTRAINT fk_employee_restrict
        FOREIGN KEY (department_id)
        REFERENCES department(department_id)
        ON DELETE RESTRICT
);
```

Insert a child record:

```sql
INSERT INTO employee_restrict VALUES
(201, 'Ravi', 1);
```

Try deleting the referenced parent record:

```sql
DELETE FROM department
WHERE department_id = 1;
```

**Explanation:**

Department `1` is referenced by an employee in `employee_restrict`.

Therefore, MySQL prevents deleting that department.

**Output:**

```text
ERROR 1451 (23000): Cannot delete or update a parent row: a foreign key constraint fails
```

### 12.2 ON DELETE CASCADE

CASCADE automatically deletes matching child records when the referenced parent record is deleted.

**Example:**

```sql
CREATE TABLE employee_cascade
(
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department_id INT,
    CONSTRAINT fk_employee_cascade
        FOREIGN KEY (department_id)
        REFERENCES department(department_id)
        ON DELETE CASCADE
);
```

Insert a child record:

```sql
INSERT INTO employee_cascade VALUES
(301, 'Kumar', 2);
```

Delete the referenced parent record:

```sql
DELETE FROM department
WHERE department_id = 2;
```

**Explanation:**

- Department `2` is deleted from the parent table.
- The matching employee record in `employee_cascade` is automatically deleted.
- This action applies only to the child records governed by this CASCADE constraint.

**Output:**

```text
Query OK, 1 row affected
```

### 12.3 ON DELETE SET NULL

SET NULL changes the matching child FOREIGN KEY value to NULL when the referenced parent record is deleted.

The child FOREIGN KEY column must allow NULL values.

**Example:**

```sql
CREATE TABLE employee_setnull
(
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department_id INT NULL,
    CONSTRAINT fk_employee_setnull
        FOREIGN KEY (department_id)
        REFERENCES department(department_id)
        ON DELETE SET NULL
);
```

Insert a child record:

```sql
INSERT INTO employee_setnull VALUES
(401, 'Raju', 3);
```

Delete the referenced parent record:

```sql
DELETE FROM department
WHERE department_id = 3;
```

**Explanation:**

- Department `3` is deleted.
- The matching employee record is not deleted.
- Its `department_id` value is changed to NULL.

Verify:

```sql
SELECT * FROM employee_setnull;
```

**Output:**

| employee_id | employee_name | department_id |
|---:|---|---|
| 401 | Raju | NULL |

### 12.4 ON UPDATE CASCADE

CASCADE can also be used when a referenced parent key is updated.

**Example:**

```sql
CREATE TABLE employee_update
(
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department_id INT,
    CONSTRAINT fk_employee_update
        FOREIGN KEY (department_id)
        REFERENCES department(department_id)
        ON UPDATE CASCADE
);
```

For a clean example, suppose department `1` still exists and insert:

```sql
INSERT INTO employee_update VALUES
(501, 'Manoj', 1);
```

Update the parent key:

```sql
UPDATE department
SET department_id = 10
WHERE department_id = 1;
```

**Explanation:**

- The parent department ID changes from `1` to `10`.
- The matching child FOREIGN KEY value is automatically updated from `1` to `10`.

Verify:

```sql
SELECT * FROM employee_update;
```

**Output:**

| employee_id | employee_name | department_id |
|---:|---|---:|
| 501 | Manoj | 10 |

**Important:** This example assumes department `1` has not already been deleted by an earlier example. Run related examples in a fresh test database or reset the sample tables before executing them.

## 13. Dropping a FOREIGN KEY Constraint

We can remove a FOREIGN KEY constraint using `ALTER TABLE ... DROP FOREIGN KEY`.

**Syntax:**

```sql
ALTER TABLE child_table
DROP FOREIGN KEY constraint_name;
```

**Example:**

```sql
ALTER TABLE project
DROP FOREIGN KEY fk_project_department;
```

**Explanation:**

- `ALTER TABLE project` modifies the project table.
- `DROP FOREIGN KEY fk_project_department` removes the specified FOREIGN KEY constraint.
- The `department_id` column remains in the table.
- Only the FOREIGN KEY relationship is removed.

**Output:**

```text
Query OK, 0 rows affected
```

**Important:** Dropping a FOREIGN KEY does not automatically remove the column or its index.

## 14. Checking FOREIGN KEY Information

### Method 1: Using SHOW CREATE TABLE

**Query:**

```sql
SHOW CREATE TABLE employee;
```

This displays the table definition, including its FOREIGN KEY definition.

### Method 2: Using INFORMATION_SCHEMA

**Query:**

```sql
SELECT
    CONSTRAINT_NAME,
    TABLE_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = DATABASE()
AND TABLE_NAME = 'employee'
AND REFERENCED_TABLE_NAME IS NOT NULL;
```

**Explanation:**

- `INFORMATION_SCHEMA.KEY_COLUMN_USAGE` contains information about key columns.
- `CONSTRAINT_NAME` displays the constraint name.
- `TABLE_NAME` displays the child table.
- `COLUMN_NAME` displays the child FOREIGN KEY column.
- `REFERENCED_TABLE_NAME` displays the parent table.
- `REFERENCED_COLUMN_NAME` displays the referenced parent column.
- `DATABASE()` returns the current database name.

This query helps identify the FOREIGN KEY relationships defined for the employee table.

## 15. Important Rules for FOREIGN KEY in MySQL

1. A FOREIGN KEY establishes a relationship between two tables.
2. The referenced table is called the parent table.
3. The table containing the FOREIGN KEY is called the child table.
4. The referenced parent key must be a PRIMARY KEY or a suitable UNIQUE key.
5. The parent and child columns must have compatible data types.
6. For integer columns, size and signedness must be compatible.
7. Both tables must use a storage engine that supports foreign keys, such as InnoDB.
8. A FOREIGN KEY column can contain NULL values unless declared NOT NULL.
9. A non-NULL FOREIGN KEY value must match a referenced parent key value.
10. A table can contain multiple FOREIGN KEY constraints.
11. A FOREIGN KEY can consist of multiple columns.
12. Foreign key columns are indexed by InnoDB when a suitable index is not already available.
13. A FOREIGN KEY can be named using the CONSTRAINT keyword.
14. ON DELETE and ON UPDATE define referential actions.
15. A FOREIGN KEY can be added using ALTER TABLE.
16. A FOREIGN KEY can be removed using ALTER TABLE ... DROP FOREIGN KEY.

## 16. Difference Between PRIMARY KEY and FOREIGN KEY

| PRIMARY KEY | FOREIGN KEY |
|---|---|
| Uniquely identifies records in its own table. | Establishes a relationship with a referenced key. |
| Does not allow NULL values. | Can allow NULL values if the column is nullable. |
| Does not allow duplicate key values. | Can contain duplicate values. |
| Only one PRIMARY KEY constraint is allowed per table. | Multiple FOREIGN KEY constraints can exist in a table. |
| A table's PRIMARY KEY is used to identify its records. | A FOREIGN KEY references a key in another or the same table. |
| Creates a unique index. | InnoDB ensures a suitable index exists for the FOREIGN KEY columns. |

## 17. Quick Revision

**Q1. What is a FOREIGN KEY?**

A FOREIGN KEY is a constraint used to establish a relationship between two tables and maintain referential integrity.

**Q2. What is a parent table?**

The table containing the referenced key is called the parent table.

**Q3. What is a child table?**

The table containing the FOREIGN KEY is called the child table.

**Q4. Can a FOREIGN KEY contain duplicate values?**

Yes. A FOREIGN KEY can contain duplicate values.

**Q5. Can a FOREIGN KEY contain NULL values?**

Yes, if the FOREIGN KEY column allows NULL values.

**Q6. Can a table have multiple FOREIGN KEY constraints?**

Yes. A table can have multiple FOREIGN KEY constraints.

**Q7. What is referential integrity?**

Referential integrity ensures that relationships between parent and child tables remain valid.

**Q8. What is ON DELETE CASCADE?**

It automatically deletes matching child records when the referenced parent record is deleted.

**Q9. What is ON DELETE SET NULL?**

It changes the matching child FOREIGN KEY value to NULL when the referenced parent record is deleted.

**Q10. What is ON UPDATE CASCADE?**

It automatically updates matching child FOREIGN KEY values when the referenced parent key is updated.

**Q11. How can we add a FOREIGN KEY to an existing table?**

Using `ALTER TABLE ... ADD CONSTRAINT ... FOREIGN KEY`.

**Q12. How can we remove a FOREIGN KEY?**

Using `ALTER TABLE ... DROP FOREIGN KEY constraint_name`.

**Q13. Which storage engine commonly supports FOREIGN KEY constraints in MySQL?**

InnoDB.

**Q14. What is the difference between PRIMARY KEY and FOREIGN KEY?**

A PRIMARY KEY uniquely identifies records in its own table, whereas a FOREIGN KEY establishes a relationship with a referenced key.

---

**Reference:** MySQL 8.4 Reference Manual – FOREIGN KEY Constraints and InnoDB Foreign Key Constraints.
