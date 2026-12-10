# 19.1 MySQL vs Oracle Database

## 1. Introduction

MySQL and Oracle Database are relational database management systems (RDBMS). Both systems use SQL to create, retrieve, modify and manage relational data.

However, they differ in their architecture, SQL features, data types, database objects, procedural programming, transaction behavior, administration and enterprise capabilities.

Understanding these differences is important when:

- Learning how different database systems work.
- Working with applications that connect to different RDBMS products.
- Migrating databases from one platform to another.
- Preparing for database developer and SQL interviews.
- Understanding why SQL statements may need modification between database systems.

This document uses **MySQL 8.4** and **Oracle Database** as its reference baseline. Oracle features and syntax can vary by database release.

---

## 2. Understanding MySQL and Oracle Database

### 2.1 What is MySQL?

MySQL is a relational database management system that stores data in tables consisting of rows and columns.

It uses SQL for database operations and supports database objects such as:

- Databases and tables
- Views
- Indexes
- Stored procedures
- Stored functions
- Triggers
- Events
- Transactions

MySQL is commonly used in web applications, business applications and many other software systems.

### 2.2 What is Oracle Database?

Oracle Database is a relational database management system developed by Oracle.

It provides SQL for relational database operations and supports procedural programming through PL/SQL.

Oracle Database provides features such as:

- Tables and views
- Indexes
- Sequences
- Stored procedures and functions
- Packages
- Triggers
- Database links
- Advanced transaction and security capabilities

Oracle Database is widely used in enterprise applications and large database environments.

### 2.3 What is SQL?

SQL stands for Structured Query Language.

It is used to communicate with relational database systems.

Common SQL operations include:

- Creating database objects.
- Inserting records.
- Retrieving records.
- Updating records.
- Deleting records.
- Managing transactions.
- Controlling permissions.

Both MySQL and Oracle Database support SQL, but their SQL syntax and supported features are not identical.

### 2.4 What is PL/SQL?

PL/SQL stands for Procedural Language extensions to SQL.

It is Oracle's procedural programming language used with Oracle Database.

It supports:

- Variables
- Conditional statements
- Loops
- Cursors
- Exception handling
- Procedures
- Functions
- Packages
- Triggers

MySQL also supports stored-programming features, but its procedural syntax and capabilities differ from Oracle PL/SQL.

---

## 3. MySQL vs Oracle Database – Basic Comparison

| Feature | MySQL 8.4 | Oracle Database |
|---|---|---|
| Database type | RDBMS | RDBMS |
| SQL support | MySQL SQL dialect | Oracle SQL dialect |
| Procedural language | MySQL stored-program language | PL/SQL |
| Database organization | Database and schema are commonly used interchangeably | Schemas are associated with database users |
| Automatic numeric key | AUTO_INCREMENT | Identity columns or sequences |
| String concatenation | CONCAT() or CONCAT operator `||` in supported contexts | `||` |
| NULL replacement | IFNULL(), COALESCE() | NVL(), COALESCE() |
| Date and time | DATE, TIME, DATETIME, TIMESTAMP | DATE, TIMESTAMP and related types |
| Row limiting | LIMIT and OFFSET; standard-style FETCH syntax is also supported | FETCH FIRST and OFFSET |
| Full outer join | No native FULL OUTER JOIN syntax | Supported |
| Stored procedures | Supported | Supported |
| Stored functions | Supported | Supported |
| Packages | Not supported as Oracle-style packages | Supported |
| Sequences | Supported in MySQL 8.4 | Supported |
| Materialized views | No native Oracle-style materialized views | Supported |
| Database links | No direct Oracle-style equivalent | Supported |
| Transaction control | COMMIT, ROLLBACK, SAVEPOINT | COMMIT, ROLLBACK, SAVEPOINT |

**Important:** Similar SQL concepts do not guarantee identical syntax or behavior. Always check the documentation for the exact database version being used.

---

## 4. SQL Syntax Differences

### 4.1 Basic SELECT Statement

Both systems use SELECT to retrieve data.

**MySQL:**

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP;
```

**Oracle:**

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP;
```

The basic SELECT syntax is the same in this example.

### 4.2 Selecting a Calculated Value

**MySQL:**

```sql
SELECT 10 + 20 AS TOTAL;
```

**Oracle:**

```sql
SELECT 10 + 20 AS TOTAL
FROM DUAL;
```

Oracle commonly uses the DUAL table for selecting expressions without reading a user table.

MySQL does not require DUAL for this purpose.

For example:

```sql
SELECT 10 + 20 AS TOTAL;
```

This works in MySQL.

Oracle also permits selecting expressions without explicitly specifying DUAL in supported modern releases, but DUAL remains a familiar and widely used Oracle convention.

### 4.3 Limiting the Number of Rows

**MySQL:**

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
ORDER BY SALARY DESC
LIMIT 5;
```

**Oracle:**

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
ORDER BY SALARY DESC
FETCH FIRST 5 ROWS ONLY;
```

