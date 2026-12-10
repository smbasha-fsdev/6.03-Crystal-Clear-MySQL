# DROP Command in MySQL

## 1. Introduction to DROP

`DROP` is a DDL statement in MySQL used to remove existing database objects.

When an object is dropped, that object is removed from the database.

Depending on the object, DROP can remove:

- Database structures.
- Tables and their stored records.
- Views.
- Indexes.
- Stored procedures and functions.
- Triggers.
- Scheduled events.
- Database accounts and roles.
- Other specialized database objects.

**Important:** DROP does not have one identical syntax for every object. Each DROP statement has its own syntax, supported options, privileges, and restrictions.

## 2. General Syntax

The general pattern is:

```sql
DROP object_type object_name;
```

For example:

```sql
DROP TABLE table_name;
```

Explanation:

- `DROP` specifies the removal operation.
- `object_type` identifies the type of object.
- `object_name` identifies the object to remove.

The exact syntax depends on the object type.

## 3. DROP Statements Supported by MySQL

MySQL 8.4 provides DROP statements for several database objects and resources.

| DROP statement | Purpose |
|---|---|
| DROP DATABASE | Removes a database |
| DROP SCHEMA | Synonym for DROP DATABASE |
| DROP TABLE | Removes one or more tables |
| DROP TEMPORARY TABLE | Removes one or more temporary tables |
| DROP VIEW | Removes one or more views |
| DROP INDEX | Removes an index |
| DROP PROCEDURE | Removes a stored procedure |
| DROP FUNCTION | Removes a stored function |
| DROP TRIGGER | Removes a trigger |
| DROP EVENT | Removes a scheduled event |
| DROP USER | Removes one or more database accounts |
| DROP ROLE | Removes one or more roles |
| DROP SERVER | Removes a server definition |
| DROP TABLESPACE | Removes a tablespace |
| DROP LOGFILE GROUP | Removes a log file group |
| DROP SPATIAL REFERENCE SYSTEM | Removes a spatial reference system |
| DROP RESOURCE GROUP | Removes a resource group |
| DROP PLUGIN | Removes a plugin |

Some statements are used in ordinary database development, while others are intended for database administration or specialized features.

## 4. DROP DATABASE

`DROP DATABASE` removes an existing database.

### 4.1 Basic Syntax

```sql
DROP DATABASE database_name;
```

Explanation:

- `DROP DATABASE` specifies that a database is being removed.
- `database_name` identifies the database.

### 4.2 DROP DATABASE IF EXISTS

```sql
DROP DATABASE IF EXISTS database_name;
```

`IF EXISTS` prevents an error if the specified database does not exist.

Behavior:

- If the database exists, MySQL removes it.
- If the database does not exist, MySQL does not perform the removal and produces a warning instead of an error.

### 4.3 DROP SCHEMA

MySQL supports `DROP SCHEMA` as a synonym for `DROP DATABASE`.

```sql
DROP SCHEMA schema_name;
```

It also supports:

```sql
DROP SCHEMA IF EXISTS schema_name;
```

In MySQL, database and schema are equivalent concepts for these statements.

### 4.4 Important Consequences

When a database is dropped:

1. The database is removed.
2. Its tables are removed.
3. Its views and other contained objects are removed.
4. The database's stored data is deleted.
5. The database is no longer available under that name.

**Warning:** DROP DATABASE is a destructive operation. Do not execute it on an important database unless its removal is intentional and the necessary backup or recovery arrangements are available.

## 5. DROP TABLE

`DROP TABLE` removes an existing table.

### 5.1 Basic Syntax

```sql
DROP TABLE table_name;
```

This removes the specified table object.

Consequences:

- The table definition is removed.
- All records stored in the table are removed.
- The table's indexes are removed with the table.
- The table is no longer available under that name.

### 5.2 DROP TABLE IF EXISTS

```sql
DROP TABLE IF EXISTS table_name;
```

`IF EXISTS` prevents an error if the specified table does not exist.

If the table exists, MySQL removes it. If it does not exist, MySQL produces a warning instead of an error.

### 5.3 Dropping Multiple Tables

MySQL supports dropping multiple tables in one statement.

```sql
DROP TABLE table1, table2, table3;
```

The table names are separated by commas.

The statement attempts to remove all specified tables.

### 5.4 Dropping Multiple Tables with IF EXISTS

```sql
DROP TABLE IF EXISTS table1, table2, table3;
```

This allows the statement to handle specified tables that do not exist without producing the usual missing-table error.

