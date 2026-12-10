
# MySQL vs IBM Db2

## 1. Introduction

MySQL and IBM Db2 are relational database management systems (RDBMS) used to store, retrieve, and manage structured data.

Both support SQL, transactions, constraints, indexes, views, joins, subqueries, and stored database objects.

However, they differ in architecture, deployment, SQL dialects, data types, administration, and enterprise capabilities.

### 1.1 What is MySQL?

MySQL is an open-source relational database management system.

- It follows a client-server architecture.
- It is commonly used in web applications and backend systems.
- It supports multiple storage engines.
- InnoDB is the default storage engine in MySQL 8.4.
- It supports transactions, foreign keys, indexes, stored procedures, functions, and triggers.
- It is widely used in application development and web-based systems.

### 1.2 What is IBM Db2?

IBM Db2 is a family of relational database management systems developed by IBM.

- It is designed for enterprise data management.
- It supports SQL and advanced database capabilities.
- It is used in business-critical applications.
- It is available in different deployment models and editions.
- It supports transactions, stored procedures, functions, triggers, indexes, and enterprise security.
- It is used in industries such as banking, finance, insurance, retail, and government.

Db2 is available across several platforms and deployment environments, including Linux, Unix, Windows, IBM i, and mainframe environments, depending on the Db2 product.

### 1.3 Basic Difference

| Feature | MySQL | IBM Db2 |
|---|---|---|
| Developer | Oracle Corporation | IBM |
| Database type | Relational DBMS | Relational DBMS family |
| Architecture | Client-server | Depends on Db2 product and deployment |
| SQL dialect | MySQL SQL dialect | Db2 SQL dialect |
| Common usage | Web and application development | Enterprise and business-critical systems |
| Default storage engine | InnoDB | Db2-managed storage architecture |
| Transactions | Supported | Supported |
| Stored procedures | Supported | Supported |
| Triggers | Supported | Supported |
| Enterprise capabilities | Available through MySQL products and related solutions | Strong enterprise database capabilities |

---

## 2. Architecture Differences

### 2.1 MySQL Architecture

MySQL follows a client-server architecture.

The application communicates with the MySQL server using a database connection.

Execution flow:

1. Application connects to MySQL Server.
2. Application sends an SQL statement.
3. MySQL processes the SQL statement.
4. The server communicates with the storage engine.
5. The storage engine reads or modifies the data.
6. MySQL returns the result to the application.

InnoDB manages data storage, indexes, transactions, and locking for the default MySQL storage engine.

### 2.2 IBM Db2 Architecture

Db2 architecture depends on the product and platform.

Db2 LUW (Linux, Unix, and Windows) uses a database engine that manages database processing, memory, storage, transactions, and connections.

Db2 for z/OS is designed for IBM mainframe environments and has a different system architecture.

A general Db2 LUW execution flow is:

1. Application connects to a Db2 database.
2. Application sends an SQL statement.
3. Db2 processes and optimizes the statement.
4. Db2 accesses the required data and indexes.
5. Db2 manages transaction and locking operations.
6. Db2 returns the result.

### 2.3 Architecture Comparison

| Feature | MySQL | IBM Db2 |
|---|---|---|
| Client connections | Supported | Supported |
| Database server | MySQL Server | Db2 database engine |
| Query processing | MySQL SQL processing | Db2 SQL processing |
| Query optimization | Cost-based optimization | Cost-based optimization |
| Transaction management | InnoDB and other engines | Db2 database engine |
| Deployment | Multiple server and cloud environments | Depends on Db2 product |
| Enterprise workload | Supported | Major design focus |

**Important:** Db2 is a product family. Features and architecture can differ between Db2 LUW, Db2 for z/OS, and Db2 for IBM i. This document uses Db2 LUW as the primary comparison baseline unless otherwise mentioned.

---

## 3. Installation and Database Creation

### 3.1 MySQL

MySQL requires a server installation for normal client-server deployment.

Create a database:

```sql
CREATE DATABASE company_db;
```

Select the database:

```sql
USE company_db;
```

### 3.2 IBM Db2

Db2 installation and database creation depend on the Db2 platform and edition.

In Db2 LUW, a database can be created using:

```sql
CREATE DATABASE COMPANYDB;
```

After connecting to the database, SQL statements can be executed.

A Db2 LUW command-line connection commonly uses:

```text
CONNECT TO COMPANYDB;
```

**Important:** `CONNECT TO` is a Db2 command-line processor command, not a regular SQL statement in the same sense as `SELECT` or `CREATE TABLE`.

### 3.3 Comparison

| Feature | MySQL | Db2 LUW |
|---|---|---|
| Database creation | CREATE DATABASE | CREATE DATABASE |
| Database selection | USE database_name | CONNECT TO database_name |
| Client tools | MySQL Workbench, mysql client | IBM Data Management Console, Db2 CLP, and other tools |
| Server installation | Required for server deployment | Required for server deployment |
| Connection management | MySQL connection mechanisms | Db2 connection mechanisms |

---

## 4. SQL Syntax Differences

Both databases support standard SQL operations, but their dialects differ.

### 4.1 Creating a Table

MySQL:

```sql
CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100),
    salary DECIMAL(10,2)
);
```

Db2:

```sql
CREATE TABLE employee (
    emp_id INTEGER NOT NULL PRIMARY KEY,
    emp_name VARCHAR(100),
    salary DECIMAL(10,2)
);
```

### 4.2 Inserting Records

Both support INSERT.

```sql
INSERT INTO employee
VALUES (101, 'Ravi', 35000.00);
```

### 4.3 Retrieving Records

Both support SELECT.

```sql
SELECT *
FROM employee;
```

### 4.4 Updating Records

```sql
UPDATE employee
SET salary = 40000
WHERE emp_id = 101;
```

### 4.5 Deleting Records

```sql
DELETE FROM employee
WHERE emp_id = 101;
```

### 4.6 Limiting Records

MySQL supports LIMIT:

```sql
SELECT *
FROM employee
LIMIT 5;
```

Db2 supports the FETCH FIRST syntax:

```sql
SELECT *
FROM employee
FETCH FIRST 5 ROWS ONLY;
```

Db2 also supports OFFSET and FETCH syntax for pagination in supported versions.

Example:

```sql
SELECT *
FROM employee
ORDER BY emp_id
OFFSET 5 ROWS
FETCH NEXT 5 ROWS ONLY;
```

**Important:** Use ORDER BY when predictable pagination is required.

### 4.7 Identifier Quoting

MySQL commonly uses backticks:

```sql
SELECT `emp_name`
FROM `employee`;
```

Db2 uses double quotes for delimited identifiers:

```sql
SELECT "EMP_NAME"
FROM "EMPLOYEE";
```

Unquoted identifiers in Db2 are generally normalized to uppercase.

### 4.8 Syntax Comparison

| Operation | MySQL | Db2 |
|---|---|---|
| Limit rows | LIMIT | FETCH FIRST n ROWS ONLY |
| Pagination | LIMIT and OFFSET | OFFSET and FETCH |
| Identifier quoting | Backticks | Double quotes |
| Database selection | USE | CONNECT TO |
| String concatenation | CONCAT() or CONCAT operator | CONCAT() or `||` |
| Current date | CURDATE() | CURRENT DATE |
| Current timestamp | NOW() | CURRENT TIMESTAMP |

---

## 5. Data Type Differences

MySQL and Db2 provide data types for numeric, character, date/time, and binary information.