Both examples retrieve the five highest-paid employees.

The ORDER BY clause is important because it defines which five records should appear.

### 4.4 Using OFFSET

**MySQL:**

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
ORDER BY EMP_ID
LIMIT 5 OFFSET 5;
```

**Oracle:**

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
ORDER BY EMP_ID
OFFSET 5 ROWS
FETCH NEXT 5 ROWS ONLY;
```

Both examples skip the first five rows and retrieve the next five.

---

## 5. Database and Schema Differences

### 5.1 MySQL Database Organization

MySQL uses databases to organize tables and other database objects.

Example:

```sql
CREATE DATABASE COMPANY_DB;
```

To select the database:

```sql
USE COMPANY_DB;
```

After selecting the database, table operations can refer to objects without repeatedly specifying the database name.

### 5.2 Oracle Database Organization

Oracle uses schemas to organize database objects.

A schema is associated with a database user and contains objects owned by that user.

For example, a user named HR can own tables such as EMPLOYEES and DEPARTMENTS.

Oracle's database and schema concepts are not identical to MySQL's database organization.

### 5.3 Important Difference

| MySQL | Oracle |
|---|---|
| CREATE DATABASE creates a database. | A schema is associated with a database user. |
| USE selects the current database. | A user normally accesses objects in their own schema or other accessible schemas. |
| Database names qualify objects. | Schema names qualify objects. |
| A database can contain multiple tables. | A schema can contain multiple database objects. |

**Migration point:** When migrating from MySQL to Oracle, database organization and object ownership must be planned carefully. A MySQL database may need to be mapped to an Oracle schema or another appropriate design.

---

## 6. Data Type Differences

MySQL and Oracle provide data types for storing numeric, character, date, time and large object values.

The names and behavior of corresponding data types may differ.

### 6.1 Numeric Data Types

| Purpose | MySQL | Oracle |
|---|---|---|
| Integer | INT, INTEGER | NUMBER(p,0), INTEGER |
| Small integer | SMALLINT | NUMBER or suitable numeric type |
| Large integer | BIGINT | NUMBER(p,0) |
| Fixed-point number | DECIMAL, NUMERIC | NUMBER(p,s) |
| Floating-point number | FLOAT | BINARY_FLOAT or FLOAT |
| Double precision | DOUBLE | BINARY_DOUBLE or suitable NUMBER |

Example in MySQL:

```sql
CREATE TABLE PRODUCT (
    PRODUCT_ID INT,
    PRICE DECIMAL(10,2)
);
```

An Oracle equivalent can use:

```sql
CREATE TABLE PRODUCT (
    PRODUCT_ID NUMBER(10),
    PRICE NUMBER(10,2)
);
```

### 6.2 Character Data Types

| MySQL | Oracle | Purpose |
|---|---|---|
| CHAR(n) | CHAR(n) | Fixed-length character data |
| VARCHAR(n) | VARCHAR2(n) | Variable-length character data |
| TEXT | CLOB | Large character data |

The maximum sizes and storage behavior depend on the database version and configuration.

### 6.3 Date and Time Data Types

| MySQL | Oracle | Purpose |
|---|---|---|
| DATE | DATE | Date information |
| TIME | No direct equivalent with identical behavior | Time-of-day values |
| DATETIME | TIMESTAMP or suitable date/time design | Date and time |
| TIMESTAMP | TIMESTAMP | Timestamp information |

**Important difference:**

- MySQL DATE stores a date without a time component.
- Oracle DATE stores both date and time information, including seconds.
- Oracle TIMESTAMP supports fractional seconds.

This difference is important during database migration.

For example, a MySQL DATE value may contain only a calendar date, whereas an Oracle DATE column can contain a time component as well.

### 6.4 Large Object Data Types

| MySQL | Oracle |
|---|---|
| TINYBLOB | BLOB |
| BLOB | BLOB |
| TEXT | CLOB |
| LONGTEXT | CLOB |
| LONGBLOB | BLOB |

These types store large character or binary data. Their limits and behavior differ between the products.

---

## 7. AUTO_INCREMENT vs Identity Columns and Sequences

Both MySQL and Oracle support automatically generated numeric values.

However, their traditional approaches differ.

### 7.1 MySQL AUTO_INCREMENT

MySQL uses AUTO_INCREMENT to generate values automatically when records are inserted.

Example:

```sql
CREATE TABLE STUDENT (
    STUDENT_ID INT AUTO_INCREMENT PRIMARY KEY,
    STUDENT_NAME VARCHAR(50)
);
```

Insert a record:

```sql
INSERT INTO STUDENT (STUDENT_NAME)
VALUES ('Ravi');
```

MySQL generates the STUDENT_ID value automatically.

### 7.2 Oracle Identity Column

Oracle supports identity columns.

Example:

```sql
CREATE TABLE STUDENT (
    STUDENT_ID NUMBER GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
    STUDENT_NAME VARCHAR2(50)
);
```

Insert a record:

