# SQL Commands Supported by MySQL

## 1. Introduction

MySQL supports a wide range of SQL statements for working with databases, tables, records, users, permissions, transactions, and database administration.

Although SQL is based on a standard language, MySQL also provides its own extensions and statements.

Therefore, not every SQL statement supported by another database system is supported by MySQL with identical syntax or behavior.

This document provides an overview of the major SQL statement families supported by MySQL.

**Version reference:** The command overview in this document uses the MySQL 8.4 Reference Manual as its reference baseline. Some statements and features may differ in earlier MySQL versions, later releases, editions, or storage engines.

## 2. Major SQL Statement Categories

The five commonly taught educational categories are:

1. DDL – Data Definition Language
2. DML – Data Manipulation Language
3. DQL – Data Query Language
4. DCL – Data Control Language
5. TCL – Transaction Control Language

These categories are useful for learning. However, the official MySQL Reference Manual organizes statements into more detailed technical groups, such as data definition, data manipulation, transactional and locking, replication, prepared statements, compound statements, database administration, and utility statements.

The educational classification and the official MySQL manual organization serve different purposes.

## 3. DDL – Data Definition Language Statements

DDL statements define, create, modify, and remove database structures.

### 3.1 Common DDL Statements

| Statement | Purpose |
|---|---|
| CREATE DATABASE | Creates a database |
| ALTER DATABASE | Modifies database characteristics |
| DROP DATABASE | Removes a database |
| CREATE TABLE | Creates a table |
| ALTER TABLE | Modifies a table definition |
| DROP TABLE | Removes a table |
| TRUNCATE TABLE | Removes all rows from a table |
| RENAME TABLE | Renames one or more tables |
| CREATE INDEX | Creates an index |
| DROP INDEX | Removes an index |
| CREATE VIEW | Creates a view |
| ALTER VIEW | Modifies a view definition |
| DROP VIEW | Removes a view |
| CREATE TRIGGER | Creates a trigger |
| DROP TRIGGER | Removes a trigger |
| CREATE PROCEDURE | Creates a stored procedure |
| DROP PROCEDURE | Removes a stored procedure |
| CREATE FUNCTION | Creates a stored function |
| DROP FUNCTION | Removes a stored function |
| CREATE EVENT | Creates an event |
| ALTER EVENT | Modifies an event |
| DROP EVENT | Removes an event |

The table lists representative statements. It is not a complete inventory of every DDL statement or object type supported by MySQL.

### 3.2 Important Notes

1. Not all database objects use the same CREATE, ALTER, and DROP syntax.
2. Some objects have different supported operations.
3. Some statements have version-specific features.
4. Many MySQL DDL statements cause implicit commits.
5. The detailed lessons for database objects will remain in their respective documentation folders.

This SQL Commands section will explain command behavior without duplicating complete database-object lessons.

## 4. DML – Data Manipulation Language Statements

DML statements manipulate records stored in database tables.

### 4.1 Common DML Statements

| Statement | Purpose |
|---|---|
| INSERT | Inserts new records |
| UPDATE | Modifies existing records |
| DELETE | Removes records |
| REPLACE | Inserts a record or replaces conflicting records according to unique-key conflicts |
| SELECT | Retrieves information; often classified separately as DQL in educational materials |
| LOAD DATA | Loads data from a file into a table |
| LOAD XML | Loads XML data into a table |
| CALL | Calls a stored procedure |
| DO | Executes an expression without returning a result set |

### 4.2 Important DML Variations

MySQL supports several useful variations.

**INSERT variations:**

- INSERT with an explicit column list.
- INSERT with VALUES.
- INSERT with multiple value lists.
- INSERT ... SELECT.
- INSERT IGNORE.
- INSERT ... ON DUPLICATE KEY UPDATE.
- INSERT with SET syntax.

**UPDATE variations:**

- UPDATE with a WHERE condition.
- UPDATE without a WHERE condition.
- UPDATE with multiple column assignments.
- UPDATE using JOIN.
- UPDATE using subqueries.
- UPDATE with ORDER BY and LIMIT, where supported.

**DELETE variations:**

- DELETE with a WHERE condition.
- DELETE without a WHERE condition.
- DELETE using JOIN.
- DELETE with ORDER BY and LIMIT, where supported.
- Multi-table DELETE.

**REPLACE variations:**

- REPLACE with VALUES.
- REPLACE with SET.
- REPLACE ... SELECT.

