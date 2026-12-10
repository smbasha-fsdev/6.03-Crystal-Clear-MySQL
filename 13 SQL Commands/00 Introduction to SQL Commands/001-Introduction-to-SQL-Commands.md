# Introduction to SQL Commands in MySQL

## 1. What Are SQL Commands?

SQL stands for **Structured Query Language**. It is a standard language used to communicate with relational database management systems (RDBMS).

SQL commands are instructions given to a database to perform different operations, such as:

- Creating databases and tables.
- Modifying the structure of existing tables.
- Inserting new records.
- Updating existing records.
- Deleting records.
- Retrieving information.
- Managing user permissions.
- Controlling database transactions.

MySQL is a relational database management system that uses SQL to perform these operations.

## 2. Why Do We Need SQL Commands?

A database stores information in an organized manner. However, simply storing information is not enough. We need a way to create the storage structure, insert information, modify it, retrieve it, and manage access to it.

SQL commands help us perform all these operations.

For example:

| Requirement | SQL operation |
|---|---|
| Create a table | CREATE |
| Change a table structure | ALTER |
| Remove a table | DROP |
| Remove all rows from a table | TRUNCATE |
| Insert new records | INSERT |
| Modify existing records | UPDATE |
| Delete selected records | DELETE |
| Retrieve records | SELECT |
| Give database permissions | GRANT |
| Remove database permissions | REVOKE |
| Save a transaction | COMMIT |
| Undo an uncommitted transaction | ROLLBACK |

## 3. How SQL Commands Work

SQL commands are written by the user or application and submitted to the MySQL database server.

The MySQL server processes the SQL statement and performs the requested operation if the statement is valid and the user has the required permissions.

The general process is:

1. Write an SQL statement.
2. Submit the statement to the MySQL server.
3. MySQL parses and checks the statement.
4. MySQL executes the statement if it is valid and permitted.
5. The server returns the result or an appropriate message.

## 4. General Syntax of SQL Statements

A SQL statement generally consists of SQL keywords, identifiers, operators, clauses, and values.

Example:

```sql
SELECT F_NAME, SALARY
FROM EMP
WHERE SALARY > 30000;
```

Explanation:

- `SELECT` specifies the columns to retrieve.
- `F_NAME` and `SALARY` are column names.
- `FROM` specifies the table.
- `EMP` is the table name.
- `WHERE` specifies a condition.
- `SALARY > 30000` is the condition used to filter records.
- The semicolon (`;`) terminates the statement.

The exact syntax depends on the SQL command being used.

## 5. SQL Command Categories

SQL commands are commonly grouped into five major categories:

1. DDL – Data Definition Language
2. DML – Data Manipulation Language
3. DQL – Data Query Language
4. DCL – Data Control Language
5. TCL – Transaction Control Language

Each category serves a different purpose.

### 5.1 DDL – Data Definition Language

DDL commands are used to define and modify database structures.

Common DDL commands in MySQL include:

- `CREATE`
- `ALTER`
- `DROP`
- `TRUNCATE`
- `RENAME TABLE`

### 5.2 DML – Data Manipulation Language

DML commands are used to insert, modify, and remove data stored in database tables.

Commonly studied MySQL statements include:

- `INSERT`
- `UPDATE`
- `DELETE`
- `REPLACE`

MySQL also supports important data-manipulation variations such as `INSERT IGNORE` and `INSERT ... ON DUPLICATE KEY UPDATE`.

### 5.3 DQL – Data Query Language

DQL is a commonly used teaching classification for commands that retrieve information from a database.

The primary statement is:

- `SELECT`

Some references classify `SELECT` under DML instead of treating DQL as a separate category. Both classifications will be discussed where relevant.

### 5.4 DCL – Data Control Language

DCL commands are used to manage database privileges and permissions.

Common commands include:

- `GRANT`
- `REVOKE`

### 5.5 TCL – Transaction Control Language

TCL commands and statements are used to control transactions.

Important MySQL transaction-control statements include:

- `START TRANSACTION`
- `BEGIN`
- `COMMIT`
- `ROLLBACK`
- `SAVEPOINT`
- `ROLLBACK TO SAVEPOINT`
- `RELEASE SAVEPOINT`
- `SET TRANSACTION`

## 6. SQL Commands and SQL Clauses Are Different

SQL commands and SQL clauses are related, but they are not the same.

A command or statement represents an instruction submitted to the database.

A clause is a component of a SQL statement that performs a particular role.

For example:

```sql
SELECT DEPT_ID, AVG(SALARY)
FROM EMP
WHERE SALARY > 20000
GROUP BY DEPT_ID
HAVING AVG(SALARY) > 30000
ORDER BY DEPT_ID;
```

In this statement:

- `SELECT` is the statement's main keyword.
- `FROM` identifies the source table.
- `WHERE` filters individual rows.
- `GROUP BY` groups rows.
- `HAVING` filters groups.
- `ORDER BY` sorts the result.

The clauses work together to complete the retrieval operation.

## 7. SQL Commands and Database Objects

SQL commands operate on database objects.

Examples of database objects include:

- Databases
- Tables
- Views
- Indexes
- Stored procedures
- Stored functions
- Triggers

For example, the `CREATE TABLE` statement creates a table, while the table itself is a database object.

The detailed lessons about database objects will be maintained separately. This section focuses on the SQL statements used to perform operations on them.

## 8. Important Points About MySQL SQL Commands

1. SQL keywords are generally case-insensitive in MySQL. For example, `SELECT`, `select`, and `Select` are treated as the same keyword.
2. Table and database name case sensitivity can depend on the operating system and MySQL configuration.
3. A semicolon (`;`) is commonly used to terminate SQL statements.
4. SQL statements must follow the syntax supported by the database system.
5. MySQL and Oracle SQL do not support exactly the same syntax and features.
6. Not every SQL statement can be undone using `ROLLBACK`.
7. Many MySQL DDL statements cause an implicit commit.
8. The effect of a statement can depend on storage engines, transaction settings, privileges, and MySQL version.

## 9. Summary

SQL commands provide the instructions required to communicate with a relational database.

They allow us to:

- Define database structures.
- Manipulate stored records.
- Retrieve information.
- Manage permissions.
- Control transactions.

Understanding the purpose and classification of SQL commands is an important foundation for learning MySQL and writing SQL statements correctly.
