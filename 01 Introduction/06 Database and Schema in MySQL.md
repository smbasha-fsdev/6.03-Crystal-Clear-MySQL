# Database and Schema in MySQL

## 1. What is a Database?

A **Database** is an organized collection of related data that is stored and managed electronically.

In MySQL, a database contains database objects such as:

- Tables
- Views
- Indexes
- Stored Procedures
- Stored Functions
- Triggers
- Events

**Example:**

A company database may contain employee, department, salary, and attendance information.

## 2. What is a Schema?

A **Schema** is a logical container used to organize database objects.

In MySQL, the terms **Database** and **Schema** are generally used interchangeably.

For example, the following statements have the same effect:

```sql
CREATE DATABASE company;
```

```sql
CREATE SCHEMA company;
```

Both statements create a database named `company`.

**Important:** This behavior is specific to MySQL. In some other database systems, such as Oracle Database, a schema has a different meaning.

## 3. How to Create a Database?

The `CREATE DATABASE` statement is used to create a new database in MySQL.

**Syntax:**

```sql
CREATE DATABASE database_name;
```

**Example:**

```sql
CREATE DATABASE company;
```

**Explanation:**

- `CREATE DATABASE` is the command used to create a database.
- `company` is the name of the database being created.

## 4. How to Display All Databases?

The `SHOW DATABASES` statement displays the databases available on the connected MySQL Server, subject to the user's privileges.

**Syntax:**

```sql
SHOW DATABASES;
```

## 5. How to Select a Database?

The `USE` statement selects a database as the current database.

**Syntax:**

```sql
USE database_name;
```

**Example:**

```sql
USE company;
```

**Explanation:**

After executing this statement, subsequent SQL statements that do not specify another database will use `company` as the current database.

## 6. How to Check the Currently Selected Database?

The `DATABASE()` function returns the name of the currently selected database.

**Query:**

```sql
SELECT DATABASE();
```

**Example Output:**

```text
+------------+
| DATABASE() |
+------------+
| company    |
+------------+
```

The output assumes that `company` is the currently selected database.

If no database is selected, the function returns `NULL`.

## 7. How to Create a Database Only If It Does Not Exist?

The `IF NOT EXISTS` option prevents an error if a database with the specified name already exists.

**Syntax:**

```sql
CREATE DATABASE IF NOT EXISTS database_name;
```

**Example:**

```sql
CREATE DATABASE IF NOT EXISTS company;
```

If the database already exists, MySQL does not create another database with the same name.

## 8. How to Display Tables in a Database?

The `SHOW TABLES` statement displays the tables in the currently selected database.

**Syntax:**

```sql
SHOW TABLES;
```

**Example:**

```sql
USE company;

SHOW TABLES;
```

The result displays the tables available in the `company` database, subject to the user's privileges.

## 9. How to Display the Structure of a Database Object?

The `DESCRIBE` or `DESC` statement displays the structure of a table.

**Syntax:**

```sql
DESCRIBE table_name;
```

**Example:**

```sql
DESCRIBE EMP;
```

It displays information such as:

- Column names
- Data types
- Whether NULL values are allowed
- Key information
- Default values
- Additional attributes

## 10. How to Drop a Database?

The `DROP DATABASE` statement permanently removes a database and its objects.

**Syntax:**

```sql
DROP DATABASE database_name;
```

**Example:**

```sql
DROP DATABASE company;
```

**Important:** This operation deletes the database and its contents. Use it carefully.

## 11. How to Drop a Database Only If It Exists?

The `IF EXISTS` option prevents an error if the specified database does not exist.

**Syntax:**

```sql
DROP DATABASE IF EXISTS database_name;
```

**Example:**

```sql
DROP DATABASE IF EXISTS company;
```

If the database exists, MySQL drops it. Otherwise, it does not perform the deletion.

## 12. Difference Between CREATE DATABASE and CREATE SCHEMA

| CREATE DATABASE | CREATE SCHEMA |
|---|---|
| Creates a database in MySQL. | Also creates a database in MySQL. |
| Uses the `CREATE DATABASE` statement. | Uses the `CREATE SCHEMA` statement. |
| Both statements have the same meaning in MySQL. | Both statements have the same meaning in MySQL. |

## 13. Important Notes

1. Database names should be meaningful and easy to understand.
2. A database can contain multiple tables and other database objects.
3. Use `USE` to select a database before working with its objects.
4. `DATABASE()` displays the currently selected database.
5. `SHOW DATABASES` displays databases visible to the connected user.
6. In MySQL, `DATABASE` and `SCHEMA` are generally synonymous.
7. `DROP DATABASE` permanently removes the database and its contents.

## 14. Interview Questions

**Q1. What is a database?**

A database is an organized collection of related data stored and managed electronically.

**Q2. What is a schema in MySQL?**

In MySQL, a schema is generally synonymous with a database. It is a logical container for database objects.

**Q3. What is the difference between DATABASE and SCHEMA in MySQL?**

There is no functional difference between `CREATE DATABASE` and `CREATE SCHEMA` in MySQL. Both create a database.

**Q4. Which command is used to create a database?**

```sql
CREATE DATABASE company;
```

**Q5. Which command is used to select a database?**

```sql
USE company;
```

**Q6. How do you find the currently selected database?**

```sql
SELECT DATABASE();
```

**Q7. How do you display all databases?**

```sql
SHOW DATABASES;
```

**Q8. Which command is used to delete a database?**

```sql
DROP DATABASE company;
```

**Q9. Can we create a database if it does not already exist?**

Yes. We can use:

```sql
CREATE DATABASE IF NOT EXISTS company;
```

**Q10. Can we drop a database only when it exists?**

Yes. We can use:

```sql
DROP DATABASE IF EXISTS company;
```