However, data type names, ranges, precision, and behavior can differ.

### 5.1 Numeric Data Types

| Category | MySQL | Db2 |
|---|---|---|
| Small integer | TINYINT | SMALLINT |
| Integer | INT, INTEGER | INTEGER |
| Large integer | BIGINT | BIGINT |
| Exact decimal | DECIMAL, NUMERIC | DECIMAL, NUMERIC |
| Floating point | FLOAT | REAL |
| Double precision | DOUBLE | DOUBLE |

**Important:** MySQL supports TINYINT as a dedicated integer type. Db2 does not provide a directly equivalent TINYINT type across the Db2 family.

### 5.2 Character Data Types

| Category | MySQL | Db2 |
|---|---|---|
| Fixed character | CHAR | CHAR |
| Variable character | VARCHAR | VARCHAR |
| Large character data | TEXT family | CLOB |
| National character | NCHAR, NVARCHAR | NCHAR, NVARCHAR |

The exact supported sizes and semantics depend on the Db2 platform and edition.

### 5.3 Date and Time Data Types

| Category | MySQL | Db2 |
|---|---|---|
| Date | DATE | DATE |
| Time | TIME | TIME |
| Date and time | DATETIME, TIMESTAMP | TIMESTAMP |
| Year-only type | YEAR | No direct equivalent |

### 5.4 Binary Data Types

| Category | MySQL | Db2 |
|---|---|---|
| Fixed binary | BINARY | BINARY |
| Variable binary | VARBINARY | VARBINARY |
| Large binary | BLOB | BLOB |

### 5.5 Boolean Data Type

MySQL:

- BOOLEAN and BOOL are synonyms for TINYINT(1).
- Values are commonly represented using 0 and 1.

Db2:

- Db2 LUW supports BOOLEAN in modern versions.
- Boolean values are TRUE, FALSE, and UNKNOWN.

Example in Db2:

```sql
CREATE TABLE employee_status (
    emp_id INTEGER,
    active BOOLEAN
);
```

**Important:** Do not assume Boolean data type support is identical across all Db2 product families and versions.

---

## 6. AUTO_INCREMENT vs IDENTITY

MySQL and Db2 both support automatically generated numeric identifiers.

However, their syntax differs.

### 6.1 MySQL AUTO_INCREMENT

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

MySQL automatically generates the employee ID.

### 6.2 Db2 IDENTITY

Db2 supports identity columns.

```sql
CREATE TABLE employee (
    emp_id INTEGER
        GENERATED ALWAYS AS IDENTITY
        PRIMARY KEY,
    emp_name VARCHAR(100)
);
```

Insert:

```sql
INSERT INTO employee (emp_name)
VALUES ('Ravi');
```

Db2 generates the identity value.

Db2 also supports `GENERATED BY DEFAULT AS IDENTITY`, which allows an application to supply a value when required.

### 6.3 Comparison

| Feature | MySQL | Db2 |
|---|---|---|
| Automatic ID generation | AUTO_INCREMENT | IDENTITY |
| Generated column | AUTO_INCREMENT column | IDENTITY column |
| Generated always syntax | Not used in the same way | Supported |
| Generated by default | Not used in the same way | Supported |
| Sequence objects | No standalone sequence objects equivalent to Db2 sequences | Supported |

---

## 7. NULL Handling Functions

Both databases support standard NULL-handling functions, but their specific function names differ.

### 7.1 IFNULL() and COALESCE()

MySQL supports IFNULL():

```sql
SELECT IFNULL(NULL, 'No Value');
```

Db2 supports COALESCE():

```sql
SELECT COALESCE(NULL, 'No Value')
FROM SYSIBM.SYSDUMMY1;
```

Output:

| Result |
|---|
| No Value |

Db2 also supports `VALUE()` as a synonym for COALESCE() in applicable Db2 environments.

### 7.2 COALESCE()

Both databases support COALESCE().

```sql
SELECT COALESCE(NULL, NULL, 'Available');
```

For Db2 LUW, a scalar expression can be selected using:

```sql
SELECT COALESCE(NULL, NULL, 'Available')
FROM SYSIBM.SYSDUMMY1;
```

### 7.3 NULLIF()

Both support NULLIF().

MySQL:

```sql
SELECT NULLIF(100, 100);
```

Db2:

```sql
SELECT NULLIF(100, 100)
FROM SYSIBM.SYSDUMMY1;
```

Result:

```text
NULL
```

### 7.4 Comparison

| Function | MySQL | Db2 |
|---|---|---|
| IFNULL() | Supported | Not the standard Db2 equivalent |
| COALESCE() | Supported | Supported |
| VALUE() | Not the same standard function | Supported in Db2 |
| NULLIF() | Supported | Supported |
| IS NULL | Supported | Supported |

**Important:** For portable SQL, prefer COALESCE() instead of database-specific NULL replacement functions.

---

## 8. String Functions

Both databases provide functions for manipulating character data.

### 8.1 UPPER() and LOWER()

MySQL:

```sql
SELECT UPPER('mysql');
```

Db2:

```sql
SELECT UPPER('mysql')
FROM SYSIBM.SYSDUMMY1;
```

Result:

```text
MYSQL
```

Both support UPPER() and LOWER().

### 8.2 LENGTH()

MySQL:

```sql
SELECT LENGTH('Hello');
```

Db2:

```sql
SELECT LENGTH('Hello')
FROM SYSIBM.SYSDUMMY1;
```

Both return 5 for this example.

However, MySQL LENGTH() returns bytes, whereas Db2 LENGTH() returns the length of the expression according to its data type and character representation.

### 8.3 Character Length

MySQL:

```sql
SELECT CHAR_LENGTH('Hello');
```

Db2:

```sql
SELECT CHARACTER_LENGTH('Hello')
FROM SYSIBM.SYSDUMMY1;
```

### 8.4 SUBSTRING()

MySQL:

```sql
SELECT SUBSTRING('DATABASE', 1, 4);
```

Db2:

```sql
SELECT SUBSTR('DATABASE', 1, 4)
FROM SYSIBM.SYSDUMMY1;
```

Both return:

```text
DATA
```

### 8.5 CONCAT()

MySQL:

```sql
SELECT CONCAT('Hello', ' ', 'World');
```

Db2:

```sql
SELECT CONCAT('Hello', ' ', 'World')
FROM SYSIBM.SYSDUMMY1;
```

Both support CONCAT().

Db2 also supports the `||` concatenation operator.

### 8.6 TRIM()

Both support TRIM().

MySQL:

```sql
SELECT TRIM('   Hello   ');
```

Db2:

```sql
SELECT TRIM('   Hello   ')
FROM SYSIBM.SYSDUMMY1;
```

### 8.7 String Function Comparison

| Operation | MySQL | Db2 |
|---|---|---|
| Uppercase | UPPER() | UPPER() |
| Lowercase | LOWER() | LOWER() |
| Length | LENGTH() | LENGTH() |
| Character length | CHAR_LENGTH() | CHARACTER_LENGTH() |
| Substring | SUBSTRING(), SUBSTR() | SUBSTR() |
| Concatenation | CONCAT() | CONCAT() or `||` |
| Trim spaces | TRIM() | TRIM() |
| Replace text | REPLACE() | REPLACE() |
| Find position | LOCATE() | LOCATE_IN_STRING() or POSSTR() |

---

## 9. Date and Time Functions