### 5.5 RESTRICT and CASCADE

The DROP TABLE syntax also accepts:

```sql
DROP TABLE table_name RESTRICT;
```

```sql
DROP TABLE table_name CASCADE;
```

In MySQL, RESTRICT and CASCADE are parsed but ignored for DROP TABLE. They do not provide the dependency-handling behavior that these keywords may have in other database systems.

**Important:** Do not assume that CASCADE automatically removes every dependent object in MySQL.

## 6. DROP TEMPORARY TABLE

`DROP TEMPORARY TABLE` removes temporary tables.

### 6.1 Syntax

```sql
DROP TEMPORARY TABLE table_name;
```

### 6.2 With IF EXISTS

```sql
DROP TEMPORARY TABLE IF EXISTS table_name;
```

### 6.3 Multiple Temporary Tables

```sql
DROP TEMPORARY TABLE IF EXISTS table1, table2;
```

Important characteristics:

1. It removes temporary tables belonging to the current session.
2. It does not remove permanent tables.
3. It does not cause an implicit commit.
4. The removal of a temporary table cannot itself be undone using ROLLBACK.

**Important distinction:** When TEMPORARY is specified, MySQL drops only temporary tables. If a permanent table has the same name, that permanent table is not removed by this statement.

## 7. DROP VIEW

`DROP VIEW` removes an existing view.

A view is a named database object based on a SELECT statement.

### 7.1 Basic Syntax

```sql
DROP VIEW view_name;
```

### 7.2 DROP VIEW IF EXISTS

```sql
DROP VIEW IF EXISTS view_name;
```

### 7.3 Dropping Multiple Views

```sql
DROP VIEW view1, view2, view3;
```

### 7.4 Multiple Views with IF EXISTS

```sql
DROP VIEW IF EXISTS view1, view2, view3;
```

Important:

- DROP VIEW removes the view definition.
- It does not remove the underlying base tables.
- It does not delete the original records stored in those base tables.
- A view that is referenced by another view or database object may have dependencies that need attention.

### 7.5 RESTRICT and CASCADE

The syntax accepts RESTRICT and CASCADE options.

However, MySQL parses and ignores these options for DROP VIEW.

Do not assume that CASCADE automatically removes dependent views or other objects.

## 8. DROP INDEX

`DROP INDEX` removes an existing index from a table.

### 8.1 Syntax

```sql
DROP INDEX index_name
ON table_name;
```

Explanation:

- `DROP INDEX` identifies the index-removal operation.
- `index_name` specifies the index to remove.
- `ON` identifies the table containing the index.

### 8.2 DROP INDEX IF EXISTS

MySQL 8.4 supports the IF EXISTS option:

```sql
DROP INDEX IF EXISTS index_name
ON table_name;
```

If the specified index does not exist, MySQL avoids the missing-index error and produces a warning.

### 8.3 Algorithm and Lock Options

DROP INDEX supports online DDL algorithm and locking options where permitted.

Example syntax:

```sql
DROP INDEX index_name
ON table_name
ALGORITHM = algorithm_name
LOCK = lock_option;
```

Supported algorithm and lock choices depend on the storage engine and operation.

Important:

- DROP INDEX removes the index, not the table.
- The table's stored records remain.
- Removing an index can affect query performance.
- A PRIMARY KEY cannot be removed using DROP INDEX; use ALTER TABLE with DROP PRIMARY KEY.
- An index required by a foreign-key constraint cannot simply be removed while that dependency remains.

## 9. DROP PROCEDURE

`DROP PROCEDURE` removes an existing stored procedure.

### 9.1 Syntax

```sql
DROP PROCEDURE procedure_name;
```

### 9.2 With IF EXISTS

```sql
DROP PROCEDURE IF EXISTS procedure_name;
```

Important:

- The stored procedure definition is removed.
- The procedure can no longer be invoked after removal.
- Removing a procedure does not remove the tables used by its SQL statements.
- Applications or other database objects that depend on it may need changes.

## 10. DROP FUNCTION

`DROP FUNCTION` removes an existing stored function.

### 10.1 Syntax

```sql
DROP FUNCTION function_name;
```

### 10.2 With IF EXISTS

```sql
DROP FUNCTION IF EXISTS function_name;
```

Important:

- The stored function definition is removed.
- It can no longer be called after removal.
- Tables referenced inside the function are not removed.
- Queries or stored programs depending on the function may stop working.

**Important distinction:** MySQL also supports loadable functions, which are installed through a different mechanism. Do not confuse dropping a stored function with removing a loadable function.

