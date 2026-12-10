
# MySQL vs PostgreSQL

## 1. Introduction

MySQL and PostgreSQL are popular Relational Database Management Systems (RDBMS).

Both systems store structured data in tables and use SQL (Structured Query Language) to perform database operations.

They support major relational database concepts, including:

- Creating databases and tables.
- Inserting, updating, and deleting records.
- Retrieving records using SELECT statements.
- Applying constraints.
- Joining multiple tables.
- Using subqueries and Common Table Expressions.
- Creating indexes and views.
- Managing transactions.
- Creating stored procedures and functions.

However, MySQL and PostgreSQL differ in their SQL dialects, data types, functions, indexing methods, procedural languages, and database architecture.

### 1.1 What is MySQL?

MySQL is a relational database management system developed originally by MySQL AB and currently maintained by Oracle.

Important characteristics:

- Uses SQL as its query language.
- Supports multiple storage engines.
- InnoDB is the default storage engine in MySQL 8.4.
- Supports transactions and foreign keys through InnoDB.
- Supports views, indexes, triggers, and stored routines.
- Provides a native JSON data type.
- Commonly used in web applications and enterprise applications.

### 1.2 What is PostgreSQL?

PostgreSQL is an open-source object-relational database management system (ORDBMS).

It is developed by the PostgreSQL Global Development Group and its community.

Important characteristics:

- Uses SQL with PostgreSQL-specific extensions.
- Supports advanced relational and object-relational features.
- Provides extensible data types and operators.
- Supports transactions and MVCC.
- Supports JSON and JSONB data types.
- Provides multiple index methods.
- Supports stored procedures and functions.
- Commonly used in web applications, enterprise systems, analytics, and data-intensive applications.

### 1.3 Main Differences

| MySQL | PostgreSQL |
|---|---|
| Developed and maintained by Oracle. | Developed by the PostgreSQL Global Development Group and community. |
| Relational database management system. | Object-relational database management system. |
| Supports multiple storage engines. | Uses its integrated storage architecture with extensibility. |
| InnoDB is the default storage engine. | Uses PostgreSQL's own storage engine architecture. |
| Uses AUTO_INCREMENT. | Commonly uses IDENTITY or sequences. |
| Uses LIMIT for row limiting. | Uses LIMIT for row limiting. |
| Uses backticks for identifier quoting. | Uses double quotes for identifier quoting. |
| Provides JSON data type. | Provides JSON and JSONB data types. |
| Supports FULLTEXT indexes. | Supports full-text search features and indexes. |
| Uses MySQL stored program syntax. | Supports PL/pgSQL and other procedural languages. |

**Important:** Both systems support standard SQL concepts, but their database-specific syntax and behavior are not always interchangeable.

---

## 2. SQL Language Differences

Both systems use SQL, but each provides its own extensions and implementation details.

### 2.1 Basic SELECT Statement

MySQL:

```sql
SELECT * FROM table_name;
```

PostgreSQL:

```sql
SELECT * FROM table_name;
```

The basic SELECT statement is similar in both systems.

### 2.2 Row Limiting

Both MySQL and PostgreSQL support LIMIT.

MySQL:

```sql
SELECT *
FROM table_name
LIMIT 5;
```

PostgreSQL:

```sql
SELECT *
FROM table_name
LIMIT 5;
```

Both systems also support OFFSET.

```sql
SELECT *
FROM table_name
LIMIT 5 OFFSET 10;
```

This retrieves up to five rows after skipping the first ten rows.

**Important:** Without ORDER BY, the returned rows are not guaranteed to appear in a particular order.

### 2.3 Identifier Quoting

Identifiers are names of database objects, such as databases, tables, and columns.

MySQL commonly uses backticks.

```sql
SELECT `column_name`
FROM `table_name`;
```

PostgreSQL uses double quotes.

```sql
SELECT "column_name"
FROM "table_name";
```

Important differences:

- MySQL uses backticks for quoted identifiers.
- PostgreSQL uses double quotes for quoted identifiers.
- PostgreSQL folds unquoted identifiers to lowercase.
- MySQL identifier case behavior depends on the object type and operating system configuration.

### 2.4 String Concatenation

MySQL commonly uses CONCAT().

```sql
SELECT CONCAT('CRYSTAL', ' ', 'CLEAR');
```

PostgreSQL supports CONCAT() and the || operator.

```sql
SELECT CONCAT('CRYSTAL', ' ', 'CLEAR');
```

It also supports:

```sql
SELECT 'CRYSTAL' || ' ' || 'CLEAR';
```

**Important:** PostgreSQL uses || as its standard string concatenation operator. MySQL can also use || as logical OR or string concatenation depending on SQL mode. CONCAT() is a clearer cross-system choice.

---

## 3. Auto-Generated Values

Both systems can automatically generate values for columns.

### 3.1 MySQL AUTO_INCREMENT

MySQL commonly uses AUTO_INCREMENT.

```sql
CREATE TABLE example_table (
    id INT AUTO_INCREMENT PRIMARY KEY
);
```

The database generates a new value when a row is inserted without an explicit value for that column.

### 3.2 PostgreSQL IDENTITY

PostgreSQL supports the SQL-standard IDENTITY feature.

```sql
CREATE TABLE example_table (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY
);
```

PostgreSQL also supports:

```sql
CREATE TABLE example_table (
    id INT GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY
);
```

Difference:

- GENERATED ALWAYS restricts explicit values unless an overriding clause is used.
- GENERATED BY DEFAULT allows an explicitly supplied value to be used.

### 3.3 PostgreSQL SERIAL

PostgreSQL also supports SERIAL and BIGSERIAL.

```sql
CREATE TABLE example_table (
    id SERIAL PRIMARY KEY
);
```

SERIAL is a PostgreSQL-specific shorthand that creates an integer column backed by a sequence and a default value.

Important:

- MySQL commonly uses AUTO_INCREMENT.
- PostgreSQL supports IDENTITY and the older SERIAL family.
- PostgreSQL IDENTITY is generally preferred for new designs because it follows the SQL standard more closely.

---

## 4. Data Type Differences

Both systems support common numeric, character, date, time, and binary data types.

However, their available types and behavior differ.

### 4.1 Numeric Data Types

| Purpose | MySQL | PostgreSQL |
|---|---|---|
| Small integer | TINYINT | SMALLINT |
| Standard integer | INT / INTEGER | INTEGER / INT |
| Large integer | BIGINT | BIGINT |
| Exact decimal | DECIMAL / NUMERIC | NUMERIC / DECIMAL |
| Approximate number | FLOAT | REAL |
| Double precision | DOUBLE | DOUBLE PRECISION |
| Arbitrary precision | DECIMAL / NUMERIC | NUMERIC |

Important differences:

- MySQL supports TINYINT as a separate integer type.
- PostgreSQL does not provide an equivalent TINYINT type.
- MySQL supports unsigned integer types.
- PostgreSQL does not provide the same unsigned integer type system.
- PostgreSQL NUMERIC supports arbitrary precision within configured limits.

### 4.2 Character and String Data Types

| Purpose | MySQL | PostgreSQL |
|---|---|---|
| Fixed-length string | CHAR | CHAR |
| Variable-length string | VARCHAR | VARCHAR |
| Large text | TEXT | TEXT |
| Character data | CHAR / VARCHAR | CHAR / VARCHAR / TEXT |

Important:

- MySQL supports character sets and collations at different levels.
- PostgreSQL uses database encoding and collation configuration.
- PostgreSQL TEXT can store variable-length text without a separate large-text type.
- PostgreSQL VARCHAR and TEXT have similar storage behavior.

### 4.3 Date and Time Data Types

| Purpose | MySQL | PostgreSQL |
|---|---|---|
| Date | DATE | DATE |
| Time | TIME | TIME |
| Date and time | DATETIME | TIMESTAMP |
| Date and time with time zone behavior | TIMESTAMP | TIMESTAMPTZ |
| Year | YEAR | No direct YEAR type |

Important differences:

- MySQL provides DATETIME and TIMESTAMP.
- PostgreSQL uses TIMESTAMP WITHOUT TIME ZONE and TIMESTAMP WITH TIME ZONE.
- PostgreSQL TIMESTAMPTZ stores the instant in a time-zone-aware manner and displays it according to the session time zone.
- MySQL TIMESTAMP converts between the session time zone and UTC.
- MySQL DATETIME stores date and time without automatic time-zone conversion.

### 4.4 Boolean Data Types

MySQL:

```sql
BOOLEAN
```

MySQL BOOLEAN is a synonym for TINYINT(1).

Commonly:

- 0 represents FALSE.
- 1 represents TRUE.

PostgreSQL:

```sql
BOOLEAN
```

PostgreSQL has a native Boolean data type.

It supports TRUE, FALSE, and NULL.

Important:

MySQL BOOLEAN and PostgreSQL BOOLEAN have different underlying implementations.

### 4.5 Binary Data Types

| Purpose | MySQL | PostgreSQL |
|---|---|---|
| Fixed binary | BINARY | No direct equivalent commonly used |
| Variable binary | VARBINARY | BYTEA |
| Large binary data | BLOB | BYTEA |

PostgreSQL BYTEA stores binary strings.

MySQL commonly uses BLOB types for binary data.

### 4.6 UUID Data Type

PostgreSQL provides a native UUID data type.

```sql
CREATE TABLE example_table (
    id UUID PRIMARY KEY
);
```

MySQL does not provide a directly equivalent native UUID column type.

A UUID can be stored using CHAR(36) or BINARY(16), depending on the application design.

Important:

PostgreSQL's native UUID type provides database-level UUID handling, while MySQL applications commonly choose a suitable character or binary representation.

---

## 5. NULL Handling Differences

Both systems support NULL values.

### 5.1 IFNULL() vs COALESCE()

MySQL:

```sql
SELECT IFNULL(NULL, 100);
```

Output:

```text
100
```

PostgreSQL:

```sql
SELECT COALESCE(NULL, 100);
```

Output:

```text
100
```

PostgreSQL supports COALESCE() but does not provide MySQL's IFNULL() function.

Both systems support COALESCE().

### 5.2 NULL Comparison

Incorrect:

```sql
SELECT *
FROM table_name
WHERE column_name = NULL;
```

Correct:

```sql
SELECT *
FROM table_name
WHERE column_name IS NULL;
```

This rule applies to both systems.

### 5.3 NULLIF()

Both systems support NULLIF().

```sql
SELECT NULLIF(100, 100);
```

Output:

```text
NULL
```

NULLIF() returns NULL when its two expressions are equal. Otherwise, it returns the first expression.

---

## 6. String Function Differences

Both systems provide functions for manipulating character data.

| Purpose | MySQL | PostgreSQL |
|---|---|---|
| Uppercase | UPPER() | UPPER() |
| Lowercase | LOWER() | LOWER() |
| Character length | CHAR_LENGTH() | CHAR_LENGTH() |
| Byte length | LENGTH() | OCTET_LENGTH() |
| Extract substring | SUBSTRING() | SUBSTRING() |
| Remove spaces | TRIM() | TRIM() |
| Replace text | REPLACE() | REPLACE() |
| Reverse text | REVERSE() | No direct built-in equivalent in the same way |
| Concatenate | CONCAT() | CONCAT() / || |
| Position of substring | LOCATE() | POSITION() / STRPOS() |

### 6.1 String Length

MySQL:

```sql
SELECT LENGTH('MYSQL');
```

Output:

```text
5
```

PostgreSQL:

```sql
SELECT LENGTH('MYSQL');
```

Output:

```text
5
```

Important:

- MySQL LENGTH() returns the number of bytes.
- MySQL CHAR_LENGTH() returns the number of characters.
- PostgreSQL LENGTH() returns the number of characters for character strings.
- PostgreSQL OCTET_LENGTH() returns the number of bytes.

### 6.2 Finding a Substring

MySQL:

```sql
SELECT LOCATE('SQL', 'MYSQL');
```

Output:

```text
3
```

PostgreSQL:

```sql
SELECT POSITION('SQL' IN 'MYSQL');
```

Output:

```text
3
```

Both return the position where the searched substring begins, using their respective syntax.

---

## 7. Date and Time Function Differences

Both systems provide date and time functions, but their function names and argument structures differ.

| Purpose | MySQL | PostgreSQL |
|---|---|---|
| Current date and time | NOW() | NOW() |
| Current date | CURDATE() | CURRENT_DATE |
| Current time | CURTIME() | CURRENT_TIME |
| Extract year | YEAR() | EXTRACT(YEAR FROM ...) |
| Extract month | MONTH() | EXTRACT(MONTH FROM ...) |
| Extract day | DAY() | EXTRACT(DAY FROM ...) |
| Add date interval | DATE_ADD() | Date + INTERVAL |
| Date difference | DATEDIFF() | Date subtraction / AGE() |
| Format date | DATE_FORMAT() | TO_CHAR() |

### 7.1 Current Date and Time

MySQL:

```sql
SELECT NOW();
```

PostgreSQL:

```sql
SELECT NOW();
```

Both return the current transaction timestamp.

PostgreSQL also provides CURRENT_TIMESTAMP.

### 7.2 Current Date

MySQL:

```sql
SELECT CURDATE();
```

PostgreSQL:

```sql
SELECT CURRENT_DATE;
```

### 7.3 Extracting the Year

MySQL:

```sql
SELECT YEAR('2026-12-10');
```

PostgreSQL:

```sql
SELECT EXTRACT(YEAR FROM DATE '2026-12-10');
```

### 7.4 Adding Days

MySQL:

```sql
SELECT DATE_ADD('2026-01-01', INTERVAL 10 DAY);
```

PostgreSQL:

```sql
SELECT DATE '2026-01-01' + INTERVAL '10 days';
```

### 7.5 Date Difference

MySQL:

```sql
SELECT DATEDIFF('2026-01-20', '2026-01-10');
```

Output:

```text
10
```

PostgreSQL:

```sql
SELECT DATE '2026-01-20' - DATE '2026-01-10';
```

Output:

```text
10
```

Important:

- MySQL provides DATEDIFF().
- PostgreSQL supports subtracting date values directly to obtain the number of days between them.
- PostgreSQL AGE() calculates an interval expressed in years, months, and days.

### 7.6 Date Formatting

MySQL:

```sql
SELECT DATE_FORMAT('2026-12-10', '%d-%m-%Y');
```

PostgreSQL:

```sql
SELECT TO_CHAR(DATE '2026-12-10', 'DD-MM-YYYY');
```

Output:

```text
10-12-2026
```

The format patterns differ between the systems.

---

## 8. Mathematical and Numeric Functions

Many mathematical functions are available in both systems.

| Purpose | MySQL | PostgreSQL |
|---|---|---|
| Absolute value | ABS() | ABS() |
| Round number | ROUND() | ROUND() |
| Ceiling | CEIL() / CEILING() | CEIL() / CEILING() |
| Floor | FLOOR() | FLOOR() |
| Square root | SQRT() | SQRT() |
| Power | POW() / POWER() | POWER() |
| Remainder | MOD() | MOD() |
| Random number | RAND() | RANDOM() |

### 8.1 Random Number

MySQL:

```sql
SELECT RAND();
```

PostgreSQL:

```sql
SELECT RANDOM();
```

Both return a pseudo-random numeric value between 0 and 1.

### 8.2 Remainder

MySQL:

```sql
SELECT MOD(10, 3);
```

PostgreSQL:

```sql
SELECT MOD(10, 3);
```

Output:

```text
1
```

---

## 9. Type Conversion Differences

Type conversion changes a value from one data type to another.

### 9.1 CAST()

Both systems support CAST().

MySQL:

```sql
SELECT CAST('100' AS SIGNED);
```

PostgreSQL:

```sql
SELECT CAST('100' AS INTEGER);
```

Both return the numeric value 100.

### 9.2 CONVERT()

MySQL supports CONVERT().

```sql
SELECT CONVERT('100', SIGNED);
```

PostgreSQL does not provide the same MySQL CONVERT() syntax.

It commonly uses CAST() or the :: operator.

```sql
SELECT CAST('100' AS INTEGER);
```

PostgreSQL also supports:

```sql
SELECT '100'::INTEGER;
```

### 9.3 TRY_CAST()

PostgreSQL provides TRY_CAST() in PostgreSQL 16 and later.

MySQL does not provide an identical TRY_CAST() function.

For safe conversion, applications should account for invalid input and database-specific conversion behavior.

---

## 10. Constraints Differences

Both systems support major integrity constraints:

- NOT NULL
- UNIQUE
- PRIMARY KEY
- FOREIGN KEY
- CHECK
- DEFAULT

### 10.1 PRIMARY KEY

Both systems support primary keys.

```sql
PRIMARY KEY (column_name)
```

A primary key uniquely identifies each row and does not allow NULL values.

### 10.2 FOREIGN KEY

Both systems support foreign keys to maintain referential integrity.

In MySQL, foreign key enforcement depends on the storage engine. InnoDB supports foreign keys.

PostgreSQL supports foreign keys as part of its relational constraint system.

### 10.3 CHECK Constraint

Both systems support CHECK constraints.

MySQL 8.4 enforces CHECK constraints by default unless enforcement is explicitly disabled.

PostgreSQL also supports enforced CHECK constraints.

### 10.4 UNIQUE Constraint and NULL