Both databases support date and time operations, but their function names and syntax differ.

### 9.1 Current Date

MySQL:

```sql
SELECT CURDATE();
```

Db2:

```sql
SELECT CURRENT DATE
FROM SYSIBM.SYSDUMMY1;
```

### 9.2 Current Time

MySQL:

```sql
SELECT CURTIME();
```

Db2:

```sql
SELECT CURRENT TIME
FROM SYSIBM.SYSDUMMY1;
```

### 9.3 Current Timestamp

MySQL:

```sql
SELECT NOW();
```

Db2:

```sql
SELECT CURRENT TIMESTAMP
FROM SYSIBM.SYSDUMMY1;
```

### 9.4 Extracting Year

MySQL:

```sql
SELECT YEAR('2026-01-15');
```

Db2:

```sql
SELECT YEAR(DATE('2026-01-15'))
FROM SYSIBM.SYSDUMMY1;
```

### 9.5 Adding Days

MySQL:

```sql
SELECT DATE_ADD('2026-01-01', INTERVAL 5 DAY);
```

Db2:

```sql
SELECT DATE('2026-01-01') + 5 DAYS
FROM SYSIBM.SYSDUMMY1;
```

### 9.6 Date Difference

MySQL:

```sql
SELECT DATEDIFF('2026-01-10', '2026-01-01');
```

Db2:

```sql
SELECT DAYS(DATE('2026-01-10'))
     - DAYS(DATE('2026-01-01'))
FROM SYSIBM.SYSDUMMY1;
```

The Db2 DAYS() function converts a date into an integer day count suitable for date arithmetic.

### 9.7 Date Formatting

MySQL:

```sql
SELECT DATE_FORMAT('2026-01-15', '%d-%m-%Y');
```

Db2:

```sql
SELECT VARCHAR_FORMAT(
    TIMESTAMP('2026-01-15-00.00.00'),
    'DD-MM-YYYY'
)
FROM SYSIBM.SYSDUMMY1;
```

### 9.8 Date Function Comparison

| Operation | MySQL | Db2 |
|---|---|---|
| Current date | CURDATE() | CURRENT DATE |
| Current time | CURTIME() | CURRENT TIME |
| Current timestamp | NOW() | CURRENT TIMESTAMP |
| Extract year | YEAR() | YEAR() |
| Extract month | MONTH() | MONTH() |
| Extract day | DAY() | DAY() |
| Add days | DATE_ADD() | Date + n DAYS |
| Date difference | DATEDIFF() | DAYS() arithmetic |
| Date formatting | DATE_FORMAT() | VARCHAR_FORMAT() |

**Important:** Db2 date arithmetic and formatting syntax should not be copied directly into MySQL.

---

## 10. Numeric Functions

Both systems support common numeric functions.

| Operation | MySQL | Db2 |
|---|---|---|
| Absolute value | ABS() | ABS() |
| Round | ROUND() | ROUND() |
| Ceiling | CEIL(), CEILING() | CEIL(), CEILING() |
| Floor | FLOOR() | FLOOR() |
| Square root | SQRT() | SQRT() |
| Power | POW(), POWER() | POWER() |
| Modulus | MOD() | MOD() |
| Random number | RAND() | RAND() |

### 10.1 ABS()

MySQL:

```sql
SELECT ABS(-25);
```

Db2:

```sql
SELECT ABS(-25)
FROM SYSIBM.SYSDUMMY1;
```

Result:

```text
25
```

### 10.2 ROUND()

MySQL:

```sql
SELECT ROUND(125.678, 2);
```

Db2:

```sql
SELECT ROUND(125.678, 2)
FROM SYSIBM.SYSDUMMY1;
```

Result:

```text
125.68
```

### 10.3 MOD()

Both support MOD().

```sql
SELECT MOD(10, 3);
```

For Db2 LUW:

```sql
SELECT MOD(10, 3)
FROM SYSIBM.SYSDUMMY1;
```

Result:

```text
1
```

### 10.4 Random Numbers

MySQL:

```sql
SELECT RAND();
```

Db2:

```sql
SELECT RAND()
FROM SYSIBM.SYSDUMMY1;
```

Both return a pseudo-random floating-point value.

---

## 11. Type Conversion Functions

MySQL and Db2 support type conversion, but their syntax differs in some areas.

### 11.1 CAST()

Both support CAST().

MySQL:

```sql
SELECT CAST('100' AS UNSIGNED);
```

Db2:

```sql
SELECT CAST('100' AS INTEGER)
FROM SYSIBM.SYSDUMMY1;
```

### 11.2 CONVERT()

MySQL supports CONVERT().

```sql
SELECT CONVERT('100', UNSIGNED);
```

Db2 also has conversion functions, but its type conversion syntax and supported forms differ.

### 11.3 Character Conversion

MySQL:

```sql
SELECT CAST(100 AS CHAR);
```

Db2:

```sql
SELECT CAST(100 AS VARCHAR(10))
FROM SYSIBM.SYSDUMMY1;
```

### 11.4 Comparison

| Feature | MySQL | Db2 |
|---|---|---|
| CAST() | Supported | Supported |
| CONVERT() | Supported | Not interchangeable with MySQL syntax |
| Numeric conversion | CAST and CONVERT | CAST and conversion functions |
| Character conversion | CHAR, VARCHAR | CHAR, VARCHAR |
| Date conversion | DATE(), CAST() | DATE(), TIMESTAMP(), CAST() |

---

## 12. Constraints

Both databases support relational constraints.

### 12.1 PRIMARY KEY

MySQL:

```sql
CREATE TABLE department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100)
);
```

Db2:

```sql
CREATE TABLE department (
    dept_id INTEGER NOT NULL PRIMARY KEY,
    dept_name VARCHAR(100)
);
```

### 12.2 NOT NULL

Both support NOT NULL.

```sql
CREATE TABLE employee (
    emp_id INTEGER NOT NULL,
    emp_name VARCHAR(100) NOT NULL
);
```

### 12.3 UNIQUE

Both support UNIQUE constraints.

```sql
CREATE TABLE employee (
    emp_id INTEGER PRIMARY KEY,
    email VARCHAR(150) UNIQUE
);
```

### 12.4 FOREIGN KEY

Both support foreign keys.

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

### 12.5 CHECK

Both support CHECK constraints.

```sql
CREATE TABLE employee (
    emp_id INTEGER PRIMARY KEY,
    salary DECIMAL(10,2) CHECK (salary >= 0)
);
```

### 12.6 Constraint Comparison

| Constraint | MySQL 8.4 | Db2 LUW |
|---|---|---|
| PRIMARY KEY | Supported | Supported |
| NOT NULL | Supported | Supported |
| UNIQUE | Supported | Supported |
| FOREIGN KEY | Supported by InnoDB | Supported |
| CHECK | Supported and enforced by default | Supported |
| DEFAULT | Supported | Supported |

**Important:** Constraint behavior, deferred checking, and syntax options can differ across Db2 platforms and MySQL.

---

## 13. JOIN Operations

Both databases support common JOIN operations.

### 13.1 INNER JOIN

Returns matching records from both tables.

```sql
SELECT *
FROM employee e
INNER JOIN department d
ON e.dept_id = d.dept_id;
```

### 13.2 LEFT JOIN

Returns all records from the left table and matching records from the right table.

```sql
SELECT *
FROM employee e
LEFT JOIN department d
ON e.dept_id = d.dept_id;
```