## 11. DROP TRIGGER

`DROP TRIGGER` removes an existing trigger.

A trigger is associated with a table and activates when a specified table event occurs.

### 11.1 Syntax

```sql
DROP TRIGGER trigger_name;
```

### 11.2 With IF EXISTS

```sql
DROP TRIGGER IF EXISTS trigger_name;
```

A trigger can also be qualified with its database name:

```sql
DROP TRIGGER database_name.trigger_name;
```

Important:

- The trigger definition is removed.
- The associated table remains.
- The table's records remain.
- The trigger will no longer execute automatically.

## 12. DROP EVENT

`DROP EVENT` removes a scheduled event.

### 12.1 Syntax

```sql
DROP EVENT event_name;
```

### 12.2 With IF EXISTS

```sql
DROP EVENT IF EXISTS event_name;
```

Important:

- The event definition is removed.
- Its scheduled execution is stopped because the event no longer exists.
- The tables and other objects used by its event body are not automatically removed.

## 13. DROP USER

`DROP USER` removes one or more MySQL accounts.

### 13.1 Basic Syntax

```sql
DROP USER 'user_name'@'host_name';
```

MySQL identifies an account using both the username and host component.

### 13.2 DROP USER IF EXISTS

```sql
DROP USER IF EXISTS 'user_name'@'host_name';
```

This avoids an error when the specified account does not exist.

### 13.3 Dropping Multiple Users

```sql
DROP USER
'user1'@'localhost',
'user2'@'localhost';
```

Multiple account names can be specified in one statement.

Important:

- DROP USER removes the specified accounts.
- It also removes the privileges associated with those accounts.
- It does not automatically drop database tables owned or used by those accounts.
- Account removal is different from removing a role.
- Existing connections and account-related operational considerations should be checked when performing administration.

**Security note:** Carefully verify the username and host component before removing an account.

## 14. DROP ROLE

`DROP ROLE` removes one or more roles.

A role is a named collection of privileges that can be assigned to users or other roles.

### 14.1 Syntax

```sql
DROP ROLE role_name;
```

### 14.2 With IF EXISTS

```sql
DROP ROLE IF EXISTS role_name;
```

### 14.3 Multiple Roles

```sql
DROP ROLE role1, role2, role3;
```

Important:

- The specified roles are removed.
- Their role definitions and associated privilege assignments are removed.
- Removing a role is not the same as removing a database account.
- Users who were assigned the role no longer have that role available.

## 15. DROP SERVER

`DROP SERVER` removes a server definition created using CREATE SERVER.

### Syntax

```sql
DROP SERVER server_name;
```

### With IF EXISTS

```sql
DROP SERVER IF EXISTS server_name;
```

A server definition stores connection-related information used by supported features, such as the FEDERATED storage engine.

Dropping the server definition does not mean that the remote database server itself is deleted.

## 16. DROP TABLESPACE

`DROP TABLESPACE` removes a tablespace.

### General Syntax

```sql
DROP TABLESPACE tablespace_name
ENGINE = engine_name;
```

The ENGINE clause identifies the storage engine associated with the tablespace.

Important:

- Tablespaces are specialized storage-management objects.
- A tablespace generally cannot be dropped while it contains objects or has dependencies that prevent removal.
- Exact restrictions depend on the storage engine.
- This statement is not used to remove ordinary database tables.

## 17. DROP LOGFILE GROUP

`DROP LOGFILE GROUP` removes a log file group.

### Syntax

```sql
DROP LOGFILE GROUP logfile_group_name
ENGINE = engine_name;
```

This is a specialized statement associated with storage-engine management.

It is not commonly needed in ordinary SQL development.

## 18. DROP SPATIAL REFERENCE SYSTEM

`DROP SPATIAL REFERENCE SYSTEM` removes a spatial reference system definition.

### Syntax

```sql
DROP SPATIAL REFERENCE SYSTEM srs_id;
```

### With IF EXISTS

```sql
DROP SPATIAL REFERENCE SYSTEM IF EXISTS srs_id;
```

A spatial reference system defines how spatial coordinates are interpreted.

This statement belongs to MySQL's spatial functionality.

## 19. DROP RESOURCE GROUP

`DROP RESOURCE GROUP` removes a resource group.

Resource groups are used in MySQL to manage the allocation of CPU resources to threads.

### Syntax

```sql
DROP RESOURCE GROUP resource_group_name;
```

### With IF EXISTS