The treatment of NULL values in unique constraints differs.

MySQL generally permits multiple NULL values in a UNIQUE index.

PostgreSQL also permits multiple NULL values by default.

PostgreSQL additionally supports UNIQUE constraints using NULLS NOT DISTINCT, which treats NULL values as equal for uniqueness checking.

This is an important difference when designing constraints or migrating tables.

### 10.5 DEFAULT Values

Both systems support DEFAULT values.

PostgreSQL additionally supports more expression-based defaults in various contexts, while MySQL has its own restrictions depending on the data type and expression.

---

## 11. JOIN Differences

Both systems support common JOIN operations.

| JOIN Type | MySQL | PostgreSQL |
|---|---|---|
| INNER JOIN | Supported | Supported |
| LEFT JOIN | Supported | Supported |
| RIGHT JOIN | Supported | Supported |
| FULL OUTER JOIN | No direct native syntax | Supported |
| CROSS JOIN | Supported | Supported |
| SELF JOIN | Supported | Supported |
| NATURAL JOIN | Supported | Supported |

### 11.1 FULL OUTER JOIN

PostgreSQL directly supports FULL OUTER JOIN.

```sql
SELECT *
FROM table_one
FULL OUTER JOIN table_two
ON table_one.id = table_two.id;
```

MySQL does not provide direct FULL OUTER JOIN syntax.

A common alternative is to combine LEFT JOIN and RIGHT JOIN results using UNION.

```sql
SELECT *
FROM table_one
LEFT JOIN table_two
ON table_one.id = table_two.id

UNION

SELECT *
FROM table_one
RIGHT JOIN table_two
ON table_one.id = table_two.id;
```

Important:

- UNION removes duplicate rows.
- UNION ALL retains duplicate rows.
- Select matching columns in both queries.
- Choose the operation according to the required result.

---

## 12. Subqueries and Common Table Expressions

Both systems support:

- Single-row subqueries.
- Multiple-row subqueries.
- Multiple-column subqueries.
- Correlated subqueries.
- Non-correlated subqueries.
- EXISTS and NOT EXISTS.
- Common Table Expressions (CTEs).
- Recursive CTEs.

### 12.1 CTE Syntax

MySQL:

```sql
WITH cte_name AS (
    SELECT column_name
    FROM table_name
)
SELECT *
FROM cte_name;
```

PostgreSQL:

```sql
WITH cte_name AS (
    SELECT column_name
    FROM table_name
)
SELECT *
FROM cte_name;
```

The basic syntax is similar.

PostgreSQL provides additional CTE features, including MATERIALIZED and NOT MATERIALIZED options.

MySQL also supports CTE materialization and optimizer decisions, but the syntax and behavior are not identical.

---

## 13. Views

A view is a virtual table based on a SELECT statement.

Both systems support:

- Creating views.
- Replacing or altering views.
- Dropping views.
- Querying views.

MySQL:

```sql
CREATE VIEW view_name AS
SELECT column_name
FROM table_name;
```

PostgreSQL:

```sql
CREATE VIEW view_name AS
SELECT column_name
FROM table_name;
```

### 13.1 Materialized Views

PostgreSQL supports materialized views.

```sql
CREATE MATERIALIZED VIEW view_name AS
SELECT column_name
FROM table_name;
```

A materialized view stores the result of its query.

It can be refreshed when needed.

```sql
REFRESH MATERIALIZED VIEW view_name;
```

MySQL does not provide a direct built-in materialized-view feature equivalent to PostgreSQL's materialized views.

A common MySQL alternative is to maintain a separate table containing precomputed results.

---

## 14. Indexes

Indexes improve data retrieval performance.

Both systems support:

- Primary key indexes.
- Unique indexes.
- Composite indexes.
- Full-text search indexes.
- Spatial indexes.

However, their index methods and capabilities differ.

### 14.1 Creating an Index

MySQL:

```sql
CREATE INDEX index_name
ON table_name (column_name);
```

PostgreSQL:

```sql
CREATE INDEX index_name
ON table_name (column_name);
```

### 14.2 Unique Index

Both systems support unique indexes.

```sql
CREATE UNIQUE INDEX index_name
ON table_name (column_name);
```

### 14.3 Index Methods

MySQL InnoDB primarily uses B-tree indexes for ordinary indexing.

PostgreSQL supports multiple index methods:

- B-tree.
- Hash.
- GiST.
- SP-GiST.
- GIN.
- BRIN.

These methods are designed for different types of queries and data structures.

Examples:

- B-tree is commonly used for equality and range searches.
- GIN can be useful for JSONB and array searches.
- GiST supports specialized data types and spatial operations.
- BRIN can be useful for very large tables whose data is physically correlated with indexed values.

### 14.4 Clustered Index Organization

MySQL InnoDB organizes table data using a clustered primary key index.

PostgreSQL uses heap storage for table rows and maintains indexes separately.

PostgreSQL also provides CLUSTER to physically reorder a table according to an index, but this is not the same as maintaining a clustered index automatically.

Important:

The internal storage and indexing architecture differs significantly between these systems.

---

## 15. Stored Procedures

Both systems support stored procedures.

### 15.1 MySQL Stored Procedure

```sql
DELIMITER //

CREATE PROCEDURE procedure_name()
BEGIN
    SELECT 'Hello from MySQL';
END //

DELIMITER ;
```

Execute:

```sql
CALL procedure_name();
```

### 15.2 PostgreSQL Stored Procedure

PostgreSQL supports CREATE PROCEDURE.

```sql
CREATE PROCEDURE procedure_name()
LANGUAGE plpgsql
AS $$
BEGIN
    RAISE NOTICE 'Hello from PostgreSQL';
END;
$$;
```

Execute:

```sql
CALL procedure_name();
```

Important differences:

| MySQL | PostgreSQL |
|---|---|
| Uses CREATE PROCEDURE. | Uses CREATE PROCEDURE. |
| Uses MySQL stored program syntax. | Commonly uses PL/pgSQL. |
| Uses DELIMITER in common client workflows. | Uses dollar quoting such as $$ in function and procedure definitions. |
| Executes using CALL. | Executes using CALL. |

DELIMITER is a MySQL client command, not a statement executed by the MySQL server.

PostgreSQL uses dollar quoting to define procedure and function bodies conveniently.

---

## 16. Stored Functions

Both systems support user-defined functions.

### 16.1 MySQL Function

```sql
CREATE FUNCTION function_name()
RETURNS INT
DETERMINISTIC
RETURN 100;
```

Execute:

```sql
SELECT function_name();
```

### 16.2 PostgreSQL Function

```sql
CREATE FUNCTION function_name()
RETURNS INTEGER
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN 100;
END;
$$;
```

Execute:

```sql
SELECT function_name();
```

Important:

- Both systems support scalar functions.
- PostgreSQL supports functions returning sets and composite values.
- PostgreSQL functions can be written in multiple supported languages.
- MySQL stored functions have their own restrictions and characteristics.
- Function volatility and execution behavior differ.

---

## 17. Procedural Languages

MySQL provides its own stored program language for procedures, functions, triggers, and events.

PostgreSQL supports multiple procedural languages.

Important PostgreSQL languages include:

- PL/pgSQL.
- PL/Python, when the relevant extension is installed.
- PL/Perl, when available.
- PL/Tcl, when available.

### 17.1 PL/pgSQL

PL/pgSQL is PostgreSQL's commonly used procedural language.

It supports:

- Variables.
- Conditional statements.
- Loops.
- Exception handling.
- Cursors.
- Records.
- Stored procedures.
- Stored functions.

Important:

PL/pgSQL and MySQL stored program syntax are different.

A MySQL stored procedure cannot normally be copied directly into PostgreSQL without rewriting its procedural logic.

---

## 18. Triggers

Triggers execute automatically when specified database events occur.

Both systems support triggers, but their execution models differ.

### 18.1 MySQL Triggers

MySQL supports:

- BEFORE INSERT.
- AFTER INSERT.
- BEFORE UPDATE.
- AFTER UPDATE.
- BEFORE DELETE.
- AFTER DELETE.

MySQL triggers are generally row-level triggers.

They execute for each affected row.

### 18.2 PostgreSQL Triggers

PostgreSQL supports:

- BEFORE triggers.
- AFTER triggers.
- INSTEAD OF triggers.
- Row-level triggers.
- Statement-level triggers.

PostgreSQL can also support transition tables in appropriate AFTER triggers.

Important differences:

- MySQL supports row-level triggers.
- PostgreSQL supports both row-level and statement-level triggers.
- PostgreSQL provides additional trigger capabilities.
- Trigger definitions and procedural code differ between the systems.

---

## 19. Transactions

Both systems support ACID transaction properties:

- Atomicity.
- Consistency.
- Isolation.
- Durability.

Both support:

```sql
START TRANSACTION;
```

Both support:

```sql
COMMIT;
```

```sql
ROLLBACK;
```

PostgreSQL also commonly uses:

```sql
BEGIN;
```

### 19.1 Transaction Isolation

Both systems support transaction isolation levels.

Common levels include:

- READ UNCOMMITTED.
- READ COMMITTED.
- REPEATABLE READ.
- SERIALIZABLE.

Important differences:

- InnoDB uses MVCC and locking mechanisms.
- PostgreSQL uses MVCC.
- PostgreSQL's default isolation level is READ COMMITTED.
- InnoDB's default isolation level is REPEATABLE READ.
- Their implementations and concurrency behavior differ.

### 19.2 Savepoints

Both systems support SAVEPOINT.

```sql
SAVEPOINT savepoint_name;
```

Both also support rollback to a savepoint.

```sql
ROLLBACK TO SAVEPOINT savepoint_name;
```

The overall transaction behavior should be tested when migrating applications.

---

## 20. Conditional Statements and Loops

Both systems support procedural programming constructs.

However, their syntax differs.

### 20.1 IF Statement

MySQL stored program:

```sql
IF condition THEN
    statement;
ELSE
    statement;
END IF;
```

PostgreSQL PL/pgSQL:

```sql
IF condition THEN
    statement;
ELSE
    statement;
END IF;
```

The basic IF syntax is similar.

### 20.2 WHILE Loop

MySQL:

```sql
WHILE condition DO
    statement;
END WHILE;
```

PostgreSQL:

```sql
WHILE condition LOOP
    statement;
END LOOP;
```

Important:

MySQL uses DO and END WHILE.

PostgreSQL PL/pgSQL uses LOOP and END LOOP.

---

## 21. Temporary Tables

Both systems support temporary tables.

MySQL:

```sql
CREATE TEMPORARY TABLE temporary_table (
    id INT
);
```

PostgreSQL:

```sql
CREATE TEMPORARY TABLE temporary_table (
    id INTEGER
);
```

PostgreSQL also supports temporary table options such as ON COMMIT behavior.

Example:

```sql
CREATE TEMPORARY TABLE temporary_table (
    id INTEGER
)
ON COMMIT DROP;
```

This drops the temporary table at the end of the transaction.

Important:

- MySQL temporary tables are associated with the current session.
- PostgreSQL temporary tables are also session-specific.
- PostgreSQL provides additional ON COMMIT options.
- Their lifecycle and transaction behavior should be considered during migration.

---

## 22. Database and Schema Differences

### 22.1 MySQL Database and Schema

In MySQL, DATABASE and SCHEMA are generally synonymous.

```sql
CREATE DATABASE database_name;
```

The following is also valid:

```sql
CREATE SCHEMA schema_name;
```

### 22.2 PostgreSQL Database and Schema

PostgreSQL separates databases and schemas.

A PostgreSQL server can contain multiple databases.

