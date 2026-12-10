# CHECK CONSTRAINT IN MYSQL

## 1. What is a CHECK Constraint?

A **CHECK constraint** is used to enforce a condition on the values stored in a table.

It ensures that inserted or updated values satisfy a specified condition.

If a condition evaluates to FALSE, MySQL rejects the INSERT or UPDATE operation.

**Example:**

Suppose we have an employee table with a salary column.

We want to ensure that an employee's salary is always greater than zero.

We can define a CHECK constraint:

```sql
CHECK (salary > 0)
```

This means:
- Salary greater than zero is accepted.
- Salary equal to zero is rejected.
- Negative salary is rejected.

**Important:** MySQL has enforced CHECK constraints since MySQL 8.0.16. This documentation uses MySQL 8.4.

## 2. Syntax of CHECK Constraint

### Column-Level Syntax

A CHECK constraint can be defined along with a column.

```sql
CREATE TABLE table_name
(
    column1 datatype CHECK (condition),
    column2 datatype
);
```

### Table-Level Syntax

A CHECK constraint can also be defined separately after declaring the columns.

```sql
CREATE TABLE table_name
(
    column1 datatype,
    column2 datatype,
    CHECK (condition)
);
```

### Named CHECK Constraint Syntax

We can provide a name to a CHECK constraint using the `CONSTRAINT` keyword.

```sql
CREATE TABLE table_name
(
    column1 datatype,
    column2 datatype,
    CONSTRAINT constraint_name CHECK (condition)
);
```

## 3. Creating a Table with CHECK Constraint

**Example:**

Create an employee table where salary must be greater than zero.

**Query:**

```sql
CREATE TABLE employee
(
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    salary DECIMAL(10,2) CHECK (salary > 0)
);
```

**Explanation:**

- `employee_id` uniquely identifies each employee.
- `employee_name` stores the employee name.
- `salary` stores the employee salary.
- `CHECK (salary > 0)` ensures that salary must be greater than zero when it is not NULL.

**Output:**

```text
Query OK, 0 rows affected
```

## 4. Inserting Valid Records

A record is accepted when its salary satisfies the CHECK condition.

**Query:**

```sql
INSERT INTO employee VALUES
(101, 'Ravi', 25000),
(102, 'Kumar', 30000),
(103, 'Raju', 45000);
```

**Explanation:**

- Ravi's salary is 25000.
- Kumar's salary is 30000.
- Raju's salary is 45000.
- All three salary values are greater than zero.

Therefore, MySQL accepts all three records.

**Output:**

```text
Query OK, 3 rows affected
```

Verify the records:

```sql
SELECT * FROM employee;
```

**Output:**

| employee_id | employee_name | salary |
|---:|---|---:|
| 101 | Ravi | 25000.00 |
| 102 | Kumar | 30000.00 |
| 103 | Raju | 45000.00 |

## 5. Inserting a Record That Violates CHECK Constraint

Now try inserting a record with a negative salary.

**Query:**

```sql
INSERT INTO employee VALUES
(104, 'Suresh', -5000);
```

**Explanation:**

- The salary value is -5000.
- The CHECK condition is `salary > 0`.
- The condition evaluates to FALSE.
- Therefore, MySQL rejects the record.

**Output:**

```text
ERROR 3819 (HY000): Check constraint is violated.
```

## 6. Inserting a Record with Zero

A salary of zero also violates the condition `salary > 0`.

**Query:**

```sql
INSERT INTO employee VALUES
(105, 'Manoj', 0);
```

**Explanation:**

- The salary value is zero.
- Zero is not greater than zero.
- Therefore, the CHECK condition evaluates to FALSE.

**Output:**

```text
ERROR 3819 (HY000): Check constraint is violated.
```

## 7. CHECK Constraint with Age

We can use CHECK constraints to validate age values.

**Query:**

```sql
CREATE TABLE student
(
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    age INT CHECK (age >= 18)
);
```

**Explanation:**

- `age INT` stores the student's age.
- `CHECK (age >= 18)` requires a non-NULL age to be at least 18.

Insert a valid record:

```sql
INSERT INTO student VALUES
(1, 'Ravi', 22);
```