```sql
INSERT INTO STUDENT (STUDENT_NAME)
VALUES ('Ravi');
```

Oracle generates the identity value.

### 7.3 Oracle Sequence

Oracle also supports sequences as independent database objects.

Example:

```sql
CREATE SEQUENCE STUDENT_SEQ
START WITH 1
INCREMENT BY 1;
```

Use the sequence:

```sql
INSERT INTO STUDENT (STUDENT_ID, STUDENT_NAME)
VALUES (STUDENT_SEQ.NEXTVAL, 'Ravi');
```

### 7.4 MySQL Sequences

MySQL 8.4 also supports sequence objects.

Therefore, it is incorrect to say that sequences are available only in Oracle.

However, AUTO_INCREMENT remains a common MySQL method for generating automatic table values.

---

## 8. Constraints

Constraints enforce rules on table data.

Both MySQL and Oracle support common relational constraints.

| Constraint | Purpose |
|---|---|
| NOT NULL | Prevents NULL values |
| UNIQUE | Prevents duplicate values under the applicable uniqueness rules |
| PRIMARY KEY | Uniquely identifies records |
| FOREIGN KEY | Maintains referential integrity |
| CHECK | Enforces a condition on values |

### 8.1 Example in MySQL

```sql
CREATE TABLE STUDENT (
    STUDENT_ID INT PRIMARY KEY,
    STUDENT_NAME VARCHAR(50) NOT NULL,
    EMAIL VARCHAR(100) UNIQUE,
    AGE INT CHECK (AGE >= 18)
);
```

### 8.2 Example in Oracle

```sql
CREATE TABLE STUDENT (
    STUDENT_ID NUMBER PRIMARY KEY,
    STUDENT_NAME VARCHAR2(50) NOT NULL,
    EMAIL VARCHAR2(100) UNIQUE,
    AGE NUMBER CHECK (AGE >= 18)
);
```

The basic constraint concepts are similar.

However, details such as constraint states, validation and deferred checking differ.

Oracle supports DEFERRABLE constraints, which can be checked at transaction commit rather than immediately, when configured appropriately.

MySQL does not provide the same general deferred-constraint behavior.

**Version note:** MySQL 8.4 enforces CHECK constraints. Do not assume that older MySQL releases behaved identically.

---

## 9. String Functions and Concatenation

Both databases provide string functions, but function names and behavior may differ.

### 9.1 Concatenating Strings

**MySQL:**

```sql
SELECT CONCAT('HELLO', ' ', 'WORLD') AS RESULT;
```

Output:

```text
HELLO WORLD
```

**Oracle:**

```sql
SELECT 'HELLO' || ' ' || 'WORLD' AS RESULT
FROM DUAL;
```

Output:

```text
HELLO WORLD
```

Oracle commonly uses the `||` concatenation operator.

MySQL commonly uses CONCAT().

MySQL also supports the `||` operator as a logical OR by default. Its meaning can change when the PIPES_AS_CONCAT SQL mode is enabled. Therefore, do not assume that `||` has the same meaning in both systems.

### 9.2 Replacing NULL Values

MySQL provides IFNULL():

```sql
SELECT IFNULL(NULL, 'UNKNOWN') AS RESULT;
```

Oracle provides NVL():

```sql
SELECT NVL(NULL, 'UNKNOWN') AS RESULT
FROM DUAL;
```

Both return:

```text
UNKNOWN
```

Both systems also support COALESCE():

```sql
SELECT COALESCE(NULL, NULL, 'UNKNOWN') AS RESULT;
```

COALESCE is useful when checking multiple expressions in order.

### 9.3 Other Common String Functions

| Purpose | MySQL | Oracle |
|---|---|---|
| Convert to uppercase | UPPER() | UPPER() |
| Convert to lowercase | LOWER() | LOWER() |
| Find string length | LENGTH() | LENGTH() |
| Extract substring | SUBSTRING() | SUBSTR() |
| Remove spaces from both ends | TRIM() | TRIM() |
| Replace text | REPLACE() | REPLACE() |
| Find position | LOCATE() or INSTR() | INSTR() |

Even when function names match, character-length and string-position behavior should be checked for the relevant data and character sets.

---

## 10. Date and Time Functions

Date and time functions are an important area of difference.

### 10.1 Current Date

**MySQL:**

```sql
SELECT CURDATE();
```

**Oracle:**

```sql
SELECT SYSDATE
FROM DUAL;
```

MySQL CURDATE() returns the current date.

Oracle SYSDATE returns the current date and time according to the database server's system clock.

### 10.2 Current Timestamp

**MySQL:**

```sql
SELECT CURRENT_TIMESTAMP();
```

**Oracle:**

```sql
SELECT CURRENT_TIMESTAMP
FROM DUAL;
```

The returned values and time-zone semantics should be considered when migrating applications.

### 10.3 Adding Days

**MySQL:**

```sql
SELECT DATE_ADD(CURDATE(), INTERVAL 7 DAY);
```

**Oracle:**