Each database can contain multiple schemas.

Example:

```sql
CREATE DATABASE database_name;
```

After connecting to the database:

```sql
CREATE SCHEMA schema_name;
```

An object can be referenced using:

```sql
schema_name.table_name
```

Important:

- In MySQL, a schema is generally equivalent to a database.
- In PostgreSQL, a schema is a namespace inside a database.
- A PostgreSQL database is not the same as a PostgreSQL schema.

This is an important difference when designing database structures and migrating applications.

---

## 23. User and Permission Management

Both systems support users, roles, and privileges.

### 23.1 MySQL User

```sql
CREATE USER 'username'@'localhost'
IDENTIFIED BY 'password';
```

### 23.2 PostgreSQL User

```sql
CREATE USER username
WITH PASSWORD 'password';
```

In PostgreSQL, USER is a role with the LOGIN attribute.

PostgreSQL also supports:

```sql
CREATE ROLE role_name;
```

Important differences:

- MySQL accounts include a username and host component.
- PostgreSQL uses roles to represent users and groups of privileges.
- PostgreSQL roles can have LOGIN and other attributes.
- Both systems support GRANT and REVOKE.
- Authentication configuration differs.

---

## 24. Error Handling

### 24.1 MySQL

MySQL stored programs support:

- DECLARE ... HANDLER.
- SIGNAL.
- RESIGNAL.

Example:

```sql
DECLARE CONTINUE HANDLER
FOR SQLEXCEPTION
BEGIN
    SELECT 'An error occurred';
END;
```

### 24.2 PostgreSQL

PostgreSQL PL/pgSQL supports EXCEPTION blocks.

```sql
BEGIN
    -- Statements
EXCEPTION
    WHEN division_by_zero THEN
        RAISE NOTICE 'Division by zero occurred';
END;
```

Important:

- MySQL uses declared handlers for conditions.
- PostgreSQL uses EXCEPTION blocks in PL/pgSQL.
- Their error conditions and handler behavior differ.

---

## 25. JSON Support

Both systems provide JSON functionality.

### 25.1 MySQL JSON

MySQL provides a native JSON data type.

```sql
CREATE TABLE json_example (
    id INT,
    details JSON
);
```

Important MySQL JSON functions include:

- JSON_EXTRACT().
- JSON_OBJECT().
- JSON_ARRAY().
- JSON_SET().
- JSON_REMOVE().
- JSON_CONTAINS().

### 25.2 PostgreSQL JSON and JSONB

PostgreSQL provides two important JSON data types:

- JSON.
- JSONB.

Example:

```sql
CREATE TABLE json_example (
    id INTEGER,
    details JSONB
);
```

JSON stores the original JSON text representation.

JSONB stores a decomposed binary representation optimized for processing and indexing.

PostgreSQL provides operators and functions such as:

- ->.
- ->>.
- #>.
- #>>.
- JSONB_SET().
- JSONB_ARRAY_ELEMENTS().
- JSONB_OBJECT_KEYS().

### 25.3 Main JSON Difference

| MySQL | PostgreSQL |
|---|---|
| Provides native JSON type. | Provides JSON and JSONB types. |
| Uses JSON_EXTRACT() and related functions. | Provides JSON operators and functions. |
| Supports JSON indexing through generated columns and multi-valued indexes. | Supports GIN indexes for JSONB and other JSON indexing approaches. |
| Stores JSON in an internal binary representation. | JSON preserves input text; JSONB uses a decomposed binary representation. |

Important:

PostgreSQL JSONB is especially useful when JSON documents require frequent querying and indexing.

The best choice depends on the application's JSON workload.

---

## 26. Full-Text Search

Both systems support full-text search.

### 26.1 MySQL

MySQL supports FULLTEXT indexes for supported storage engines and data types.

Example:

```sql
CREATE FULLTEXT INDEX index_name
ON table_name (column_name);
```

A search can use:

```sql
SELECT *
FROM table_name
WHERE MATCH(column_name)
AGAINST('search_text');
```

### 26.2 PostgreSQL

PostgreSQL provides full-text search features using:

- tsvector.
- tsquery.
- to_tsvector().
- to_tsquery().
- plainto_tsquery().
- GIN indexes.

Example:

```sql
SELECT to_tsvector('english', 'Crystal Clear MySQL');
```

PostgreSQL can create an expression index for full-text search.

Important:

The search syntax, language configuration, ranking, and indexing behavior differ.

---

## 27. Sequences

PostgreSQL provides standalone sequence objects.

Example:

```sql
CREATE SEQUENCE sequence_name
START WITH 1
INCREMENT BY 1;
```

Retrieve the next value:

```sql
SELECT nextval('sequence_name');
```

MySQL commonly uses AUTO_INCREMENT columns instead of standalone sequence objects.

Important:

- PostgreSQL supports standalone sequences.
- MySQL commonly generates automatic values through AUTO_INCREMENT.
- PostgreSQL sequences can be shared by multiple database operations when designed appropriately.
- Sequence values are not transactional in the same way as ordinary table updates; gaps can occur.

---

## 28. Database Administration Tools

| MySQL | PostgreSQL |
|---|---|
| MySQL Workbench | pgAdmin |
| MySQL Shell | psql |
| mysql command-line client | psql command-line client |
| MySQL Enterprise Backup | pg_basebackup and other backup tools |
| MySQL server administration | PostgreSQL administration tools |

Important:

These tools help developers and database administrators:

- Execute SQL queries.
- Create and modify database objects.
- Manage users and permissions.
- Monitor database performance.
- Perform backup and recovery.
- Inspect execution plans.

---

## 29. Backup and Recovery

Both systems provide database backup and recovery capabilities.

### 29.1 MySQL

Common tools and methods include:

- mysqldump.
- MySQL Shell dump utilities.
- MySQL Enterprise Backup.
- Physical backup methods.

### 29.2 PostgreSQL

