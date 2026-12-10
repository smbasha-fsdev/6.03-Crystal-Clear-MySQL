# ALTER Command in MySQL

## 1. Introduction to ALTER

`ALTER` is a DDL statement in MySQL used to modify the definition or characteristics of an existing database object.

It does not create a new object. Instead, it changes an object that already exists.

For example, ALTER TABLE can be used to:

- Add a new column.
- Modify an existing column's data type or definition.
- Rename a column.
- Change the position of a column.
- Remove a column.
- Add or remove constraints.
- Add or remove indexes.
- Change table options.
- Rename a table.

MySQL also provides ALTER statements for certain other database objects, such as databases, views, stored procedures, stored functions, and events.

**Important:** ALTER is a family of statements. Its syntax depends on the object being modified.

## 2. General Syntax

There is no single complete syntax that applies to every ALTER statement.

The general pattern is:

```sql
ALTER object_type object_name
    [object-specific alterations];
```

For example:

```sql
ALTER TABLE table_name
ADD column_name datatype;
```

Explanation:

- `ALTER` identifies the modification operation.
- `object_type` identifies the database object.
- `object_name` identifies the existing object.
- `object-specific alterations` specify the changes to perform.

## 3. ALTER Statements Supported by MySQL

MySQL 8.4 provides several ALTER statements.

| ALTER statement | Purpose |
|---|---|
| ALTER DATABASE | Changes database characteristics |
| ALTER SCHEMA | Synonym for ALTER DATABASE |
| ALTER TABLE | Changes a table definition or its characteristics |
| ALTER VIEW | Changes a view definition |
| ALTER PROCEDURE | Changes supported characteristics of a stored procedure |
| ALTER FUNCTION | Changes supported characteristics of a stored function |
| ALTER EVENT | Changes an event definition or schedule |
| ALTER SERVER | Changes a server definition |
| ALTER TABLESPACE | Changes tablespace characteristics |
| ALTER LOGFILE GROUP | Changes a log file group |
| ALTER INSTANCE | Performs supported server-instance administration operations |

Account management also has `ALTER USER` and `ALTER ROLE` statements. These are covered separately with account and privilege management rather than treated as ordinary table-structure operations.

## 4. ALTER TABLE

`ALTER TABLE` is one of the most commonly used ALTER statements.

It modifies the definition or characteristics of an existing table.

### 4.1 General Syntax

```sql
ALTER TABLE table_name
alter_option;
```

MySQL supports multiple alteration clauses in a single ALTER TABLE statement:

```sql
ALTER TABLE table_name
alter_option1,
alter_option2,
alter_option3;
```

The individual clauses are separated by commas.

### 4.2 Adding a Column – ADD

The `ADD` clause adds a new column to an existing table.

**Syntax:**

```sql
ALTER TABLE table_name
ADD COLUMN column_name datatype;
```

The word `COLUMN` is optional in this syntax.

The following is also valid:

```sql
ALTER TABLE table_name
ADD column_name datatype;
```

Explanation:

- `ALTER TABLE` identifies the table.
- `ADD` specifies that a new column is being added.
- `column_name` represents the new column's name.
- `datatype` specifies the data type.

**Example using a syntax template:**

```sql
ALTER TABLE table_name
ADD column_name VARCHAR(100);
```

This adds a VARCHAR column with a maximum declared length of 100 characters.

### 4.3 Adding Multiple Columns

Multiple columns can be added in one statement.

**Syntax:**

```sql
ALTER TABLE table_name
ADD COLUMN column1 datatype,
ADD COLUMN column2 datatype,
ADD COLUMN column3 datatype;
```

Each ADD clause defines one column.

### 4.4 Adding a Column at the First Position – FIRST

By default, a newly added column is placed at the end of the table's column list.

`FIRST` places the new column at the beginning.

**Syntax:**

```sql
ALTER TABLE table_name
ADD COLUMN column_name datatype FIRST;
```

### 4.5 Adding a Column After Another Column – AFTER

`AFTER` places a new column immediately after an existing column.

