
# MySQL vs SQLite

## 1. Introduction

MySQL and SQLite are relational database management systems (RDBMS), but they are designed for different environments and use cases.

Both support SQL for creating, modifying, retrieving, and managing relational data. However, they differ significantly in architecture, deployment, data types, concurrency, administration, and scalability.

### 1.1 What is MySQL?

MySQL is a client-server relational database management system.

- It runs as a database server.
- Applications connect to the server through a network or local connection.
- It supports multiple users and concurrent database connections.
- It supports multiple storage engines, with InnoDB as the default storage engine in MySQL 8.4.
- It is commonly used in web applications, enterprise applications, and backend systems.

### 1.2 What is SQLite?

SQLite is a lightweight, embedded relational database engine.

- It does not require a separate database server.
- The database is generally stored in a single file.
- The application directly uses the SQLite database engine through a library.
- It requires minimal configuration and administration.
- It is commonly used in mobile applications, desktop applications, embedded systems, and local data storage.

### 1.3 Basic Difference

| Feature | MySQL | SQLite |
|---|---|---|
| Database type | Client-server RDBMS | Embedded RDBMS |
| Architecture | Client-server | Serverless |
| Installation | Database server installation | Library integration or application support |
| Database storage | Managed by database server | Usually a single database file |
| Network access | Supported | No built-in database network server |
| Multiple users | Designed for concurrent users | Supports multiple readers but limited concurrent writers |
| Administration | Requires server administration | Minimal administration |
| Scalability | Suitable for larger server applications | Suitable for embedded and local applications |
| Default storage | InnoDB | SQLite database file format |
| Common use | Web and enterprise applications | Mobile, desktop, and embedded applications |

---

## 2. Architecture Differences

### 2.1 MySQL Architecture

MySQL follows a client-server architecture.

The application sends SQL statements to the MySQL server. The server processes those statements and returns the results.

**Execution flow:**

1. Application establishes a connection with MySQL.
2. Application sends an SQL query.
3. MySQL server receives the query.
4. MySQL processes the query.
5. The storage engine accesses or modifies the data.
6. MySQL returns the result to the application.

### 2.2 SQLite Architecture

SQLite follows an embedded, serverless architecture.

The application directly communicates with the SQLite library. The library reads from and writes to the database file.

**Execution flow:**

1. Application opens the SQLite database file.
2. Application sends an SQL statement through the SQLite library.
3. SQLite processes the statement.
4. SQLite reads or modifies the database file.
5. SQLite returns the result to the application.

### 2.3 Architecture Comparison

| Feature | MySQL | SQLite |
|---|---|---|
| Separate server process | Required | Not required |
| Database engine | Server-side engine | Embedded library |
| Application connection | Connects to database server | Uses database library |
| Database communication | Client-server protocol | Direct library calls |
| Configuration | Server configuration available | Minimal configuration |
| Remote database access | Built-in client-server access | Requires an application or external service layer |

**Important:** SQLite is not a small MySQL server. Its architecture is fundamentally different.

---

## 3. Installation and Setup

### 3.1 MySQL Setup

MySQL generally requires:

- MySQL Server installation.
- Server configuration.
- User account creation.
- Authentication and permission management.
- Database creation.
- Client tools such as MySQL Workbench or the MySQL command-line client.

Example:

```sql
CREATE DATABASE company_db;

USE company_db;
```

### 3.2 SQLite Setup

SQLite does not require a separate database server.

An application can open or create a database file directly.

Example using the SQLite command-line tool:

```sql
.open company.db
```

This opens the database file or creates it if it does not exist.

A table can then be created:

```sql
CREATE TABLE employee (
    emp_id INTEGER PRIMARY KEY,
    emp_name TEXT,
    salary REAL
);
```

### 3.3 Setup Comparison

| Feature | MySQL | SQLite |
|---|---|---|
| Server installation | Required | Not required |
| Database creation | CREATE DATABASE | Open or create a database file |
| Database selection | USE database_name | Open the required database file |
| Server configuration | Available | Not applicable in the same way |
| User creation | Supported | No equivalent built-in database-user system |
| Initial setup | More steps | Simple |

**Important:** SQLite does not support the MySQL `CREATE DATABASE` and `USE` commands. A database is generally represented by a file that the application opens.

---

## 4. SQL Syntax Differences

Both systems support many common SQL statements.

However, certain commands and syntax rules differ.

### 4.1 Creating a Table

**MySQL:**

```sql
CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100),
    salary DECIMAL(10,2)
);
```

**SQLite:**

```sql
CREATE TABLE employee (
    emp_id INTEGER PRIMARY KEY,
    emp_name TEXT,
    salary NUMERIC
);
```

SQLite uses a dynamic type system and type affinity, so its column declarations behave differently from MySQL's strict column data types.

### 4.2 Inserting Records

Both databases support the standard INSERT statement.

**MySQL:**

```sql
INSERT INTO employee
VALUES (101, 'Ravi', 35000.00);
```

**SQLite:**

```sql
INSERT INTO employee
VALUES (101, 'Ravi', 35000.00);
```

### 4.3 Retrieving Records

The basic SELECT syntax is similar.

```sql
SELECT *
FROM employee;
```

### 4.4 Updating Records

Both support UPDATE.

```sql
UPDATE employee
SET salary = 40000
WHERE emp_id = 101;
```

### 4.5 Deleting Records

Both support DELETE.

```sql
DELETE FROM employee
WHERE emp_id = 101;
```

### 4.6 Limiting Records

Both support LIMIT.

**MySQL:**

```sql
SELECT *
FROM employee
LIMIT 5;
```

**SQLite:**

```sql
SELECT *
FROM employee
LIMIT 5;
```

Both also support OFFSET.

```sql
SELECT *
FROM employee
LIMIT 5 OFFSET 10;
```

This retrieves up to five records after skipping the first ten records.

### 4.7 Identifier Quoting

MySQL commonly uses backticks for identifiers.

```sql
SELECT `emp_name`
FROM `employee`;
```

SQLite supports double quotes for identifiers and also accepts backticks for compatibility.

```sql
SELECT "emp_name"
FROM "employee";
```

**Important:** Prefer standard double-quoted identifiers when writing portable SQLite SQL, and avoid relying on SQLite's historical compatibility quoting behavior.

---

## 5. Data Type Differences

One of the most important differences between MySQL and SQLite is their type system.

### 5.1 MySQL Data Types

MySQL provides dedicated data types for different categories of information.

Examples:

| Category | MySQL Data Types |
|---|---|
| Integer | TINYINT, SMALLINT, INT, BIGINT |
| Decimal | DECIMAL, NUMERIC |
| Floating point | FLOAT, DOUBLE |
| Character | CHAR, VARCHAR |
| Text | TINYTEXT, TEXT, MEDIUMTEXT, LONGTEXT |
| Date | DATE |
| Time | TIME |
| Date and time | DATETIME, TIMESTAMP |
| Binary | BINARY, VARBINARY, BLOB |
| Boolean-like | BOOLEAN, BOOL |