Common tools and methods include:

- pg_dump.
- pg_dumpall.
- pg_restore.
- pg_basebackup.
- Write-Ahead Logging (WAL) archiving.

Important:

- MySQL and PostgreSQL use different backup formats and tools.
- Their physical backup formats are not interchangeable.
- Backup and recovery strategies must be designed for the specific database system.

---

## 30. Performance and Optimization

Both systems provide query optimization and execution-plan analysis.

### 30.1 MySQL EXPLAIN

```sql
EXPLAIN
SELECT *
FROM table_name;
```

MySQL also supports:

```sql
EXPLAIN ANALYZE
SELECT *
FROM table_name;
```

### 30.2 PostgreSQL EXPLAIN

```sql
EXPLAIN
SELECT *
FROM table_name;
```

PostgreSQL also supports:

```sql
EXPLAIN ANALYZE
SELECT *
FROM table_name;
```

Important:

Both systems provide:

- Query execution plans.
- Index usage information.
- Cost estimates.
- Actual execution statistics through EXPLAIN ANALYZE.

However, their query optimizers, statistics, indexing methods, memory management, and execution engines differ.

A query that performs well in one system may not perform equally well in the other.

---

## 31. Replication and High Availability

Both systems provide replication and high-availability capabilities.

### 31.1 MySQL

MySQL provides:

- Asynchronous replication.
- Semisynchronous replication.
- Group Replication.
- InnoDB Cluster.

### 31.2 PostgreSQL

PostgreSQL provides:

- Streaming replication.
- Logical replication.
- WAL archiving.
- Hot standby.
- Synchronous and asynchronous replication.

Important:

Replication architecture, configuration, failover, and monitoring differ between the systems.

---

## 32. Extensions and Storage Engines

### 32.1 MySQL Storage Engines

MySQL supports multiple storage engines.

Examples:

- InnoDB.
- MyISAM.
- MEMORY.
- CSV.
- ARCHIVE.

InnoDB is the default storage engine in MySQL 8.4.

Different storage engines can provide different storage and feature characteristics.

### 32.2 PostgreSQL Extensions

PostgreSQL uses an extensible architecture.

Extensions can add:

- Data types.
- Functions.
- Operators.
- Index methods.
- Additional database capabilities.

Examples include:

- PostGIS for spatial data.
- pg_trgm for trigram-based text search.
- uuid-ossp for UUID-related functionality.
- hstore for key-value data.

Important:

MySQL's storage-engine architecture and PostgreSQL's extension architecture serve different purposes and should not be treated as equivalent features.

---

## 33. Licensing

MySQL Community Edition is available under the GPL license.

Oracle also offers commercial MySQL products and services.

PostgreSQL is distributed under the PostgreSQL License, a permissive open-source license.

Important:

Both have open-source editions, but their licensing terms differ.

Always review the applicable license and commercial requirements before selecting a database for a project.

---

## 34. MySQL vs PostgreSQL – Summary

| Feature | MySQL | PostgreSQL |
|---|---|---|
| Database type | RDBMS | ORDBMS |
| Developer | Oracle | PostgreSQL Global Development Group and community |
| Default storage architecture | InnoDB by default | PostgreSQL storage architecture |
| Auto-generated values | AUTO_INCREMENT | IDENTITY / SERIAL / sequences |
| Row limiting | LIMIT | LIMIT |
| Identifier quotation | Backticks | Double quotes |
| Unsigned integers | Supported | Not supported as equivalent native integer types |
| Boolean | TINYINT(1) synonym | Native BOOLEAN |
| Large text | TEXT | TEXT |
| Binary data | BLOB | BYTEA |
| UUID | CHAR or BINARY representation | Native UUID |
| NULL replacement | IFNULL() | COALESCE() |
| Current date and time | NOW() | NOW() |
| Date addition | DATE_ADD() | Date + INTERVAL |
| Full outer join | No direct syntax | Supported |
| Materialized views | No direct built-in equivalent | Supported |
| Index methods | Primarily B-tree for ordinary InnoDB indexes, plus specialized types | B-tree, Hash, GiST, SP-GiST, GIN, BRIN |
| Stored procedure execution | CALL | CALL |
| Procedural language | MySQL stored program syntax | PL/pgSQL and other languages |
| Trigger execution | Row-level | Row-level and statement-level |
| Standalone sequences | No direct equivalent | Supported |
| JSON types | JSON | JSON and JSONB |
| Full-text search | FULLTEXT indexes | tsvector and tsquery |
| Temporary tables | CREATE TEMPORARY TABLE | CREATE TEMPORARY TABLE |
| Administration tool | MySQL Workbench | pgAdmin |

---

## 35. Migration Considerations

When migrating an application from MySQL to PostgreSQL or PostgreSQL to MySQL, SQL statements should not be copied without reviewing their syntax and behavior.

Important areas to examine:

1. AUTO_INCREMENT and IDENTITY definitions.
2. SERIAL and sequence usage.
3. Data types and unsigned integer handling.
4. Boolean data types.
5. UUID storage.
6. Date and time functions.
7. String functions and concatenation.
8. NULL-handling functions.
9. FULL OUTER JOIN queries.
10. Materialized views.
11. Index definitions and index methods.
12. Stored procedures and functions.
13. Trigger execution behavior.
14. Transactions and isolation levels.
15. Database and schema organization.
16. JSON and JSONB operations.
17. User roles and permissions.
18. Backup and recovery procedures.
19. Application connection drivers.
20. Query execution plans and performance.

Migration requires testing both SQL syntax and application behavior.

---

## 36. Common Mistakes

### Mistake 1: Using IFNULL() in PostgreSQL

Incorrect:

```sql
SELECT IFNULL(NULL, 100);
```

Correct:

```sql
SELECT COALESCE(NULL, 100);
```

### Mistake 2: Using AUTO_INCREMENT in PostgreSQL