### 13.3 RIGHT JOIN

Both support RIGHT JOIN.

```sql
SELECT *
FROM employee e
RIGHT JOIN department d
ON e.dept_id = d.dept_id;
```

### 13.4 FULL OUTER JOIN

Db2 supports FULL OUTER JOIN.

MySQL does not provide direct FULL OUTER JOIN syntax.

A MySQL alternative is to combine LEFT JOIN and RIGHT JOIN results using UNION.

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

### 13.5 CROSS JOIN

Both support CROSS JOIN.

```sql
SELECT *
FROM employee
CROSS JOIN department;
```

### 13.6 JOIN Comparison

| JOIN Type | MySQL | Db2 |
|---|---|---|
| INNER JOIN | Supported | Supported |
| LEFT JOIN | Supported | Supported |
| RIGHT JOIN | Supported | Supported |
| FULL OUTER JOIN | No direct syntax | Supported |
| CROSS JOIN | Supported | Supported |
| SELF JOIN | Supported | Supported |

---

## 14. Subqueries and CTEs

Both databases support subqueries and Common Table Expressions.

### 14.1 Subquery

```sql
SELECT *
FROM employee
WHERE salary > (
    SELECT AVG(salary)
    FROM employee
);
```

The inner query calculates the average salary. The outer query retrieves employees whose salary is greater than that average.

### 14.2 Non-Recursive CTE

MySQL:

```sql
WITH high_salary AS (
    SELECT *
    FROM employee
    WHERE salary > 40000
)
SELECT *
FROM high_salary;
```

Db2:

```sql
WITH high_salary AS (
    SELECT *
    FROM employee
    WHERE salary > 40000
)
SELECT *
FROM high_salary;
```

### 14.3 Recursive CTE

Both support recursive CTEs, although Db2's recursive common table expression syntax and restrictions must be followed.

Example for Db2 LUW:

```sql
WITH numbers(num) AS (
    SELECT 1
    FROM SYSIBM.SYSDUMMY1

    UNION ALL

    SELECT num + 1
    FROM numbers
    WHERE num < 5
)
SELECT *
FROM numbers;
```

MySQL:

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

**Important:** MySQL uses the RECURSIVE keyword. Db2 LUW uses recursive CTE syntax without requiring the same keyword.

---

## 15. Views

Both databases support views.

### 15.1 Creating a View

```sql
CREATE VIEW employee_view AS
SELECT emp_id, emp_name, salary
FROM employee;
```

### 15.2 Retrieving Data

```sql
SELECT *
FROM employee_view;
```

### 15.3 Dropping a View

```sql
DROP VIEW employee_view;
```

### 15.4 Materialized Views

MySQL does not natively support materialized views.

Db2 supports materialized query tables (MQTs).

An MQT can store the result of a query and may be used by Db2 to optimize query processing.

Example for Db2 LUW:

```sql
CREATE TABLE employee_summary AS (
    SELECT dept_id, COUNT(*) AS employee_count
    FROM employee
    GROUP BY dept_id
)
DATA INITIALLY DEFERRED
REFRESH DEFERRED;
```

This creates a materialized query table with deferred initial data population and deferred refresh.

### 15.5 View Comparison

| Feature | MySQL | Db2 |
|---|---|---|
| Regular views | Supported | Supported |
| CREATE VIEW | Supported | Supported |
| DROP VIEW | Supported | Supported |
| Materialized query tables | Not natively supported | Supported |
| Automatic query rewrite | Not available through native materialized views | Supported in applicable MQT scenarios |

**Important:** Db2 materialized query tables are not simply ordinary views. Their refresh and query-optimization behavior must be understood separately.

---

## 16. Indexes

Indexes improve data retrieval performance.

Both databases support several index types and indexing strategies.

### 16.1 Creating an Index

MySQL:

```sql
CREATE INDEX idx_employee_name
ON employee(emp_name);
```

Db2:

```sql
CREATE INDEX idx_employee_name
ON employee(emp_name);
```

### 16.2 Unique Index

Both support unique indexes.

```sql
CREATE UNIQUE INDEX idx_employee_email
ON employee(email);
```

### 16.3 Composite Index

Both support composite indexes.

```sql
CREATE INDEX idx_employee_dept_salary
ON employee(dept_id, salary);
```

### 16.4 Dropping an Index

MySQL:

```sql
DROP INDEX idx_employee_name
ON employee;
```

Db2:

```sql
DROP INDEX idx_employee_name;
```

### 16.5 Index Comparison

| Feature | MySQL InnoDB | Db2 |
|---|---|---|
| Regular indexes | Supported | Supported |
| Unique indexes | Supported | Supported |
| Composite indexes | Supported | Supported |
| Primary key index | Clustered index organization | Index and table organization depend on design |
| Expression-based indexes | Functional indexes supported | Expression-based indexes supported |
| Full-text search | FULLTEXT indexes | Text search capabilities depend on Db2 product and configuration |

**Important:** MySQL InnoDB organizes table data around the primary key. Db2 supports different table organization and index options depending on its product and configuration.

---

## 17. Stored Procedures

Both databases support stored procedures, but their syntax and procedural languages differ.

### 17.1 MySQL Stored Procedure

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

### 17.2 Db2 Stored Procedure

Db2 LUW supports SQL PL (SQL Procedural Language).

Example:

```sql
CREATE PROCEDURE get_employees()
DYNAMIC RESULT SETS 1
BEGIN
    DECLARE employee_cursor CURSOR WITH RETURN FOR
        SELECT *
        FROM employee;

    OPEN employee_cursor;
END
```

Execution:

```sql
CALL get_employees();
```

### 17.3 Procedure Comparison

| Feature | MySQL | Db2 |
|---|---|---|
| Stored procedures | Supported | Supported |
| CREATE PROCEDURE | Supported | Supported |
| Execution | CALL | CALL |
| Procedural language | MySQL stored-program language | SQL PL and other supported language options |
| Parameters | IN, OUT, INOUT | IN, OUT, INOUT |
| Cursors | Supported | Supported |
| Exception handling | DECLARE HANDLER | SQL condition handlers |

**Important:** Stored procedure syntax, result-set handling, and exception handling differ. A procedure written for MySQL cannot be assumed to run unchanged in Db2.

---

## 18. Stored Functions

Both databases support user-defined stored functions.

### 18.1 MySQL Function

```sql
DELIMITER //

CREATE FUNCTION calculate_bonus(salary DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN salary * 0.10;
END //

DELIMITER ;
```

Usage:

```sql
SELECT calculate_bonus(50000);
```

### 18.2 Db2 Function

Db2 LUW supports SQL scalar functions.

Example:

```sql
CREATE FUNCTION calculate_bonus(
    p_salary DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
LANGUAGE SQL
DETERMINISTIC
NO EXTERNAL ACTION
RETURN p_salary * 0.10;
```

Usage:

```sql
SELECT calculate_bonus(50000)
FROM SYSIBM.SYSDUMMY1;
```

### 18.3 Function Comparison

| Feature | MySQL | Db2 |
|---|---|---|
| Stored functions | Supported | Supported |
| Scalar functions | Supported | Supported |
| Return value | Required for stored functions | Required for scalar functions |
| Deterministic declaration | Supported | Supported |
| Function language | MySQL stored-program language | SQL PL and other supported options |

---

## 19. Triggers

A trigger automatically executes when a specified database event occurs.

Both MySQL and Db2 support triggers.