### 5.2 SQLite Data Types

SQLite uses five storage classes:

1. NULL
2. INTEGER
3. REAL
4. TEXT
5. BLOB

SQLite uses type affinity to determine how values are stored and converted.

Common declared type names include:

- INTEGER
- REAL
- TEXT
- BLOB
- NUMERIC

### 5.3 Data Type Comparison

| Feature | MySQL | SQLite |
|---|---|---|
| Type system | Primarily static typing | Dynamic typing with type affinity |
| Integer | INT, BIGINT, etc. | INTEGER |
| Decimal | DECIMAL(p,s) | NUMERIC affinity |
| Floating point | FLOAT, DOUBLE | REAL |
| Variable character | VARCHAR(n) | TEXT affinity |
| Large text | TEXT family | TEXT |
| Binary data | BLOB family | BLOB |
| Date | DATE | No dedicated date storage class |
| Time | TIME | No dedicated time storage class |
| Date and time | DATETIME, TIMESTAMP | Commonly TEXT, REAL, or INTEGER |
| Boolean | BOOLEAN alias for TINYINT(1) | Stored using INTEGER values, commonly 0 and 1 |

### 5.4 Understanding Dynamic Typing in SQLite

In MySQL, a column declared as INT is designed to store integer values.

In SQLite, a column can have a declared type, but the actual stored value is governed by its storage class and the column's affinity.

Example:

```sql
CREATE TABLE sample (
    value_column INTEGER
);

INSERT INTO sample
VALUES (100);

INSERT INTO sample
VALUES ('Hello');
```

SQLite can store the text value in an INTEGER-affinity column if it cannot be converted into an integer.

This is different from the normal strict behavior expected from a MySQL INT column.

### 5.5 SQLite STRICT Tables

SQLite also supports STRICT tables.

STRICT tables enforce stricter type checking than ordinary SQLite tables.

Example:

```sql
CREATE TABLE employee (
    emp_id INTEGER PRIMARY KEY,
    emp_name TEXT,
    salary REAL
) STRICT;
```

STRICT tables accept only a limited set of declared type names and reject values that cannot be losslessly converted to the required type.

**Important:** SQLite's STRICT mode does not make its type system identical to MySQL's.

---

## 6. AUTO_INCREMENT vs INTEGER PRIMARY KEY

Both databases support automatically generated integer identifiers, but their mechanisms differ.

### 6.1 MySQL AUTO_INCREMENT

MySQL uses AUTO_INCREMENT.

Example:

```sql
CREATE TABLE employee (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_name VARCHAR(100)
);
```

Insert:

```sql
INSERT INTO employee (emp_name)
VALUES ('Ravi');
```

MySQL automatically generates the value for `emp_id`.

### 6.2 SQLite INTEGER PRIMARY KEY

SQLite uses INTEGER PRIMARY KEY.

Example:

```sql
CREATE TABLE employee (
    emp_id INTEGER PRIMARY KEY,
    emp_name TEXT
);
```

Insert:

```sql
INSERT INTO employee (emp_name)
VALUES ('Ravi');
```

SQLite automatically generates an integer row identifier when the INTEGER PRIMARY KEY column is omitted or assigned NULL.

### 6.3 SQLite AUTOINCREMENT Keyword

SQLite also supports the AUTOINCREMENT keyword.

Example:

```sql
CREATE TABLE employee (
    emp_id INTEGER PRIMARY KEY AUTOINCREMENT,
    emp_name TEXT
);
```

The AUTOINCREMENT keyword prevents automatic reuse of previously committed ROWIDs in the table.

However, it introduces additional overhead and is not required for ordinary automatic integer key generation.

### 6.4 Comparison

| Feature | MySQL | SQLite |
|---|---|---|
| Automatic integer generation | AUTO_INCREMENT | INTEGER PRIMARY KEY |
| Additional keyword | AUTO_INCREMENT | AUTOINCREMENT is optional |
| Default generation | Supported | Supported |
| Sequence behavior | Managed by MySQL | Based on ROWID allocation |
| Avoid reuse of previously committed generated IDs | Not the same mechanism | AUTOINCREMENT provides this guarantee |

**Important:** SQLite's AUTOINCREMENT is not simply another spelling of MySQL's AUTO_INCREMENT. Their allocation rules differ.

---

## 7. NULL Handling Functions

Both databases support standard NULL-handling functions, but their available function names differ.

### 7.1 IFNULL()

MySQL:

```sql
SELECT IFNULL(NULL, 'No Value');
```

SQLite:

```sql
SELECT IFNULL(NULL, 'No Value');
```

Output:

| Result |
|---|
| No Value |

Both support IFNULL().

### 7.2 COALESCE()

Both support COALESCE().

```sql
SELECT COALESCE(NULL, NULL, 'Available');
```

Output:

| Result |
|---|
| Available |

COALESCE() returns the first non-NULL expression.

### 7.3 NULLIF()

Both support NULLIF().

```sql
SELECT NULLIF(100, 100);
```

Output:

| Result |
|---|
| NULL |

NULLIF() returns NULL when its two arguments are equal.

### 7.4 Comparison

| Function | MySQL | SQLite |
|---|---|---|
| IFNULL() | Supported | Supported |
| COALESCE() | Supported | Supported |
| NULLIF() | Supported | Supported |
| ISNULL() | Function returning whether an expression is NULL | Not the equivalent MySQL function |

**Important:** In MySQL, ISNULL(expression) returns 1 when the expression is NULL and 0 otherwise. SQLite does not provide the same built-in ISNULL() function. Use `expression IS NULL` for portable SQL.

---

## 8. String Functions

MySQL and SQLite provide several common string functions, but not every function has the same name or behavior.

### 8.1 UPPER() and LOWER()

Both support UPPER() and LOWER().

```sql
SELECT UPPER('mysql');
```

Output:

| Result |
|---|
| MYSQL |

```sql
SELECT LOWER('MYSQL');
```

Output:

| Result |
|---|
| mysql |

### 8.2 LENGTH()

Both provide LENGTH(), but its behavior differs.

MySQL:

```sql
SELECT LENGTH('Hello');
```

SQLite:

```sql
SELECT LENGTH('Hello');
```

Both return 5 for this example.

However:

- MySQL LENGTH() returns the number of bytes.
- SQLite LENGTH() returns the number of Unicode characters before the first U+0000 character.

In MySQL, CHAR_LENGTH() returns the number of characters.

Example:

```sql
SELECT LENGTH('Hello'), CHAR_LENGTH('Hello');
```

### 8.3 SUBSTRING()

Both support SUBSTRING().

```sql
SELECT SUBSTRING('DATABASE', 1, 4);
```