Incorrect:

```sql
id INT AUTO_INCREMENT
```

Correct:

```sql
id INT GENERATED ALWAYS AS IDENTITY
```

### Mistake 3: Using SERIAL in MySQL

Incorrect:

```sql
id SERIAL
```

Correct:

```sql
id INT AUTO_INCREMENT
```

### Mistake 4: Using DATE_FORMAT() in PostgreSQL

Incorrect:

```sql
SELECT DATE_FORMAT('2026-12-10', '%d-%m-%Y');
```

Correct:

```sql
SELECT TO_CHAR(DATE '2026-12-10', 'DD-MM-YYYY');
```

### Mistake 5: Using FULL OUTER JOIN directly in MySQL

MySQL does not provide direct FULL OUTER JOIN syntax.

A suitable alternative is to combine LEFT JOIN and RIGHT JOIN results.

### Mistake 6: Treating MySQL schemas and PostgreSQL schemas as identical

MySQL uses database and schema as equivalent concepts.

PostgreSQL uses schemas as namespaces inside a database.

### Mistake 7: Assuming MySQL and PostgreSQL JSON syntax is identical

MySQL commonly uses JSON_EXTRACT().

PostgreSQL provides JSON operators such as -> and ->>.

The syntax and behavior must be reviewed when migrating JSON queries.

---

## 37. Interview Questions and Answers

### Q1. What is the main difference between MySQL and PostgreSQL?

**Answer:**

MySQL is a relational database management system developed by Oracle.

PostgreSQL is an object-relational database management system developed by the PostgreSQL Global Development Group and community.

They differ in their SQL dialects, data types, indexing methods, database architecture, and advanced features.

### Q2. What is PostgreSQL?

**Answer:**

PostgreSQL is an open-source object-relational database management system that supports SQL, transactions, constraints, advanced data types, indexing, stored procedures, and extensibility.

### Q3. What is the difference between MySQL AUTO_INCREMENT and PostgreSQL SERIAL?

**Answer:**

MySQL uses AUTO_INCREMENT to generate sequential values automatically.

PostgreSQL SERIAL is a shorthand that creates a sequence-backed integer column with a default value.

PostgreSQL also supports the SQL-standard IDENTITY feature.

### Q4. What is the difference between MySQL and PostgreSQL Boolean data types?

**Answer:**

MySQL BOOLEAN is a synonym for TINYINT(1).

PostgreSQL provides a native BOOLEAN data type supporting TRUE, FALSE, and NULL.

### Q5. Does MySQL support FULL OUTER JOIN?

**Answer:**

MySQL does not provide direct FULL OUTER JOIN syntax.

PostgreSQL directly supports FULL OUTER JOIN.

A common MySQL alternative is to combine LEFT JOIN and RIGHT JOIN results using UNION.

### Q6. What is the difference between MySQL and PostgreSQL JSON support?

**Answer:**

MySQL provides a native JSON data type.

PostgreSQL provides JSON and JSONB data types.

JSONB stores a decomposed binary representation that supports efficient processing and indexing.

### Q7. What is the difference between JSON and JSONB?

**Answer:**

In PostgreSQL, JSON preserves the original input text representation.

JSONB stores a decomposed binary representation and is generally more suitable for frequent querying and indexing.

### Q8. What is the difference between MySQL and PostgreSQL indexes?

**Answer:**

MySQL InnoDB primarily uses B-tree indexes for ordinary indexing.

PostgreSQL supports multiple index methods, including B-tree, Hash, GiST, SP-GiST, GIN, and BRIN.

### Q9. What is the difference between MySQL and PostgreSQL triggers?

**Answer:**

MySQL triggers are generally row-level triggers.

PostgreSQL supports both row-level and statement-level triggers.

### Q10. What is a materialized view?

**Answer:**

A materialized view stores the result of a query.

PostgreSQL supports materialized views directly.

MySQL does not provide an equivalent built-in materialized-view feature.

### Q11. What is PL/pgSQL?

**Answer:**

PL/pgSQL is PostgreSQL's commonly used procedural language.

It supports variables, conditional statements, loops, exception handling, functions, and stored procedures.

### Q12. What is the difference between MySQL database and PostgreSQL schema?

**Answer:**

In MySQL, database and schema are generally synonymous.

In PostgreSQL, a schema is a namespace inside a database.

### Q13. Does PostgreSQL support sequences?

**Answer:**

Yes. PostgreSQL supports standalone sequence objects that generate numeric values.

MySQL commonly uses AUTO_INCREMENT columns for automatic value generation.

### Q14. What is MVCC?

**Answer:**

MVCC stands for Multi-Version Concurrency Control.

It allows database transactions to work with different versions of rows so that reads and writes can occur with reduced blocking.

Both MySQL InnoDB and PostgreSQL use MVCC-based mechanisms, although their implementations differ.

### Q15. Which is better, MySQL or PostgreSQL?

**Answer:**

Neither database is universally better.

The choice depends on application requirements, data model, workload, required features, infrastructure, development skills, operational needs, and budget.

---

## 38. Final Conclusion

MySQL and PostgreSQL are powerful database management systems.

Both support the essential relational database concepts required for application development.

However, PostgreSQL provides additional capabilities such as:

- Native UUID data type.
- JSON and JSONB.
- Multiple index methods.
- Materialized views.
- Standalone sequences.
- Row-level and statement-level triggers.
- Advanced extensibility.

MySQL provides its own important features, including:

- Multiple storage engines.
- InnoDB transaction support.
- AUTO_INCREMENT.
- Native JSON functionality.
- MySQL-specific administration and replication technologies.

A Java Full Stack Developer should understand these differences because applications may use MySQL or PostgreSQL depending on project requirements.

**Key takeaway:** SQL fundamentals are transferable between MySQL and PostgreSQL, but database-specific syntax, data types, functions, indexing, and procedural programming features must be understood separately.