### 19.1 MySQL Triggers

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

### 19.2 Db2 Triggers

Db2 supports triggers for INSERT, UPDATE, and DELETE operations.

Db2 LUW supports different trigger granularity and referencing options.

Example of a Db2 row-level trigger:

```sql
CREATE TRIGGER before_employee_insert
NO CASCADE BEFORE INSERT ON employee
REFERENCING NEW AS n
FOR EACH ROW
MODE DB2SQL
SET n.emp_name = TRIM(n.emp_name);
```

### 19.3 Trigger Comparison

| Feature | MySQL | Db2 LUW |
|---|---|---|
| INSERT triggers | Supported | Supported |
| UPDATE triggers | Supported | Supported |
| DELETE triggers | Supported | Supported |
| BEFORE triggers | Supported | Supported |
| AFTER triggers | Supported | Supported |
| Row-level triggers | Supported | Supported |
| Statement-level triggers | Not supported | Supported |
| Trigger transition references | OLD and NEW | OLD and NEW transition variables or tables, depending on trigger type |

**Important:** Trigger granularity and syntax differ. Db2 statement-level triggers can operate on transition tables where supported.

---

## 20. Transactions and ACID Properties

Both databases support ACID transactions.

ACID stands for:

- Atomicity
- Consistency
- Isolation
- Durability

### 20.1 MySQL Transaction

```sql
START TRANSACTION;

UPDATE employee
SET salary = salary + 1000
WHERE emp_id = 101;

COMMIT;
```

Rollback:

```sql
ROLLBACK;
```

### 20.2 Db2 Transaction

```sql
UPDATE employee
SET salary = salary + 1000
WHERE emp_id = 101;

COMMIT;
```

Rollback:

```sql
ROLLBACK;
```

Db2 transactions are managed through its transaction manager and connection settings.

### 20.3 Transaction Comparison

| Feature | MySQL InnoDB | Db2 |
|---|---|---|
| ACID transactions | Supported | Supported |
| COMMIT | Supported | Supported |
| ROLLBACK | Supported | Supported |
| SAVEPOINT | Supported | Supported |
| Isolation levels | Supported | Supported |
| Row-level locking | Supported | Supported |
| MVCC | Supported | Supported through Db2 concurrency mechanisms |
| Deadlock detection | Supported | Supported |

### 20.4 Isolation Levels

Both systems support standard isolation concepts, but default isolation levels and implementation details can differ.

MySQL InnoDB default isolation level:

```text
REPEATABLE READ
```

Db2 LUW commonly uses:

```text
CURSOR STABILITY
```

Db2 also supports other isolation levels and concurrency options.

**Important:** Do not assume that the same transaction isolation setting produces identical behavior across MySQL and Db2.

---

## 21. Conditional Statements and Loops

Both databases support procedural programming inside stored programs.

### 21.1 MySQL IF Statement

```sql
IF salary > 50000 THEN
    SET bonus = 5000;
ELSE
    SET bonus = 2000;
END IF;
```

### 21.2 Db2 IF Statement

```sql
IF salary > 50000 THEN
    SET bonus = 5000;
ELSE
    SET bonus = 2000;
END IF;
```

### 21.3 Loop Support

Both provide loop constructs.

MySQL supports:

- LOOP
- WHILE
- REPEAT

Db2 SQL PL supports:

- LOOP
- WHILE
- REPEAT
- FOR

### 21.4 Comparison

| Feature | MySQL | Db2 |
|---|---|---|
| IF | Supported | Supported |
| CASE | Supported | Supported |
| WHILE | Supported | Supported |
| LOOP | Supported | Supported |
| REPEAT | Supported | Supported |
| FOR loop | No equivalent general SQL PL FOR loop | Supported in SQL PL |

**Important:** These constructs are generally used inside stored programs or compound SQL blocks, not as standalone top-level SQL statements.

---

## 22. Temporary Tables

Both systems support temporary tables.

### 22.1 MySQL

```sql
CREATE TEMPORARY TABLE temp_employee (
    emp_id INT,
    emp_name VARCHAR(100)
);
```

MySQL temporary tables are visible to the current session.

### 22.2 Db2

Db2 LUW supports declared global temporary tables.

Example:

```sql
DECLARE GLOBAL TEMPORARY TABLE session.employee_temp (
    emp_id INTEGER,
    emp_name VARCHAR(100)
)
ON COMMIT PRESERVE ROWS
NOT LOGGED;
```

The table definition is declared for use in the current application session.

### 22.3 Comparison

| Feature | MySQL | Db2 LUW |
|---|---|---|
| Temporary tables | Supported | Supported |
| Temporary table definition | CREATE TEMPORARY TABLE | DECLARE GLOBAL TEMPORARY TABLE |
| Session-specific data | Supported | Supported |
| Automatic cleanup | At session end | At session end |
| ON COMMIT behavior | Temporary table behavior depends on operations | Configurable through ON COMMIT clauses |

---

## 23. Sequences

Sequences generate numeric values independently of a table's identity column.

### 23.1 MySQL

MySQL uses AUTO_INCREMENT for automatically generated table identifiers.

It does not provide standalone sequence objects equivalent to Db2 sequences.

### 23.2 Db2

Db2 supports sequence objects.

Create a sequence:

```sql
CREATE SEQUENCE employee_seq
START WITH 1
INCREMENT BY 1;
```

Retrieve the next value:

```sql
VALUES NEXT VALUE FOR employee_seq;
```

### 23.3 Comparison

| Feature | MySQL | Db2 |
|---|---|---|
| AUTO_INCREMENT | Supported | Identity columns are commonly used |
| Standalone sequences | Not supported as Db2-style sequence objects | Supported |
| CREATE SEQUENCE | Not supported | Supported |
| NEXT VALUE FOR | Not supported | Supported |

**Important:** A Db2 sequence can be used independently of a table, while MySQL AUTO_INCREMENT is associated with a table column.

---

## 24. Database and Schema Differences

### 24.1 MySQL

MySQL uses DATABASE and SCHEMA as synonyms.

Example:

```sql
CREATE DATABASE company_db;
```

Select:

```sql
USE company_db;
```

A database contains tables, views, routines, triggers, and other objects.

### 24.2 Db2

Db2 uses schemas to organize database objects.

Example:

```sql
CREATE SCHEMA company;
```

Create a table inside the schema:

```sql
CREATE TABLE company.employee (
    emp_id INTEGER PRIMARY KEY,
    emp_name VARCHAR(100)
);
```

The database itself is created separately.

### 24.3 Comparison

| Feature | MySQL | Db2 |
|---|---|---|
| Database | Supported | Supported |
| Schema | Synonym for database | Namespace for database objects |
| CREATE DATABASE | Supported | Supported |
| CREATE SCHEMA | Supported as database synonym behavior | Supported for schema creation |
| USE database | Supported | Not the same syntax |
| Schema qualification | database.table | schema.table |

**Important:** MySQL and Db2 use the term schema differently. Do not assume that a MySQL schema and a Db2 schema represent the same organizational level.

---

## 25. User Management and Security

### 25.1 MySQL

MySQL provides user accounts and privilege management.

Create a user:

```sql
CREATE USER 'app_user'@'localhost'
IDENTIFIED BY 'StrongPassword';
```

Grant privileges:

```sql
GRANT SELECT, INSERT, UPDATE
ON company_db.*
TO 'app_user'@'localhost';
```

### 25.2 Db2