Output:

| Result |
|---|
| DATA |

SQLite also supports the SUBSTR() function.

### 8.4 CONCAT()

MySQL supports CONCAT().

```sql
SELECT CONCAT('Hello', ' ', 'World');
```

Output:

| Result |
|---|
| Hello World |

SQLite traditionally uses the concatenation operator `||`.

```sql
SELECT 'Hello' || ' ' || 'World';
```

Output:

| Result |
|---|
| Hello World |

SQLite 3.44.0 and later also supports CONCAT().

### 8.5 TRIM()

Both support TRIM().

```sql
SELECT TRIM('   Hello   ');
```

Output:

| Result |
|---|
| Hello |

### 8.6 String Function Comparison

| Operation | MySQL | SQLite |
|---|---|---|
| Uppercase | UPPER() | UPPER() |
| Lowercase | LOWER() | LOWER() |
| Length | LENGTH() | LENGTH() |
| Character length | CHAR_LENGTH() | LENGTH() for Unicode characters |
| Substring | SUBSTRING(), SUBSTR() | SUBSTR(), SUBSTRING() |
| Concatenation function | CONCAT() | CONCAT() in SQLite 3.44.0+ |
| Concatenation operator | Limited use of `||` depending on SQL mode | `||` |
| Remove spaces | TRIM() | TRIM() |
| Replace text | REPLACE() | REPLACE() |
| Find position | LOCATE() | INSTR() |

**Important:** Check function availability and version requirements before migrating SQL statements between the databases.

---

## 9. Date and Time Differences

Date and time handling is another major difference.

### 9.1 MySQL Date and Time Types

MySQL provides dedicated date and time data types.

- DATE
- TIME
- DATETIME
- TIMESTAMP
- YEAR

Example:

```sql
CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY,
    attendance_date DATE,
    login_time TIME,
    created_at DATETIME
);
```

### 9.2 SQLite Date and Time Storage

SQLite does not have dedicated DATE, TIME, or DATETIME storage classes.

Applications commonly store date and time values using:

- TEXT: ISO-8601 formatted strings.
- REAL: Julian day numbers.
- INTEGER: Unix timestamps.

Example:

```sql
CREATE TABLE attendance (
    attendance_id INTEGER PRIMARY KEY,
    attendance_date TEXT,
    login_time TEXT,
    created_at TEXT
);
```

### 9.3 Current Date and Time

MySQL:

```sql
SELECT NOW();
```

SQLite:

```sql
SELECT DATETIME('now');
```

Current date:

MySQL:

```sql
SELECT CURDATE();
```

SQLite:

```sql
SELECT DATE('now');
```

Current time:

MySQL:

```sql
SELECT CURTIME();
```

SQLite:

```sql
SELECT TIME('now');
```

### 9.4 Date Arithmetic

MySQL:

```sql
SELECT DATE_ADD('2026-01-01', INTERVAL 5 DAY);
```

SQLite:

```sql
SELECT DATE('2026-01-01', '+5 days');
```

Both calculate a date five days after the supplied date.

### 9.5 Date Formatting

MySQL:

```sql
SELECT DATE_FORMAT('2026-01-15', '%d-%m-%Y');
```

SQLite:

```sql
SELECT STRFTIME('%d-%m-%Y', '2026-01-15');
```

### 9.6 Date Function Comparison

| Operation | MySQL | SQLite |
|---|---|---|
| Current date and time | NOW() | DATETIME('now') |
| Current date | CURDATE() | DATE('now') |
| Current time | CURTIME() | TIME('now') |
| Add days | DATE_ADD() | DATE() with modifier |
| Date formatting | DATE_FORMAT() | STRFTIME() |
| Extract year | YEAR() | STRFTIME('%Y', date) |
| Extract month | MONTH() | STRFTIME('%m', date) |
| Extract day | DAY() | STRFTIME('%d', date) |
| Date difference | DATEDIFF() | JULIANDAY() arithmetic or application logic |

**Important:** SQLite's date and time functions accept supported time-value formats. They do not automatically provide all the behavior of MySQL's dedicated temporal data types.

---

## 10. Numeric Functions

Both databases provide common numeric functions.

| Operation | MySQL | SQLite |
|---|---|---|
| Absolute value | ABS() | ABS() |
| Round | ROUND() | ROUND() |
| Ceiling | CEIL(), CEILING() | CEIL(), CEILING() in SQLite 3.35.0+ with math functions enabled |
| Floor | FLOOR() | FLOOR() in SQLite 3.35.0+ with math functions enabled |
| Square root | SQRT() | SQRT() when math functions are enabled |
| Power | POW(), POWER() | POW(), POWER() when math functions are enabled |
| Random number | RAND() | RANDOM() |

### 10.1 ABS()

```sql
SELECT ABS(-25);
```

Result:

```text
25
```

### 10.2 ROUND()

```sql
SELECT ROUND(125.678, 2);
```

Result:

```text
125.68
```

### 10.3 Random Numbers

MySQL:

```sql
SELECT RAND();
```

SQLite:

```sql
SELECT RANDOM();
```

MySQL RAND() returns a floating-point value in the range 0 inclusive to 1 exclusive.

SQLite RANDOM() returns a signed integer.

**Important:** SQLite's optional mathematical functions may depend on whether the library was compiled with SQLITE_ENABLE_MATH_FUNCTIONS.

---

## 11. Constraints

Both databases support common relational constraints.

### 11.1 Primary Key

MySQL:

```sql
CREATE TABLE department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100)
);
```

SQLite:

```sql
CREATE TABLE department (
    dept_id INTEGER PRIMARY KEY,
    dept_name TEXT
);
```

### 11.2 NOT NULL

Both support NOT NULL.

```sql
CREATE TABLE employee (
    emp_id INTEGER PRIMARY KEY,
    emp_name TEXT NOT NULL
);
```

### 11.3 UNIQUE

Both support UNIQUE constraints.

```sql
CREATE TABLE employee (
    emp_id INTEGER PRIMARY KEY,
    email TEXT UNIQUE
);
```

### 11.4 FOREIGN KEY

Both support foreign keys.

MySQL:

```sql
CREATE TABLE department (
    dept_id INT PRIMARY KEY
);

CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    dept_id INT,
    FOREIGN KEY (dept_id)
        REFERENCES department(dept_id)
);
```

SQLite:

```sql
CREATE TABLE department (
    dept_id INTEGER PRIMARY KEY
);

CREATE TABLE employee (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER,
    FOREIGN KEY (dept_id)
        REFERENCES department(dept_id)
);
```

SQLite foreign-key enforcement must be enabled for each database connection using:

```sql
PRAGMA foreign_keys = ON;
```

This setting should be enabled before starting a transaction.

MySQL InnoDB enforces foreign-key constraints without an equivalent per-connection activation step.

### 11.5 CHECK

