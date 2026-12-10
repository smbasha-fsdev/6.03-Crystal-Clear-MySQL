# CREATE Command in MySQL

## 1. Introduction to CREATE

The `CREATE` command is a DDL statement in MySQL.

It is used to create new database objects and make them available in a database.

A database object is a named structure or resource stored and managed by the database server.

Examples include:

- Databases
- Tables
- Indexes
- Views
- Stored procedures
- Stored functions
- Triggers
- Events

MySQL provides a different CREATE syntax for each object type.

**Important:** CREATE is not one single statement with identical options for every object. Its syntax, clauses, privileges, and restrictions depend on the object being created.

## 2. General Syntax

There is no single complete syntax that applies to every CREATE statement.

The general pattern is:

```sql
CREATE object_type object_name
    [object-specific options];
```

Explanation:

- `CREATE` is the command used to create an object.
- `object_type` identifies the kind of object.
- `object_name` specifies the name of the object.
- `object-specific options` represent additional clauses required or permitted for that object.

For example, creating a database and creating a table require different syntax.

## 3. CREATE Statements Supported by MySQL

MySQL 8.4 documents several CREATE statements.

| CREATE statement | Purpose |
|---|---|
| CREATE DATABASE | Creates a database |
| CREATE SCHEMA | Creates a database; synonym for CREATE DATABASE in MySQL |
| CREATE TABLE | Creates a table |
| CREATE TEMPORARY TABLE | Creates a temporary table |
| CREATE INDEX | Creates an index |
| CREATE VIEW | Creates a view |
| CREATE PROCEDURE | Creates a stored procedure |
| CREATE FUNCTION | Creates a stored function |
| CREATE TRIGGER | Creates a trigger |
| CREATE EVENT | Creates a scheduled event |
| CREATE USER | Creates a database account |
| CREATE ROLE | Creates a role |
| CREATE SERVER | Creates a server definition for the FEDERATED storage engine |
| CREATE TABLESPACE | Creates a tablespace |
| CREATE LOGFILE GROUP | Creates a log file group |
| CREATE SPATIAL REFERENCE SYSTEM | Creates a spatial reference system |

Some statements are used in ordinary database development, while others are intended for administration or specialized storage and spatial features.

The detailed lessons for individual database objects and account management are maintained separately.

## 4. CREATE DATABASE

`CREATE DATABASE` creates a new database.

### 4.1 Basic Syntax

```sql
CREATE DATABASE database_name;
```

Explanation:

- `CREATE DATABASE` specifies that a database is being created.
- `database_name` represents the name of the new database.

### 4.2 CREATE DATABASE IF NOT EXISTS

```sql
CREATE DATABASE IF NOT EXISTS database_name;
```

`IF NOT EXISTS` prevents an error caused only by the database already existing.

Important:

- If the database does not exist, MySQL creates it.
- If the database already exists, MySQL does not create another one.
- It does not replace or reset the existing database.
- It does not verify that the existing database has the options you intended.

### 4.3 CREATE DATABASE with Character Set and Collation

```sql
CREATE DATABASE database_name
CHARACTER SET charset_name
COLLATE collation_name;
```

Explanation:

- `CHARACTER SET` specifies the default character set for the database.
- `COLLATE` specifies the default collation.

These defaults can influence the character set and collation inherited by objects created inside the database, unless those objects specify their own settings.

### 4.4 CREATE SCHEMA

MySQL supports `CREATE SCHEMA` as a synonym for `CREATE DATABASE`.

```sql
CREATE SCHEMA schema_name;
```

The following is also supported:

```sql
CREATE SCHEMA IF NOT EXISTS schema_name;
```

In MySQL, database and schema are treated as equivalent concepts in these statements.

**Important:** This equivalence is specific to MySQL usage. Other database systems may use the terms database and schema differently.

## 5. CREATE TABLE

`CREATE TABLE` creates a new table inside a database.

A table definition specifies its columns, data types, and permitted table-level definitions.

### 5.1 Basic Syntax

```sql
CREATE TABLE table_name (
    column1 datatype,
    column2 datatype,
    column3 datatype
);
```

Explanation:

- `CREATE TABLE` specifies that a table is being created.
- `table_name` represents the new table's name.
- `column1`, `column2`, and `column3` represent column names.
- `datatype` specifies the type of values each column can store.

### 5.2 CREATE TABLE IF NOT EXISTS

```sql
CREATE TABLE IF NOT EXISTS table_name (
    column1 datatype,
    column2 datatype
);
```

`IF NOT EXISTS` prevents an error if a table with that name already exists in the selected database.

Important:

- If the table does not exist, MySQL creates it.
- If the table already exists, MySQL does not create another table.
- It does not modify the existing table.
- It does not compare the existing table's columns with the requested definition.
- It does not guarantee that the existing table has the structure specified in the statement.

### 5.3 CREATE TABLE with Constraints

A table definition can include column-level and table-level constraints.

General syntax:

```sql
CREATE TABLE table_name (
    column1 datatype constraint,
    column2 datatype,
    CONSTRAINT constraint_name constraint_type (column2)
);
```

Constraints define rules that restrict the data permitted in a table.

Examples of MySQL constraints include:

- NOT NULL
- UNIQUE
- PRIMARY KEY
- FOREIGN KEY
- CHECK

The detailed explanation of each constraint, its syntax, and behavior belongs in the separate Constraints documentation.

### 5.4 CREATE TABLE with Table Options

MySQL supports table options that control characteristics of a table.

A simplified example of the syntax pattern is:

```sql
CREATE TABLE table_name (
    column1 datatype
)
ENGINE = InnoDB;
```

`ENGINE` specifies the storage engine used by the table.

Other table options can specify characteristics such as:

- Character set
- Collation
- Comment
- Row format
- Auto-increment starting value
- Tablespace-related options, where supported

The availability and behavior of options depend on the MySQL version and storage engine.

### 5.5 CREATE TABLE LIKE

`CREATE TABLE ... LIKE` creates an empty table using the structure of an existing table.

Syntax:

```sql
CREATE TABLE new_table
LIKE existing_table;
```

Important:

- The new table is created using the existing table's column definitions and indexes.
- The rows from the original table are not copied.
- It is useful when another table needs a similar structure without copying its data.

The exact details of which table attributes are copied are documented under CREATE TABLE.

### 5.6 CREATE TABLE AS SELECT

`CREATE TABLE ... AS SELECT` creates a table using the result of a SELECT statement.

General syntax:

```sql
CREATE TABLE new_table AS
SELECT column1, column2
FROM existing_table;
```

Explanation:

1. MySQL executes the SELECT query.
2. It uses the query result to determine the new table's columns and data.
3. The resulting rows are inserted into the new table.

Important:

- This operation creates a new table.
- It copies the selected query results into that table.
- It is not the same as `CREATE TABLE ... LIKE`.
- Indexes, constraints, and other table characteristics should not be assumed to be copied from the source table.
- The resulting column definitions depend on the SELECT expressions and MySQL's type derivation rules.

### 5.7 CREATE TEMPORARY TABLE

A temporary table is a table intended for temporary use within a database session.

Syntax:

```sql
CREATE TEMPORARY TABLE table_name (
    column1 datatype,
    column2 datatype
);
```

Important characteristics:

1. The table is visible only within the session that created it.
2. Other sessions cannot access that temporary table.
3. MySQL automatically removes it when the session ends.
4. It can also be explicitly removed using DROP TABLE.
5. A temporary table can have the same name as a permanent table in the same database.
6. When both exist with the same name in a session, the temporary table hides the permanent table for that session.

**Transaction note:** `CREATE TEMPORARY TABLE` does not cause an implicit commit, unlike ordinary `CREATE TABLE`. However, creating a temporary table is not itself rolled back by ROLLBACK.

## 6. CREATE INDEX

`CREATE INDEX` creates an index on one or more columns of an existing table.

General syntax:

```sql
CREATE INDEX index_name
ON table_name (column1);
```

For a multiple-column index:

```sql
CREATE INDEX index_name
ON table_name (column1, column2);
```

Explanation:

- `CREATE INDEX` specifies that an index is being created.
- `index_name` represents the index name.
- `ON` identifies the table on which the index is created.
- The parentheses contain the indexed column or columns.

Important:

- An index is created on an existing table.
- A single-column index uses one column.
- A multiple-column index uses more than one column.
- Indexes can help MySQL locate records efficiently, depending on the query and execution plan.
- Indexes also require storage and can add overhead to data modification operations.

**Important distinction:** `CREATE INDEX` and `CREATE TABLE` are separate statements. An index is not a table.

## 7. CREATE VIEW

`CREATE VIEW` creates a view based on a SELECT statement.

A view is a named database object that represents a stored query.

### 7.1 Basic Syntax

```sql
CREATE VIEW view_name AS
SELECT column1, column2
FROM table_name;
```

Explanation:

- `CREATE VIEW` specifies that a view is being created.
- `view_name` represents the new view's name.
- `AS` introduces the SELECT statement.
- The SELECT statement defines the query represented by the view.

### 7.2 CREATE OR REPLACE VIEW

MySQL supports `OR REPLACE` for CREATE VIEW.

Syntax:

```sql
CREATE OR REPLACE VIEW view_name AS
SELECT column1, column2
FROM table_name;
```

Behavior:

- If the view does not exist, MySQL creates it.
- If the view already exists, MySQL replaces its definition.

**Important:** `OR REPLACE` is not a universal option for every CREATE statement in MySQL. Do not assume that CREATE TABLE, CREATE DATABASE, or CREATE INDEX supports the same syntax.

## 8. CREATE PROCEDURE

`CREATE PROCEDURE` creates a stored procedure.

A stored procedure is a stored program containing SQL statements that can be invoked using CALL.

General syntax:

```sql
CREATE PROCEDURE procedure_name()
BEGIN
    SQL_statement;
END;
```

A procedure can also accept parameters.

MySQL supports these procedure parameter modes:

- IN
- OUT
- INOUT

General parameter syntax:

```sql
CREATE PROCEDURE procedure_name(
    IN parameter_name datatype
)
BEGIN
    SQL_statement;
END;
```

Important:

- A procedure is created as a stored database object.
- It can contain multiple SQL statements.
- It can accept input and output parameters.
- It is invoked using the CALL statement.
- Its exact behavior depends on the statements and logic inside its body.

The detailed stored procedure topic should cover its complete syntax, parameter handling, delimiter usage in client tools, and execution.

## 9. CREATE FUNCTION

`CREATE FUNCTION` creates a stored function.

A stored function returns a value and can be used in SQL expressions, subject to MySQL's restrictions.

General syntax:

```sql
CREATE FUNCTION function_name()
RETURNS datatype
BEGIN
    RETURN value;
END;
```

Explanation:

- `CREATE FUNCTION` specifies that a stored function is being created.
- `function_name` represents its name.
- `RETURNS` specifies the data type of the returned value.
- `RETURN` returns the function result.

A function can also accept parameters:

```sql
CREATE FUNCTION function_name(
    parameter_name datatype
)
RETURNS datatype
BEGIN
    RETURN value;
END;
```

Important:

- A stored function must declare a return type.
- It returns a value.
- It can accept input parameters.
- It is not invoked in the same way as a stored procedure.
- MySQL imposes restrictions on statements and operations that stored functions can perform.

## 10. CREATE TRIGGER

`CREATE TRIGGER` creates a trigger associated with a table.

A trigger is activated automatically when a specified table event occurs.

General syntax:

```sql
CREATE TRIGGER trigger_name
trigger_time trigger_event
ON table_name
FOR EACH ROW
trigger_body;
```

Trigger timing:

- BEFORE
- AFTER

Trigger events:

- INSERT
- UPDATE
- DELETE

Explanation:

- `trigger_name` specifies the trigger's name.
- `trigger_time` determines when it activates.
- `trigger_event` specifies the table operation that activates it.
- `ON table_name` identifies the associated table.
- `FOR EACH ROW` indicates row-level trigger execution.
- `trigger_body` contains the statements executed by the trigger.

Important:

- MySQL triggers are associated with tables.
- A trigger is activated by an INSERT, UPDATE, or DELETE event.
- MySQL does not support statement-level triggers.
- A trigger cannot be associated with a temporary table or a view.

## 11. CREATE EVENT

`CREATE EVENT` creates a scheduled event.

An event is a database object that allows MySQL to execute SQL statements according to a schedule.

