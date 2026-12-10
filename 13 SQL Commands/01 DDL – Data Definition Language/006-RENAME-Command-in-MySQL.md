# RENAME Command in MySQL

## 1. Introduction to RENAME

`RENAME TABLE` is a DDL statement in MySQL used to change the name of an existing table.

It changes the table's name without removing its stored records or changing its column definitions.

For example, a table named `old_table` can be renamed to `new_table`.

After renaming:

- The table continues to exist.
- Its records are retained.
- Its columns and data types remain unchanged.
- Its indexes and constraints remain associated with the table.
- The old table name is replaced by the new name.

**Important:** RENAME changes the table name. It does not rename individual columns.

## 2. Syntax of RENAME TABLE

### 2.1 Basic Syntax

```sql
RENAME TABLE old_table_name TO new_table_name;
```

Explanation:

- `RENAME TABLE` specifies the rename operation.
- `old_table_name` is the existing table name.
- `TO` separates the old and new names.
- `new_table_name` is the name to assign to the table.

### 2.2 Example Using Generic Table Names

```sql
RENAME TABLE old_table TO new_table;
```

This changes the name from `old_table` to `new_table`.

The table's existing records and definition are retained.

The names in this example are syntax placeholders, not additional practice tables.

## 3. Renaming a Table Using ALTER TABLE

MySQL also supports renaming a table through `ALTER TABLE`.

### Syntax

```sql
ALTER TABLE old_table_name
RENAME TO new_table_name;
```

### Example

```sql
ALTER TABLE old_table
RENAME TO new_table;
```

This performs the same basic table-renaming operation.

### Important Difference

Both statements can rename a table, but `RENAME TABLE` has an additional capability: it can rename multiple tables in one statement.

`ALTER TABLE ... RENAME TO` is used for renaming one table in that statement.

## 4. Renaming Multiple Tables in One Statement

MySQL supports renaming multiple tables using a single `RENAME TABLE` statement.

### Syntax

```sql
RENAME TABLE
    old_table1 TO new_table1,
    old_table2 TO new_table2,
    old_table3 TO new_table3;
```

### Explanation

1. Each old table name is followed by `TO`.
2. The new name follows `TO`.
3. Commas separate individual rename operations.
4. All listed operations belong to one statement.
5. Rename operations are performed from left to right.

### Important Point

For storage engines supporting atomic DDL, the multi-table rename is atomic only when all named tables use a storage engine that supports atomic DDL.

If an error occurs during a supported atomic rename operation, the operation does not leave only some of the requested renames completed.

## 5. Order of Multiple Rename Operations

Multiple rename operations are performed from left to right.

This order is important when renaming tables whose names overlap.

### Example: Swapping Two Table Names

Suppose two existing tables have these names:

- `old_table`
- `new_table`

The requirement is to exchange their names.

A direct rename would create a name conflict because `new_table` already exists.

A temporary intermediate name can be used.

```sql
RENAME TABLE
    old_table TO temporary_table,
    new_table TO old_table,
    temporary_table TO new_table;
```

### Step-by-Step Explanation

**Step 1**

```sql
old_table TO temporary_table
```

The original `old_table` receives the intermediate name `temporary_table`.

**Step 2**

```sql
new_table TO old_table
```

The original `new_table` receives the name `old_table`.

**Step 3**

```sql
temporary_table TO new_table
```

The original `old_table`, now named `temporary_table`, receives the name `new_table`.

### Final Result

| Original table | Final table name |
|---|---|
| old_table | new_table |
| new_table | old_table |

**Important:** The intermediate name must not already be occupied by another table or view.

## 6. Renaming a Table in Another Database

MySQL allows a table to be moved from one database to another using `RENAME TABLE`.

This is done by specifying the database name along with the table name.

### Syntax

```sql
RENAME TABLE
    old_database.old_table
TO
    new_database.new_table;
```

### Explanation

- `old_database` identifies the database containing the existing table.
- `old_table` identifies the table to move.
- `new_database` identifies the destination database.
- `new_table` specifies the table's name in the destination database.

### Important Points

1. The source and destination databases must exist.
2. The destination table name must be available.
3. The required privileges must be granted.
4. The table is moved rather than copied.
5. The operation can be platform-dependent when the databases are located on different file systems.

### Important Restriction: Tables with Triggers

If a table has triggers, attempting to rename it into a different database fails with a `Trigger in wrong schema` error.

Therefore, cross-database renaming requires checking whether the table has triggers.

## 7. Renaming a Table with Foreign-Key Relationships

Foreign-key relationships must be considered before renaming a table.

MySQL InnoDB automatically updates foreign-key references when a referenced table is renamed, subject to constraint-name conflict restrictions.