```sql
DROP RESOURCE GROUP IF EXISTS resource_group_name;
```

Important:

- Resource groups are server-level resource-management objects.
- A resource group cannot be removed if it is still assigned to threads.
- MySQL has restrictions on dropping certain built-in resource groups.

## 20. DROP PLUGIN

`DROP PLUGIN` removes an installed plugin.

### Syntax

```sql
DROP PLUGIN plugin_name;
```

A plugin extends MySQL's functionality.

Important:

- The specified plugin must be installed.
- Removing a plugin can affect features that depend on it.
- Check plugin dependencies and server requirements before removal.

## 21. Understanding IF EXISTS

`IF EXISTS` is an optional clause supported by many DROP statements.

Its purpose is to avoid an error when the specified object does not exist.

### Example

```sql
DROP TABLE IF EXISTS table_name;
```

### Without IF EXISTS

```sql
DROP TABLE table_name;
```

If the table does not exist, MySQL returns an error.

### With IF EXISTS

```sql
DROP TABLE IF EXISTS table_name;
```

If the table does not exist, MySQL produces a warning instead of the usual error.

### Important Characteristics

1. It prevents a missing-object error for statements that support it.
2. It does not create the object.
3. It does not restore an object.
4. It does not protect an existing object from being dropped.
5. It does not mean that all DROP statements support this clause.

**Important:** Always check the individual DROP statement syntax. Do not assume that IF EXISTS is available for every object type.

## 22. Difference Between DROP, DELETE, and TRUNCATE

These three commands are frequently confused.

| Feature | DROP | DELETE | TRUNCATE |
|---|---|---|---|
| Main purpose | Removes a database object | Removes table rows | Removes all table rows |
| Category in MySQL | DDL | DML | DDL |
| Removes table structure | Yes, when used with DROP TABLE | No | No |
| Removes selected rows | No | Yes, using WHERE | No |
| Supports WHERE | No | Yes | No |
| Retains table | No, for DROP TABLE | Yes | Yes |
| Removes all rows | By removing the table | Can remove all rows if no WHERE is used | Yes |
| Ordinary rollback behavior | Cannot generally roll back completed DROP | Can be rolled back before commit with transactional storage engines such as InnoDB | Cannot ordinarily be rolled back |

### 22.1 DROP Example

```sql
DROP TABLE table_name;
```

The table object and its stored records are removed.

### 22.2 DELETE Example

```sql
DELETE FROM EMP
WHERE EMP_ID = 1;
```

The matching record is removed. The EMP table remains.

### 22.3 TRUNCATE Example

```sql
TRUNCATE TABLE table_name;
```

All rows are removed, but the table structure remains.

**Important:** The DELETE example above is a syntax illustration using the established EMP table. Do not execute it if you need to retain that record.

## 23. Difference Between DROP TABLE and DROP DATABASE

| DROP TABLE | DROP DATABASE |
|---|---|
| Removes a specified table | Removes an entire database |
| Removes one or more tables | Removes the database and its contained objects |
| Other tables in the database remain | All contained tables and other objects are removed |
| Does not remove the database | Removes the database itself |

## 24. Foreign-Key Restrictions When Dropping Tables

Foreign keys establish relationships between tables.

Suppose one table references another table through a foreign key.

If you attempt to drop a referenced parent table while dependent foreign-key relationships exist, MySQL may reject the operation.

Important points:

1. Check which tables reference the table being dropped.
2. Remove or appropriately modify dependent foreign-key constraints when necessary.
3. Do not assume CASCADE automatically removes dependent tables in MySQL.
4. Disabling foreign-key checks is not a substitute for understanding dependencies.
5. Check the consequences before dropping important tables.

Dropping a table and dropping a foreign-key constraint are different operations.

## 25. DROP and Transaction Behavior

Many DROP statements cause implicit commits in MySQL.

An implicit commit means MySQL commits the active transaction as part of processing the statement.

### Example

```sql
START TRANSACTION;

UPDATE EMP
SET SALARY = 40000
WHERE EMP_ID = 1;

DROP TABLE table_name;

ROLLBACK;
```

The DROP TABLE statement causes an implicit commit.

Consequently:

1. The earlier UPDATE can be committed before the DROP operation.
2. The specified table is dropped.
3. The later ROLLBACK cannot undo the already committed UPDATE or completed DROP operation.

### Important Exception: DROP TEMPORARY TABLE

`DROP TEMPORARY TABLE` does not cause an implicit commit.

However, dropping the temporary table itself cannot be undone using ROLLBACK.

