# DEFAULT CONSTRAINT IN MYSQL

## 1. What is a DEFAULT?

A **DEFAULT** is a column attribute that specifies a value automatically when an `INSERT` statement does not provide a value for that column.

It helps avoid inserting the same value repeatedly when a column commonly uses a particular value.

**Example:**

Consider an employee table:

| employee_id | employee_name | city |
|---:|---|---|
| 101 | Ravi | Bangalore |
| 102 | Kumar | Hyderabad |
| 103 | Raju | Bangalore |

Suppose most employees belong to Bangalore.

We can define `Bangalore` as the DEFAULT value for the `city` column.

When we insert an employee without specifying the city, MySQL uses `Bangalore` automatically.

## 2. Syntax of DEFAULT

```sql
CREATE TABLE table_name
(
    column1 datatype,
    column2 datatype DEFAULT default_value,
    column3 datatype
);
```

**Explanation:**

- `DEFAULT` specifies the value to use when an INSERT statement omits the column.
- `default_value` is the value assigned automatically.
- The default value must be compatible with the column's data type.

## 3. Creating a Table with DEFAULT

**Query:**

```sql
CREATE TABLE employee
(
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    city VARCHAR(50) DEFAULT 'Bangalore'
);
```

**Explanation:**

- `employee_id` uniquely identifies each employee.
- `employee_name` stores the employee name.
- `city` stores the employee's city.
- `DEFAULT 'Bangalore'` specifies Bangalore as the default city.

**Output:**

```text
Query OK, 0 rows affected
```

## 4. Inserting Records Without Specifying the DEFAULT Column

When we omit a column that has a DEFAULT value, MySQL automatically uses that default value.

**Query:**

```sql
INSERT INTO employee (employee_id, employee_name)
VALUES (101, 'Ravi');
```

**Explanation:**

- We provide values for `employee_id` and `employee_name`.
- We do not provide a value for `city`.
- MySQL automatically assigns `Bangalore` to the city column.

**Output:**

```text
Query OK, 1 row affected
```

Verify the record:

```sql
SELECT * FROM employee;
```

**Output:**

| employee_id | employee_name | city |
|---:|---|---|
| 101 | Ravi | Bangalore |

## 5. Inserting Records by Providing a Different Value

We can override the DEFAULT value by explicitly providing another value.

**Query:**

```sql
INSERT INTO employee
VALUES (102, 'Kumar', 'Hyderabad');
```

**Explanation:**

- We explicitly provide `Hyderabad` for the city column.
- MySQL uses the supplied value instead of the DEFAULT value.

**Output:**

```text
Query OK, 1 row affected
```

Verify:

```sql
SELECT * FROM employee;
```

**Output:**

| employee_id | employee_name | city |
|---:|---|---|
| 101 | Ravi | Bangalore |
| 102 | Kumar | Hyderabad |

## 6. Inserting Multiple Records with DEFAULT

We can insert multiple records and allow MySQL to apply the DEFAULT value wherever the city column is omitted.

**Query:**

```sql
INSERT INTO employee (employee_id, employee_name)
VALUES
(103, 'Raju'),
(104, 'Suresh'),
(105, 'Manoj');
```

**Explanation:**

- We insert three employee records.
- We omit the city column from the INSERT statement.
- MySQL assigns `Bangalore` to the city column for all three records.

**Output:**

```text
Query OK, 3 rows affected
```

Verify:

```sql
SELECT * FROM employee;
```

**Output:**

| employee_id | employee_name | city |
|---:|---|---|
| 101 | Ravi | Bangalore |
| 102 | Kumar | Hyderabad |
| 103 | Raju | Bangalore |
| 104 | Suresh | Bangalore |
| 105 | Manoj | Bangalore |

## 7. Difference Between Omitting a Column and Providing NULL

This is an important concept when working with DEFAULT values.

### Example 1: Omitting the Column

**Query:**

```sql
INSERT INTO employee (employee_id, employee_name)
VALUES (106, 'Arun');
```

**Output:**

```text
Query OK, 1 row affected
```

The city column is omitted, so MySQL uses the DEFAULT value `Bangalore`.

### Example 2: Explicitly Providing NULL

**Query:**

```sql
INSERT INTO employee
VALUES (107, 'Ajay', NULL);
```

**Output:**

```text
Query OK, 1 row affected
```

The city column is nullable because it was not declared NOT NULL. Therefore, the explicitly supplied NULL is stored instead of the DEFAULT value.

**Important Difference:**

