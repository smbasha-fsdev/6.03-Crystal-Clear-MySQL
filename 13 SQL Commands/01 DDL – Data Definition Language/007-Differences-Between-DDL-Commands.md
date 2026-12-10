# Differences Between DDL Commands in MySQL

## 1. Introduction

DDL stands for **Data Definition Language**.

DDL commands are used to create, modify, remove, and rename database objects and their definitions.

MySQL provides several DDL statements for managing database objects.

The five major table-related DDL commands covered in this section are:

1. CREATE
2. ALTER
3. DROP
4. TRUNCATE
5. RENAME

Although all five belong to DDL, each performs a different operation.

This document compares their purposes, syntax, behavior, effects on table data and structure, transaction implications, and common interview questions.

## 2. Overview of DDL Commands

| Command | Main purpose |
|---|---|
| CREATE | Creates a new database object |
| ALTER | Modifies the definition of an existing object |
| DROP | Removes an existing database object |
| TRUNCATE | Removes all rows from a table while retaining its definition |
| RENAME | Changes the name of an existing table or view |

### Easy Way to Remember

- CREATE → Create something new.
- ALTER → Change something existing.
- DROP → Remove an object.
- TRUNCATE → Empty a table.
- RENAME → Change an object's name.

## 3. CREATE vs ALTER

### CREATE

CREATE is used to create a new database object.

**Syntax:**

```sql
CREATE TABLE table_name (
    column1 datatype,
    column2 datatype
);
```

The statement creates a new table with the specified columns and data types.

### ALTER

ALTER is used to modify the definition of an existing database object.

**Syntax:**

```sql
ALTER TABLE table_name
ADD column_name datatype;
```

The statement adds a new column to an existing table.

### Differences

| CREATE | ALTER |
|---|---|
| Creates a new object | Modifies an existing object |
| Requires the object not to exist, unless an applicable conditional or replacement form is used | Requires the target object to exist |
| Defines the initial structure | Changes an existing structure |
| Can create different supported object types | Modifies supported properties of an existing object |
| Does not modify an existing table's structure | Can add, modify, rename, or drop table columns and constraints, subject to MySQL syntax and restrictions |

**Important:** CREATE and ALTER support different object types and syntax. Do not assume every CREATE object type has a corresponding ALTER statement.

## 4. ALTER vs RENAME

Both ALTER and RENAME can be used to change an existing table, but their purposes are different.

### ALTER

ALTER modifies the definition of an existing table.

Examples include:

- Adding columns.
- Dropping columns.
- Modifying column definitions.
- Renaming columns.
- Adding constraints.
- Dropping constraints.
- Changing supported table options.

**Syntax:**

```sql
ALTER TABLE table_name
ADD column_name datatype;
```

### RENAME

RENAME changes the table's name.

**Syntax:**

```sql
RENAME TABLE old_table_name TO new_table_name;
```

### Differences

| ALTER | RENAME |
|---|---|
| Modifies an object's definition | Changes an object's name |
| Can modify columns | Does not modify individual columns |
| Can add or remove constraints | Does not directly add or remove constraints |
| Can rename columns | Can rename tables |
| Can change supported table options | Does not generally change table structure |
| Uses ALTER TABLE for temporary table renaming | RENAME TABLE cannot rename TEMPORARY tables |

**Important:** MySQL also supports `ALTER TABLE ... RENAME TO` for renaming ordinary tables. The RENAME TABLE statement additionally supports multiple table renames in one statement.

## 5. DROP vs TRUNCATE

DROP and TRUNCATE are frequently confused because both can remove all records from a table.

However, their effects are different.

### DROP

DROP removes the table object itself.

**Syntax:**

```sql
DROP TABLE table_name;
```

After successful execution:

- The table no longer exists.
- Its stored records are removed.
- Its table definition is removed.
- Its indexes and table-level constraints are removed with the table.

### TRUNCATE

TRUNCATE removes all rows but retains the table definition.

**Syntax:**

```sql
TRUNCATE TABLE table_name;
```

After successful execution:

- The table continues to exist.
- Its records are removed.
- Its columns and data types remain.
- Its indexes and constraints remain.
- Its AUTO_INCREMENT counter is reset.