**Remember:** Do not assume that all DROP statements have identical transaction behavior.

## 26. Important Rules and Restrictions

### 26.1 The Object Must Exist

If an object does not exist, a DROP statement without IF EXISTS generally returns an error.

### 26.2 Appropriate Privileges Are Required

The account executing a DROP statement must have the required privileges.

Examples include:

- DROP privilege for dropping databases and tables.
- DROP privilege for dropping views.
- ALTER ROUTINE privilege for dropping stored procedures and functions, subject to MySQL's documented privilege rules.
- TRIGGER privilege for dropping triggers.
- EVENT privilege for dropping events.
- Appropriate administrative privileges for account, role, and specialized object operations.

Exact requirements depend on the object and statement.

### 26.3 DROP Is a Destructive Operation

Dropping an object can permanently remove its definition and associated data.

Before executing DROP:

1. Verify the object name.
2. Verify the selected database.
3. Check dependencies.
4. Check whether the object contains important information.
5. Confirm that the operation is intentional.
6. Ensure a suitable backup or recovery plan is available when necessary.

### 26.4 DROP Does Not Mean the Same Thing for Every Object

Examples:

- DROP TABLE removes a table and its data.
- DROP VIEW removes a view definition, not its underlying tables.
- DROP INDEX removes an index, not the table.
- DROP PROCEDURE removes a stored procedure.
- DROP USER removes a database account.

Always identify the object type before executing DROP.

## 27. Common Mistakes

### Mistake 1: Confusing DROP TABLE with DELETE

DROP TABLE removes the table itself. DELETE removes rows while retaining the table.

### Mistake 2: Confusing DROP TABLE with TRUNCATE

TRUNCATE removes all rows while retaining the table structure. DROP TABLE removes the entire table object.

### Mistake 3: Assuming IF EXISTS is supported by every DROP statement

IF EXISTS support is statement-specific. Check the syntax for the particular object.

### Mistake 4: Assuming DROP VIEW removes its base tables

DROP VIEW removes only the view. Its underlying tables remain.

### Mistake 5: Assuming DROP INDEX removes the table

DROP INDEX removes only the specified index.

### Mistake 6: Assuming CASCADE automatically drops dependent objects

MySQL parses and ignores CASCADE and RESTRICT for DROP TABLE and DROP VIEW. Do not rely on these keywords to remove dependencies.

### Mistake 7: Assuming DROP TEMPORARY TABLE can remove a permanent table

DROP TEMPORARY TABLE targets temporary tables only.

### Mistake 8: Assuming ROLLBACK restores a dropped table

Many DROP statements cause implicit commits. A completed DROP operation cannot ordinarily be undone with ROLLBACK.

### Mistake 9: Forgetting the host component when dropping a user

MySQL accounts are identified by username and host. Verify the complete account name.

### Mistake 10: Dropping a referenced table without checking foreign keys

Foreign-key dependencies can prevent a table from being dropped.

## 28. Interview Questions and Answers

**Q1. What is the DROP command in MySQL?**

DROP is a DDL statement used to remove existing database objects.

**Q2. Name common DROP statements in MySQL.**

DROP DATABASE, DROP TABLE, DROP VIEW, DROP INDEX, DROP PROCEDURE, DROP FUNCTION, DROP TRIGGER, and DROP EVENT, among others.

**Q3. What is DROP DATABASE?**

It removes a database and its contained objects.

**Q4. What is DROP SCHEMA in MySQL?**

DROP SCHEMA is a synonym for DROP DATABASE.

**Q5. What is DROP TABLE?**

It removes a table, including its definition and stored records.

**Q6. Can multiple tables be dropped in one statement?**

Yes. MySQL supports multiple table names separated by commas in DROP TABLE.

**Q7. What is DROP TABLE IF EXISTS?**

It removes the specified table if it exists and avoids the usual error if it does not exist.

**Q8. What is DROP TEMPORARY TABLE?**

It removes temporary tables belonging to the current session.

**Q9. Can DROP TEMPORARY TABLE remove a permanent table?**

No. It removes temporary tables only.

**Q10. What is DROP VIEW?**

It removes an existing view definition without removing the underlying base tables.

**Q11. What is DROP INDEX?**

It removes an index from an existing table.

**Q12. Does DROP INDEX remove table records?**

No. It removes the index while retaining the table and its stored records.

**Q13. Can a primary key be removed using DROP INDEX?**

No. Use ALTER TABLE with DROP PRIMARY KEY.

**Q14. What is DROP PROCEDURE?**