Db2 security commonly integrates with operating-system or enterprise authentication mechanisms.

Privileges can be granted to users, groups, and roles.

Example:

```sql
GRANT SELECT, INSERT, UPDATE
ON TABLE company.employee
TO USER app_user;
```

Create a role:

```sql
CREATE ROLE employee_reader;
```

Grant a privilege to the role:

```sql
GRANT SELECT
ON TABLE company.employee
TO ROLE employee_reader;
```

### 25.3 Comparison

| Feature | MySQL | Db2 |
|---|---|---|
| User management | Supported | Supported through platform security integration |
| GRANT | Supported | Supported |
| REVOKE | Supported | Supported |
| Roles | Supported | Supported |
| Object privileges | Supported | Supported |
| Authentication | MySQL authentication plugins | Depends on Db2 platform and security configuration |

**Important:** Exact authentication and authorization options differ among Db2 product families.

---

## 26. Error Handling

Both databases support error handling inside stored programs.

### 26.1 MySQL

MySQL supports:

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

### 26.2 Db2

Db2 SQL PL supports:

- DECLARE HANDLER
- CONTINUE HANDLER
- EXIT HANDLER
- UNDO HANDLER
- SIGNAL
- RESIGNAL

Example:

```sql
DECLARE EXIT HANDLER FOR SQLEXCEPTION
BEGIN
    ROLLBACK;
END;
```

### 26.3 Comparison

| Feature | MySQL | Db2 |
|---|---|---|
| Exception handling | Supported | Supported |
| DECLARE HANDLER | Supported | Supported |
| CONTINUE HANDLER | Supported | Supported |
| EXIT HANDLER | Supported | Supported |
| UNDO HANDLER | Not supported | Supported in applicable SQL PL contexts |
| SIGNAL | Supported | Supported |
| RESIGNAL | Supported | Supported |

**Important:** The supported handler types and exact syntax depend on the procedural language and Db2 product.

---

## 27. JSON Support

Both MySQL and Db2 provide JSON-related functionality.

### 27.1 MySQL JSON

MySQL provides a native JSON data type.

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

Retrieve:

```sql
SELECT JSON_EXTRACT(details, '$.name')
FROM employee_details;
```

### 27.2 Db2 JSON

Db2 LUW provides JSON-related functions and JSON document support.

JSON data can be stored in character or binary-oriented columns, depending on the Db2 product and version.

Example using a character column:

```sql
CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    details CLOB
);
```

JSON extraction functions and JSON_TABLE can be used in supported Db2 environments.

Example:

```sql
SELECT JSON_VALUE(
    '{"name":"Ravi"}',
    '$.name'
)
FROM SYSIBM.SYSDUMMY1;
```

### 27.3 Comparison

| Feature | MySQL | Db2 |
|---|---|---|
| JSON functionality | Supported | Supported |
| Native JSON type | Supported | Depends on Db2 product and version |
| JSON extraction | JSON_EXTRACT() | JSON_VALUE() and other JSON functions |
| JSON table conversion | JSON_TABLE() | JSON_TABLE() in supported environments |
| JSON storage | Native JSON representation | Character or product-specific storage options |

**Important:** Db2 JSON features and storage options vary across Db2 product families and versions.

---

## 28. Full-Text Search

### 28.1 MySQL

MySQL supports full-text indexes on supported storage engines and column types.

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

### 28.2 Db2

Db2 provides text search capabilities through IBM Db2 Text Search and related features, depending on the Db2 product and configuration.

A Db2 text-search environment can provide:

- Full-text indexing.
- Search over document content.
- Linguistic search capabilities.
- Document filtering and search options.

### 28.3 Comparison

| Feature | MySQL | Db2 |
|---|---|---|
| Full-text search | Supported | Supported through Db2 text-search capabilities |
| Full-text index | FULLTEXT | Text-search index |
| Search syntax | MATCH ... AGAINST | CONTAINS and related text-search functions |
| Configuration | MySQL server and storage engine | Depends on Db2 text-search configuration |

---

## 29. Administration and Monitoring

### 29.1 MySQL

MySQL administration includes:

- User and privilege management.
- Database creation.
- Storage engine configuration.
- Backup and restore.
- Query monitoring.
- Performance Schema.
- Replication management.
- Server configuration.

Common tools:

- MySQL Workbench.
- MySQL Shell.
- MySQL command-line client.
- Performance Schema.
- MySQL Enterprise Monitor, where applicable.

### 29.2 Db2

Db2 administration includes:

- Database configuration.
- Buffer pool management.
- Tablespace management.
- Backup and restore.
- Database monitoring.
- Workload management.
- Security configuration.
- High availability.
- Performance tuning.

Common tools include:

- Db2 Command Line Processor.
- IBM Data Management Console.
- Db2 administration commands.
- IBM monitoring and management solutions.

### 29.3 Comparison

| Feature | MySQL | Db2 |
|---|---|---|
| Command-line administration | Supported | Supported |
| Graphical administration | MySQL Workbench | IBM Data Management Console and related tools |
| Performance monitoring | Performance Schema | Db2 monitoring facilities |
| Backup utilities | mysqldump, MySQL Shell, physical backup tools | Db2 backup and restore utilities |
| Configuration | MySQL server configuration | Db2 database and instance configuration |

---

## 30. Backup and Recovery

### 30.1 MySQL

MySQL supports logical and physical backup approaches.

Examples:

- mysqldump.
- MySQL Shell dump utilities.
- Physical backups.
- InnoDB recovery mechanisms.
- Binary logs for point-in-time recovery.

### 30.2 Db2

Db2 provides backup and recovery utilities.

Common operations include:

- Full database backup.
- Incremental backup.
- Delta backup.
- Database restore.
- Rollforward recovery.
- Transaction log management.

Example Db2 LUW command:

```text
BACKUP DATABASE COMPANYDB TO /backup/db2;
```

This is a Db2 administrative command, not ordinary SQL.

### 30.3 Comparison

| Feature | MySQL | Db2 |
|---|---|---|
| Logical backup | Supported | Supported through export and related utilities |
| Physical backup | Supported | Supported |
| Full backup | Supported | Supported |
| Incremental backup | Depends on backup solution | Supported |
| Point-in-time recovery | Binary logs and backups | Log-based rollforward recovery |
| Restore utilities | MySQL backup tools | Db2 RESTORE utility |

---

## 31. Replication and High Availability

### 31.1 MySQL

MySQL provides:

- Asynchronous replication.
- Semisynchronous replication.
- Group Replication.
- InnoDB Cluster.
- InnoDB ClusterSet.

### 31.2 Db2

Db2 provides enterprise high-availability and disaster-recovery capabilities.

Depending on the product and edition, these can include:

- HADR (High Availability Disaster Recovery).
- Db2 pureScale.
- Log shipping and replication technologies.
- IBM Data Replication solutions.

### 31.3 Comparison

| Feature | MySQL | Db2 |
|---|---|---|
| Replication | Supported | Supported |
| High availability | Group Replication and InnoDB Cluster | HADR and other platform-specific solutions |
| Clustering | InnoDB Cluster and related solutions | Db2 pureScale in supported environments |
| Disaster recovery | Supported | Supported |
| Enterprise availability | Supported | Major design focus |

**Important:** High-availability capabilities depend on the Db2 product, edition, platform, and licensing.

---

## 32. Performance and Scalability

Both databases provide query optimization, indexing, transaction management, and performance-monitoring capabilities.

