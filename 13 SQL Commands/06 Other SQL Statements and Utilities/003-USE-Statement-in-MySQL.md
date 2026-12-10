# USE Statement in MySQL

## 1. Introduction

The `USE` statement is used to select a database as the current database for the MySQL session.

After selecting a database, we can refer to its tables and other objects without writing the database name before every object name.

For example, after selecting a database, we can execute:

```sql
SELECT *
FROM EMP;
```

Instead of specifying the database name in the query:

```sql
SELECT *
FROM database_name.EMP;
```

## 2. Purpose of USE Statement

The main purposes are:

- To select the database in which we want to work.
- To make a database the current database for the session.
- To avoid repeatedly qualifying table names with the database name.
- To make it easier to execute queries on tables in the selected database.

## 3. Syntax

```sql
USE database_name;
```

**Explanation:**

- `USE` is the keyword that selects a database.
- `database_name` is the name of the database we want to select.
- The semicolon terminates the statement.

## 4. Example

Suppose the database name is `company_db`.

```sql
USE company_db;
```

**Output:**

```text
Database changed
```

After successful execution, `company_db` becomes the current database for that session.

The database must exist, and the current account must have permission to access it.

## 5. Executing Queries After USE

After selecting a database, we can access its tables directly.

**Example:**

```sql
USE company_db;

SELECT *
FROM EMP;
```

**Explanation:**

1. `USE company_db` selects the database.
2. `SELECT * FROM EMP` retrieves records from the `EMP` table in the selected database.

We do not need to write `company_db.EMP` because the database is already selected.

## 6. Using a Fully Qualified Table Name

We can also access a table by specifying its database name explicitly.

**Syntax:**

```sql
SELECT *
FROM database_name.table_name;
```

**Example:**

```sql
SELECT *
FROM company_db.EMP;
```

This accesses the `EMP` table from `company_db`, even if another database is currently selected.

**Important:** A fully qualified table name does not change the current database.

## 7. Checking the Currently Selected Database

We can use the `DATABASE()` function to identify the current database.

**Syntax:**

```sql
SELECT DATABASE();
```

**Example:**

```sql
USE company_db;

SELECT DATABASE();
```

**Output:**

```text
company_db
```

If no database has been selected, `DATABASE()` returns `NULL`.

## 8. Switching Between Databases

We can change the current database whenever required.

**Example:**

```sql
USE database_one;

SELECT DATABASE();

USE database_two;

SELECT DATABASE();
```

**Explanation:**

1. The first `USE` statement selects `database_one`.
2. `SELECT DATABASE()` displays the currently selected database.
3. The second `USE` statement switches the current database to `database_two`.
4. The final `SELECT DATABASE()` displays the new current database.

Each successful `USE` statement changes the current database for that session.

## 9. Important MySQL Notes

- `USE` selects a database; it does not create a database.
- The specified database must already exist.
- The current account must have permission to access the database.
- The selected database applies to the current MySQL session.
- Different MySQL sessions can select different current databases.
- Selecting a database does not modify its tables or records.
- We can access objects in another database by using fully qualified names.
- `USE` does not change the current database permanently for every user or session.

## 10. Common Mistakes

**Mistake 1: Using a database that does not exist**

```sql
USE unknown_database;
```

If the database does not exist, MySQL returns an error.

**Mistake 2: Confusing USE with CREATE DATABASE**

- `CREATE DATABASE` creates a database.
- `USE` selects an existing database.

**Mistake 3: Assuming USE selects a table**

`USE` selects a database, not an individual table.

**Mistake 4: Assuming USE changes the database for all users**

The selected database is maintained separately for each session.

## 11. Interview Questions and Answers

**Q1. What is the USE statement in MySQL?**

The `USE` statement selects a database as the current database for the MySQL session.

**Q2. What is the syntax of USE?**

```sql
USE database_name;
```

**Q3. Does USE create a database?**

No. It only selects an existing database.

**Q4. How can we check the currently selected database?**

```sql
SELECT DATABASE();
```

**Q5. What does DATABASE() return if no database is selected?**

It returns `NULL`.

**Q6. Can we switch from one database to another?**

Yes. We can execute another `USE` statement to select a different database.

**Q7. Can we access a table without selecting its database?**

Yes. We can use a fully qualified table name.

```sql
SELECT *
FROM database_name.table_name;
```

**Q8. Does USE affect all MySQL users?**

No. It changes the current database only for the session in which it is executed.