### Differences

| DROP | TRUNCATE |
|---|---|
| Removes the table object | Removes all rows |
| Removes the table definition | Retains the table definition |
| Removes stored records | Removes stored records |
| Removes table indexes and constraints with the table | Retains index and constraint definitions |
| Does not leave the table available for querying | Leaves the empty table available for querying |
| Requires DROP privilege | Requires DROP privilege |
| Causes an implicit commit for ordinary DROP TABLE | Causes an implicit commit |

**Important:** TRUNCATE is not a substitute for DROP when the intention is to remove the table itself.

## 6. TRUNCATE vs DELETE

DELETE is a DML statement, not a DDL statement.

It is included here because it is often compared with TRUNCATE.

### DELETE

DELETE removes rows from a table.

**Syntax:**

```sql
DELETE FROM table_name
WHERE condition;
```

The WHERE clause is optional.

Without WHERE, DELETE removes all rows.

### TRUNCATE

TRUNCATE removes all rows from a table.

**Syntax:**

```sql
TRUNCATE TABLE table_name;
```

### Differences

| TRUNCATE | DELETE |
|---|---|
| DDL | DML |
| Removes all rows | Removes selected rows or all rows |
| Does not support WHERE | Supports WHERE |
| Does not use ordinary row-by-row DELETE processing | Deletes rows through DML processing |
| Causes an implicit commit | Can participate in a transaction |
| Cannot ordinarily be undone using ROLLBACK | Can be rolled back before commit for transactional tables such as InnoDB |
| Does not activate DELETE triggers | Activates applicable DELETE triggers |
| Resets AUTO_INCREMENT | Does not ordinarily reset InnoDB AUTO_INCREMENT merely because rows were deleted |
| Requires DROP privilege | Requires DELETE privilege |

### Example: DELETE Selected Rows

```sql
DELETE FROM EMP
WHERE EMP_ID = 1;
```

This removes the matching row from EMP.

### Example: DELETE All Rows

```sql
DELETE FROM EMP;
```

This removes all rows from EMP but retains the table definition.

### Example: TRUNCATE All Rows

```sql
TRUNCATE TABLE table_name;
```

This removes all rows from the specified table and resets its AUTO_INCREMENT counter.

**Warning:** The EMP DELETE examples are for understanding syntax. Do not execute them if you need to retain the existing EMP records.

## 7. CREATE vs DROP

CREATE and DROP perform opposite operations.

### CREATE

Creates a new database object.

```sql
CREATE TABLE table_name (
    id INT
);
```

### DROP

Removes an existing database object.

```sql
DROP TABLE table_name;
```

### Differences

| CREATE | DROP |
|---|---|
| Creates an object | Removes an object |
| Defines its initial structure | Removes its definition |
| Requires the appropriate creation privilege | Requires the appropriate removal privilege |
| Fails if the object already exists unless an applicable conditional form is used | Fails if the object does not exist unless an applicable IF EXISTS form is used |
| Can create supported database objects | Can remove supported database objects |

**Important:** `IF NOT EXISTS` and `IF EXISTS` are not universal options for every CREATE and DROP statement. Their availability depends on the particular statement.

## 8. DROP vs RENAME

These commands perform completely different operations.

### DROP

```sql
DROP TABLE table_name;
```

Removes the table object.

### RENAME

```sql
RENAME TABLE old_table_name TO new_table_name;
```

Changes the table's name without removing its records.

### Differences

| DROP | RENAME |
|---|---|
| Removes the object | Changes the object name |
| Removes its stored records | Retains its stored records |
| Removes its table definition | Retains its table definition |
| Cannot be used to preserve the table under another name | Preserves the table under a new name |
| Requires DROP privilege | Requires the relevant ALTER, DROP, CREATE, and INSERT privileges for the rename operation |

## 9. TRUNCATE vs RENAME

These commands are also different in purpose.

### TRUNCATE

```sql
TRUNCATE TABLE table_name;
```

Removes all rows from the table.

### RENAME

```sql
RENAME TABLE old_table_name TO new_table_name;
```

Changes the table name.