### 32.1 MySQL

MySQL is commonly used for:

- Web applications.
- E-commerce platforms.
- Application backends.
- Multi-user business systems.
- Cloud-hosted database workloads.

InnoDB supports transactions, MVCC, indexes, and row-level locking for many operations.

### 32.2 Db2

Db2 is commonly used for:

- Large enterprise applications.
- Banking and financial systems.
- High-volume transaction processing.
- Business-critical systems.
- Large analytical and operational workloads.

Db2 provides enterprise query optimization, workload management, and platform-specific high-availability features.

### 32.3 Comparison

| Factor | MySQL | Db2 |
|---|---|---|
| Query optimization | Supported | Supported |
| Indexing | Supported | Supported |
| Transaction processing | Supported | Supported |
| Enterprise workload management | Available through MySQL ecosystem | Advanced platform-specific capabilities |
| Large database support | Supported | Supported |
| High availability | Supported | Supported |
| Performance monitoring | Supported | Supported |

**Important:** Actual performance depends on hardware, schema design, indexing, query plans, workload, and database configuration. Neither database is automatically faster in every scenario.

---

## 33. Common Use Cases

### 33.1 When to Use MySQL

MySQL is commonly suitable for:

- Web applications.
- E-commerce applications.
- Content management systems.
- SaaS application backends.
- Enterprise application backends.
- Applications requiring an open-source relational database.
- Applications using common web development stacks.

### 33.2 When to Use IBM Db2

Db2 is commonly suitable for:

- Banking systems.
- Financial applications.
- Insurance platforms.
- Enterprise transaction processing.
- Large business-critical systems.
- IBM mainframe workloads.
- Enterprise systems using IBM infrastructure.

### 33.3 Use Case Comparison

| Requirement | Common Choice |
|---|---|
| Web application backend | MySQL |
| Open-source relational database for application development | MySQL |
| Enterprise banking platform | Db2 is commonly used |
| IBM mainframe database workload | Db2 for z/OS |
| General web development | MySQL |
| Enterprise systems using IBM database infrastructure | Db2 |
| Business-critical transaction processing | Both, depending on requirements |

---

## 34. Migration Considerations

Migrating from MySQL to Db2 or Db2 to MySQL requires reviewing syntax, data types, database objects, and operational behavior.

Important areas include:

1. Data type mapping.
2. AUTO_INCREMENT and identity columns.
3. Sequence objects.
4. Date and time functions.
5. String functions.
6. NULL-handling functions.
7. Identifier quoting.
8. LIMIT and FETCH FIRST syntax.
9. Database and schema organization.
10. Stored procedures.
11. Stored functions.
12. Trigger syntax and granularity.
13. Temporary tables.
14. Transaction isolation.
15. Error handling.
16. JSON support.
17. Full-text search.
18. Index definitions.
19. User and role management.
20. Backup and recovery procedures.

### 34.1 MySQL to Db2

When migrating from MySQL to Db2:

- Review MySQL-specific data types such as TINYINT and YEAR.
- Convert AUTO_INCREMENT columns into identity columns.
- Review database and schema organization.
- Replace LIMIT with FETCH FIRST or OFFSET/FETCH syntax.
- Replace IFNULL() with COALESCE() where appropriate.
- Review date and time functions.
- Convert stored procedures into Db2 SQL PL.
- Review trigger granularity and syntax.
- Rebuild indexes using Db2-compatible definitions.
- Review transaction isolation and application behavior.

### 34.2 Db2 to MySQL

When migrating from Db2 to MySQL:

- Map Db2 data types to MySQL data types.
- Convert identity columns to AUTO_INCREMENT where appropriate.
- Review standalone sequences.
- Replace FETCH FIRST with LIMIT where appropriate.
- Convert Db2 date and time expressions.
- Convert Db2 procedural SQL into MySQL stored-program syntax.
- Review schema names and database organization.
- Rebuild triggers and indexes.
- Review user privileges.
- Plan replication, backup, and recovery requirements.

**Important:** Migration tools can help move schema and data, but stored routines, triggers, security, and application SQL usually require additional review and testing.

---

## 35. Common Mistakes

### Mistake 1: Assuming MySQL and Db2 Use the Same Row-Limiting Syntax

MySQL:

```sql
SELECT *
FROM employee
LIMIT 5;
```

Db2:

```sql
SELECT *
FROM employee
FETCH FIRST 5 ROWS ONLY;
```

### Mistake 2: Assuming MySQL Supports Db2 Identity Syntax

Db2:

```sql
GENERATED ALWAYS AS IDENTITY
```

MySQL:

```sql
AUTO_INCREMENT
```

These are different mechanisms and syntax.

### Mistake 3: Assuming Both Use the Same NULL Function

MySQL:

```sql
SELECT IFNULL(NULL, 'No Value');
```

Db2:

```sql
SELECT COALESCE(NULL, 'No Value')
FROM SYSIBM.SYSDUMMY1;
```

### Mistake 4: Assuming Both Use the Same Database and Schema Meaning

MySQL treats DATABASE and SCHEMA as synonyms.

Db2 uses schemas as namespaces inside a database.

### Mistake 5: Assuming MySQL Supports FULL OUTER JOIN

MySQL does not provide direct FULL OUTER JOIN syntax.

Db2 supports FULL OUTER JOIN.

### Mistake 6: Assuming MySQL Supports Standalone Sequences

Db2 supports standalone sequence objects.

MySQL uses AUTO_INCREMENT for automatic table-column value generation.

### Mistake 7: Assuming Stored Procedures Are Portable

Stored procedure syntax and procedural language behavior differ between MySQL and Db2.

### Mistake 8: Assuming Both Have the Same Trigger Granularity

MySQL triggers are row-level.

Db2 supports row-level and statement-level triggers.

### Mistake 9: Assuming Both Use the Same Temporary Table Syntax

MySQL:

```sql
CREATE TEMPORARY TABLE temp_employee (
    emp_id INT
);
```

Db2 LUW:

```sql
DECLARE GLOBAL TEMPORARY TABLE session.temp_employee (
    emp_id INTEGER
)
ON COMMIT PRESERVE ROWS
NOT LOGGED;
```

### Mistake 10: Assuming All Db2 Products Have Identical Features

Db2 LUW, Db2 for z/OS, and Db2 for IBM i differ in supported syntax, architecture, and features.

Always check the documentation for the exact Db2 product and version.

---

## 36. Important Interview Questions and Answers

### Q1. What is the main difference between MySQL and IBM Db2?

**Answer:**

MySQL is an open-source relational database commonly used in web and application development. IBM Db2 is an enterprise relational database family designed for business-critical workloads across multiple platforms.

### Q2. Who develops MySQL and Db2?

**Answer:**

MySQL is developed by Oracle Corporation. Db2 is developed by IBM.

### Q3. What is the difference between MySQL and Db2 architecture?

**Answer:**

Both support client-server database access. MySQL uses a pluggable storage engine architecture, with InnoDB as its default engine. Db2 uses its own database engine architecture, which varies across Db2 LUW, Db2 for z/OS, and Db2 for IBM i.

### Q4. What is the difference between AUTO_INCREMENT and IDENTITY?

**Answer:**

MySQL uses AUTO_INCREMENT to generate numeric values automatically for a column.

Db2 uses identity columns with options such as GENERATED ALWAYS AS IDENTITY and GENERATED BY DEFAULT AS IDENTITY.