| Situation | Result |
|---|---|
| Column omitted from INSERT | DEFAULT value is used. |
| Explicit DEFAULT keyword supplied | DEFAULT value is used. |
| Explicit NULL supplied to a nullable column | NULL is stored. |
| Explicit value supplied | Supplied value is stored. |

A DEFAULT value does not automatically replace an explicitly supplied NULL.

## 8. Using the DEFAULT Keyword in INSERT

We can explicitly request the default value using the `DEFAULT` keyword.

**Query:**

```sql
INSERT INTO employee
VALUES (108, 'Kiran', DEFAULT);
```

**Explanation:**

- `DEFAULT` tells MySQL to use the default value defined for the city column.
- Therefore, MySQL inserts `Bangalore`.

**Output:**

```text
Query OK, 1 row affected
```

Verify:

```sql
SELECT * FROM employee
WHERE employee_id = 108;
```

**Output:**

| employee_id | employee_name | city |
|---:|---|---|
| 108 | Kiran | Bangalore |

## 9. Creating a DEFAULT for Numeric Columns

DEFAULT values are not limited to string columns. We can also define them for numeric columns.

**Query:**

```sql
CREATE TABLE product
(
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    quantity INT DEFAULT 0,
    price DECIMAL(10,2) DEFAULT 100.00
);
```

**Explanation:**

- `quantity INT DEFAULT 0` assigns zero when quantity is omitted.
- `price DECIMAL(10,2) DEFAULT 100.00` assigns 100.00 when price is omitted.

**Output:**

```text
Query OK, 0 rows affected
```

Insert a record:

```sql
INSERT INTO product (product_id, product_name)
VALUES (1, 'Keyboard');
```

**Output:**

```text
Query OK, 1 row affected
```

Verify:

```sql
SELECT * FROM product;
```

**Output:**

| product_id | product_name | quantity | price |
|---:|---|---:|---:|
| 1 | Keyboard | 0 | 100.00 |

## 10. Adding a DEFAULT to an Existing Table

We can add or change a column's DEFAULT value using `ALTER TABLE ... ALTER COLUMN ... SET DEFAULT`.

**Syntax:**

```sql
ALTER TABLE table_name
ALTER COLUMN column_name SET DEFAULT default_value;
```

**Example:**

Create a table without a DEFAULT value:

```sql
CREATE TABLE customer
(
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);
```

Now add a DEFAULT value:

```sql
ALTER TABLE customer
ALTER COLUMN city SET DEFAULT 'Bangalore';
```

**Explanation:**

- `ALTER TABLE customer` modifies the existing customer table.
- `ALTER COLUMN city SET DEFAULT` defines a DEFAULT for the city column.
- `'Bangalore'` becomes the default value for future inserts that omit the city column.

**Output:**

```text
Query OK, 0 rows affected
```

Insert a record without specifying city:

```sql
INSERT INTO customer (customer_id, customer_name)
VALUES (1, 'Ravi');
```

Verify:

```sql
SELECT * FROM customer;
```

**Output:**

| customer_id | customer_name | city |
|---:|---|---|
| 1 | Ravi | Bangalore |

## 11. Removing a DEFAULT Value

We can remove an existing DEFAULT value using `ALTER TABLE ... ALTER COLUMN ... DROP DEFAULT`.

**Syntax:**

```sql
ALTER TABLE table_name
ALTER COLUMN column_name DROP DEFAULT;
```

**Example:**

```sql
ALTER TABLE customer
ALTER COLUMN city DROP DEFAULT;
```

**Explanation:**

- `ALTER TABLE customer` modifies the customer table.
- `ALTER COLUMN city DROP DEFAULT` removes the DEFAULT value from the city column.
- Future inserts that omit city will no longer use the previously defined DEFAULT value.

**Output:**

```text
Query OK, 0 rows affected
```

**Important:** Removing a DEFAULT does not delete or modify existing records. It only removes the column's explicit DEFAULT definition.

## 12. DEFAULT with NOT NULL

DEFAULT and NOT NULL can be used together.

- NOT NULL prevents storing NULL values.
- DEFAULT supplies a value when the column is omitted from an INSERT statement.

**Query:**

```sql
CREATE TABLE student
(
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    status VARCHAR(20) NOT NULL DEFAULT 'Active'
);
```

**Explanation:**

- `status` cannot contain NULL.
- If status is omitted during insertion, MySQL uses `Active`.

Insert a record:

```sql
INSERT INTO student (student_id, student_name)
VALUES (101, 'Ravi');
```

**Output:**

```text
Query OK, 1 row affected
```

Verify:

```sql
SELECT * FROM student;
```

**Output:**

| student_id | student_name | status |
|---:|---|---|
| 101 | Ravi | Active |