**Syntax:**

```sql
ALTER TABLE table_name
ADD COLUMN column_name datatype
AFTER existing_column;
```

Important:

- `FIRST` and `AFTER` control the column's position.
- They do not change the logical meaning of the column.
- The referenced column in AFTER must exist.

## 5. Modifying a Column – MODIFY

`MODIFY` changes the definition of an existing column without changing its name.

It can be used to change characteristics such as:

- Data type.
- Data type length.
- NULL or NOT NULL property.
- Default value.
- Other supported column attributes.

**Syntax:**

```sql
ALTER TABLE table_name
MODIFY COLUMN column_name new_datatype;
```

The word `COLUMN` is optional.

### Example

```sql
ALTER TABLE table_name
MODIFY COLUMN column_name VARCHAR(150);
```

This changes the specified column definition to VARCHAR(150).

**Important:** MODIFY requires the column's new definition. When changing a column, preserve any attributes that must remain, such as NOT NULL, DEFAULT, or other applicable attributes. Do not assume every omitted attribute is automatically retained in the way you intend.

### 5.1 Changing a Column's NULL or NOT NULL Property

To make a column accept NULL values:

```sql
ALTER TABLE table_name
MODIFY COLUMN column_name datatype NULL;
```

To make a column require a non-NULL value:

```sql
ALTER TABLE table_name
MODIFY COLUMN column_name datatype NOT NULL;
```

Before applying NOT NULL, check whether existing rows contain NULL in that column. Existing data must satisfy the new definition.

### 5.2 Changing a Column's Default Value

A column's default can be changed using ALTER TABLE with ALTER COLUMN.

```sql
ALTER TABLE table_name
ALTER COLUMN column_name SET DEFAULT default_value;
```

To remove the explicitly defined default:

```sql
ALTER TABLE table_name
ALTER COLUMN column_name DROP DEFAULT;
```

Dropping a default does not remove the column. It removes the explicitly defined default value.

## 6. Changing a Column Definition and Name – CHANGE

`CHANGE` can rename a column and modify its definition in the same operation.

**Syntax:**

```sql
ALTER TABLE table_name
CHANGE COLUMN old_column_name
new_column_name new_datatype;
```

Explanation:

- `old_column_name` is the existing column name.
- `new_column_name` is the new column name.
- `new_datatype` specifies the new column definition.

### Example

```sql
ALTER TABLE table_name
CHANGE COLUMN old_column_name
new_column_name VARCHAR(100);
```

This renames the column and defines its new column characteristics.

**Important:** CHANGE requires the new column definition. Include all attributes that you want to preserve, such as NOT NULL, DEFAULT, and other applicable attributes.

### 6.1 CHANGE Without Renaming

CHANGE can also modify a column without changing its name.

```sql
ALTER TABLE table_name
CHANGE COLUMN column_name
column_name new_datatype;
```

Here, the old and new column names are identical.

However, when only the definition needs to change, MODIFY is generally simpler.

## 7. Renaming a Column – RENAME COLUMN

MySQL also supports a separate clause for renaming a column without specifying a new data type.

**Syntax:**

```sql
ALTER TABLE table_name
RENAME COLUMN old_column_name
TO new_column_name;
```

Explanation:

- `RENAME COLUMN` identifies the column-renaming operation.
- `old_column_name` is the existing name.
- `TO` introduces the new name.
- `new_column_name` is the replacement name.

This operation changes the column name without requiring a complete new column definition.

## 8. Difference Between MODIFY, CHANGE, and RENAME COLUMN

These three operations are often confused.

| Feature | MODIFY | CHANGE | RENAME COLUMN |
|---|---|---|---|
| Changes column definition | Yes | Yes | No |
| Renames column | No | Yes | Yes |
| Requires new column definition | Yes | Yes | No |
| Can change data type | Yes | Yes | No |
| Can change column attributes | Yes | Yes | No |
| Best use | Modify definition | Rename and/or modify definition | Rename only |

### Remember