General syntax:

```sql
CREATE EVENT event_name
ON SCHEDULE schedule_definition
DO
    SQL_statement;
```

An event schedule can be defined using:

- AT for a one-time execution.
- EVERY for recurring execution.

Simplified examples of schedule syntax:

```sql
ON SCHEDULE AT timestamp_value
```

```sql
ON SCHEDULE EVERY interval_value
```

Important:

- Events are managed by the MySQL Event Scheduler.
- The Event Scheduler must be enabled for scheduled events to execute.
- Creating an event does not mean it will necessarily execute immediately.
- The schedule, status, privileges, and event definition affect its execution.

## 12. CREATE USER and CREATE ROLE

MySQL also provides CREATE statements for account management.

These statements are important but are not ordinary table or data-definition operations.

### 12.1 CREATE USER

`CREATE USER` creates a MySQL account.

General syntax:

```sql
CREATE USER 'user_name'@'host_name'
IDENTIFIED BY 'password';
```

The account is identified by a username and host component.

Account creation and authentication options are covered in the MySQL account-management documentation.

### 12.2 CREATE ROLE

`CREATE ROLE` creates a role.

A role is a named collection of privileges that can be granted to users or other roles.

General syntax:

```sql
CREATE ROLE role_name;
```

Roles help administrators manage permissions more conveniently.

**Classification note:** Although CREATE USER and CREATE ROLE begin with the CREATE keyword, account and privilege management is generally taught separately from ordinary DDL. Their related GRANT and REVOKE operations belong in the DCL documentation.

## 13. Additional Specialized CREATE Statements

MySQL 8.4 also documents specialized CREATE statements.

| Statement | Purpose |
|---|---|
| CREATE SERVER | Defines a server connection for use with the FEDERATED storage engine |
| CREATE TABLESPACE | Creates a tablespace |
| CREATE LOGFILE GROUP | Creates a log file group |
| CREATE SPATIAL REFERENCE SYSTEM | Creates a spatial reference system |

These are specialized features and may depend on storage-engine support, configuration, privileges, and other restrictions.

They are not required for ordinary beginner-level table creation, but knowing that they exist gives a broader understanding of MySQL's CREATE statement family.

## 14. Important CREATE Clauses and Options

Different CREATE statements support different optional clauses.

| Clause or option | Meaning | Where it is used |
|---|---|---|
| IF NOT EXISTS | Avoids an error when the specified object already exists, where supported | Certain CREATE statements |
| OR REPLACE | Replaces an existing object definition, where supported | CREATE VIEW |
| TEMPORARY | Creates a temporary table | CREATE TABLE |
| LIKE | Uses the structure of an existing table | CREATE TABLE |
| AS SELECT | Uses a query result to create and populate a table | CREATE TABLE |
| CHARACTER SET | Specifies a character set | CREATE DATABASE and CREATE TABLE |
| COLLATE | Specifies a collation | CREATE DATABASE and CREATE TABLE |
| ENGINE | Specifies a storage engine | CREATE TABLE |
| DEFINER | Specifies the account associated with an object's security context, where supported | Certain stored objects |
| ALGORITHM | Specifies a view processing algorithm | CREATE VIEW |
| SQL SECURITY | Specifies a stored object's security context, where supported | Views and stored routines |

**Important:** This table is a reference to options used by particular CREATE statements. It does not mean that every option can be combined with every CREATE command.

## 15. IF NOT EXISTS vs OR REPLACE

These options are often confused.

| IF NOT EXISTS | OR REPLACE |
|---|---|
| Avoids an error if the specified object already exists | Replaces the existing object definition |
| Does not modify an existing object | Changes the existing object's definition |
| Does not mean the object is recreated | Performs replacement where supported |
| Supported only by particular CREATE statements | Supported only by particular CREATE statements |

### Example: IF NOT EXISTS

```sql
CREATE DATABASE IF NOT EXISTS database_name;
```

If the database already exists, MySQL does not create another one.

### Example: OR REPLACE

```sql
CREATE OR REPLACE VIEW view_name AS
SELECT column1
FROM table_name;
```

If the view already exists, MySQL replaces its definition.

Do not interchange these options.

## 16. Important Rules and Restrictions