Now try inserting NULL explicitly:

```sql
INSERT INTO student
VALUES (102, 'Kumar', NULL);
```

**Output:**

```text
ERROR 1048 (23000): Column 'status' cannot be null
```

The DEFAULT value is not used here because NULL was explicitly supplied.

## 13. DEFAULT with CURRENT_TIMESTAMP

MySQL supports `CURRENT_TIMESTAMP` as a default expression for TIMESTAMP and DATETIME columns.

It is commonly used to store the date and time when a record is created.

**Query:**

```sql
CREATE TABLE orders
(
    order_id INT PRIMARY KEY,
    order_name VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

**Explanation:**

- `created_at` stores the date and time when the record is created.
- `DEFAULT CURRENT_TIMESTAMP` automatically assigns the current timestamp when the column is omitted.

Insert a record:

```sql
INSERT INTO orders (order_id, order_name)
VALUES (1, 'Laptop');
```

Verify:

```sql
SELECT * FROM orders;
```

**Sample Output:**

| order_id | order_name | created_at |
|---:|---|---|
| 1 | Laptop | 2026-12-09 10:30:00 |

The timestamp shown is an illustrative sample. The actual value depends on the server's current date and time.

## 14. Checking DEFAULT Values

We can inspect a table's DEFAULT values using `DESCRIBE` or `SHOW CREATE TABLE`.

### Method 1: Using DESCRIBE

**Query:**

```sql
DESCRIBE employee;
```

**Sample Output:**

| Field | Type | Null | Key | Default | Extra |
|---|---|---|---|---|---|
| employee_id | int | NO | PRI | NULL | |
| employee_name | varchar(50) | YES | | NULL | |
| city | varchar(50) | YES | | Bangalore | |

The `Default` column displays the default value defined for each column.

### Method 2: Using SHOW CREATE TABLE

**Query:**

```sql
SHOW CREATE TABLE employee;
```

This displays the table definition, including the DEFAULT value assigned to the city column.

## 15. Important Points to Remember

1. DEFAULT is a column attribute that specifies a value used when an INSERT statement omits that column.
2. DEFAULT values can be defined for different data types when the value is compatible with the column.
3. An explicitly supplied value overrides the DEFAULT value.
4. Explicitly supplying NULL does not automatically use the DEFAULT value.
5. The DEFAULT keyword can be used explicitly in INSERT statements.
6. DEFAULT can be used together with NOT NULL.
7. DEFAULT values can be added or changed using ALTER TABLE.
8. DEFAULT values can be removed using ALTER TABLE.
9. Removing a DEFAULT does not affect existing records.
10. CURRENT_TIMESTAMP can be used as a default for TIMESTAMP and DATETIME columns.
11. DEFAULT does not mean that a column is automatically NOT NULL.
12. DEFAULT is technically a column default-value specification, rather than a constraint of the same kind as PRIMARY KEY, FOREIGN KEY, or UNIQUE.

## 16. Quick Revision

**Q1. What is DEFAULT in MySQL?**

DEFAULT specifies a value that MySQL uses when an INSERT statement omits the corresponding column.

**Q2. What happens when we omit a column that has a DEFAULT value?**

MySQL automatically uses the defined DEFAULT value.

**Q3. Can we override a DEFAULT value?**

Yes. We can provide another value explicitly in the INSERT statement.

**Q4. What happens when we explicitly insert NULL into a nullable column with a DEFAULT value?**

NULL is stored. The DEFAULT value is not used.

**Q5. How can we explicitly insert a DEFAULT value?**

We can use the `DEFAULT` keyword in the INSERT statement.

**Q6. Can DEFAULT and NOT NULL be used together?**

Yes. DEFAULT supplies a value when the column is omitted, while NOT NULL prevents NULL values.

**Q7. How can we add a DEFAULT value to an existing column?**

Using `ALTER TABLE ... ALTER COLUMN ... SET DEFAULT`.

**Q8. How can we remove a DEFAULT value?**

Using `ALTER TABLE ... ALTER COLUMN ... DROP DEFAULT`.

**Q9. Does removing a DEFAULT value affect existing records?**

No. It only removes the DEFAULT definition for future inserts.

**Q10. Can CURRENT_TIMESTAMP be used as a DEFAULT value?**

Yes. It can be used as a DEFAULT expression for TIMESTAMP and DATETIME columns.

**Q11. Is DEFAULT technically a constraint like PRIMARY KEY or FOREIGN KEY?**

No. It is a column default-value specification.

---

**Reference:** MySQL 8.4 Reference Manual – Data Type Default Values and ALTER TABLE Statement.