- Use MODIFY when the column name remains the same but its definition changes.
- Use CHANGE when the column name or its definition needs to change.
- Use RENAME COLUMN when only the column name needs to change.

## 9. Dropping a Column – DROP COLUMN

`DROP COLUMN` removes a column from an existing table.

**Syntax:**

```sql
ALTER TABLE table_name
DROP COLUMN column_name;
```

Explanation:

- `DROP COLUMN` specifies the removal operation.
- `column_name` identifies the column to remove.

### 9.1 Dropping Multiple Columns

MySQL supports dropping multiple columns in one ALTER TABLE statement.

```sql
ALTER TABLE table_name
DROP COLUMN column1,
DROP COLUMN column2;
```

Important:

- Dropping a column removes its stored values.
- The operation can affect indexes, constraints, generated expressions, and dependent objects.
- Check dependencies and back up important data before performing this operation.
- A column cannot be removed if doing so would violate certain structural requirements, such as the table's requirement for at least one column.

## 10. Adding Constraints Using ALTER TABLE

Constraints define rules that control which values can be stored in a table.

ALTER TABLE can add constraints to an existing table.

Common examples include:

- PRIMARY KEY
- UNIQUE
- FOREIGN KEY
- CHECK

### 10.1 Adding a PRIMARY KEY

```sql
ALTER TABLE table_name
ADD CONSTRAINT constraint_name
PRIMARY KEY (column_name);
```

A primary key uniquely identifies each row and does not allow NULL values.

Important:

- A table can have only one PRIMARY KEY.
- The selected column or columns must satisfy primary-key requirements.
- Existing duplicate or NULL values can prevent the operation.

### 10.2 Adding a UNIQUE Constraint

```sql
ALTER TABLE table_name
ADD CONSTRAINT constraint_name
UNIQUE (column_name);
```

A UNIQUE constraint prevents duplicate key values according to MySQL's uniqueness rules.

### 10.3 Adding a FOREIGN KEY

```sql
ALTER TABLE child_table
ADD CONSTRAINT constraint_name
FOREIGN KEY (child_column)
REFERENCES parent_table (parent_column);
```

A foreign key establishes a relationship between columns in two tables.

Important:

- The referenced table and columns must exist.
- The referenced columns must satisfy the required key conditions.
- Existing child-table values must satisfy the foreign-key relationship.
- Storage-engine and data-type compatibility requirements apply.

### 10.4 Adding a CHECK Constraint

```sql
ALTER TABLE table_name
ADD CONSTRAINT constraint_name
CHECK (condition);
```

A CHECK constraint defines a condition that inserted or updated values must satisfy.

MySQL 8.4 enforces CHECK constraints unless they are explicitly declared NOT ENFORCED.

**Important:** Constraint syntax and behavior are explained in detail in the separate Constraints documentation.

## 11. Removing Constraints Using ALTER TABLE

ALTER TABLE can also remove certain existing constraints.

### 11.1 Dropping a PRIMARY KEY

```sql
ALTER TABLE table_name
DROP PRIMARY KEY;
```

A table's primary key is removed.

A primary key may be required by other definitions or relationships, so check dependencies before dropping it.

### 11.2 Dropping a UNIQUE Index or Constraint

```sql
ALTER TABLE table_name
DROP INDEX index_name;
```

In MySQL, a UNIQUE constraint is implemented using a unique index. The index is removed using DROP INDEX within ALTER TABLE.

### 11.3 Dropping a FOREIGN KEY

```sql
ALTER TABLE table_name
DROP FOREIGN KEY constraint_name;
```

This removes the specified foreign-key constraint.

### 11.4 Dropping a CHECK Constraint

```sql
ALTER TABLE table_name
DROP CHECK constraint_name;
```

This removes the specified CHECK constraint.

**Important:** The name supplied must identify the relevant constraint. A foreign-key constraint name and its supporting index name are not necessarily identical.

## 12. Adding and Removing Indexes

ALTER TABLE supports index-related operations.

### 12.1 Adding an Index

```sql
ALTER TABLE table_name
ADD INDEX index_name (column_name);
```