It removes an existing stored procedure.

**Q15. What is DROP FUNCTION?**

It removes an existing stored function.

**Q16. What is DROP TRIGGER?**

It removes an existing trigger associated with a table.

**Q17. What is DROP EVENT?**

It removes an existing scheduled event.

**Q18. What is the purpose of IF EXISTS?**

It avoids the usual missing-object error when the specified object does not exist, for statements that support this clause.

**Q19. Does IF EXISTS prevent an existing object from being dropped?**

No. If the object exists, the DROP operation still removes it.

**Q20. What is the difference between DROP and TRUNCATE?**

DROP removes the table object. TRUNCATE removes all rows but retains the table structure.

**Q21. What is the difference between DROP and DELETE?**

DROP removes a database object. DELETE removes records from a table.

**Q22. Does DROP TABLE support WHERE?**

No. DROP TABLE removes the specified table or tables.

**Q23. Does DROP TABLE support CASCADE in MySQL?**

The syntax accepts CASCADE, but MySQL parses and ignores it. It does not automatically remove dependent objects.

**Q24. Does DROP TABLE cause an implicit commit?**

Yes. DROP TABLE causes an implicit commit.

**Q25. Does DROP TEMPORARY TABLE cause an implicit commit?**

No. However, the removal of the temporary table cannot itself be rolled back.

**Q26. Can ROLLBACK restore a dropped table?**

No. A completed DROP TABLE operation cannot ordinarily be undone using ROLLBACK.

**Q27. What happens when a database is dropped?**

The database and its contained objects are removed.

**Q28. What is the difference between DROP USER and DROP ROLE?**

DROP USER removes a database account. DROP ROLE removes a role and its role-related privilege assignments.

**Q29. Can a table referenced by a foreign key always be dropped?**

No. Foreign-key dependencies can prevent the operation. The dependencies must be handled appropriately.

**Q30. Does DROP VIEW delete the records in its underlying table?**

No. The underlying table and its records remain.

## 29. Summary

DROP is a DDL statement used to remove existing database objects.

Important DROP statements include:

- DROP DATABASE – Removes a database.
- DROP SCHEMA – Synonym for DROP DATABASE.
- DROP TABLE – Removes a table and its records.
- DROP TEMPORARY TABLE – Removes temporary tables.
- DROP VIEW – Removes a view definition.
- DROP INDEX – Removes an index.
- DROP PROCEDURE – Removes a stored procedure.
- DROP FUNCTION – Removes a stored function.
- DROP TRIGGER – Removes a trigger.
- DROP EVENT – Removes a scheduled event.
- DROP USER – Removes database accounts.
- DROP ROLE – Removes roles.

Remember:

1. DROP removes an object rather than simply changing its data.
2. IF EXISTS avoids missing-object errors where supported.
3. DROP TABLE and DROP DATABASE are destructive operations.
4. DROP VIEW does not remove its underlying tables.
5. DROP INDEX does not remove table records.
6. DROP TEMPORARY TABLE has different transaction behavior from ordinary DROP TABLE.
7. Many DROP statements cause implicit commits.
8. Foreign-key dependencies and privileges must be checked before removal.

## 30. Official MySQL Documentation

The following official MySQL 8.4 Reference Manual pages provide detailed syntax and restrictions.

1. [DROP DATABASE Statement](https://dev.mysql.com/doc/refman/8.4/en/drop-database.html)
2. [DROP TABLE Statement](https://dev.mysql.com/doc/refman/8.4/en/drop-table.html)
3. [DROP VIEW Statement](https://dev.mysql.com/doc/refman/8.4/en/drop-view.html)
4. [DROP INDEX Statement](https://dev.mysql.com/doc/refman/8.4/en/drop-index.html)
5. [DROP PROCEDURE and DROP FUNCTION Statements](https://dev.mysql.com/doc/refman/8.4/en/drop-procedure.html)
6. [DROP TRIGGER Statement](https://dev.mysql.com/doc/refman/8.4/en/drop-trigger.html)
7. [DROP EVENT Statement](https://dev.mysql.com/doc/refman/8.4/en/drop-event.html)
8. [DROP USER Statement](https://dev.mysql.com/doc/refman/8.4/en/drop-user.html)
9. [DROP ROLE Statement](https://dev.mysql.com/doc/refman/8.4/en/drop-role.html)
10. [MySQL SQL Statements – Data Definition Statements](https://dev.mysql.com/doc/refman/8.4/en/sql-data-definition-statements.html)
