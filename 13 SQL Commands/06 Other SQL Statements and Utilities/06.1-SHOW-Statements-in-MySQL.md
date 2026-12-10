# SHOW Statements in MySQL

## 1. Introduction

`SHOW` statements are used to display information about databases, tables, columns, indexes, users, server settings, and other MySQL objects or system information.

They help us inspect the database and understand its structure without directly modifying database data.

**Examples:**

- Display available databases.
- Display tables in the selected database.
- Display columns of a table.
- Display the SQL statement used to create a table.
- Display indexes defined on a table.
- Display user privileges.

## 2. Purpose of SHOW Statements

The main purposes are:

- To view available databases.
- To list tables in a database.
- To inspect table columns and their definitions.
- To view the creation statement of a database object.
- To inspect indexes.
- To view user privileges.
- To inspect MySQL server settings and status information.

## 3. SHOW DATABASES

Displays the databases available on the MySQL server that the current user is permitted to see.

**Syntax:**

```sql
SHOW DATABASES;
```

**Explanation:**

- `SHOW` requests information from MySQL.
- `DATABASES` specifies that database names should be displayed.

**Example:**

```sql
SHOW DATABASES;
```

**Output:**

The result contains a list of database names visible to the current account.

## 4. SHOW TABLES

Displays the tables and views in the currently selected database.

**Syntax:**

```sql
SHOW TABLES;
```

**Example:**

```sql
USE your_database_name;

SHOW TABLES;
```

Replace `your_database_name` with the actual database name.

**Explanation:**

- `USE` selects the database.
- `SHOW TABLES` displays the tables and views available in that database.

### SHOW FULL TABLES

Displays table names along with their object type.

**Syntax:**

```sql
SHOW FULL TABLES;
```

The result includes a `Table_type` column that identifies objects as `BASE TABLE` or `VIEW`.

## 5. SHOW COLUMNS

Displays the columns and their properties for a specified table.

**Syntax:**

```sql
SHOW COLUMNS FROM table_name;
```

**Example using the existing EMP table:**

```sql
SHOW COLUMNS FROM EMP;
```

**Explanation:**

This displays information such as:

| Column | Meaning |
|---|---|
| Field | Column name |
| Type | Data type |
| Null | Whether NULL values are permitted |
| Key | Key information |
| Default | Default value |
| Extra | Additional column information |

### SHOW FULL COLUMNS

Displays additional information about table columns, such as collation, privileges, and comments.

**Syntax:**

```sql
SHOW FULL COLUMNS FROM table_name;
```

**Example:**

```sql
SHOW FULL COLUMNS FROM EMP;
```

## 6. SHOW CREATE TABLE

Displays the SQL statement used to create a table.

**Syntax:**

```sql
SHOW CREATE TABLE table_name;
```

**Example:**

```sql
SHOW CREATE TABLE EMP;
```

**Explanation:**

The result contains the `CREATE TABLE` statement, including information such as:

- Column definitions.
- Data types.
- Primary key definitions.
- Constraints.
- Index definitions.
- Table options.

The exact output depends on the table definition and MySQL configuration.

## 7. SHOW INDEX

Displays information about indexes defined on a table.

**Syntax:**

```sql
SHOW INDEX FROM table_name;
```

**Example:**

```sql
SHOW INDEX FROM EMP;
```

The output includes information such as:

| Column | Meaning |
|---|---|
| Table | Table name |
| Non_unique | Whether duplicate index values are permitted |
| Key_name | Index name |
| Seq_in_index | Position of the column within the index |
| Column_name | Indexed column |
| Index_type | Index type |

If a table has no indexes, the result may contain no rows.

## 8. SHOW GRANTS

Displays the privileges assigned to a MySQL account.

**Syntax:**

```sql
SHOW GRANTS;
```

To display privileges for a specified account:

```sql
SHOW GRANTS FOR 'user_name'@'host_name';
```

**Example:**

```sql
SHOW GRANTS FOR CURRENT_USER();
```

**Explanation:**

- `SHOW GRANTS` displays the privileges of the current account.
- `SHOW GRANTS FOR` allows us to inspect the privileges of another specified account, provided we have the necessary permission.

This statement is useful when checking database access permissions.

## 9. SHOW VARIABLES

Displays MySQL system variables.

System variables control different aspects of MySQL server behavior.

**Syntax:**

```sql
SHOW VARIABLES;
```

To display a particular variable:

```sql
SHOW VARIABLES LIKE 'variable_name';
```

**Example:**

```sql
SHOW VARIABLES LIKE 'autocommit';
```

This displays the current value of the `autocommit` system variable.

## 10. SHOW STATUS

Displays MySQL server status variables.

Status variables provide information about server activity and performance.

**Syntax:**

```sql
SHOW STATUS;
```

To display a particular status variable:

```sql
SHOW STATUS LIKE 'variable_name';
```

**Example:**

```sql
SHOW STATUS LIKE 'Threads_connected';
```

This displays the current value of the `Threads_connected` status variable.

