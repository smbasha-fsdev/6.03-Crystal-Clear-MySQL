# DDL – Data Definition Language in MySQL

## 1. Introduction to DDL

DDL stands for **Data Definition Language**.

DDL is a category of SQL statements primarily used to define, create, modify, and remove database structures.

A database contains different objects, such as:

- Databases
- Tables
- Views
- Indexes
- Stored procedures
- Stored functions
- Triggers
- Events

DDL statements are used to perform operations on these database objects.

For example:

- CREATE creates database objects.
- ALTER modifies the definitions of existing objects.
- DROP removes database objects.
- TRUNCATE removes all rows from a table while retaining its structure.
- RENAME TABLE changes the name of a table.

## 2. Why Do We Need DDL?

Before storing and managing information, we need database structures in which the information can be organized.

For example, a relational database needs tables with defined columns and data types.

DDL statements help us:

1. Create database structures.
2. Define columns and their data types.
3. Add or modify constraints.
4. Change existing object definitions.
5. Remove unwanted database objects.
6. Rename supported database objects.
7. Maintain the structure of a database.

Without database structures, we cannot organize relational data in the required way.

## 3. Common DDL Statements in MySQL

The following are important DDL statements commonly studied in MySQL.

| Statement | Purpose |
|---|---|
| CREATE | Creates database objects |
| ALTER | Modifies existing object definitions |
| DROP | Removes database objects |
| TRUNCATE | Removes all rows from a table while retaining its structure |
| RENAME TABLE | Changes the name of one or more tables |

These statements have different syntax and behavior. They should not be treated as interchangeable.

## 4. CREATE Statement

The CREATE statement is used to create database objects.

Depending on the object type, MySQL provides different CREATE statements.

Examples include:

- CREATE DATABASE
- CREATE TABLE
- CREATE INDEX
- CREATE VIEW
- CREATE PROCEDURE
- CREATE FUNCTION
- CREATE TRIGGER
- CREATE EVENT
- CREATE USER

### General Example

```sql
CREATE TABLE table_name (
    column1 datatype,
    column2 datatype
);
```

Explanation:

- `CREATE TABLE` specifies that a table is being created.
- `table_name` represents the table name.
- `column1` and `column2` represent column names.
- `datatype` specifies the data type of each column.

The exact CREATE syntax depends on the object being created.

## 5. ALTER Statement

The ALTER statement is used to modify the definition of an existing database object.

For example, ALTER TABLE can be used to:

- Add columns.
- Modify column definitions.
- Rename columns.
- Drop columns.
- Add constraints.
- Drop constraints.
- Rename a table.
- Modify table characteristics.

### General Example

```sql
ALTER TABLE table_name