### Important Points

1. Foreign-key relationships are maintained when supported by the rename operation.
2. References pointing to the renamed table are updated automatically.
3. Foreign-key constraint names may also be adjusted under MySQL's naming rules.
4. If an automatically adjusted constraint name conflicts with an existing constraint name, the rename can fail.
5. In that situation, the conflicting foreign-key constraints may need to be dropped and recreated.

### Important Note

Do not assume that renaming a parent table removes its child-table relationships.

The relationships remain, and MySQL updates the relevant foreign-key metadata.

## 8. Renaming a Table with CHECK Constraints

MySQL also handles certain CHECK constraint names during table renaming.

Constraint names beginning with the old table name followed by `_chk_` are adjusted to reflect the new table name.

For example, a CHECK constraint named:

```text
old_table_chk_1
```

may be renamed to:

```text
new_table_chk_1
```

This automatic adjustment applies to names following the documented naming convention.

Do not assume that every user-defined constraint name is automatically rewritten.

## 9. Renaming a Table with Indexes

Indexes belong to the table.

Renaming the table does not remove its indexes.

After renaming:

- The table retains its index definitions.
- Primary keys remain.
- Unique indexes remain.
- Other indexes remain.
- The indexes continue to belong to the renamed table.

RENAME TABLE does not rename individual indexes.

Index creation, deletion, and modification are separate topics.

## 10. Renaming a Temporary Table

`RENAME TABLE` cannot be used to rename a TEMPORARY table in MySQL.

Use `ALTER TABLE` instead.

### Syntax

```sql
ALTER TABLE old_temporary_table
RENAME TO new_temporary_table;
```

This is an important distinction between ordinary tables and temporary tables.

Temporary tables are session-specific objects, and their renaming follows this separate rule.

## 11. Renaming Views

MySQL also permits the `RENAME TABLE` statement to rename views.

### Syntax

```sql
RENAME TABLE old_view_name TO new_view_name;
```

### Important Restriction

A view cannot be renamed into a different database using RENAME TABLE.

Also, privileges granted specifically to the old view name are not automatically transferred to the new name.

The required privileges must be reviewed and granted again where necessary.

**Note:** Views are separate database objects. Their complete structure and behavior are covered in the relevant database-object documentation, not in this command lesson.

## 12. Privileges Required for RENAME TABLE

Renaming a table requires the following privileges in MySQL 8.4:

| Privilege | Required on |
|---|---|
| ALTER | Original table |
| DROP | Original table |
| CREATE | Destination table name in the destination database |
| INSERT | Destination table name in the destination database |

The privilege requirements apply to the rename operation even though the table's records are not being inserted through an ordinary INSERT statement.

### Important Point

A user who has only SELECT permission cannot rename a table.

The required privileges must be granted before executing the statement.

## 13. What Happens to Existing Table Privileges?

Privileges granted specifically to a table or view are not automatically migrated to its new name.

After renaming:

- The table has a new name.
- Existing table-specific grants are not automatically transferred to the new name.
- Required privileges must be reviewed and assigned to the renamed object.

This is important in applications where different users have different permissions on individual tables.

## 14. RENAME TABLE and Metadata Locks

RENAME TABLE requires metadata locks.

Metadata locks protect database objects while operations are performed on them.

Important points:

1. MySQL obtains metadata locks for the involved tables.
2. Rename operations can wait when other sessions hold conflicting metadata locks.
3. MySQL acquires locks in name order.
4. Lock acquisition order can affect concurrent operations.
5. With the required table-locking conditions satisfied, the rename operation prevents other sessions from accessing the affected tables while the rename is in progress.

### RENAME TABLE with LOCK TABLES

A table locked using `LOCK TABLES` can be renamed when it is held with a WRITE lock, subject to MySQL's documented conditions.

A table held with a READ lock cannot be renamed using the same operation.

## 15. RENAME TABLE and Transactions

RENAME TABLE is a DDL statement and causes an implicit commit.

This means that an active transaction is implicitly committed before the rename operation is performed.

### Important Points

1. RENAME TABLE is not ordinary transactional DML.
2. It causes an implicit commit.
3. A later ROLLBACK cannot undo a completed rename.
4. Do not assume that renaming a table can be reversed using transaction rollback.

### Atomic DDL vs Transaction Rollback

MySQL 8.4 supports atomic DDL for RENAME TABLE operations when all named tables use storage engines that support atomic DDL.

Atomic DDL protects the operation against partial completion during a server failure.

However, atomic DDL does not mean that a user can undo the rename using ROLLBACK.

These are two different concepts:

| Atomic DDL | Transaction rollback |
|---|---|
| Protects supported DDL operations against partial completion during server failure | Undoes eligible uncommitted transactional changes |
| Relates to DDL recovery | Relates to transaction management |
| Does not make RENAME TABLE user-rollbackable | Can undo supported uncommitted DML operations |

## 16. RENAME TABLE and Existing Destination Names

The destination name must be available.

If a table or view already exists with the requested destination name, the rename operation can fail.

### Example

```sql
RENAME TABLE old_table TO existing_table;
```

If `existing_table` already exists, MySQL cannot simply overwrite it using this statement.

You must resolve the name conflict before renaming.

**Important:** Do not assume that RENAME TABLE supports `IF EXISTS` or `IF NOT EXISTS` clauses. The MySQL 8.4 RENAME TABLE syntax does not provide these options.

## 17. RENAME TABLE and Atomic DDL

MySQL 8.4 supports atomic DDL for RENAME TABLE when the named tables use storage engines that support atomic DDL.

Atomic DDL means the operation is either fully completed or recovered as not completed if a server failure interrupts it.

For multiple-table rename operations, the atomicity condition applies to all named tables.

If even one named table uses a storage engine that does not support atomic DDL, the multi-table operation is not guaranteed to be atomic.

**Important:** Atomic DDL is not the same as user transaction rollback.

## 18. Difference Between RENAME TABLE and ALTER TABLE RENAME

Both statements can rename a table.

| RENAME TABLE | ALTER TABLE ... RENAME TO |
|---|---|
| Uses RENAME TABLE syntax | Uses ALTER TABLE syntax |
| Can rename multiple tables in one statement | Renames one table in the statement |
| Can move a table between databases | Can also move a table between databases |
| Cannot rename TEMPORARY tables | Can rename TEMPORARY tables |
| Can rename views | ALTER TABLE is used for table operations |

### RENAME TABLE Syntax

```sql
RENAME TABLE old_table TO new_table;
```

### ALTER TABLE Syntax

```sql
ALTER TABLE old_table
RENAME TO new_table;
```

Choose the statement according to the requirement.

## 19. Difference Between RENAME, DROP, and CREATE

These commands perform different operations.

| Feature | RENAME TABLE | DROP TABLE | CREATE TABLE |
|---|---|---|---|
| Main purpose | Changes table name | Removes table | Creates a new table |
| Existing records | Retained | Removed with table | No existing records |
| Existing structure | Retained | Removed | Defines a new structure |
| Existing indexes | Retained | Removed | Defined during creation or added later |
| Existing table object | Retained under new name | Removed | New object created |

### RENAME Example

```sql
RENAME TABLE old_table TO new_table;
```

Changes the table name.

### DROP Example

```sql
DROP TABLE table_name;
```

Removes the table object.

### CREATE Example

```sql
CREATE TABLE table_name (
    id INT
);
```

Creates a new table definition.

## 20. Common Mistakes

### Mistake 1: Confusing RENAME with DROP

RENAME changes the table name. It does not delete the table.

### Mistake 2: Assuming RENAME removes records

The existing records remain in the renamed table.

### Mistake 3: Using RENAME TABLE for a temporary table

MySQL requires ALTER TABLE for renaming a TEMPORARY table.

### Mistake 4: Forgetting destination-name conflicts

The destination name must be available.

### Mistake 5: Assuming RENAME TABLE supports WHERE

RENAME TABLE does not operate on individual records. It renames the entire table.

### Mistake 6: Assuming RENAME TABLE supports IF EXISTS

MySQL 8.4 RENAME TABLE syntax does not provide an IF EXISTS clause.

### Mistake 7: Assuming RENAME TABLE can rename columns

It renames tables, not columns. Column renaming is performed through ALTER TABLE.

### Mistake 8: Ignoring foreign-key relationships

MySQL updates relevant foreign-key references, but constraint-name conflicts can cause the operation to fail.

### Mistake 9: Assuming table-specific privileges automatically move to the new name

Privileges granted specifically to the old table or view name are not automatically migrated.

### Mistake 10: Assuming ROLLBACK can undo RENAME TABLE

RENAME TABLE causes an implicit commit and cannot ordinarily be undone using ROLLBACK.

### Mistake 11: Assuming all multiple-table renames are atomic

Atomicity depends on all named tables using storage engines that support atomic DDL.

### Mistake 12: Assuming a table with triggers can always be moved to another database

A table with triggers cannot be renamed into a different database using RENAME TABLE.

## 21. Interview Questions and Answers

**Q1. What is RENAME TABLE in MySQL?**

RENAME TABLE is a DDL statement used to change the name of an existing table.

**Q2. What is the syntax of RENAME TABLE?**