### 16.1 Object Names Must Follow MySQL Naming Rules

Database object names must follow MySQL's identifier rules.

Certain words are reserved keywords. When a reserved keyword is used as an identifier, it may need to be enclosed in backticks.

Example:

```sql
CREATE TABLE `table` (
    id INT
);
```

Using meaningful names that do not conflict with reserved keywords is generally preferable.

### 16.2 The Required Database Must Be Selected or Qualified

A table can be created in the currently selected database:

```sql
CREATE TABLE table_name (
    id INT
);
```

Alternatively, the database can be specified explicitly:

```sql
CREATE TABLE database_name.table_name (
    id INT
);
```

The second form identifies the database directly.

### 16.3 Appropriate Privileges Are Required

The account executing a CREATE statement must have the necessary privileges.

Examples:

- CREATE privilege for database or table creation, as applicable.
- INDEX privilege for creating an index.
- CREATE VIEW privilege for creating a view.
- CREATE ROUTINE privilege for creating stored procedures and functions.
- TRIGGER privilege for creating a trigger.
- EVENT privilege for creating an event.

The exact privilege requirements depend on the statement and object.

### 16.4 CREATE Statements Have Different Transaction Behaviors

Many CREATE statements cause implicit commits.

However, there are important exceptions and distinctions.

For example:

- Ordinary `CREATE TABLE` causes an implicit commit.
- `CREATE TEMPORARY TABLE` does not cause an implicit commit.
- The creation of a temporary table is not itself undone by ROLLBACK.

Therefore, never assume that every CREATE statement has identical transaction behavior.

### 16.5 CREATE Does Not Always Mean the Object Is Immediately Usable

An object may be created successfully but still require additional configuration or conditions.

Examples:

- An event requires the Event Scheduler to be enabled for scheduled execution.
- A stored procedure may need to be called.
- A view depends on its underlying query and referenced objects.
- An account may need privileges before it can perform useful database operations.

## 17. Common Mistakes

### Mistake 1: Assuming IF NOT EXISTS updates an existing object

It does not update the existing object. It simply avoids an error when the object already exists, for statements that support the option.

### Mistake 2: Assuming every CREATE statement supports OR REPLACE

MySQL does not provide this option universally. Check the syntax for the specific object.

### Mistake 3: Confusing CREATE TABLE LIKE with CREATE TABLE AS SELECT

- LIKE creates a table using an existing table's structure without copying its rows.
- AS SELECT creates a table from a query result and copies the resulting rows.

### Mistake 4: Assuming CREATE INDEX creates a new table

CREATE INDEX creates an index on an existing table. It does not create a separate table.

### Mistake 5: Assuming a temporary table is visible to every user

A temporary table is visible only in the session that created it.

### Mistake 6: Assuming CREATE VIEW copies all source-table records into a new table

A view represents a stored query. It is not the same as creating a table with copied data.

### Mistake 7: Assuming all CREATE statements have the same privileges

Different objects require different privileges.

### Mistake 8: Assuming every CREATE statement can be rolled back

Many CREATE statements cause implicit commits. Temporary-table creation has different behavior and is not itself rolled back.

## 18. Interview Questions and Answers

**Q1. What is the CREATE command in MySQL?**

CREATE is a DDL statement used to create database objects.

**Q2. Name some objects that can be created using CREATE statements.**

Databases, tables, indexes, views, stored procedures, stored functions, triggers, and events.

**Q3. What is the difference between CREATE DATABASE and CREATE SCHEMA in MySQL?**

They are synonyms in MySQL and both create a database.

**Q4. What is IF NOT EXISTS?**

It prevents an error if the specified object already exists, for CREATE statements that support the option.

**Q5. Does IF NOT EXISTS modify an existing table?**

No. It does not modify or compare the existing table's definition.

**Q6. What is CREATE TABLE LIKE?**

It creates an empty table using the structure of an existing table.

**Q7. What is CREATE TABLE AS SELECT?**

It creates a table using the result of a SELECT query and inserts the resulting rows into it.

**Q8. What is the difference between CREATE TABLE LIKE and CREATE TABLE AS SELECT?**

LIKE copies the table structure without copying rows. AS SELECT creates a table using a query result and copies the resulting rows.