**Output:**

```text
Query OK, 1 row affected
```

Try inserting an invalid record:

```sql
INSERT INTO student VALUES
(2, 'Kumar', 16);
```

**Output:**

```text
ERROR 3819 (HY000): Check constraint is violated.
```

The age value 16 does not satisfy the condition.

## 8. CHECK Constraint with Multiple Conditions

We can use logical operators such as `AND` and `OR` inside CHECK conditions.

### Example 1: Using AND

Suppose a student must be at least 18 years old and have marks between 0 and 100.

**Query:**

```sql
CREATE TABLE student_details
(
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    age INT,
    marks DECIMAL(5,2),
    CHECK (age >= 18 AND marks >= 0 AND marks <= 100)
);
```

**Explanation:**

The CHECK constraint contains three conditions:

1. `age >= 18` ensures the age is at least 18.
2. `marks >= 0` ensures marks are not negative.
3. `marks <= 100` ensures marks do not exceed 100.

All three conditions must be TRUE for the row to satisfy the constraint.

Insert a valid record:

```sql
INSERT INTO student_details VALUES
(101, 'Ravi', 22, 85);
```

**Output:**

```text
Query OK, 1 row affected
```

Insert an invalid record:

```sql
INSERT INTO student_details VALUES
(102, 'Kumar', 17, 85);
```

**Output:**

```text
ERROR 3819 (HY000): Check constraint is violated.
```

### Example 2: Using OR

Suppose an employee must belong to either the HR or IT department.

**Query:**

```sql
CREATE TABLE employee_department
(
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department VARCHAR(20),
    CHECK (department = 'HR' OR department = 'IT')
);
```

**Explanation:**

- The department can be HR.
- The department can be IT.
- Other department values are rejected when the CHECK condition evaluates to FALSE.

Insert a valid record:

```sql
INSERT INTO employee_department VALUES
(101, 'Ravi', 'HR');
```

**Output:**

```text
Query OK, 1 row affected
```

Insert an invalid record:

```sql
INSERT INTO employee_department VALUES
(102, 'Kumar', 'Finance');
```

**Output:**

```text
ERROR 3819 (HY000): Check constraint is violated.
```

## 9. Named CHECK Constraint

We can assign a name to a CHECK constraint using the `CONSTRAINT` keyword.

**Query:**

```sql
CREATE TABLE product
(
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    price DECIMAL(10,2),
    CONSTRAINT chk_product_price CHECK (price > 0)
);
```

**Explanation:**

- `chk_product_price` is the name of the CHECK constraint.
- `CHECK (price > 0)` ensures that the price must be greater than zero when it is not NULL.
- Naming constraints makes them easier to identify when modifying or dropping them.

**Output:**

```text
Query OK, 0 rows affected
```

## 10. Adding a CHECK Constraint to an Existing Table

We can add a CHECK constraint to an existing table using `ALTER TABLE`.

**Syntax:**

```sql
ALTER TABLE table_name
ADD CONSTRAINT constraint_name
CHECK (condition);
```

**Example:**

First, create a table without a CHECK constraint.

```sql
CREATE TABLE product_details
(
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    price DECIMAL(10,2)
);
```

Insert valid records:

```sql
INSERT INTO product_details VALUES
(1, 'Keyboard', 1200),
(2, 'Mouse', 500),
(3, 'Monitor', 10000);
```

Now add a CHECK constraint:

```sql
ALTER TABLE product_details
ADD CONSTRAINT chk_product_details_price
CHECK (price > 0);
```

**Explanation:**

- `ALTER TABLE product_details` modifies the existing table.
- `ADD CONSTRAINT` adds a new constraint.
- `chk_product_details_price` is the constraint name.
- `CHECK (price > 0)` ensures that price must be greater than zero when it is not NULL.

MySQL validates existing rows when adding an enforced CHECK constraint. If existing rows violate the condition, the operation fails.

**Output:**

```text
Query OK, 0 rows affected
```

## 11. CHECK Constraint During UPDATE

A CHECK constraint is also evaluated when existing records are updated.

**Example:**

Consider the employee table created earlier with:

```sql
CHECK (salary > 0)
```