Both support CHECK constraints.

```sql
CREATE TABLE employee (
    emp_id INTEGER PRIMARY KEY,
    salary REAL CHECK (salary >= 0)
);
```

MySQL 8.4 enforces CHECK constraints by default unless they are explicitly declared NOT ENFORCED.

### 11.6 Constraint Comparison

| Constraint | MySQL | SQLite |
|---|---|---|
| PRIMARY KEY | Supported | Supported |
| NOT NULL | Supported | Supported |
| UNIQUE | Supported | Supported |
| FOREIGN KEY | Supported by InnoDB | Supported; enforcement must be enabled per connection |
| CHECK | Supported and enforced by default in MySQL 8.4 | Supported |
| DEFAULT | Supported | Supported |

---

## 12. JOIN Operations

Both MySQL and SQLite support the common JOIN operations.

### 12.1 INNER JOIN

Returns matching records from both tables.

```sql
SELECT *
FROM employee e
INNER JOIN department d
ON e.dept_id = d.dept_id;
```

### 12.2 LEFT JOIN

Returns all records from the left table and matching records from the right table.

```sql
SELECT *
FROM employee e
LEFT JOIN department d
ON e.dept_id = d.dept_id;
```

### 12.3 RIGHT JOIN

MySQL supports RIGHT JOIN.

SQLite supports RIGHT JOIN starting with SQLite 3.39.0.

```sql
SELECT *
FROM employee e
RIGHT JOIN department d
ON e.dept_id = d.dept_id;
```

Older SQLite versions do not support RIGHT JOIN directly.

### 12.4 FULL OUTER JOIN

MySQL does not provide direct FULL OUTER JOIN syntax.

SQLite supports FULL OUTER JOIN starting with SQLite 3.39.0.

A MySQL alternative can combine LEFT JOIN and RIGHT JOIN results using UNION.

Example:

```sql
SELECT *
FROM employee e
LEFT JOIN department d
ON e.dept_id = d.dept_id

UNION

SELECT *
FROM employee e
RIGHT JOIN department d
ON e.dept_id = d.dept_id;
```

### 12.5 CROSS JOIN

Both support CROSS JOIN.

```sql
SELECT *
FROM employee
CROSS JOIN department;
```

### 12.6 JOIN Comparison

| JOIN Type | MySQL 8.4 | SQLite 3.39.0+ |
|---|---|---|
| INNER JOIN | Supported | Supported |
| LEFT JOIN | Supported | Supported |
| RIGHT JOIN | Supported | Supported |
| FULL OUTER JOIN | No direct syntax | Supported |
| CROSS JOIN | Supported | Supported |
| SELF JOIN | Supported | Supported |

**Important:** Check the SQLite version before using RIGHT JOIN or FULL OUTER JOIN.

---

## 13. Subqueries and CTEs

Both databases support subqueries and Common Table Expressions (CTEs).

### 13.1 Subquery

A subquery is a query written inside another SQL statement.

Example:

```sql
SELECT *
FROM employee
WHERE salary > (
    SELECT AVG(salary)
    FROM employee
);
```

The inner query calculates the average salary. The outer query retrieves employees whose salary is greater than that average.

### 13.2 Non-Recursive CTE

Both support WITH.

```sql
WITH high_salary AS (
    SELECT *
    FROM employee
    WHERE salary > 40000
)
SELECT *
FROM high_salary;
```

### 13.3 Recursive CTE

Both support recursive CTEs.

```sql
WITH RECURSIVE numbers AS (
    SELECT 1 AS num

    UNION ALL

    SELECT num + 1
    FROM numbers
    WHERE num < 5
)
SELECT *
FROM numbers;
```

Output:

| num |
|---:|
| 1 |
| 2 |
| 3 |
| 4 |
| 5 |

**Important:** Both systems support recursive CTEs, but recursion limits and configuration differ.

---

## 14. Views

A view is a virtual table based on a SELECT statement.

Both MySQL and SQLite support views.

### 14.1 Creating a View

```sql
CREATE VIEW employee_view AS
SELECT emp_id, emp_name, salary
FROM employee;
```

### 14.2 Retrieving Data

```sql
SELECT *
FROM employee_view;
```

### 14.3 Dropping a View

```sql
DROP VIEW employee_view;
```

### 14.4 View Comparison

| Feature | MySQL | SQLite |
|---|---|---|
| CREATE VIEW | Supported | Supported |
| Replace view | CREATE OR REPLACE VIEW supported | Use DROP and CREATE or supported schema migration logic |
| DROP VIEW | Supported | Supported |
| Materialized views | Not natively supported | Not natively supported |
| View definition | Stored by database server | Stored in database schema |

**Important:** Neither MySQL nor SQLite provides native materialized views in the same way as some other database systems.

---

## 15. Indexes

Indexes improve data retrieval performance by helping the database locate records efficiently.

Both databases support indexes.

### 15.1 Creating an Index

MySQL:

```sql
CREATE INDEX idx_employee_name
ON employee(emp_name);
```

SQLite:

```sql
CREATE INDEX idx_employee_name
ON employee(emp_name);
```

### 15.2 Unique Index

Both support unique indexes.

```sql
CREATE UNIQUE INDEX idx_employee_email
ON employee(email);
```

### 15.3 Dropping an Index

MySQL:

```sql
DROP INDEX idx_employee_name
ON employee;
```

SQLite:

```sql
DROP INDEX idx_employee_name;
```

### 15.4 Index Comparison

| Feature | MySQL | SQLite |
|---|---|---|
| Regular index | Supported | Supported |
| Unique index | Supported | Supported |
| Composite index | Supported | Supported |
| Index on expressions | Supported | Supported |
| Full-text index | Supported through FULLTEXT indexes on supported engines | Supported through FTS extensions |
| Index storage | Managed by storage engine | Stored in database file |

**Important:** MySQL's DROP INDEX syntax requires the table name. SQLite's DROP INDEX syntax uses the index name alone.

---

## 16. Transactions and ACID Properties

Both databases support transactions and ACID principles, but their concurrency and locking behavior differ.

ACID stands for:

- Atomicity
- Consistency
- Isolation
- Durability

### 16.1 Transaction Example

Both support transaction statements.

```sql
BEGIN;

UPDATE employee
SET salary = salary + 1000
WHERE emp_id = 101;

COMMIT;
```

To cancel a transaction:

```sql
ROLLBACK;
```

### 16.2 MySQL Transactions

MySQL supports transactions through transactional storage engines such as InnoDB.

InnoDB supports:

- Atomicity.
- Consistency.
- Isolation.
- Durability.
- Row-level locking for many operations.
- Multi-Version Concurrency Control (MVCC).
- Multiple concurrent transactions.

### 16.3 SQLite Transactions

SQLite supports transactions and ACID properties.

It uses file-level locking and journal or write-ahead logging mechanisms.