### 12.2 Adding a UNIQUE Index

```sql
ALTER TABLE table_name
ADD UNIQUE INDEX index_name (column_name);
```

### 12.3 Adding a Composite Index

```sql
ALTER TABLE table_name
ADD INDEX index_name (column1, column2);
```

A composite index contains more than one indexed column.

### 12.4 Dropping an Index

```sql
ALTER TABLE table_name
DROP INDEX index_name;
```

### 12.5 Making an Index Invisible

MySQL supports changing the visibility of supported indexes.

```sql
ALTER TABLE table_name
ALTER INDEX index_name INVISIBLE;
```

To make the index visible again:

```sql
ALTER TABLE table_name
ALTER INDEX index_name VISIBLE;
```

An invisible index is maintained by MySQL but is not considered by the optimizer for ordinary query planning.

**Important:** A primary key cannot be made invisible. Index visibility is a MySQL feature and should not be confused with dropping an index.

## 13. Changing Table Characteristics

ALTER TABLE is not limited to column operations. It can also change supported table characteristics.

Examples include:

### 13.1 Changing the Storage Engine

```sql
ALTER TABLE table_name
ENGINE = InnoDB;
```

This requests that MySQL change the table's storage engine to InnoDB.

The operation's feasibility and cost depend on the current and target storage engines.

### 13.2 Changing the Table Comment

```sql
ALTER TABLE table_name
COMMENT = 'New table description';
```

This changes the table comment.

### 13.3 Changing the Table Character Set

```sql
ALTER TABLE table_name
CONVERT TO CHARACTER SET charset_name;
```

This converts character columns to the specified character set.

A collation can also be specified:

```sql
ALTER TABLE table_name
CONVERT TO CHARACTER SET charset_name
COLLATE collation_name;
```

**Important distinction:**

- `DEFAULT CHARACTER SET` changes the table's default character set for applicable future definitions.
- `CONVERT TO CHARACTER SET` converts existing character columns as well as changing the table's character-set characteristics.

Character-set conversion may affect data representation and column definitions. Check the result carefully.

### 13.4 Changing the Table's Default Collation

```sql
ALTER TABLE table_name
DEFAULT COLLATE collation_name;
```

This changes the table's default collation.

It does not necessarily convert every existing character column to that collation.

## 14. Multiple Changes in One ALTER TABLE Statement

MySQL allows multiple alteration clauses in one ALTER TABLE statement.

**General syntax:**

```sql
ALTER TABLE table_name
ADD COLUMN column1 datatype,
MODIFY COLUMN column2 new_datatype,
DROP COLUMN column3;
```

This demonstrates three different operations in one statement.

Important:

- Multiple ADD, ALTER, DROP, and CHANGE clauses are permitted.
- Clauses are separated by commas.
- The combination must be valid for the table and its dependencies.
- The operation may require significant processing depending on the table and alteration.

Combining changes can reduce the number of separate ALTER TABLE statements, but it does not guarantee that every alteration will be performed instantly.

## 15. ALTER TABLE Algorithms

Some ALTER TABLE operations can be performed using different algorithms.

MySQL supports these algorithm choices:

| Algorithm | Meaning |
|---|---|
| DEFAULT | Lets MySQL choose the appropriate algorithm |
| INSTANT | Changes metadata without rebuilding the table, for supported operations |
| INPLACE | Performs the operation without using the traditional COPY algorithm; some operations may still rebuild the table |
| COPY | Creates a modified copy of the table and copies data into it |

### 15.1 ALGORITHM Clause

General syntax:

```sql
ALTER TABLE table_name
alter_option,
ALGORITHM = algorithm_name;
```

For example:

```sql
ALTER TABLE table_name
ADD COLUMN column_name datatype,
ALGORITHM = INSTANT;
```

This requests the INSTANT algorithm for the supported alteration.

**Important:**

- Not every operation supports every algorithm.
- Support depends on the storage engine, MySQL version, and exact alteration.
- INSTANT is generally the least disruptive where supported.
- INPLACE does not always mean that no table rebuild occurs.
- COPY can require substantial time and additional disk space.
- If an explicitly requested algorithm is unsupported, MySQL can return an error rather than silently performing the requested operation using a different algorithm.