## 11. SHOW WARNINGS

Displays warning and error messages generated by recently executed statements in the current session.

**Syntax:**

```sql
SHOW WARNINGS;
```

**Example:**

```sql
SHOW WARNINGS;
```

The output can include:

- Level: Message severity, such as Note, Warning, or Error.
- Code: MySQL error or warning code.
- Message: Description of the message.

**Important:** Run `SHOW WARNINGS` immediately after the statement whose messages you want to inspect. A subsequent statement can replace the diagnostic information.

## 12. SHOW ERRORS

Displays error messages generated by recently executed statements in the current session.

**Syntax:**

```sql
SHOW ERRORS;
```

**Example:**

```sql
SHOW ERRORS;
```

The output contains information such as the error level, error code, and error message.

## 13. SHOW TABLE STATUS

Displays status information about tables in the selected database.

**Syntax:**

```sql
SHOW TABLE STATUS;
```

To inspect a particular table:

```sql
SHOW TABLE STATUS LIKE 'EMP';
```

The result can include information such as:

- Engine
- Rows
- Data_length
- Index_length
- Create_time
- Update_time

Some values are estimates or may not be available for every storage engine.

## 14. Common SHOW Statement Variations

| Statement | Purpose |
|---|---|
| `SHOW DATABASES;` | Lists available databases. |
| `SHOW TABLES;` | Lists tables and views in the selected database. |
| `SHOW FULL TABLES;` | Lists tables and views with their object types. |
| `SHOW COLUMNS FROM EMP;` | Displays columns of the EMP table. |
| `SHOW FULL COLUMNS FROM EMP;` | Displays detailed column information. |
| `SHOW CREATE TABLE EMP;` | Displays the table creation statement. |
| `SHOW INDEX FROM EMP;` | Displays indexes defined on EMP. |
| `SHOW GRANTS;` | Displays current account privileges. |
| `SHOW VARIABLES;` | Displays system variables. |
| `SHOW STATUS;` | Displays server status variables. |
| `SHOW WARNINGS;` | Displays recent warnings and notes. |
| `SHOW ERRORS;` | Displays recent errors. |
| `SHOW TABLE STATUS;` | Displays table status information. |

## 15. Important MySQL Notes

- `SHOW` statements are used to inspect database and server information.
- They do not directly modify table records.
- The information displayed depends on the current account's privileges.
- `SHOW TABLES` displays objects in the currently selected database.
- `SHOW COLUMNS` and `DESCRIBE` can both be used to inspect table columns.
- `SHOW CREATE TABLE` displays the table definition.
- `SHOW INDEX` displays index information.
- `SHOW VARIABLES` displays system configuration values.
- `SHOW STATUS` displays server activity information.
- `SHOW WARNINGS` and `SHOW ERRORS` are useful for diagnosing statement execution messages.

## 16. Common Mistakes

**Mistake 1: Executing SHOW TABLES without selecting a database**

If no database is selected, MySQL cannot determine which database's tables should be displayed.

Use:

```sql
USE your_database_name;

SHOW TABLES;
```

**Mistake 2: Confusing SHOW COLUMNS with SHOW TABLES**

- `SHOW TABLES` displays table and view names.
- `SHOW COLUMNS` displays the columns of a particular table.

**Mistake 3: Confusing SHOW CREATE TABLE with CREATE TABLE**

- `CREATE TABLE` creates a new table.
- `SHOW CREATE TABLE` displays the SQL definition of an existing table.

**Mistake 4: Assuming SHOW GRANTS creates privileges**

`SHOW GRANTS` only displays privileges. It does not grant or modify permissions.

## 17. Interview Questions and Answers

**Q1. What are SHOW statements in MySQL?**

SHOW statements are used to display information about databases, tables, columns, indexes, privileges, and server settings.

**Q2. Which statement displays all available databases?**

```sql
SHOW DATABASES;
```

**Q3. Which statement displays tables in the selected database?**

```sql
SHOW TABLES;
```

**Q4. How can we display the columns of a table?**

```sql
SHOW COLUMNS FROM EMP;
```

**Q5. What is the purpose of SHOW CREATE TABLE?**

It displays the SQL statement used to create an existing table.

**Q6. How can we display indexes of a table?**

```sql
SHOW INDEX FROM EMP;
```

**Q7. What is the purpose of SHOW GRANTS?**

It displays the privileges assigned to a MySQL account.

**Q8. What is the difference between SHOW VARIABLES and SHOW STATUS?**

`SHOW VARIABLES` displays system configuration variables, whereas `SHOW STATUS` displays server status information.

**Q9. Which statement displays warnings generated by a query?**

```sql
SHOW WARNINGS;
```

**Q10. Which statement displays errors generated by a query?**

```sql
SHOW ERRORS;
```

**Q11. Does SHOW CREATE TABLE create a table?**

No. It only displays the creation statement of an existing table.

**Q12. Do SHOW statements modify table records?**

No. SHOW statements are used to retrieve database or server information and do not directly modify table records.