```sql
SELECT SYSDATE + 7
FROM DUAL;
```

Both examples calculate a date/time value seven days ahead.

### 10.4 Date Formatting

**MySQL:**

```sql
SELECT DATE_FORMAT(CURDATE(), '%d-%m-%Y');
```

**Oracle:**

```sql
SELECT TO_CHAR(SYSDATE, 'DD-MM-YYYY')
FROM DUAL;
```

MySQL uses DATE_FORMAT().

Oracle commonly uses TO_CHAR() to format date and timestamp values.

### 10.5 Converting Text to a Date

**MySQL:**

```sql
SELECT STR_TO_DATE('10-12-2026', '%d-%m-%Y');
```

**Oracle:**

```sql
SELECT TO_DATE('10-12-2026', 'DD-MM-YYYY')
FROM DUAL;
```

The format masks are different.

**Important:** Date formats, language settings, time zones and implicit conversions can cause migration problems. Prefer explicit conversions when handling date values.

---

## 11. Aggregate Functions and GROUP BY

Both databases support common aggregate functions.

| Function | Purpose |
|---|---|
| COUNT() | Counts rows or non-NULL values |
| SUM() | Calculates a sum |
| AVG() | Calculates an average |
| MIN() | Returns the minimum value |
| MAX() | Returns the maximum value |

Example:

```sql
SELECT DEPT_ID, COUNT(*) AS EMP_COUNT, AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID;
```

This query groups employees by department and calculates the employee count and average salary for each department.

### 11.1 GROUP BY Validation

MySQL behavior depends on the SQL mode. MySQL commonly enables ONLY_FULL_GROUP_BY, which enforces grouping rules for nonaggregated expressions.

Oracle also requires selected expressions to be grouped or aggregated, subject to its SQL rules.

Do not assume that a query accepted under one database's configuration will automatically work in the other.

### 11.2 HAVING Clause

Both systems support HAVING to filter groups after aggregation.

```sql
SELECT DEPT_ID, COUNT(*) AS EMP_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 2;
```

The query returns departments having more than two employees.

---

## 12. JOIN Differences

Both MySQL and Oracle support common join types.

| JOIN type | MySQL | Oracle |
|---|---|---|
| INNER JOIN | Supported | Supported |
| LEFT OUTER JOIN | Supported | Supported |
| RIGHT OUTER JOIN | Supported | Supported |
| FULL OUTER JOIN | No native FULL OUTER JOIN syntax | Supported |
| CROSS JOIN | Supported | Supported |
| SELF JOIN | Supported | Supported |
| NATURAL JOIN | Supported | Supported |

### 12.1 INNER JOIN

```sql
SELECT E.EMP_ID, E.F_NAME, D.DEPT_NAME
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID;
```

This retrieves employees whose department IDs match department IDs in DEPT.

The same basic ANSI join syntax works in both systems.

### 12.2 LEFT JOIN

```sql
SELECT E.EMP_ID, E.F_NAME, D.DEPT_NAME
FROM EMP E
LEFT JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID;
```

This returns all rows from the left table and matching rows from the right table. When no match exists, right-side columns contain NULL.

### 12.3 FULL OUTER JOIN

Oracle supports:

```sql
SELECT E.EMP_ID, E.F_NAME, D.DEPT_NAME
FROM EMP E
FULL OUTER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID;
```

MySQL 8.4 does not support native FULL OUTER JOIN syntax.

A common workaround is combining LEFT JOIN and RIGHT JOIN results using UNION:

```sql
SELECT E.EMP_ID, E.F_NAME, D.DEPT_NAME
FROM EMP E
LEFT JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID

UNION

SELECT E.EMP_ID, E.F_NAME, D.DEPT_NAME
FROM EMP E
RIGHT JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID;
```

UNION removes duplicate rows. If duplicate preservation is required, the query needs a carefully designed alternative.

### 12.4 Old Oracle Outer Join Syntax

Older Oracle SQL also used the `(+)` operator for outer joins.

Example:

```sql
SELECT E.EMP_ID, E.F_NAME, D.DEPT_NAME
FROM EMP E, DEPT D
WHERE E.DEPT_ID = D.DEPT_ID(+);
```

Modern Oracle development generally favors ANSI JOIN syntax because it makes join relationships clearer.

---

## 13. Subquery Differences

A subquery is a query written inside another SQL statement.

Both MySQL and Oracle support:

- Single-row subqueries
- Multiple-row subqueries
- Multiple-column subqueries
- Correlated subqueries
- Non-correlated subqueries
- Scalar subqueries
- Subqueries using IN
- Subqueries using EXISTS
- Subqueries in the FROM clause