## 16. ALTER TABLE Locking

MySQL also supports a LOCK clause for supported ALTER TABLE operations.

The principal lock options are:

| Option | Meaning |
|---|---|
| DEFAULT | Lets MySQL choose the locking level |
| NONE | Requests concurrent reads and writes |
| SHARED | Allows concurrent reads but prevents concurrent writes |
| EXCLUSIVE | Prevents concurrent reads and writes during the operation |

General syntax:

```sql
ALTER TABLE table_name
alter_option,
ALGORITHM = algorithm_name,
LOCK = lock_option;
```

**Important:**

- Not every operation supports every lock level.
- The requested lock must be compatible with the selected operation and algorithm.
- If the requested combination is unsupported, MySQL can return an error.
- Online DDL capabilities depend on the operation and storage engine.

## 17. ALTER DATABASE

`ALTER DATABASE` changes the characteristics of an existing database.

MySQL also supports `ALTER SCHEMA` as a synonym.

### 17.1 Syntax

```sql
ALTER DATABASE database_name
alter_option;
```

The database name can be omitted when a default database is selected.

### 17.2 Changing the Default Character Set

```sql
ALTER DATABASE database_name
DEFAULT CHARACTER SET charset_name;
```

### 17.3 Changing the Default Collation

```sql
ALTER DATABASE database_name
DEFAULT COLLATE collation_name;
```

### 17.4 Changing the Encryption Setting

MySQL supports a database-level default encryption setting:

```sql
ALTER DATABASE database_name
DEFAULT ENCRYPTION = 'Y';
```

To disable the default encryption setting:

```sql
ALTER DATABASE database_name
DEFAULT ENCRYPTION = 'N';
```

The encryption setting is a database default and does not automatically mean that every existing table's encryption configuration is changed.

### 17.5 Changing the Read-Only Setting

MySQL supports a database-level READ ONLY option.

```sql
ALTER DATABASE database_name
READ ONLY = 1;
```

To remove the read-only setting:

```sql
ALTER DATABASE database_name
READ ONLY = 0;
```

The DEFAULT option can also be used to return to the default behavior.

**Important:** Database-level READ ONLY is subject to MySQL's documented restrictions and exceptions. It should not be confused with server-wide read-only configuration.

## 18. ALTER VIEW

`ALTER VIEW` modifies the definition of an existing view.

### Syntax

```sql
ALTER VIEW view_name AS
SELECT column1, column2
FROM table_name;
```

A view is defined by a SELECT statement.

ALTER VIEW can also include supported view characteristics such as:

- ALGORITHM
- DEFINER
- SQL SECURITY
- WITH CHECK OPTION

General form:

```sql
ALTER
    [ALGORITHM = {UNDEFINED | MERGE | TEMPTABLE}]
    [DEFINER = user]
    [SQL SECURITY {DEFINER | INVOKER}]
VIEW view_name AS
select_statement;
```

The view's SELECT definition is replaced by the new definition.

**Important:** ALTER VIEW requires the view to exist. It is different from CREATE OR REPLACE VIEW, which can create the view if it does not already exist.

## 19. ALTER PROCEDURE

`ALTER PROCEDURE` changes supported characteristics of an existing stored procedure.

For example, it can change characteristics such as:

- COMMENT
- SQL SECURITY

Simplified syntax:

```sql
ALTER PROCEDURE procedure_name
COMMENT 'Updated description';
```

Important:

- ALTER PROCEDURE does not provide a way to rewrite the procedure body.
- To change the stored procedure's SQL statements, its definition generally needs to be recreated using the appropriate DROP and CREATE workflow.
- Be careful with dependencies and permissions before replacing a stored procedure.

## 20. ALTER FUNCTION

`ALTER FUNCTION` changes supported characteristics of an existing stored function.

For example:

```sql
ALTER FUNCTION function_name
COMMENT 'Updated description';
```