SQLite supports:

- Multiple simultaneous readers in supported configurations.
- A single writer at a time.
- Transaction isolation.
- Rollback journaling.
- Write-Ahead Logging (WAL).

WAL mode can allow readers and a writer to operate concurrently, but it does not allow multiple simultaneous writers.

### 16.4 Transaction Comparison

| Feature | MySQL InnoDB | SQLite |
|---|---|---|
| ACID transactions | Supported | Supported |
| COMMIT | Supported | Supported |
| ROLLBACK | Supported | Supported |
| SAVEPOINT | Supported | Supported |
| Concurrent readers | Supported | Supported |
| Concurrent writers | Multiple transactions can write concurrently when locking permits | One writer at a time |
| Locking | Primarily row-level for InnoDB data operations, with other locks as needed | Database-file locking and WAL mechanisms |
| MVCC | Supported | Supported through its journaling and snapshot mechanisms |

**Important:** SQLite is suitable for many transactional applications, but its single-writer model makes it less suitable for workloads requiring many concurrent writes.

---

## 17. Stored Procedures and Functions

MySQL supports stored procedures and stored functions.

SQLite does not provide native SQL stored procedures or stored functions in the same way.

### 17.1 MySQL Stored Procedure

Example:

```sql
DELIMITER //

CREATE PROCEDURE get_employees()
BEGIN
    SELECT *
    FROM employee;
END //

DELIMITER ;
```

Execution:

```sql
CALL get_employees();
```

### 17.2 SQLite Alternative

SQLite does not support CREATE PROCEDURE or CALL.

Instead, applications commonly implement reusable operations in application code.

For example, an application can execute:

```sql
SELECT *
FROM employee;
```

through its SQLite database library.

SQLite also allows applications to register custom SQL functions through its programming interfaces.

### 17.3 Comparison

| Feature | MySQL | SQLite |
|---|---|---|
| Stored procedures | Supported | Not natively supported |
| Stored functions | Supported | Not natively supported as stored SQL routines |
| CREATE PROCEDURE | Supported | Not supported |
| CREATE FUNCTION for stored routine | Supported | Not supported |
| CALL procedure | Supported | Not supported |
| Application-defined SQL functions | Supported | Supported through application interfaces |

**Important:** SQLite application-defined functions are registered by the application. They are not equivalent to MySQL stored functions persisted as database routines.

---

## 18. Triggers

A trigger is a database object that automatically executes when a specified database event occurs.

Both databases support triggers.

### 18.1 MySQL Trigger

MySQL supports:

- BEFORE INSERT
- AFTER INSERT
- BEFORE UPDATE
- AFTER UPDATE
- BEFORE DELETE
- AFTER DELETE

MySQL triggers are row-level triggers.

Example:

```sql
CREATE TRIGGER before_employee_insert
BEFORE INSERT ON employee
FOR EACH ROW
SET NEW.emp_name = TRIM(NEW.emp_name);
```

### 18.2 SQLite Trigger

SQLite supports:

- BEFORE INSERT
- AFTER INSERT
- INSTEAD OF INSERT
- BEFORE UPDATE
- AFTER UPDATE
- INSTEAD OF UPDATE
- BEFORE DELETE
- AFTER DELETE
- INSTEAD OF DELETE

SQLite triggers are also row-level.

Example:

```sql
CREATE TRIGGER after_employee_insert
AFTER INSERT ON employee
BEGIN
    INSERT INTO employee_log(message)
    VALUES ('Employee inserted');
END;
```

### 18.3 Trigger Comparison

| Feature | MySQL | SQLite |
|---|---|---|
| BEFORE trigger | Supported | Supported |
| AFTER trigger | Supported | Supported |
| INSTEAD OF trigger | Not supported for ordinary MySQL table triggers | Supported on views |
| Row-level trigger | Supported | Supported |
| Statement-level trigger | Not supported | Not supported |
| OLD and NEW references | Supported | Supported |

**Important:** Trigger syntax and available operations differ. MySQL uses `NEW` and `OLD` references in its trigger body, while SQLite uses `NEW.column_name` and `OLD.column_name` expressions.

---

## 19. Temporary Tables

Both databases support temporary tables.

### 19.1 MySQL

```sql
CREATE TEMPORARY TABLE temp_employee (
    emp_id INT,
    emp_name VARCHAR(100)
);
```

The temporary table is available within the current database session.

### 19.2 SQLite

```sql
CREATE TEMP TABLE temp_employee (
    emp_id INTEGER,
    emp_name TEXT
);
```

SQLite temporary tables belong to the connection's temporary database and are removed when the connection closes.

### 19.3 Comparison

| Feature | MySQL | SQLite |
|---|---|---|
| Temporary table | Supported | Supported |
| CREATE TEMPORARY TABLE | Supported | Supported |
| Session/connection scope | Current session | Current connection |
| Automatic cleanup | When session ends | When connection closes |

---

## 20. User Management and Security

MySQL provides database-server-level user and privilege management.

Example:

```sql
CREATE USER 'app_user'@'localhost'
IDENTIFIED BY 'StrongPassword';
```

Granting privileges:

```sql
GRANT SELECT, INSERT, UPDATE
ON company_db.*
TO 'app_user'@'localhost';
```

SQLite does not provide an equivalent built-in database-user and privilege system.

Security is generally managed through:

- Operating-system file permissions.
- Application authentication.
- Application authorization.
- Secure database file handling.
- Encryption solutions when required.

### 20.1 Comparison

| Feature | MySQL | SQLite |
|---|---|---|
| CREATE USER | Supported | Not supported |
| GRANT | Supported | Not supported |
| REVOKE | Supported | Not supported |
| Database-level roles | Supported | Not supported |
| Password authentication | Supported | Not built in |
| File permissions | Relevant to server files | Central security mechanism for database file access |

**Important:** SQLite database-file access should be protected at the operating-system and application levels. Anyone who can access an unencrypted database file may be able to inspect or modify its contents.

---

## 21. Database and Schema Differences

### 21.1 MySQL

MySQL uses DATABASE and SCHEMA as synonyms.

Example:

```sql
CREATE DATABASE company_db;
```

Select the database:

```sql
USE company_db;
```

### 21.2 SQLite

SQLite does not use CREATE DATABASE and USE in the same way.

A database is opened through its file.

Example:

```sql
.open company.db
```

SQLite supports attached databases.

Example:

```sql
ATTACH DATABASE 'archive.db' AS archive;
```

A table in the attached database can be referenced using its schema name:

```sql
SELECT *
FROM archive.employee;
```

The default `main` schema refers to the main database, and `temp` refers to the temporary database.

### 21.3 Comparison

| Feature | MySQL | SQLite |
|---|---|---|
| CREATE DATABASE | Supported | Not supported |
| USE database | Supported | Not supported |
| Database storage | Server-managed database | Database file |
| Multiple databases | Supported | Supported through attached database files |
| Schema qualification | database.table | main.table, temp.table, or attached-name.table |