Each variation has its own syntax and behavior. They will be covered with the corresponding command rather than duplicated in this overview.

## 5. DQL – Data Query Language

DQL is a commonly used educational category for statements that retrieve information.

The primary statement is:

- SELECT

MySQL also supports additional query expressions and features.

### 5.1 SELECT and Its Query Features

| Feature | Purpose |
|---|---|
| SELECT | Retrieves information |
| WHERE | Filters rows |
| DISTINCT | Removes duplicate result rows |
| ORDER BY | Sorts results |
| GROUP BY | Groups rows |
| HAVING | Filters groups |
| LIMIT | Restricts the number of returned rows |
| JOIN | Combines related rows from multiple tables |
| UNION | Combines query results |
| INTERSECT | Returns common rows from query results |
| EXCEPT | Returns rows from the first query that are absent from the second |
| Subqueries | Use one query within another |
| WITH | Defines common table expressions |

These features are parts of SELECT queries or query expressions. They are not all independent SQL commands.

### 5.2 Other MySQL Query Forms

MySQL 8.4 also documents query-related forms such as:

- TABLE statements.
- VALUES statements.
- Parenthesized query expressions.
- Common table expressions.
- Set operations.

Their exact syntax and availability should be checked against the target MySQL version.

### 5.3 Important Classification Note

The official MySQL Reference Manual places SELECT under its Data Manipulation Statements section.

In many educational materials, however, SELECT is taught separately as DQL.

Both conventions will be explained in this repository.

## 6. DCL – Data Control Language and Account Management

DCL is commonly used to describe statements that manage database privileges.

### 6.1 Common Privilege Statements

| Statement | Purpose |
|---|---|
| GRANT | Assigns privileges |
| REVOKE | Removes privileges |

### 6.2 Related MySQL Account Management Statements

MySQL also supports statements for creating, modifying, and removing accounts.

| Statement | Purpose |
|---|---|
| CREATE USER | Creates an account |
| ALTER USER | Modifies an account |
| DROP USER | Removes an account |
| RENAME USER | Renames an account |
| SET PASSWORD | Sets an account password |
| SHOW GRANTS | Displays granted privileges |

**Important distinction:** GRANT and REVOKE manage privileges. CREATE USER, ALTER USER, and DROP USER manage accounts themselves. These are related security and administration operations, but they are not interchangeable.

MySQL groups account management statements in its database administration documentation.

## 7. TCL – Transaction Control Language Statements

TCL is a commonly used educational category for transaction-related statements.

MySQL supports the following important transaction statements.

| Statement | Purpose |
|---|---|
| START TRANSACTION | Starts a transaction |
| BEGIN | Begins a transaction |
| COMMIT | Commits the current transaction |
| ROLLBACK | Rolls back the current transaction |
| SAVEPOINT | Creates a savepoint |
| ROLLBACK TO SAVEPOINT | Rolls back to a savepoint |
| RELEASE SAVEPOINT | Removes a savepoint |
| SET TRANSACTION | Sets transaction characteristics |
| SET autocommit | Controls autocommit behavior |

### 7.1 Related Locking Statements

MySQL also provides statements for locking and unlocking tables or instances.

Examples include:

- LOCK TABLES
- UNLOCK TABLES
- LOCK INSTANCE FOR BACKUP
- UNLOCK INSTANCE

These are transactional, locking, or administrative operations. They should not all be treated as ordinary transaction-control statements.

### 7.2 Important Notes

1. Transaction support depends on the storage engine.
2. InnoDB supports transactions.
3. MyISAM does not provide transactional rollback.
4. Many DDL statements cause implicit commits.
5. COMMIT and ROLLBACK do not have identical effects on every SQL statement.

## 8. MySQL Prepared Statement Commands

Prepared statements allow SQL statements to be prepared and executed separately.

MySQL supports these SQL statements:

| Statement | Purpose |
|---|---|
| PREPARE | Prepares a statement |
| EXECUTE | Executes a prepared statement |
| DEALLOCATE PREPARE | Releases a prepared statement |

These statements are useful in applications that execute parameterized SQL statements.

They are documented separately from the five commonly taught SQL command categories in the MySQL Reference Manual.

## 9. MySQL Compound Statement and Stored Program Statements

MySQL supports statements and syntax used inside stored programs, such as stored procedures, stored functions, triggers, and events.

Examples include:

| Statement or Syntax | Purpose |
|---|---|
| BEGIN ... END | Defines a compound statement block |
| DECLARE | Declares local variables, conditions, or cursors |
| SET | Assigns values to variables |
| IF ... THEN ... ELSE | Performs conditional execution |
| CASE | Performs conditional branching |
| LOOP | Repeats statements |
| WHILE | Repeats statements while a condition is true |
| REPEAT | Repeats statements until a condition is true |
| LEAVE | Exits a labeled block or loop |
| ITERATE | Starts the next loop iteration |
| OPEN | Opens a cursor |
| FETCH | Retrieves a cursor row |
| CLOSE | Closes a cursor |
| SIGNAL | Raises a condition |
| RESIGNAL | Resignals a condition |

These are not all standalone SQL commands that can be executed in the same way as SELECT or CREATE TABLE. Some are procedural statements whose use is restricted to stored-program contexts.

The detailed database-object lessons will explain where these statements are used.

## 10. MySQL Database Administration Statements

MySQL provides many additional statements for database administration.

### 10.1 SHOW Statements

SHOW statements display information about the MySQL server and its objects.

Examples:

| Statement | Purpose |
|---|---|
| SHOW DATABASES | Displays databases |
| SHOW TABLES | Displays tables |
| SHOW COLUMNS | Displays table columns |
| SHOW INDEX | Displays indexes |
| SHOW CREATE TABLE | Displays a table's CREATE statement |
| SHOW CREATE DATABASE | Displays a database's CREATE statement |
| SHOW VARIABLES | Displays server variables |
| SHOW STATUS | Displays server status information |
| SHOW PROCESSLIST | Displays server threads |
| SHOW WARNINGS | Displays warning information |
| SHOW ERRORS | Displays error information |
| SHOW GRANTS | Displays account privileges |

### 10.2 Table Maintenance Statements

MySQL provides statements for table maintenance and checking.

Examples include:

- ANALYZE TABLE
- CHECK TABLE
- CHECKSUM TABLE
- OPTIMIZE TABLE
- REPAIR TABLE

The availability and behavior of these statements can depend on the storage engine.

### 10.3 Other Administrative Statements

MySQL also supports administrative statement families for:

- Server configuration.
- Resource group management.
- Component and plugin management.
- Loadable functions.
- Cloning.
- Replication.
- Backup-related operations.
- Server status and monitoring.

These statements are primarily intended for database administration rather than ordinary application queries.

## 11. MySQL Utility Statements

MySQL provides utility statements that help users inspect, select, and understand database information.

| Statement | Purpose |
|---|---|
| USE | Selects the current database |
| DESCRIBE | Displays information about table columns |
| DESC | Short form of DESCRIBE |
| EXPLAIN | Displays information about how a statement is executed |
| HELP | Provides help information through supported MySQL client interfaces |

EXPLAIN supports analysis of query execution plans and certain other statements, depending on the MySQL version and statement type.

## 12. MySQL Replication Statements

MySQL supports statements used to manage replication.

Replication statements are used for operations involving source servers, replica servers, and Group Replication.

Examples of statement families include:

- Source-server control statements.
- Replica-server control statements.
- Group Replication control statements.
- Replication status and configuration statements.

These statements are administrative and depend on the MySQL replication configuration and version.

They are not ordinary DDL, DML, DCL, or TCL operations.

## 13. MySQL-Specific SQL Extensions

MySQL provides extensions and features that may not be available with identical syntax in other database systems.

Examples include:

1. SHOW statements.
2. DESCRIBE and DESC.
3. REPLACE.
4. INSERT ... ON DUPLICATE KEY UPDATE.
5. LIMIT.
6. AUTO_INCREMENT.
7. MySQL-specific administrative statements.
8. MySQL-specific data types and functions.
9. MySQL-specific options and clauses.

A statement or feature may also exist in another database but have different syntax or behavior.

Therefore, SQL written for Oracle Database, SQL Server, PostgreSQL, or another database may need modification before it can run in MySQL.

## 14. How to Check the MySQL Version

Before using a statement or feature, identify the MySQL server version.

```sql
SELECT VERSION();
```

This returns the version of the MySQL server to which the client is connected.

Version checking is important because:

- New statements may be introduced in later versions.
- Existing syntax may change.
- Some features may be deprecated.
- Some clauses may not be supported in older releases.
- Storage-engine support may differ.

## 15. How to Identify Supported SQL Features

Use the following approach when learning a MySQL statement:

1. Identify the installed MySQL version.
2. Locate the statement in the corresponding MySQL Reference Manual.
3. Read its syntax and optional clauses.
4. Check version-specific restrictions.
5. Check storage-engine requirements where relevant.
6. Check required privileges.
7. Test the statement in an appropriate environment before using it on important data.

Do not assume that syntax from another database system will work unchanged in MySQL.

## 16. Important Distinctions

### 16.1 SQL Standard vs MySQL Extensions

SQL standards define common language features, while MySQL implements its supported SQL features and adds extensions.

MySQL does not implement every SQL standard feature in exactly the same way as every other database system.

### 16.2 Standalone Statements vs Clauses

A statement is an instruction submitted to the database.

A clause is a component of a statement.

For example:

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > 30000
ORDER BY SALARY DESC;
```

Here:

- SELECT is the main statement keyword.
- FROM identifies the source.
- WHERE filters rows.
- ORDER BY sorts the result.

WHERE and ORDER BY are clauses, not independent SQL commands in this example.

### 16.3 Statements vs Database Objects

A statement can create or manipulate a database object, but the statement and the object are different things.

For example:

- CREATE TABLE is a SQL statement.
- EMP is a table object.
- ALTER TABLE is a SQL statement.
- An index is a database object.

The complete lessons about database objects remain in their designated folders.

## 17. Common Mistakes

### Mistake 1: Assuming every database supports the same SQL statements

Different database systems have different syntax, extensions, and implementation details.

### Mistake 2: Assuming every MySQL statement belongs to one of the five educational categories

MySQL also provides administrative, utility, replication, prepared-statement, and compound-program statements.

### Mistake 3: Treating every SELECT-related feature as an independent command

WHERE, GROUP BY, HAVING, and ORDER BY are clauses used within statements.

### Mistake 4: Assuming every command works in every MySQL version

Always check the documentation for the installed version.

### Mistake 5: Confusing account management with privilege management

CREATE USER creates an account, whereas GRANT assigns privileges.

### Mistake 6: Assuming every SQL statement can be rolled back

Some statements cause implicit commits or cannot be rolled back.

### Mistake 7: Treating all table maintenance statements as DDL

Statements such as ANALYZE TABLE and OPTIMIZE TABLE are maintenance operations. Their classification depends on the purpose of the classification system.

## 18. Interview Questions and Answers

**Q1. Does MySQL support all SQL standard statements?**

No. MySQL supports a substantial set of SQL features but does not implement every SQL standard feature identically.

**Q2. Where can we find the complete list of MySQL SQL statements?**

In the SQL Statements chapter of the MySQL Reference Manual for the relevant version.

**Q3. What is the difference between standard SQL and MySQL-specific SQL?**

Standard SQL refers to features defined by SQL standards. MySQL-specific SQL includes extensions and implementation-specific syntax provided by MySQL.

**Q4. What is the purpose of SHOW statements?**

They display information about databases, tables, columns, indexes, server variables, status, and other server information.

**Q5. What is the purpose of EXPLAIN?**

EXPLAIN provides information about how MySQL plans to execute a supported statement, helping users understand query execution.

**Q6. What are prepared statements?**

Prepared statements allow a statement to be prepared and executed separately, often using parameters.

**Q7. Name the SQL statements used for prepared statements in MySQL.**

PREPARE, EXECUTE, and DEALLOCATE PREPARE.

**Q8. What is the purpose of USE?**

USE selects the current database for subsequent statements in the session.

**Q9. What is the difference between GRANT and CREATE USER?**

CREATE USER creates an account. GRANT assigns privileges to an account or role.

**Q10. How can we check the MySQL server version?**

By executing:

```sql
SELECT VERSION();
```

**Q11. Are WHERE and ORDER BY SQL commands?**

They are clauses used within SQL statements, such as SELECT.

**Q12. Does MySQL support replication statements?**

Yes. MySQL provides statements for managing source servers, replica servers, and Group Replication.

**Q13. Are all MySQL statements included in DDL, DML, DQL, DCL, and TCL?**

No. MySQL also provides administrative, utility, replication, prepared-statement, and compound-program statements.

## 19. Summary

MySQL supports several families of SQL statements.

The five commonly taught categories provide a useful learning structure:

- DDL manages database structures.
- DML manipulates stored records.
- DQL retrieves information.
- DCL manages privileges.
- TCL controls transactions.

In addition, MySQL supports prepared statements, compound statements, database administration statements, utility statements, replication statements, and MySQL-specific extensions.

Always refer to the MySQL Reference Manual for the exact syntax, version support, restrictions, and behavior of a statement.