```sql
RENAME TABLE old_table TO new_table;
```

**Q3. Does RENAME TABLE delete existing records?**

No. It retains all existing records.

**Q4. Does RENAME TABLE change the table structure?**

No. It changes the table name without changing its column definitions.

**Q5. Can we rename multiple tables in one statement?**

Yes. MySQL supports multiple rename operations separated by commas.

**Q6. In what order are multiple rename operations performed?**

They are performed from left to right.

**Q7. Can we swap two table names using RENAME TABLE?**

Yes. An intermediate name can be used to exchange the two names.

**Q8. Can RENAME TABLE move a table between databases?**

Yes. Database names can be specified with the source and destination table names.

**Q9. Can a table with triggers be moved to another database?**

No. MySQL reports a Trigger in wrong schema error when attempting this operation.

**Q10. Can RENAME TABLE rename a TEMPORARY table?**

No. Use ALTER TABLE to rename a TEMPORARY table.

**Q11. Can RENAME TABLE rename a view?**

Yes. However, a view cannot be renamed into a different database using RENAME TABLE.

**Q12. Does RENAME TABLE preserve indexes?**

Yes. Index definitions remain associated with the renamed table.

**Q13. What happens to foreign-key references after renaming a table?**

MySQL updates the relevant foreign-key references, subject to documented constraint-name conflict restrictions.

**Q14. What privileges are required for RENAME TABLE?**

ALTER and DROP privileges on the original table, and CREATE and INSERT privileges for the destination table name.

**Q15. Does RENAME TABLE cause an implicit commit?**

Yes. It causes an implicit commit.

**Q16. Can RENAME TABLE be rolled back?**

No. It cannot ordinarily be undone using ROLLBACK.

**Q17. What is the difference between RENAME TABLE and ALTER TABLE RENAME?**

Both can rename a table, but RENAME TABLE can rename multiple tables in one statement. ALTER TABLE can also be used to rename a TEMPORARY table.

**Q18. Does RENAME TABLE support IF EXISTS?**

No. MySQL 8.4 RENAME TABLE syntax does not provide IF EXISTS.

**Q19. What happens if the destination table name already exists?**

The rename operation fails because the destination name is occupied.

**Q20. What is atomic RENAME TABLE?**

For supported storage engines, MySQL performs the rename as an atomic DDL operation, protecting it against partial completion during a server failure.

**Q21. Does atomic RENAME TABLE mean that ROLLBACK can undo it?**

No. Atomic DDL and transaction rollback are different mechanisms.

**Q22. Does renaming a table automatically transfer table-specific privileges?**

No. Existing privileges granted specifically to the old table name are not automatically migrated.

**Q23. Can RENAME TABLE rename a column?**

No. Use ALTER TABLE for column renaming.

**Q24. Can RENAME TABLE rename a table while another session is using it?**

It may wait for conflicting metadata locks. The rename requires appropriate locks before it can proceed.

**Q25. Is RENAME TABLE a DDL statement in MySQL?**

Yes. It is classified as DDL.

## 22. Summary

RENAME TABLE is a DDL statement used to change the name of an existing table without removing its records or definition.

Remember these important points:

1. RENAME TABLE changes the table name.
2. Existing records remain available.
3. Existing columns, indexes, and constraints are retained.
4. Multiple tables can be renamed in one statement.
5. Multiple rename operations execute from left to right.
6. An intermediate name can be used to swap two table names.
7. A table can be moved between databases using qualified names.
8. Tables with triggers cannot be moved into another database using this statement.
9. Foreign-key references are updated subject to documented restrictions.
10. RENAME TABLE cannot rename TEMPORARY tables; use ALTER TABLE instead.
11. RENAME TABLE can rename views within the same database.
12. It causes an implicit commit.
13. It requires specific privileges.
14. Table-specific privileges are not automatically migrated to the new name.
15. Atomicity depends on the storage engines involved.

## 23. Official MySQL Documentation

The following official MySQL 8.4 Reference Manual sections provide further details.

1. [RENAME TABLE Statement](https://dev.mysql.com/doc/refman/8.4/en/rename-table.html)
2. [ALTER TABLE Statement](https://dev.mysql.com/doc/refman/8.4/en/alter-table.html)
3. [Statements That Cause an Implicit Commit](https://dev.mysql.com/doc/refman/8.4/en/implicit-commit.html)
4. [Atomic DDL](https://dev.mysql.com/doc/refman/8.4/en/atomic-ddl.html)
5. [Privileges Provided by MySQL](https://dev.mysql.com/doc/refman/8.4/en/privileges-provided.html)
6. [Metadata Locking](https://dev.mysql.com/doc/refman/8.4/en/metadata-locking.html)