---

## 22. Error Handling

### 22.1 MySQL

MySQL supports error handling inside stored programs using:

- DECLARE HANDLER
- CONTINUE HANDLER
- EXIT HANDLER
- SIGNAL
- RESIGNAL

Example:

```sql
DECLARE EXIT HANDLER FOR SQLEXCEPTION
BEGIN
    ROLLBACK;
END;
```

This type of handler is used inside a stored program.

### 22.2 SQLite

SQLite does not provide MySQL-style stored-program handlers because it does not have native stored procedures.

Errors are generally handled through:

- SQLite result codes.
- Database library error messages.
- Application-level exception handling.
- Transaction rollback behavior.

### 22.3 Comparison

| Feature | MySQL | SQLite |
|---|---|---|
| Stored-program error handlers | Supported | Not supported |
| DECLARE HANDLER | Supported in stored programs | Not supported |
| SIGNAL | Supported | Not supported as MySQL syntax |
| Application error handling | Supported | Supported |
| Error codes | MySQL error codes | SQLite result codes |

---

## 23. JSON Support

Both databases support JSON-related functionality, but their implementation differs.

### 23.1 MySQL JSON

MySQL provides a native JSON data type.

Example:

```sql
CREATE TABLE employee_details (
    emp_id INT PRIMARY KEY,
    details JSON
);
```

Insert:

```sql
INSERT INTO employee_details
VALUES (
    101,
    '{"name": "Ravi", "city": "Bangalore"}'
);
```

Retrieve a JSON value:

```sql
SELECT JSON_EXTRACT(details, '$.name')
FROM employee_details;
```

### 23.2 SQLite JSON

SQLite provides JSON functions and operators.

JSON data is commonly stored in TEXT columns, although SQLite also supports JSONB storage in newer releases.

Example:

```sql
CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    details TEXT
);
```

Insert:

```sql
INSERT INTO employee_details
VALUES (
    101,
    '{"name": "Ravi", "city": "Bangalore"}'
);
```

Retrieve a JSON value:

```sql
SELECT json_extract(details, '$.name')
FROM employee_details;
```

### 23.3 JSON Comparison

| Feature | MySQL | SQLite |
|---|---|---|
| Native JSON data type | Supported | JSON is not a separate storage class |
| JSON functions | Supported | Supported |
| JSON extraction | JSON_EXTRACT() | json_extract() |
| JSON validation | Built into JSON type handling | Available through JSON functions |
| JSON storage | MySQL's internal JSON representation | Commonly TEXT or SQLite JSONB |
| JSON indexing | Generated columns and functional indexes can be used | Expression indexes can be used |

**Important:** SQLite JSONB is SQLite's own binary representation. It is not binary-compatible with PostgreSQL JSONB.

---

## 24. Full-Text Search

Both systems provide full-text search capabilities, but implementation differs.

### 24.1 MySQL

MySQL supports FULLTEXT indexes on supported storage engines and column types.

Example:

```sql
CREATE TABLE articles (
    article_id INT PRIMARY KEY,
    article_text TEXT,
    FULLTEXT(article_text)
);
```

Search:

```sql
SELECT *
FROM articles
WHERE MATCH(article_text)
AGAINST('database');
```

### 24.2 SQLite

SQLite provides full-text search through the FTS extension, commonly FTS5.

Example:

```sql
CREATE VIRTUAL TABLE articles
USING fts5(article_text);
```

Search:

```sql
SELECT *
FROM articles
WHERE articles MATCH 'database';
```

### 24.3 Comparison

| Feature | MySQL | SQLite |
|---|---|---|
| Full-text search | Supported | Supported through FTS extensions |
| Index type | FULLTEXT | FTS virtual tables |
| Search syntax | MATCH ... AGAINST | MATCH |
| Configuration | MySQL server and storage engine features | SQLite build and extension availability |

---

## 25. Replication and High Availability

### 25.1 MySQL

MySQL provides server-oriented replication and high-availability capabilities.

Examples include:

- Asynchronous replication.
- Semisynchronous replication.
- Group Replication.
- InnoDB Cluster.
- InnoDB ClusterSet.

These capabilities are useful in systems that need database redundancy and high availability.

### 25.2 SQLite

SQLite does not provide built-in client-server replication or database-server clustering.

It is commonly used as a local database.

Applications that need to synchronize SQLite data across devices or servers must use application-level synchronization or additional tools and services.

### 25.3 Comparison

| Feature | MySQL | SQLite |
|---|---|---|
| Built-in server replication | Supported | Not provided |
| Group replication | Supported through Group Replication | Not provided |
| Server clustering | Supported through related MySQL solutions | Not provided |
| Local database usage | Supported | Core use case |
| Application-level synchronization | Possible | Common approach |

---

## 26. Backup and Recovery

### 26.1 MySQL

MySQL supports server-oriented backup and recovery approaches.

Examples:

- mysqldump.
- MySQL Shell dump utilities.
- Physical backups.
- InnoDB recovery mechanisms.
- Binary logs for point-in-time recovery.

### 26.2 SQLite

SQLite database backups can be performed using:

- SQLite backup API.
- `.backup` command in the SQLite command-line shell.
- VACUUM INTO.
- File-level backup when performed safely with respect to database activity and journal/WAL files.

Example:

```sql
VACUUM INTO 'company_backup.db';
```

This creates a compact copy of the database in a separate file.

### 26.3 Comparison

| Feature | MySQL | SQLite |
|---|---|---|
| Logical backup | mysqldump and other tools | SQL export and application tools |
| Physical backup | Supported | Database-file copy with appropriate precautions |
| Point-in-time recovery | Binary logs and backup strategy | Not provided as a comparable built-in server feature |
| Backup API | Server and client tools | SQLite backup API |
| Restore | Server restore procedures | Open or restore the database file |

---

## 27. Performance and Scalability

Performance depends on application workload, schema design, indexing, hardware, and query patterns.

Neither database is automatically faster for every workload.

### 27.1 MySQL Performance

MySQL is designed for server applications that may have:

- Many concurrent users.
- Large datasets.
- Concurrent read and write operations.
- Remote application connections.
- Complex application workloads.

InnoDB provides transaction management, indexes, row-level locking for many operations, and MVCC.

### 27.2 SQLite Performance

SQLite is designed for lightweight embedded database operations.

It is particularly useful when:

- The application runs locally.
- Database setup should be simple.
- Network database communication is unnecessary.
- The workload has limited concurrent writes.
- A portable database file is desirable.

SQLite can perform very well for local workloads because database operations do not require communication with a separate database server.

### 27.3 Performance Comparison