Important:

- ALTER FUNCTION changes supported function characteristics.
- It does not provide a general method for rewriting the function body.
- Changing the function's implementation generally requires recreating its definition.

## 21. ALTER EVENT

`ALTER EVENT` changes an existing scheduled event.

It can be used to modify characteristics such as:

- Event schedule.
- Event body.
- Event status.
- Completion behavior.
- Comment.
- Other supported event properties.

General syntax:

```sql
ALTER EVENT event_name
ON SCHEDULE schedule_definition
DO
    SQL_statement;
```

An event can also be enabled or disabled.

```sql
ALTER EVENT event_name
ENABLE;
```

```sql
ALTER EVENT event_name
DISABLE;
```

The event scheduler must be enabled for scheduled events to execute.

## 22. Other Specialized ALTER Statements

MySQL provides additional ALTER statements for specialized purposes.

| Statement | Purpose |
|---|---|
| ALTER SERVER | Modifies a server definition |
| ALTER TABLESPACE | Changes supported tablespace characteristics |
| ALTER LOGFILE GROUP | Changes supported log file group characteristics |
| ALTER INSTANCE | Performs supported server-instance operations |

These statements are generally relevant to database administration and specialized configurations rather than ordinary table development.

## 23. ALTER and Transaction Behavior

Many ALTER statements cause implicit commits in MySQL.

An implicit commit means MySQL commits the active transaction as part of processing the statement.

For example:

```sql
START TRANSACTION;

UPDATE EMP
SET SALARY = 40000
WHERE EMP_ID = 1;

ALTER TABLE table_name
ADD COLUMN column_name datatype;

ROLLBACK;
```

The ALTER TABLE statement causes an implicit commit.

Consequently:

1. The earlier UPDATE can be committed before the ALTER operation.
2. The table alteration is performed.
3. The later ROLLBACK cannot undo the already committed UPDATE or completed ALTER operation.

**Important:** This is a general illustration of ALTER TABLE transaction behavior. Do not execute the example as a practice exercise on important data without checking the target table and its definition.

Transaction behavior can differ for special statements and object types. Always check the specific statement's documentation.

## 24. Important Rules and Restrictions

### 24.1 The Object Must Exist

ALTER modifies an existing object.

If the specified object does not exist, MySQL generally returns an error.

### 24.2 Appropriate Privileges Are Required

For ALTER TABLE, MySQL documents the need for ALTER, CREATE, and INSERT privileges on the table.

Other ALTER statements have their own privilege requirements.

### 24.3 Existing Data Must Satisfy the New Definition

Suppose a column contains duplicate values and you attempt to add a UNIQUE constraint.

The operation can fail because the existing data violates the new rule.

Similarly, changing a column to NOT NULL can fail if existing rows contain NULL values.

Always check existing data before applying a structural restriction.

### 24.4 Column Changes Can Affect Dependent Objects

Renaming or changing a column can affect:

- Indexes.
- Foreign keys.
- Generated columns.
- Partition expressions.
- Views.
- Stored programs.

MySQL automatically updates certain references, such as indexes and foreign keys, when columns are renamed using supported operations. However, views and stored programs that refer to the old column name may need manual changes.

### 24.5 ALTER Can Be Expensive

Some alterations can require:

- Rebuilding a table.
- Copying data.
- Rebuilding indexes.
- Additional disk space.
- Metadata locks.
- Time to process a large number of rows.

The actual cost depends on the operation, table size, storage engine, and MySQL version.

### 24.6 Column Order Is Not a Substitute for Query Ordering

FIRST and AFTER change the physical column order presented by table-definition tools and SELECT *.

They do not determine the order of rows returned by SELECT.

To control row order, use ORDER BY.

## 25. Difference Between ADD, MODIFY, CHANGE, RENAME COLUMN, and DROP