Update a salary with a valid value:

```sql
UPDATE employee
SET salary = 35000
WHERE employee_id = 101;
```

**Output:**

```text
Query OK, 1 row affected
```

Now try updating the salary with a negative value:

```sql
UPDATE employee
SET salary = -1000
WHERE employee_id = 101;
```

**Explanation:**

- The new salary is -1000.
- The CHECK condition requires salary to be greater than zero.
- The new value violates the condition.
- Therefore, MySQL rejects the UPDATE.

**Output:**

```text
ERROR 3819 (HY000): Check constraint is violated.
```

The existing salary remains unchanged.

## 12. CHECK Constraint and NULL Values

An important rule of CHECK constraints is that a condition is considered satisfied when it evaluates to TRUE or UNKNOWN.

A comparison involving NULL usually evaluates to UNKNOWN.

Therefore, a CHECK constraint alone does not prevent NULL values.

**Example:**

```sql
CREATE TABLE employee_check
(
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    salary DECIMAL(10,2) CHECK (salary > 0)
);
```

Insert a record with NULL salary:

```sql
INSERT INTO employee_check VALUES
(101, 'Ravi', NULL);
```

**Output:**

```text
Query OK, 1 row affected
```

**Explanation:**

- The salary value is NULL.
- The expression `salary > 0` evaluates to UNKNOWN.
- MySQL accepts a CHECK expression that evaluates to UNKNOWN.

If we want to prevent NULL salary values, we must use NOT NULL together with CHECK.

**Query:**

```sql
CREATE TABLE employee_salary
(
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    salary DECIMAL(10,2) NOT NULL,
    CHECK (salary > 0)
);
```

Now:

- NOT NULL prevents NULL salary values.
- CHECK prevents zero and negative salary values.

Both rules are enforced.

## 13. Removing a CHECK Constraint

We can remove a CHECK constraint using `ALTER TABLE ... DROP CHECK`.

**Syntax:**

```sql
ALTER TABLE table_name
DROP CHECK constraint_name;
```

**Example:**

```sql
ALTER TABLE product
DROP CHECK chk_product_price;
```

**Explanation:**

- `ALTER TABLE product` modifies the product table.
- `DROP CHECK chk_product_price` removes the named CHECK constraint.
- The price column remains in the table.
- The CHECK condition is no longer enforced by that constraint.

**Output:**

```text
Query OK, 0 rows affected
```

## 14. Enforced and NOT ENFORCED CHECK Constraints

MySQL supports enforced and NOT ENFORCED CHECK constraints.

### ENFORCED

An enforced CHECK constraint is actively checked when rows are inserted or updated.

**Example:**

```sql
CREATE TABLE employee_enforced
(
    employee_id INT PRIMARY KEY,
    salary DECIMAL(10,2),
    CONSTRAINT chk_salary_enforced
        CHECK (salary > 0) ENFORCED
);
```

Here, MySQL enforces the condition `salary > 0`.

### NOT ENFORCED

A NOT ENFORCED CHECK constraint is defined in the table but is not checked when rows are inserted or updated.

**Example:**

```sql
CREATE TABLE employee_not_enforced
(
    employee_id INT PRIMARY KEY,
    salary DECIMAL(10,2),
    CONSTRAINT chk_salary_not_enforced
        CHECK (salary > 0) NOT ENFORCED
);
```

Here, the CHECK condition is recorded but not enforced.

**Important:**

- CHECK constraints are enforced by default in MySQL 8.4.
- We can explicitly specify `ENFORCED` or `NOT ENFORCED`.
- A NOT ENFORCED CHECK constraint does not prevent rows from violating its condition.

## 15. Checking CHECK Constraint Information

We can inspect CHECK constraints using `SHOW CREATE TABLE` and the `INFORMATION_SCHEMA` database.

### Method 1: Using SHOW CREATE TABLE

**Query:**

```sql
SHOW CREATE TABLE product;
```

This displays the table definition, including its CHECK constraint.

### Method 2: Using INFORMATION_SCHEMA.TABLE_CONSTRAINTS

**Query:**