| Factor | MySQL | SQLite |
|---|---|---|
| Local application access | Requires server connection | Direct library access |
| Network overhead | Present for remote connections | No built-in network server |
| Concurrent writes | Supports multiple concurrent writers when locking permits | One writer at a time |
| Large server workloads | Suitable | Workload-dependent and limited by its single-writer architecture |
| Embedded applications | Possible but heavier | Primary use case |
| Administration overhead | Higher | Lower |

---

## 28. Common Use Cases

### 28.1 When to Use MySQL

MySQL is a suitable choice for:

- Enterprise applications.
- Web applications.
- E-commerce platforms.
- Multi-user business systems.
- Applications requiring remote database access.
- Systems requiring server-level user management.
- Applications requiring concurrent write workloads.
- Applications requiring replication and high availability.

### 28.2 When to Use SQLite

SQLite is a suitable choice for:

- Android and other mobile applications.
- Desktop applications.
- Embedded systems.
- Local application storage.
- Offline-first applications.
- Small utilities and prototypes.
- Applications requiring a simple, portable database file.

### 28.3 Use Case Comparison

| Requirement | Suitable Choice |
|---|---|
| Multi-user web application | MySQL |
| Enterprise backend | MySQL |
| Mobile application local storage | SQLite |
| Desktop application local storage | SQLite |
| Embedded database | SQLite |
| Server-based database service | MySQL |
| Built-in database-server replication | MySQL |
| Simple local database without a server | SQLite |

---

## 29. Migration Considerations

Migrating from MySQL to SQLite or SQLite to MySQL requires more than copying table definitions and data.

Important areas to review include:

1. Data types and type affinity.
2. AUTO_INCREMENT and INTEGER PRIMARY KEY behavior.
3. Date and time storage.
4. String function differences.
5. Numeric function availability.
6. JOIN syntax and SQLite version requirements.
7. Foreign-key enforcement.
8. Stored procedures and stored functions.
9. Trigger syntax.
10. Transaction and concurrency behavior.
11. User and privilege management.
12. JSON handling.
13. Full-text search.
14. Index creation and dropping syntax.
15. Database connection and deployment architecture.

### 29.1 MySQL to SQLite

When moving from MySQL to SQLite:

- Convert MySQL-specific data types into appropriate SQLite declarations.
- Review AUTO_INCREMENT columns and use INTEGER PRIMARY KEY where appropriate.
- Replace MySQL stored procedures with application logic.
- Review date and time representations.
- Enable foreign-key enforcement for each connection.
- Replace MySQL-specific functions with SQLite equivalents.
- Review concurrent write requirements.
- Reconsider database-server user permissions because SQLite uses file-level access controls.

### 29.2 SQLite to MySQL

When moving from SQLite to MySQL:

- Select suitable MySQL data types.
- Review dynamic typing and validate stored values.
- Convert INTEGER PRIMARY KEY generation to AUTO_INCREMENT where appropriate.
- Move application-level database logic into MySQL routines only when beneficial.
- Configure database users and privileges.
- Review transaction isolation and concurrency.
- Plan server installation, configuration, backup, and monitoring.

---

## 30. Common Mistakes

### Mistake 1: Assuming SQLite Requires a Database Server

Incorrect:

SQLite must run as a separate database server like MySQL.

Correct:

SQLite is embedded into the application through a library and generally stores data in a database file.

### Mistake 2: Assuming SQLite Has the Same Data Types as MySQL

Incorrect:

SQLite INT and MySQL INT always enforce identical storage behavior.

Correct:

MySQL uses dedicated data types, while SQLite uses storage classes and type affinity.

### Mistake 3: Assuming SQLite Has CREATE DATABASE

Incorrect:

```sql
CREATE DATABASE company_db;
```

Correct:

Open or create a database file using an SQLite application or command-line tool.

### Mistake 4: Assuming SQLite Has Stored Procedures

Incorrect:

```sql
CREATE PROCEDURE get_employees()
BEGIN
    SELECT * FROM employee;
END;
```

Correct:

SQLite does not natively support MySQL-style stored procedures. Implement reusable operations in application code.

### Mistake 5: Assuming Foreign Keys Are Always Enforced in SQLite

Incorrect:

Creating a foreign-key constraint automatically guarantees enforcement in every SQLite connection.

Correct:

Enable foreign-key enforcement using:

```sql
PRAGMA foreign_keys = ON;
```

### Mistake 6: Assuming SQLite Supports Multiple Concurrent Writers

Incorrect:

SQLite supports unlimited simultaneous write transactions.

Correct:

SQLite allows only one active writer at a time.

### Mistake 7: Assuming Both Use the Same Date Functions

Incorrect:

```sql
SELECT DATE_ADD('2026-01-01', INTERVAL 5 DAY);
```

This is MySQL syntax, not SQLite date arithmetic syntax.

Correct SQLite example:

```sql
SELECT DATE('2026-01-01', '+5 days');
```

### Mistake 8: Assuming Both Use the Same DROP INDEX Syntax

MySQL:

```sql
DROP INDEX idx_employee_name
ON employee;
```

SQLite:

```sql
DROP INDEX idx_employee_name;
```

### Mistake 9: Assuming SQLite JSON Is a Separate Storage Class

Correct:

SQLite provides JSON functionality, but JSON is not one of its five fundamental storage classes. JSON can be stored as TEXT, and newer SQLite releases also support SQLite JSONB.

### Mistake 10: Assuming SQLite Is Only for Small or Unimportant Applications

Correct:

SQLite is used in many production applications. Its suitability depends on workload, concurrency, deployment, and application requirements.

---

## 31. Important Interview Questions and Answers

### Q1. What is the main difference between MySQL and SQLite?

**Answer:**

MySQL is a client-server RDBMS that runs as a separate database server. SQLite is an embedded, serverless database engine that generally stores its database in a single file.

### Q2. Does SQLite require a database server?

**Answer:**

No. SQLite runs as an embedded library within an application and does not require a separate database server.

### Q3. What is the difference between static and dynamic typing?

**Answer:**

In a statically typed database system such as MySQL, columns have defined data types that strongly control which values can be stored.

SQLite uses dynamic typing with type affinity. The actual value's storage class is important, and a column can store values of different storage classes in ordinary tables.

### Q4. What are the five SQLite storage classes?

**Answer:**

1. NULL
2. INTEGER
3. REAL
4. TEXT
5. BLOB

### Q5. Does SQLite support AUTO_INCREMENT?

**Answer:**

SQLite uses INTEGER PRIMARY KEY for automatic integer key generation. It also supports an optional AUTOINCREMENT keyword, which prevents automatic reuse of previously committed ROWIDs.

### Q6. What is the difference between MySQL AUTO_INCREMENT and SQLite AUTOINCREMENT?

**Answer:**

MySQL uses AUTO_INCREMENT as a column attribute for generating sequential values.

SQLite uses INTEGER PRIMARY KEY for automatic ROWID generation. Its optional AUTOINCREMENT keyword provides the additional guarantee that automatically generated ROWIDs from previously committed records are not reused.