### Q5. Does Db2 support sequences?

**Answer:**

Yes. Db2 supports standalone sequence objects that can generate numeric values independently of table identity columns.

### Q6. Does MySQL support standalone Db2-style sequences?

**Answer:**

No. MySQL commonly uses AUTO_INCREMENT for automatic table-column value generation.

### Q7. What is the difference between LIMIT and FETCH FIRST?

**Answer:**

MySQL uses LIMIT to restrict the number of returned rows.

Db2 supports FETCH FIRST n ROWS ONLY to limit the result set.

### Q8. Does Db2 support FULL OUTER JOIN?

**Answer:**

Yes. Db2 supports FULL OUTER JOIN. MySQL does not provide direct FULL OUTER JOIN syntax.

### Q9. What is SYSIBM.SYSDUMMY1?

**Answer:**

SYSIBM.SYSDUMMY1 is a special one-row system table available in Db2. It is commonly used when selecting an expression that does not require data from a user-created table.

### Q10. What is the difference between MySQL and Db2 schemas?

**Answer:**

MySQL treats DATABASE and SCHEMA as synonyms.

Db2 uses schemas to organize and qualify database objects within a database.

### Q11. Does Db2 support stored procedures?

**Answer:**

Yes. Db2 supports stored procedures and SQL PL for procedural database programming.

### Q12. What is SQL PL?

**Answer:**

SQL PL stands for SQL Procedural Language. It provides procedural programming constructs such as variables, conditions, loops, cursors, and exception handlers in Db2.

### Q13. Does Db2 support statement-level triggers?

**Answer:**

Yes. Db2 LUW supports both row-level and statement-level triggers. MySQL supports row-level triggers only.

### Q14. What is an MQT in Db2?

**Answer:**

MQT stands for Materialized Query Table. It stores the result of a query and can be used to improve query performance in appropriate situations.

### Q15. Does MySQL support native materialized views?

**Answer:**

No. MySQL does not natively provide materialized views. Precomputed tables and refresh logic can be used as alternatives.

### Q16. What is the default transaction isolation level in MySQL InnoDB?

**Answer:**

The default transaction isolation level in MySQL InnoDB is REPEATABLE READ.

### Q17. What is Cursor Stability in Db2?

**Answer:**

Cursor Stability is a Db2 isolation level that generally prevents another transaction from modifying a row while the current transaction is positioned on it through a cursor. It is commonly used as a default isolation level in Db2 LUW.

### Q18. Does Db2 support temporary tables?

**Answer:**

Yes. Db2 LUW supports declared global temporary tables, which are associated with the current application session.

### Q19. What is HADR in Db2?

**Answer:**

HADR stands for High Availability Disaster Recovery. It is a Db2 technology used to maintain a standby database and support database recovery and availability.

### Q20. What is Db2 pureScale?

**Answer:**

Db2 pureScale is a database clustering technology designed to provide scalability and high availability in supported Db2 environments.

### Q21. Does Db2 support JSON?

**Answer:**

Yes. Db2 provides JSON-related functions and document-processing capabilities. Exact storage and function support depend on the Db2 product and version.

### Q22. What is the difference between MySQL and Db2 backup?

**Answer:**

MySQL supports logical and physical backup methods, including mysqldump and binary-log-based recovery.

Db2 provides backup and restore utilities, incremental backup options, and rollforward recovery using transaction logs.

### Q23. Which database is commonly used in banking systems?

**Answer:**

Db2 is widely used in enterprise and mainframe banking environments. However, database selection depends on the organization's architecture and requirements.

### Q24. Is MySQL suitable for enterprise applications?

**Answer:**

Yes. MySQL can be used for enterprise applications, including systems requiring transactions, security, replication, and high availability.

### Q25. Can MySQL and Db2 SQL statements be used interchangeably?

**Answer:**

No. Both support SQL, but they have different SQL dialects, data types, functions, procedural languages, and administrative commands.

---

## 37. Quick Revision Table

| Feature | MySQL 8.4 | IBM Db2 LUW |
|---|---|---|
| Developer | Oracle | IBM |
| Architecture | Client-server | Db2 database engine |
| Default storage engine | InnoDB | Db2-managed architecture |
| Database creation | CREATE DATABASE | CREATE DATABASE |
| Database selection | USE | CONNECT TO |
| Row limiting | LIMIT | FETCH FIRST |
| Identifier quoting | Backticks | Double quotes |
| Integer | INT | INTEGER |
| Small integer | TINYINT | SMALLINT |
| Boolean | BOOLEAN alias for TINYINT(1) | BOOLEAN in modern Db2 LUW |
| Automatic ID | AUTO_INCREMENT | IDENTITY |
| Standalone sequence | Not supported | Supported |
| NULL replacement | IFNULL(), COALESCE() | COALESCE(), VALUE() |
| Current date | CURDATE() | CURRENT DATE |
| Current time | CURTIME() | CURRENT TIME |
| Current timestamp | NOW() | CURRENT TIMESTAMP |
| Date addition | DATE_ADD() | Date + n DAYS |
| Date formatting | DATE_FORMAT() | VARCHAR_FORMAT() |
| FULL OUTER JOIN | No direct syntax | Supported |
| CTE | Supported | Supported |
| Recursive CTE | WITH RECURSIVE | Recursive WITH |
| Views | Supported | Supported |
| Materialized query tables | Not natively supported | Supported |
| Indexes | Supported | Supported |
| Stored procedures | Supported | Supported |
| Stored functions | Supported | Supported |
| Triggers | Row-level | Row-level and statement-level |
| Transactions | Supported | Supported |
| Default isolation | REPEATABLE READ in InnoDB | CURSOR STABILITY in Db2 LUW |
| Temporary tables | CREATE TEMPORARY TABLE | DECLARE GLOBAL TEMPORARY TABLE |
| User management | Supported | Supported |
| Error handlers | Supported | Supported |
| JSON | Native JSON type | JSON features depend on product and version |
| Full-text search | FULLTEXT | Db2 Text Search capabilities |
| Backup | Logical and physical methods | Backup, restore, and rollforward |
| High availability | Group Replication and InnoDB Cluster | HADR and pureScale in supported environments |

---

## 38. Final Conclusion

MySQL and IBM Db2 are relational database systems that support SQL, transactions, indexes, constraints, stored procedures, functions, and triggers.

However, they have different design priorities and database capabilities.

**MySQL:**

- Commonly used in web and application development.
- Uses InnoDB as its default storage engine.
- Uses AUTO_INCREMENT for automatic numeric identifiers.
- Uses LIMIT for row limiting.
- Treats DATABASE and SCHEMA as synonyms.
- Supports row-level triggers.
- Provides a native JSON data type.

**IBM Db2:**

- Designed for enterprise database workloads.
- Supports different platforms, including mainframe environments.
- Uses identity columns and standalone sequences.
- Supports FETCH FIRST for row limiting.
- Uses schemas as namespaces within databases.
- Supports row-level and statement-level triggers in Db2 LUW.
- Provides materialized query tables.
- Offers enterprise high-availability and disaster-recovery capabilities.

**Final understanding:**

MySQL is commonly selected for web applications, application backends, and general-purpose relational database workloads.

IBM Db2 is commonly selected for enterprise environments, business-critical transaction processing, and organizations using IBM database infrastructure.

The correct database depends on application requirements, platform, workload, existing infrastructure, licensing, and operational needs.