```sql
SELECT
    CONSTRAINT_NAME,
    TABLE_NAME,
    CONSTRAINT_TYPE,
    ENFORCED
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = DATABASE()
AND TABLE_NAME = 'product'
AND CONSTRAINT_TYPE = 'CHECK';
```

**Explanation:**

- `INFORMATION_SCHEMA.TABLE_CONSTRAINTS` contains information about table constraints.
- `CONSTRAINT_NAME` displays the constraint name.
- `TABLE_NAME` displays the table name.
- `CONSTRAINT_TYPE` identifies the constraint type.
- `ENFORCED` indicates whether the CHECK constraint is enforced.

### Method 3: Using INFORMATION_SCHEMA.CHECK_CONSTRAINTS

**Query:**

```sql
SELECT
    CONSTRAINT_NAME,
    CHECK_CLAUSE,
    ENFORCED
FROM INFORMATION_SCHEMA.CHECK_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = DATABASE();
```

This query displays CHECK constraint names, their conditions, and their enforcement status in the current database.

## 16. Difference Between CHECK and NOT NULL

| CHECK | NOT NULL |
|---|---|
| Enforces a specified condition on values. | Prevents NULL values. |
| Can validate ranges and logical conditions. | Only controls whether NULL is allowed. |
| Can be used with conditions such as `salary > 0`. | Does not validate whether salary is positive. |
| A condition evaluating to UNKNOWN is accepted. | Explicitly prevents NULL values. |
| Can be combined with NOT NULL. | Can be combined with CHECK. |

## 17. Important Points to Remember

1. CHECK is used to enforce a condition on column values or combinations of columns.
2. A CHECK condition must evaluate to TRUE or UNKNOWN for the row to be accepted.
3. A condition evaluating to FALSE causes MySQL to reject the INSERT or UPDATE.
4. CHECK constraints can be defined at the column level or table level.
5. We can name a CHECK constraint using the CONSTRAINT keyword.
6. CHECK constraints are enforced by default in MySQL 8.4.
7. We can use AND and OR inside CHECK conditions.
8. CHECK constraints are evaluated during INSERT and UPDATE operations.
9. CHECK alone does not prevent NULL values.
10. We can combine CHECK with NOT NULL when NULL values must also be prevented.
11. We can add a CHECK constraint to an existing table using ALTER TABLE.
12. We can remove a CHECK constraint using ALTER TABLE ... DROP CHECK.
13. MySQL supports ENFORCED and NOT ENFORCED CHECK constraints.
14. CHECK expressions cannot contain subqueries.
15. Existing rows are validated when an enforced CHECK constraint is added.

## 18. Quick Revision

**Q1. What is a CHECK constraint?**

A CHECK constraint enforces a specified condition on values stored in a table.

**Q2. Does CHECK allow negative values when the condition is salary greater than zero?**

No. Negative values violate the condition.

**Q3. Can CHECK constraints be defined at the column level?**

Yes. They can be defined at the column level or table level.

**Q4. What is a named CHECK constraint?**

A CHECK constraint assigned a name using the CONSTRAINT keyword.

**Q5. Does MySQL enforce CHECK constraints by default?**

Yes. MySQL 8.4 enforces CHECK constraints by default.

**Q6. Can CHECK constraints be used during UPDATE operations?**

Yes. MySQL checks the condition when rows are updated.

**Q7. Does CHECK alone prevent NULL values?**

No. A CHECK condition that evaluates to UNKNOWN is accepted.

**Q8. How can we prevent NULL values and invalid values together?**

Use NOT NULL together with CHECK.

**Q9. How can we add a CHECK constraint to an existing table?**

Using `ALTER TABLE ... ADD CONSTRAINT ... CHECK`.

**Q10. How can we remove a CHECK constraint?**

Using `ALTER TABLE ... DROP CHECK constraint_name`.

**Q11. What is NOT ENFORCED?**

It defines a CHECK constraint without checking the condition during INSERT and UPDATE operations.

**Q12. Which command can display CHECK constraint information?**

We can use `SHOW CREATE TABLE` or query the INFORMATION_SCHEMA tables.

---

**Reference:** MySQL 8.4 Reference Manual – CHECK Constraints and ALTER TABLE Statement.