| Operation | Purpose | Does it rename a column? | Does it change the definition? |
|---|---|---|---|
| ADD | Adds a column | No | Defines a new column |
| MODIFY | Changes an existing column definition | No | Yes |
| CHANGE | Renames and/or changes a column definition | Yes, if a new name is supplied | Yes |
| RENAME COLUMN | Changes only the column name | Yes | No |
| DROP COLUMN | Removes a column | No | Removes it |

## 26. Difference Between ALTER TABLE and ALTER DATABASE

| ALTER TABLE | ALTER DATABASE |
|---|---|
| Modifies a table | Modifies database characteristics |
| Can add or remove columns | Can change database defaults |
| Can modify column definitions | Can change default character set |
| Can add or remove indexes and constraints | Can change default collation |
| Can change table options | Can change supported database-level options |

## 27. Common Mistakes

### Mistake 1: Confusing MODIFY and CHANGE

MODIFY changes a column definition without renaming it. CHANGE can rename the column and modify its definition.

### Mistake 2: Forgetting the new definition in CHANGE

CHANGE requires the new column definition, even when the main purpose is renaming the column.

### Mistake 3: Using RENAME COLUMN to change a data type

RENAME COLUMN changes only the column name. Use MODIFY or CHANGE when the definition must also change.

### Mistake 4: Assuming ADD places a column at the beginning

By default, ADD places the column at the end. Use FIRST or AFTER to specify another position.

### Mistake 5: Assuming ALTER TABLE only changes columns

It can also modify constraints, indexes, table options, character sets, and other supported table characteristics.

### Mistake 6: Assuming ALTER always completes instantly

Some ALTER operations require table rebuilding or copying and can take significant time.

### Mistake 7: Assuming every ALTER operation supports INSTANT

Algorithm support depends on the specific operation, storage engine, and MySQL version.

### Mistake 8: Assuming ALTER can always be rolled back

Many ALTER statements cause implicit commits. Ordinary ROLLBACK cannot generally undo a completed ALTER operation.

### Mistake 9: Assuming renaming a column automatically updates every dependent object

Some references are updated automatically, but views and stored programs may require manual modification.

### Mistake 10: Changing a column without preserving its required attributes

When using MODIFY or CHANGE, provide the complete intended definition. Check NOT NULL, DEFAULT, generated-column properties, and other applicable attributes.

## 28. Interview Questions and Answers

**Q1. What is ALTER in MySQL?**

ALTER is a DDL statement used to modify the definition or characteristics of an existing database object.

**Q2. What is ALTER TABLE?**

ALTER TABLE modifies the structure or characteristics of an existing table.

**Q3. How do you add a column to an existing table?**

Use ALTER TABLE with ADD COLUMN.

**Q4. How do you add multiple columns in one statement?**

Use multiple ADD COLUMN clauses separated by commas.

**Q5. What is the purpose of FIRST?**

FIRST places a newly added or repositioned column at the beginning of the column list.

**Q6. What is the purpose of AFTER?**

AFTER places a column immediately after a specified existing column.

**Q7. What is MODIFY?**

MODIFY changes the definition of an existing column without changing its name.

**Q8. What is CHANGE?**

CHANGE can rename a column and modify its definition in the same operation.

**Q9. What is RENAME COLUMN?**

It renames an existing column without requiring a new column definition.

**Q10. What is the difference between MODIFY and CHANGE?**

MODIFY changes the column definition without renaming it. CHANGE can rename the column and change its definition.

**Q11. Can CHANGE be used without changing the column name?**

Yes. The old and new column names can be identical.

**Q12. How do you remove a column?**

Use ALTER TABLE with DROP COLUMN.

**Q13. Can multiple columns be removed in one ALTER TABLE statement?**

Yes. Multiple DROP COLUMN clauses can be separated by commas.

**Q14. Can ALTER TABLE add a primary key?**

Yes. It supports ADD PRIMARY KEY.

**Q15. Can ALTER TABLE remove a foreign key?**

Yes. Use DROP FOREIGN KEY followed by the foreign-key constraint name.

**Q16. Can ALTER TABLE add an index?**

Yes. It supports ADD INDEX, ADD UNIQUE INDEX, and other supported index definitions.