Example:

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > (
    SELECT AVG(SALARY)
    FROM EMP
);
```

The inner query calculates the average salary.

The outer query returns employees whose salary is greater than that average.

### 13.1 Derived Table Aliases

MySQL requires a table alias for a derived table.

Example:

```sql
SELECT X.DEPT_ID, X.AVG_SALARY
FROM (
    SELECT DEPT_ID, AVG(SALARY) AS AVG_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS X;
```

Oracle uses a different alias convention:

```sql
SELECT X.DEPT_ID, X.AVG_SALARY
FROM (
    SELECT DEPT_ID, AVG(SALARY) AS AVG_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) X;
```

Oracle does not use the optional AS keyword for table aliases in this position.

This is a small syntax difference that can matter during migration.

---

## 14. Set Operators

Set operators combine the results of multiple SELECT statements.

| Operator | MySQL 8.4 | Oracle |
|---|---|---|
| UNION | Supported | Supported |
| UNION ALL | Supported | Supported |
| INTERSECT | Supported | Supported |
| EXCEPT | Supported | Traditional Oracle SQL uses MINUS |
| MINUS | Not the MySQL set operator | Supported |

### 14.1 UNION

Returns combined rows and removes duplicates.

```sql
SELECT DEPT_ID FROM EMP
UNION
SELECT DEPT_ID FROM DEPT;
```

### 14.2 UNION ALL

Returns combined rows and retains duplicates.

```sql
SELECT DEPT_ID FROM EMP
UNION ALL
SELECT DEPT_ID FROM DEPT;
```

### 14.3 INTERSECT

Returns rows common to both query results.

MySQL 8.4 supports INTERSECT.

Oracle also supports INTERSECT.

### 14.4 EXCEPT and MINUS

MySQL 8.4 supports EXCEPT.

Oracle traditionally uses MINUS for the corresponding difference operation.

**Important:** MySQL added INTERSECT and EXCEPT support in MySQL 8.0.31. Do not assume these operators are available in every older MySQL release.

---

## 15. Views and Materialized Views

### 15.1 Views in MySQL

A view is a virtual table based on a SELECT statement.

Example:

```sql
CREATE VIEW EMP_VIEW AS
SELECT EMP_ID, F_NAME, SALARY
FROM EMP;
```

Retrieve data:

```sql
SELECT * FROM EMP_VIEW;
```

### 15.2 Views in Oracle

Oracle also supports views.

Example:

```sql
CREATE VIEW EMP_VIEW AS
SELECT EMP_ID, F_NAME, SALARY
FROM EMP;
```

The basic syntax is similar.

### 15.3 Materialized Views

A materialized view stores the result of a query physically and can be refreshed.

Oracle supports materialized views.

MySQL 8.4 does not provide native Oracle-style materialized views.

In MySQL, developers may use summary tables, scheduled events or application-managed refresh logic to maintain precomputed results.

These approaches are not identical to Oracle materialized views.

---

## 16. Indexes

Indexes help database systems locate records efficiently.

Both MySQL and Oracle support indexes.

### 16.1 Creating an Index in MySQL

```sql
CREATE INDEX IDX_EMP_SALARY
ON EMP (SALARY);
```

### 16.2 Creating an Index in Oracle

```sql
CREATE INDEX IDX_EMP_SALARY
ON EMP (SALARY);
```

The basic syntax is similar.

However, index types, storage options, optimizer behavior, maintenance and available features differ.

MySQL commonly uses the InnoDB storage engine, which uses clustered primary-key organization.

Oracle has its own storage and indexing architecture, including index-organized tables and multiple index types.

**Important:** Creating an index does not guarantee that every query will use it. The optimizer determines an execution plan based on available statistics, query conditions and cost estimates.

---

## 17. Stored Procedures

Both databases support stored procedures, but their programming syntax differs.

### 17.1 MySQL Stored Procedure

```sql
DELIMITER //

CREATE PROCEDURE DISPLAY_MESSAGE()
BEGIN
    SELECT 'HELLO FROM MYSQL' AS MESSAGE;
END //

DELIMITER ;
```

Execute the procedure:

```sql
CALL DISPLAY_MESSAGE();
```

DELIMITER is a command used by MySQL client tools to change the statement delimiter. It is not a SQL statement executed by the MySQL server.

### 17.2 Oracle Stored Procedure

```sql
CREATE OR REPLACE PROCEDURE DISPLAY_MESSAGE
AS
BEGIN
    DBMS_OUTPUT.PUT_LINE('HELLO FROM ORACLE');
END;
/
```

Execute the procedure:

```sql
BEGIN
    DISPLAY_MESSAGE;
END;
/
```

The slash on a separate line is a command recognized by common Oracle client tools to execute the completed PL/SQL block. It is not part of the PL/SQL procedure definition itself.

### 17.3 Main Difference

| MySQL | Oracle |
|---|---|
| Uses MySQL stored-program syntax | Uses PL/SQL |
| Uses BEGIN and END blocks | Uses PL/SQL blocks |
| Uses CALL to invoke a procedure | Procedures can be invoked from PL/SQL blocks |
| Uses DECLARE for local variables | Uses a declaration section |
| Uses handlers for condition handling | Uses EXCEPTION blocks |

---

## 18. Stored Functions

Both databases support stored functions.

A stored function returns a value.

### 18.1 MySQL Function

```sql
DELIMITER //

CREATE FUNCTION ADD_NUMBERS(A INT, B INT)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN A + B;
END //

DELIMITER ;
```

Call the function:

```sql
SELECT ADD_NUMBERS(10, 20);
```

### 18.2 Oracle Function

```sql
CREATE OR REPLACE FUNCTION ADD_NUMBERS(
    A NUMBER,
    B NUMBER
)
RETURN NUMBER
AS
BEGIN
    RETURN A + B;
END;
/
```

Call the function:

```sql
SELECT ADD_NUMBERS(10, 20)
FROM DUAL;
```

### 18.3 Important Differences

- MySQL uses RETURNS in the function declaration.
- Oracle uses RETURN to specify the return data type.
- Both use RETURN inside the function body to return a value.
- MySQL supports the DETERMINISTIC characteristic in stored function definitions.
- Oracle has its own function properties and execution rules.

A function written in one system should not be copied directly into the other without reviewing its syntax and restrictions.

---

## 19. Exception and Error Handling

MySQL and Oracle use different approaches to handling conditions and errors in stored programs.

### 19.1 MySQL Handler

MySQL uses DECLARE ... HANDLER.

Example:

```sql
DECLARE CONTINUE HANDLER FOR NOT FOUND
SET V_DONE = 1;
```

A handler specifies what should happen when a particular condition occurs.

Common handler actions include:

- CONTINUE
- EXIT

### 19.2 Oracle Exception Handling

Oracle uses an EXCEPTION section.

Example:

```sql
BEGIN
    SELECT SALARY
    INTO V_SALARY
    FROM EMP
    WHERE EMP_ID = 10;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('NO RECORD FOUND');

    WHEN TOO_MANY_ROWS THEN
        DBMS_OUTPUT.PUT_LINE('MORE THAN ONE RECORD FOUND');
END;
/
```

### 19.3 Main Difference

| MySQL | Oracle |
|---|---|
| DECLARE HANDLER | EXCEPTION section |
| CONTINUE handler | Exception handling with PL/SQL control flow |
| EXIT handler | Exception handling with block exit behavior |
| SQLSTATE and MySQL conditions | Oracle predefined and user-defined exceptions |

The handling logic must be redesigned when migrating stored programs between these systems.

---

## 20. Transactions

A transaction is a logical unit of database work.

Both MySQL and Oracle support transaction control statements such as:

- START TRANSACTION or BEGIN
- COMMIT
- ROLLBACK
- SAVEPOINT

### 20.1 MySQL Transaction

```sql
START TRANSACTION;

UPDATE EMP
SET SALARY = SALARY + 1000
WHERE EMP_ID = 10;

COMMIT;
```

### 20.2 Oracle Transaction

```sql
UPDATE EMP
SET SALARY = SALARY + 1000
WHERE EMP_ID = 10;

COMMIT;
```

Oracle starts a transaction implicitly when transactional work begins.

### 20.3 Rollback

MySQL:

```sql
START TRANSACTION;

UPDATE EMP
SET SALARY = SALARY + 1000
WHERE EMP_ID = 10;

ROLLBACK;
```

Oracle:

```sql
UPDATE EMP
SET SALARY = SALARY + 1000
WHERE EMP_ID = 10;

ROLLBACK;
```

ROLLBACK reverses uncommitted transactional changes, subject to the database's transaction rules.

### 20.4 Important Differences

- MySQL transaction behavior depends on the storage engine. InnoDB supports transactions.
- Oracle provides transaction management through its own architecture.
- MySQL DDL statements commonly cause implicit commits.
- Oracle DDL statements also cause implicit commits.
- Transaction behavior must be reviewed carefully during migration.

---

## 21. Temporary Tables

Both databases support temporary tables, but their lifecycle and syntax differ.

### 21.1 MySQL Temporary Table

```sql
CREATE TEMPORARY TABLE TEMP_EMP (
    EMP_ID INT,
    EMP_NAME VARCHAR(50)
);
```

A MySQL temporary table is visible to the current session and is automatically removed when that session ends.

### 21.2 Oracle Global Temporary Table

```sql
CREATE GLOBAL TEMPORARY TABLE TEMP_EMP (
    EMP_ID NUMBER,
    EMP_NAME VARCHAR2(50)
)
ON COMMIT DELETE ROWS;
```

Oracle global temporary table definitions are database objects, while their rows are private to the session.

Oracle also supports the ON COMMIT PRESERVE ROWS option.

The exact row lifecycle depends on the selected option.

---

## 22. Database Links and Cross-Database Access

Oracle supports database links.

A database link allows a database session to access objects in another Oracle database, subject to configuration and privileges.

MySQL does not provide a direct built-in equivalent to Oracle database links.

MySQL provides other approaches, including:

- FEDERATED storage engine, where supported and configured.
- Application-level connections to multiple databases.
- Data integration and replication solutions.
- External data movement processes.

These approaches have different capabilities and limitations.

Do not describe FEDERATED as identical to Oracle database links.

---

## 23. Security and User Management

Both database systems provide user accounts, authentication and privilege management.

### 23.1 MySQL

MySQL account names commonly use the format:

```sql
'user_name'@'host_name'
```

Example:

```sql
CREATE USER 'APP_USER'@'localhost'
IDENTIFIED BY 'StrongPassword';
```

Grant permission:

```sql
GRANT SELECT, INSERT
ON COMPANY_DB.EMP
TO 'APP_USER'@'localhost';
```

### 23.2 Oracle

Oracle uses database users and privileges.

Example:

```sql
CREATE USER APP_USER
IDENTIFIED BY StrongPassword;
```

Grant permission:

```sql
GRANT CREATE SESSION TO APP_USER;
```

### 23.3 Main Difference

MySQL accounts include a host component.

Oracle database users own schemas and receive privileges to access database objects and perform operations.

The user-management models are different and must be considered during migration.

---

## 24. Performance and Optimization

Both MySQL and Oracle use query optimizers to determine how SQL statements should execute.

Developers should understand:

- Index selection
- Table access methods
- Join algorithms
- Query execution plans
- Statistics
- Sorting and grouping
- Filtering conditions
- Data distribution

### 24.1 MySQL EXPLAIN

```sql
EXPLAIN
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE DEPT_ID = 20;
```

MySQL EXPLAIN displays information about the query execution plan.

### 24.2 Oracle Execution Plan

```sql
EXPLAIN PLAN FOR
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE DEPT_ID = 20;
```

A common way to display the plan in Oracle tools is:

```sql
SELECT *
FROM TABLE(DBMS_XPLAN.DISPLAY);
```

The execution-plan formats and diagnostic tools differ between products.

### 24.3 Important Point

A query that performs well in MySQL may not perform equally well in Oracle.

Performance tuning must consider the target database's optimizer, indexes, statistics, configuration and workload.

---

## 25. Common Migration Differences

When moving an application from MySQL to Oracle or Oracle to MySQL, developers should check the following areas.

| Area | What to review |
|---|---|
| Data types | Map equivalent types carefully |
| AUTO_INCREMENT | Convert to identity columns or sequences where appropriate |
| Date and time | Review DATE and TIMESTAMP semantics |
| String concatenation | Review CONCAT() and `||` |
| NULL handling | Review IFNULL(), NVL() and COALESCE() |
| Row limiting | Convert LIMIT and FETCH syntax |
| Joins | Review FULL OUTER JOIN requirements |
| Set operators | Review EXCEPT and MINUS |
| Stored procedures | Rewrite procedural syntax |
| Stored functions | Review return types and restrictions |
| Error handling | Convert handlers and exception blocks |
| Views | Review supported view features |
| Materialized views | Design an alternative when moving to MySQL |
| Database organization | Map databases and schemas |
| Users and privileges | Recreate accounts and permissions |
| Transactions | Review implicit commits and transaction behavior |
| SQL modes and settings | Review configuration-dependent behavior |

### 25.1 Migration Example: AUTO_INCREMENT

MySQL:

```sql
CREATE TABLE STUDENT (
    STUDENT_ID INT AUTO_INCREMENT PRIMARY KEY,
    STUDENT_NAME VARCHAR(50)
);
```

Possible Oracle identity-column equivalent:

```sql
CREATE TABLE STUDENT (
    STUDENT_ID NUMBER GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
    STUDENT_NAME VARCHAR2(50)
);
```

### 25.2 Migration Example: IFNULL and NVL

MySQL:

```sql
SELECT IFNULL(COMMISSION_PCT, 0)
FROM EMP;
```

Oracle:

```sql
SELECT NVL(COMMISSION_PCT, 0)
FROM EMP;
```

### 25.3 Migration Example: LIMIT

MySQL:

```sql
SELECT EMP_ID, F_NAME
FROM EMP
ORDER BY EMP_ID
LIMIT 5;
```

Oracle:

```sql
SELECT EMP_ID, F_NAME
FROM EMP
ORDER BY EMP_ID
FETCH FIRST 5 ROWS ONLY;
```

Migration requires more than changing function names. Developers must verify data types, NULL behavior, constraints, transaction rules and application logic.

---

## 26. Common Mistakes

### Mistake 1: Assuming MySQL and Oracle SQL are identical

Both support SQL, but they use different SQL dialects and have different feature sets.

### Mistake 2: Treating MySQL DATE and Oracle DATE as identical

MySQL DATE stores a date only. Oracle DATE includes a time component.

### Mistake 3: Using LIMIT in Oracle

LIMIT is a MySQL-style row-limiting clause. Oracle commonly uses FETCH FIRST or OFFSET/FETCH syntax.

### Mistake 4: Assuming MySQL has native FULL OUTER JOIN

MySQL 8.4 does not provide native FULL OUTER JOIN syntax.

### Mistake 5: Assuming MySQL does not support sequences

MySQL 8.4 supports sequences. AUTO_INCREMENT is also commonly used.

### Mistake 6: Treating DELIMITER as server SQL

DELIMITER is a command handled by MySQL client tools.

### Mistake 7: Assuming Oracle DUAL is mandatory for every expression

DUAL is a common Oracle convention, but modern Oracle releases also allow many expression-only SELECT statements without explicitly naming DUAL.

### Mistake 8: Copying stored procedures directly between systems

MySQL stored-program syntax and Oracle PL/SQL syntax differ. Stored programs usually require rewriting.

---

## 27. Interview Questions and Answers

### Q1. What is the main difference between MySQL and Oracle Database?

**Answer:** Both are relational database management systems, but they differ in architecture, SQL dialects, data types, database objects, procedural programming, administration and enterprise features.

### Q2. What is PL/SQL?

**Answer:** PL/SQL is Oracle's procedural language extension to SQL. It supports variables, conditions, loops, cursors, procedures, functions and exception handling.

### Q3. Does MySQL support stored procedures?

**Answer:** Yes. MySQL supports stored procedures using its stored-program syntax. Its procedural language is different from Oracle PL/SQL.

### Q4. What is the difference between AUTO_INCREMENT and an Oracle identity column?

**Answer:** MySQL uses AUTO_INCREMENT to generate automatic numeric values. Oracle supports identity columns and also provides sequences for generating values.

### Q5. What is the difference between MySQL DATE and Oracle DATE?

**Answer:** MySQL DATE stores only the date. Oracle DATE stores both date and time information, including seconds.

### Q6. What is the difference between IFNULL() and NVL()?

**Answer:** IFNULL() is a MySQL function used to replace NULL with an alternative value. NVL() performs a similar function in Oracle. Both systems also support COALESCE().

### Q7. Does MySQL support FULL OUTER JOIN?

**Answer:** MySQL 8.4 does not support native FULL OUTER JOIN syntax. A common workaround combines LEFT JOIN and RIGHT JOIN results using UNION.

### Q8. What is the difference between MySQL LIMIT and Oracle FETCH FIRST?

**Answer:** LIMIT is commonly used in MySQL to restrict returned rows. Oracle uses FETCH FIRST to limit the number of rows returned.

### Q9. What is the purpose of Oracle DUAL?

**Answer:** DUAL is a special one-row table commonly used in Oracle to select expressions or evaluate functions without querying a user table.

### Q10. Does MySQL support sequences?

**Answer:** Yes. MySQL 8.4 supports sequence objects. MySQL also commonly uses AUTO_INCREMENT for automatically generated table values.

### Q11. What is the difference between MySQL and Oracle exception handling?

**Answer:** MySQL uses DECLARE HANDLER to handle conditions in stored programs. Oracle uses an EXCEPTION section in PL/SQL blocks.

### Q12. Does MySQL support materialized views?

**Answer:** MySQL 8.4 does not provide native Oracle-style materialized views. Developers may use summary tables or other refresh mechanisms.

### Q13. What is the difference between MySQL databases and Oracle schemas?

**Answer:** MySQL uses databases to organize objects. Oracle schemas are associated with database users and contain objects owned by those users.

### Q14. Can MySQL SQL queries run directly in Oracle?

**Answer:** Some basic queries can work in both systems, but database-specific syntax, functions, data types and features may require changes.

### Q15. What should developers consider during database migration?

**Answer:** Developers should review data types, functions, constraints, joins, sequences, identity columns, stored programs, transactions, security and performance.

---

## 28. Final Summary

MySQL and Oracle Database both provide relational database capabilities and use SQL, but they are not identical.

The major differences include:

1. MySQL uses its own SQL dialect and stored-program language; Oracle uses Oracle SQL and PL/SQL.
2. MySQL commonly uses databases to organize objects; Oracle uses schemas associated with users.
3. MySQL provides AUTO_INCREMENT, while Oracle supports identity columns and sequences.
4. MySQL DATE stores a date only, whereas Oracle DATE includes date and time.
5. MySQL commonly uses LIMIT; Oracle commonly uses FETCH FIRST and OFFSET/FETCH.
6. MySQL 8.4 does not have native FULL OUTER JOIN syntax.
7. MySQL uses functions such as IFNULL(), while Oracle provides NVL().
8. MySQL and Oracle use different stored-program and error-handling syntax.
9. Oracle supports materialized views; MySQL does not provide native Oracle-style materialized views.
10. Database migration requires checking syntax, behavior, data types, objects and application logic.

**Key learning:** SQL knowledge is transferable between relational database systems, but database-specific syntax and behavior must always be understood before writing or migrating queries.

---

## 29. Reference Baseline

This document uses the following reference baseline:

- **MySQL:** MySQL 8.4
- **Oracle:** Oracle Database SQL and PL/SQL
- **Comparison scope:** SQL syntax, data types, database organization, database objects, stored programs, transactions, security, performance and migration.

Features and syntax may vary across database versions. Always consult the documentation for the exact release being used.