| TRUNCATE | RENAME |
|---|---|
| Removes all rows | Does not remove rows |
| Retains the table name | Changes the table name |
| Resets AUTO_INCREMENT | Does not reset AUTO_INCREMENT merely because of renaming |
| Requires DROP privilege | Requires the privileges relevant to renaming |
| Causes an implicit commit | Causes an implicit commit |

## 10. Comparison of All Five DDL Commands

| Feature | CREATE | ALTER | DROP | TRUNCATE | RENAME |
|---|---|---|---|---|---|
| Main purpose | Create object | Modify definition | Remove object | Empty table | Change name |
| Creates a new object | Yes | No | No | No | No |
| Modifies existing definition | Defines initial structure | Yes | No | No | No |
| Removes table definition | No | No | Yes | No | No |
| Removes all table rows | No | Not its general purpose | Yes, when dropping table | Yes | No |
| Retains table definition | Not applicable to a newly created object | Yes | No | Yes | Yes |
| Supports selected-row removal | No | No | No | No | No |
| Supports multiple table operations in one statement | Depends on the CREATE statement | Depends on the ALTER statement | Depends on the DROP statement | No | Yes |
| Causes implicit commit in ordinary table operations | Yes | Yes | Yes | Yes | Yes |

**Important:** The table summarizes ordinary operations on permanent database objects. Temporary-table exceptions and statement-specific behavior are explained in the following sections.

## 11. DDL Commands and Implicit Commit

One of the most important characteristics of MySQL DDL statements is implicit commit behavior.

An implicit commit means MySQL commits the active transaction automatically before or, where applicable, after executing a statement.

For ordinary permanent-table operations, the five major DDL commands cause implicit commits.

| Statement | Implicit commit |
|---|---|
| CREATE TABLE | Yes |
| ALTER TABLE | Yes |
| DROP TABLE | Yes |
| TRUNCATE TABLE | Yes |
| RENAME TABLE | Yes |

### Example

```sql
START TRANSACTION;

UPDATE EMP
SET SALARY = 40000
WHERE EMP_ID = 1;

CREATE TABLE table_name (
    id INT
);

ROLLBACK;
```

The CREATE TABLE statement causes an implicit commit.

Therefore, the preceding UPDATE is committed before CREATE TABLE executes.

The later ROLLBACK cannot undo that already committed UPDATE.

**Important:** This is a transaction-behavior illustration. It is not an instruction to execute the statement against the practice database.

### Temporary Table Exception

MySQL has important exceptions involving temporary tables.

For example:

```sql
CREATE TEMPORARY TABLE temporary_table_name (
    id INT
);
```

and:

```sql
DROP TEMPORARY TABLE temporary_table_name;
```

These statements do not cause an implicit commit.

However, the creation or removal of the temporary table itself is not rolled back by ROLLBACK.

Therefore:

- No implicit commit does not mean the operation is transactionally reversible.
- Temporary-table behavior must be considered separately from ordinary permanent-table DDL.

## 12. DDL Commands and Atomic DDL

MySQL 8.4 supports atomic DDL for supported statements and storage engines.

Atomic DDL protects supported DDL operations against partial completion when a server failure interrupts the operation.

For example, when an operation is supported by the relevant storage engine, MySQL ensures that it is recovered as completed or not completed rather than leaving it partially applied.

### Atomic DDL vs ROLLBACK

| Atomic DDL | ROLLBACK |
|---|---|
| Protects supported DDL operations against partial completion during server failure | Undoes eligible uncommitted transaction changes |
| Relates to DDL recovery | Relates to transaction management |
| Does not make ordinary DDL user-rollbackable | Can undo supported uncommitted transactional DML |
| Depends on the statement and storage-engine support | Depends on transaction and storage-engine behavior |

**Interview point:** Atomic DDL does not mean that CREATE, ALTER, DROP, TRUNCATE, or RENAME can ordinarily be undone with ROLLBACK.

## 13. Important Privilege Differences

Different DDL statements require different privileges.

The required privileges depend on the particular object and operation.

For common table operations:

| Command | Relevant privilege |
|---|---|
| CREATE TABLE | CREATE |
| ALTER TABLE | ALTER |
| DROP TABLE | DROP |
| TRUNCATE TABLE | DROP |
| RENAME TABLE | ALTER and DROP on the original table; CREATE and INSERT for the destination name |

### Important Points

1. A user with SELECT privilege alone cannot perform all DDL operations.
2. DELETE privilege does not automatically grant TRUNCATE permission.
3. TRUNCATE requires DROP privilege.
4. RENAME TABLE has multiple privilege requirements.
5. Database-level privileges can also affect whether a user can perform an operation.

## 14. Which DDL Command Should We Use?

Choose the command according to the required operation.

| Requirement | Appropriate command |
|---|---|
| Create a new table | CREATE |
| Add a column | ALTER |
| Modify a column definition | ALTER |
| Rename a column | ALTER |
| Add or remove a supported constraint | ALTER |
| Remove a table completely | DROP |
| Remove all rows but retain the table | TRUNCATE |
| Remove selected rows | DELETE, not a DDL command |
| Change a table's name | RENAME TABLE or ALTER TABLE ... RENAME TO |
| Rename a temporary table | ALTER TABLE ... RENAME TO |

### Simple Decision Guide

**Question 1: Do you want to create a new object?**

Use CREATE.

**Question 2: Do you want to change an existing object's definition?**

Use ALTER.

**Question 3: Do you want to remove the entire object?**

Use DROP.

**Question 4: Do you want to remove all rows but keep the table?**

Use TRUNCATE, after checking its restrictions.

**Question 5: Do you only want to change the table's name?**

Use RENAME TABLE or ALTER TABLE ... RENAME TO.

## 15. Common Mistakes

### Mistake 1: Confusing DROP and TRUNCATE

DROP removes the table object. TRUNCATE removes its rows but retains the table.

### Mistake 2: Confusing DELETE and TRUNCATE

DELETE is DML and supports WHERE. TRUNCATE is DDL and does not support WHERE.

### Mistake 3: Assuming ALTER creates a new table

ALTER modifies an existing object. CREATE is used to create a new object.

### Mistake 4: Assuming RENAME changes column names

RENAME TABLE changes the table name. ALTER TABLE can rename columns.

### Mistake 5: Assuming TRUNCATE can be rolled back

TRUNCATE causes an implicit commit and cannot ordinarily be undone using ROLLBACK.

### Mistake 6: Assuming every DDL operation has identical syntax

Each DDL statement has its own syntax, options, restrictions, and supported object types.

### Mistake 7: Assuming all DDL statements always cause implicit commits

Temporary-table operations such as CREATE TEMPORARY TABLE and DROP TEMPORARY TABLE are important exceptions.

### Mistake 8: Confusing atomic DDL with transaction rollback

Atomic DDL protects supported operations against partial completion during server failure. It does not provide ordinary user transaction rollback.

### Mistake 9: Assuming every CREATE statement supports IF NOT EXISTS

The availability of conditional clauses depends on the individual CREATE statement.

### Mistake 10: Assuming every DROP statement supports IF EXISTS

The availability of IF EXISTS depends on the individual DROP statement.

## 16. Interview Questions and Answers

**Q1. What is DDL?**

DDL stands for Data Definition Language. It is used to define and manage database objects and their structures.

**Q2. Name the five major DDL commands covered in MySQL table operations.**

CREATE, ALTER, DROP, TRUNCATE, and RENAME.

**Q3. What is the purpose of CREATE?**

CREATE is used to create new database objects.

**Q4. What is the purpose of ALTER?**

ALTER modifies the definition of an existing database object.

**Q5. What is the purpose of DROP?**

DROP removes an existing database object.

**Q6. What is the purpose of TRUNCATE?**

TRUNCATE removes all rows from a table while retaining its definition.

**Q7. What is the purpose of RENAME?**

RENAME changes the name of an existing table or view.

**Q8. What is the difference between DROP and TRUNCATE?**

DROP removes the table object, whereas TRUNCATE removes all rows but retains the table.

**Q9. What is the difference between TRUNCATE and DELETE?**

TRUNCATE is DDL and removes all rows. DELETE is DML and can remove selected rows or all rows.

**Q10. Which command is used to add a column?**