**Q17. What is the difference between DROP INDEX and DROP COLUMN?**

DROP INDEX removes an index. DROP COLUMN removes a column from the table.

**Q18. What is ALTER DATABASE?**

It modifies supported characteristics of an existing database, such as its default character set and collation.

**Q19. What is ALTER SCHEMA in MySQL?**

ALTER SCHEMA is a synonym for ALTER DATABASE.

**Q20. What is ALTER VIEW?**

It modifies the definition of an existing view.

**Q21. Can ALTER PROCEDURE change the procedure body?**

No. ALTER PROCEDURE changes supported characteristics, not the stored SQL body.

**Q22. What is ALTER EVENT?**

It modifies an existing scheduled event, including supported scheduling and execution properties.

**Q23. What are ALTER TABLE algorithms?**

The supported algorithm choices include DEFAULT, INSTANT, INPLACE, and COPY.

**Q24. Does INPLACE always mean the table is not rebuilt?**

No. Some INPLACE operations can still rebuild the table.

**Q25. What is an invisible index?**

An invisible index is maintained by MySQL but is not considered by the optimizer for ordinary query planning.

**Q26. Does ALTER TABLE cause an implicit commit?**

Yes. ALTER TABLE is an implicit-commit statement in MySQL.

**Q27. Can ROLLBACK undo a completed ALTER TABLE operation?**

Generally, no. The completed ALTER operation cannot ordinarily be undone with ROLLBACK.

**Q28. Can multiple changes be combined into one ALTER TABLE statement?**

Yes. MySQL supports multiple alteration clauses separated by commas, provided the combination is valid.

**Q29. What happens if existing data violates a newly added constraint?**

The ALTER operation can fail because the existing data does not satisfy the new constraint.

**Q30. Does changing a column's position change the order of query results?**

No. Column position does not determine row ordering. ORDER BY controls row order.

## 29. Summary

ALTER is a DDL statement used to modify existing database objects.

Important ALTER TABLE operations include:

- ADD COLUMN – Adds a column.
- MODIFY COLUMN – Changes a column definition.
- CHANGE COLUMN – Renames a column and/or changes its definition.
- RENAME COLUMN – Renames a column.
- DROP COLUMN – Removes a column.
- ADD CONSTRAINT – Adds a constraint.
- DROP CONSTRAINT-related clauses – Removes supported constraints.
- ADD INDEX – Adds an index.
- DROP INDEX – Removes an index.
- ALTER INDEX – Changes supported index characteristics.
- Table options – Changes supported table characteristics.

Other important ALTER statements include:

- ALTER DATABASE
- ALTER VIEW
- ALTER PROCEDURE
- ALTER FUNCTION
- ALTER EVENT
- ALTER SERVER
- ALTER TABLESPACE
- ALTER LOGFILE GROUP
- ALTER INSTANCE

Remember:

1. ALTER modifies an existing object.
2. Its syntax depends on the object being modified.
3. MySQL permits multiple alteration clauses in one ALTER TABLE statement.
4. Existing data must satisfy new constraints and column definitions.
5. Some alterations require table rebuilding or additional resources.
6. Many ALTER statements cause implicit commits.

## 30. Official MySQL Documentation

The following MySQL 8.4 Reference Manual pages provide the detailed syntax and restrictions.

1. [ALTER TABLE Statement](https://dev.mysql.com/doc/refman/8.4/en/alter-table.html)
2. [ALTER DATABASE Statement](https://dev.mysql.com/doc/refman/8.4/en/alter-database.html)
3. [ALTER VIEW Statement](https://dev.mysql.com/doc/refman/8.4/en/alter-view.html)
4. [ALTER PROCEDURE and ALTER FUNCTION Statements](https://dev.mysql.com/doc/refman/8.4/en/alter-procedure.html)
5. [ALTER EVENT Statement](https://dev.mysql.com/doc/refman/8.4/en/alter-event.html)
6. [MySQL SQL Statements – Data Definition Statements](https://dev.mysql.com/doc/refman/8.4/en/sql-data-definition-statements.html)