**Q9. What is a temporary table?**

A temporary table is a session-specific table that is automatically removed when the session ends.

**Q10. Can two sessions access the same temporary table?**

No. A temporary table is visible only to the session that created it.

**Q11. What happens when a temporary table and a permanent table have the same name?**

Within the session, the temporary table hides the permanent table with that name.

**Q12. What is CREATE INDEX?**

It creates an index on one or more columns of an existing table.

**Q13. What is CREATE VIEW?**

It creates a named database object based on a SELECT query.

**Q14. What is CREATE OR REPLACE VIEW?**

It creates a view if it does not exist or replaces the definition of an existing view.

**Q15. Does every CREATE statement support OR REPLACE?**

No. Support depends on the specific CREATE statement.

**Q16. What is CREATE PROCEDURE?**

It creates a stored procedure that can be invoked using CALL.

**Q17. What is CREATE FUNCTION?**

It creates a stored function that returns a value.

**Q18. What is CREATE TRIGGER?**

It creates a trigger associated with a table that activates when a specified INSERT, UPDATE, or DELETE event occurs.

**Q19. What is CREATE EVENT?**

It creates a scheduled database event that can execute SQL statements according to a defined schedule.

**Q20. Does CREATE TEMPORARY TABLE cause an implicit commit?**

No. CREATE TEMPORARY TABLE does not cause an implicit commit, but its creation is not undone by ROLLBACK.

**Q21. Does ordinary CREATE TABLE cause an implicit commit?**

Yes. Ordinary CREATE TABLE causes an implicit commit in MySQL.

**Q22. What is the difference between CREATE USER and CREATE ROLE?**

CREATE USER creates a database account. CREATE ROLE creates a named collection of privileges that can be assigned to accounts or other roles.

**Q23. Can a table be created without selecting a database first?**

Yes, if the database name is specified explicitly in the table name.

**Q24. Are CREATE statements used only for tables?**

No. MySQL supports CREATE statements for several database objects and administrative resources.

## 19. Summary

The CREATE command is used to create new database objects in MySQL.

Important CREATE statements include:

- CREATE DATABASE
- CREATE SCHEMA
- CREATE TABLE
- CREATE TEMPORARY TABLE
- CREATE INDEX
- CREATE VIEW
- CREATE PROCEDURE
- CREATE FUNCTION
- CREATE TRIGGER
- CREATE EVENT
- CREATE USER
- CREATE ROLE

Remember these important differences:

- `IF NOT EXISTS` prevents an error when an object already exists; it does not update that object.
- `OR REPLACE` replaces an existing definition where supported.
- `CREATE TABLE LIKE` creates an empty table using an existing table's structure.
- `CREATE TABLE AS SELECT` creates and populates a table from a query result.
- `CREATE TEMPORARY TABLE` creates a session-specific table.
- `CREATE INDEX` creates an index on an existing table.
- Different CREATE statements have different syntax, privileges, and transaction behavior.

Understanding these variations is essential before learning the ALTER, DROP, TRUNCATE, and RENAME commands.

## 20. Official MySQL Documentation

The following official MySQL 8.4 Reference Manual sections provide the authoritative syntax and behavior for CREATE statements.

1. [CREATE DATABASE Statement](https://dev.mysql.com/doc/refman/8.4/en/create-database.html)
2. [CREATE TABLE Statement](https://dev.mysql.com/doc/refman/8.4/en/create-table.html)
3. [CREATE INDEX Statement](https://dev.mysql.com/doc/refman/8.4/en/create-index.html)
4. [CREATE VIEW Statement](https://dev.mysql.com/doc/refman/8.4/en/create-view.html)
5. [CREATE PROCEDURE and CREATE FUNCTION Statements](https://dev.mysql.com/doc/refman/8.4/en/create-procedure.html)
6. [CREATE TRIGGER Statement](https://dev.mysql.com/doc/refman/8.4/en/create-trigger.html)
7. [CREATE EVENT Statement](https://dev.mysql.com/doc/refman/8.4/en/create-event.html)
8. [MySQL SQL Statements – Data Definition Statements](https://dev.mysql.com/doc/refman/8.4/en/sql-data-definition-statements.html)