ALTER TABLE.

**Q11. Which command is used to rename a table?**

RENAME TABLE or ALTER TABLE ... RENAME TO.

**Q12. Which command is used to remove a table completely?**

DROP TABLE.

**Q13. Which command resets the AUTO_INCREMENT counter when emptying a table?**

TRUNCATE TABLE.

**Q14. Which command supports WHERE among TRUNCATE and DELETE?**

DELETE supports WHERE. TRUNCATE does not.

**Q15. Do ordinary permanent-table DDL operations cause implicit commits in MySQL?**

Yes. Common operations such as CREATE TABLE, ALTER TABLE, DROP TABLE, TRUNCATE TABLE, and RENAME TABLE cause implicit commits.

**Q16. Can ordinary DDL operations be rolled back using ROLLBACK?**

No. Ordinary DDL operations cause implicit commits and cannot generally be undone through transaction rollback.

**Q17. Does CREATE TEMPORARY TABLE cause an implicit commit?**

No. However, the creation itself is not rolled back by ROLLBACK.

**Q18. What is atomic DDL?**

Atomic DDL protects supported DDL operations against partial completion during server failure.

**Q19. Does TRUNCATE require DELETE privilege?**

No. TRUNCATE TABLE requires DROP privilege.

**Q20. Which command should be used to remove only selected rows?**

DELETE with a WHERE condition.

**Q21. Which command can rename multiple tables in a single statement?**

RENAME TABLE.

**Q22. Can ALTER be used to rename a table?**

Yes. MySQL supports ALTER TABLE ... RENAME TO.

**Q23. Are all DDL statements supported for every database object?**

No. Each statement supports particular object types and has its own syntax and restrictions.

**Q24. Is DELETE a DDL command?**

No. DELETE is classified as DML in MySQL.

**Q25. Why should we understand the difference between DDL commands?**

Because each command has different effects on database objects, records, privileges, triggers, foreign-key relationships, and transactions. Choosing the wrong command can result in unintended data or object removal.

## 17. Final Revision Table

| Command | Remember it as | Effect |
|---|---|---|
| CREATE | Create | Creates a new object |
| ALTER | Modify | Changes an existing object's definition |
| DROP | Remove | Removes an object |
| TRUNCATE | Empty | Removes all rows but retains the table |
| RENAME | Rename | Changes an object's name |

### Most Important Differences to Remember

1. CREATE creates; ALTER modifies.
2. DROP removes the object; TRUNCATE removes only the rows.
3. DELETE is DML; TRUNCATE is DDL.
4. DELETE supports WHERE; TRUNCATE does not.
5. ALTER can rename columns; RENAME TABLE changes table names.
6. TRUNCATE resets AUTO_INCREMENT; ordinary InnoDB DELETE does not reset it merely because rows were deleted.
7. Ordinary permanent-table DDL statements cause implicit commits.
8. Atomic DDL does not mean user-initiated ROLLBACK.
9. Each command has its own privilege requirements and restrictions.

## 18. Official MySQL Documentation

Use the official MySQL 8.4 Reference Manual for detailed syntax and behavior.

1. [CREATE TABLE Statement](https://dev.mysql.com/doc/refman/8.4/en/create-table.html)
2. [ALTER TABLE Statement](https://dev.mysql.com/doc/refman/8.4/en/alter-table.html)
3. [DROP TABLE Statement](https://dev.mysql.com/doc/refman/8.4/en/drop-table.html)
4. [TRUNCATE TABLE Statement](https://dev.mysql.com/doc/refman/8.4/en/truncate-table.html)
5. [RENAME TABLE Statement](https://dev.mysql.com/doc/refman/8.4/en/rename-table.html)
6. [DELETE Statement](https://dev.mysql.com/doc/refman/8.4/en/delete.html)
7. [Statements That Cause an Implicit Commit](https://dev.mysql.com/doc/refman/8.4/en/implicit-commit.html)
8. [Atomic DDL](https://dev.mysql.com/doc/refman/8.4/en/atomic-ddl.html)
9. [Privileges Provided by MySQL](https://dev.mysql.com/doc/refman/8.4/en/privileges-provided.html)