### Q7. Does SQLite support stored procedures?

**Answer:**

No. SQLite does not natively support stored procedures or stored functions like MySQL. Applications generally implement reusable database operations in application code.

### Q8. Does SQLite support triggers?

**Answer:**

Yes. SQLite supports BEFORE, AFTER, and INSTEAD OF triggers. SQLite triggers are row-level.

### Q9. Does SQLite support foreign keys?

**Answer:**

Yes. SQLite supports foreign-key constraints, but enforcement must be enabled for each database connection using `PRAGMA foreign_keys = ON`.

### Q10. What is the difference between MySQL and SQLite date handling?

**Answer:**

MySQL provides dedicated DATE, TIME, DATETIME, and TIMESTAMP data types.

SQLite does not have dedicated date and time storage classes. It commonly stores date and time values as TEXT, REAL, or INTEGER.

### Q11. Does SQLite support JOIN operations?

**Answer:**

Yes. SQLite supports INNER JOIN, LEFT JOIN, CROSS JOIN, and, from SQLite 3.39.0, RIGHT JOIN and FULL OUTER JOIN.

### Q12. Does MySQL support FULL OUTER JOIN?

**Answer:**

No. MySQL does not provide direct FULL OUTER JOIN syntax. A common alternative is to combine LEFT JOIN and RIGHT JOIN results using UNION.

### Q13. Can multiple users access SQLite simultaneously?

**Answer:**

Yes. Multiple connections can read the database, but SQLite permits only one active writer at a time.

### Q14. What is WAL mode in SQLite?

**Answer:**

WAL stands for Write-Ahead Logging. It is a journaling mode that allows readers to continue reading while a writer writes, subject to SQLite's locking and transaction rules. It does not permit multiple simultaneous writers.

### Q15. Does SQLite support transactions?

**Answer:**

Yes. SQLite supports ACID transactions using BEGIN, COMMIT, and ROLLBACK.

### Q16. Does SQLite support CREATE DATABASE?

**Answer:**

No. SQLite databases are generally represented by files. An application or SQLite command-line tool opens an existing database file or creates a new one.

### Q17. What is the difference between MySQL and SQLite security?

**Answer:**

MySQL provides database-server user accounts, authentication, roles, and privileges.

SQLite does not have an equivalent built-in user and privilege system. Database-file access is generally controlled through operating-system permissions and application-level security.

### Q18. Does SQLite support JSON?

**Answer:**

Yes. SQLite provides JSON functions and operators. JSON is commonly stored as TEXT, and newer SQLite releases also support SQLite's own JSONB representation.

### Q19. Which database is better for mobile applications?

**Answer:**

SQLite is commonly used for local storage in mobile applications because it is lightweight, embedded, and does not require a separate database server.

### Q20. Which database is better for multi-user web applications?

**Answer:**

MySQL is generally more suitable for multi-user web applications that require remote connections, server-side administration, and concurrent write workloads.

### Q21. Is SQLite suitable for production applications?

**Answer:**

Yes. SQLite is used in production applications, including mobile, desktop, and embedded systems. Its suitability depends on concurrency requirements, deployment architecture, and workload.

### Q22. Does SQLite support indexes?

**Answer:**

Yes. SQLite supports regular, unique, composite, and expression indexes, as well as full-text search through extensions such as FTS5.

### Q23. What is the difference between MySQL and SQLite temporary tables?

**Answer:**

Both support temporary tables. MySQL temporary tables are associated with the current session, while SQLite temporary tables belong to the current connection.

### Q24. Can SQLite replace MySQL?

**Answer:**

It depends on the application. SQLite can replace MySQL for applications that need a local embedded database and have suitable concurrency requirements. It is not a direct replacement for every server-based, multi-user MySQL workload.

### Q25. Can MySQL replace SQLite?

**Answer:**

MySQL can provide database services for many applications that use SQLite, but it introduces a separate server and connection-management requirements. For simple local storage, SQLite may be more appropriate.

---

## 32. Quick Revision Table

| Feature | MySQL 8.4 | SQLite |
|---|---|---|
| Architecture | Client-server | Embedded, serverless |
| Server required | Yes | No |
| Database representation | Server-managed database | Usually a database file |
| Data type system | Dedicated data types | Dynamic typing and type affinity |
| Storage classes | Engine-specific data types | NULL, INTEGER, REAL, TEXT, BLOB |
| Automatic integer key | AUTO_INCREMENT | INTEGER PRIMARY KEY |
| Additional auto-generation keyword | AUTO_INCREMENT | AUTOINCREMENT |
| Date/time types | Dedicated types | TEXT, REAL, INTEGER representations |
| String concatenation | CONCAT() | `||`, CONCAT() in SQLite 3.44.0+ |
| Current date/time | NOW() | DATETIME('now') |
| Date formatting | DATE_FORMAT() | STRFTIME() |
| Foreign keys | InnoDB support | Must be enabled per connection |
| RIGHT JOIN | Supported | Supported from 3.39.0 |
| FULL OUTER JOIN | No direct syntax | Supported from 3.39.0 |
| CTE | Supported | Supported |
| Recursive CTE | Supported | Supported |
| Views | Supported | Supported |
| Materialized views | Not natively supported | Not natively supported |
| Indexes | Supported | Supported |
| Transactions | Supported | Supported |
| Concurrent writers | Multiple, subject to locking | One at a time |
| Stored procedures | Supported | Not natively supported |
| Stored functions | Supported | Not natively supported |
| Triggers | Row-level | Row-level |
| Temporary tables | Supported | Supported |
| User management | Built in | Application and OS managed |
| JSON | Native JSON type | JSON functions and SQLite JSONB |
| Full-text search | FULLTEXT indexes | FTS extensions |
| Replication | Server replication solutions | No built-in server replication |
| Common usage | Web and enterprise systems | Mobile, desktop, embedded systems |

---

## 33. Final Conclusion

MySQL and SQLite are both relational database systems, but their architectures and intended workloads are different.

**MySQL:**

- Client-server database architecture.
- Designed for server-based applications.
- Supports multiple concurrent users and write transactions.
- Provides database-server user management.
- Supports stored procedures and stored functions.
- Offers replication and high-availability solutions.

**SQLite:**

- Embedded and serverless architecture.
- Does not require a separate database server.
- Stores data in a portable database file.
- Provides lightweight database operations.
- Supports ACID transactions and SQL queries.
- Is commonly used in mobile, desktop, and embedded applications.

**Final understanding:**

Choose MySQL when the application requires a database server, remote connections, server-side administration, and concurrent write workloads.

Choose SQLite when the application requires a lightweight, embedded database with simple deployment and local data storage.

Neither database is universally better. The correct choice depends on the application's architecture, workload, concurrency requirements, and deployment needs.
