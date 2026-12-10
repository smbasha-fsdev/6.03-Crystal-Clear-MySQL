# TRUNCATE Command in MySQL

## 1. Introduction to TRUNCATE

`TRUNCATE TABLE` is a DDL statement in MySQL used to remove all rows from an existing table while retaining its table definition.

It is useful when the intention is to empty a table completely without dropping the table itself.

For example, after truncating a table:

- The table still exists.
- Its columns and data types remain defined.
- Its indexes and table definition remain.
- All rows are removed.
- Its AUTO_INCREMENT counter is reset to its starting value.

**Important:** TRUNCATE is classified as DDL in MySQL, even though its purpose is to remove table data.

## 2. Syntax of TRUNCATE

### 2.1 Basic Syntax

```sql
TRUNCATE TABLE table_name;
```

Explanation:

- `TRUNCATE` specifies the operation that empties the table.
- `TABLE` identifies the object as a table.
- `table_name` specifies the table to empty.

### 2.2 TRUNCATE Without the TABLE Keyword

MySQL also permits the TABLE keyword to be omitted.

```sql
TRUNCATE table_name;
```

Both forms perform the same operation.

However, using `TRUNCATE TABLE` is generally clearer because it explicitly identifies the object.

### 2.3 Important Syntax Rules

1. TRUNCATE operates on one table at a time.
2. It does not accept a WHERE clause.
3. It does not support deleting selected rows.
4. It does not provide an ORDER BY or LIMIT clause.
5. It requires the appropriate privilege.
6. It cannot ordinarily be rolled back like transactional DELETE operations.

## 3. How TRUNCATE Works

TRUNCATE removes all rows from the specified table.

Conceptually, MySQL performs the operation by dropping and recreating the table while retaining its definition.

This is why TRUNCATE can be faster than deleting rows individually, particularly for large tables.

### Conceptual Representation

Before TRUNCATE:

| ID | NAME | SALARY |
|---:|---|---:|
| 1 | Record A | 30000 |
| 2 | Record B | 40000 |
| 3 | Record C | 50000 |

Statement:

```sql
TRUNCATE TABLE table_name;
```

After TRUNCATE:

| ID | NAME | SALARY |
|---|---|---|
| | | |

The table remains, but it contains no rows.

The displayed records above are only a conceptual illustration of the operation, not additional records in the established practice tables.

## 4. What Happens After TRUNCATE?

When a table is truncated:

| Table characteristic | Result |
|---|---|
| Table definition | Retained |
| Column names | Retained |
| Column data types | Retained |
| Constraints | Retained as part of the table definition |
| Index definitions | Retained |
| Stored rows | Removed |
| AUTO_INCREMENT counter | Reset to its starting value |
| Table name | Retained |
| Table object | Retained |

The exact operational behavior also depends on the storage engine and MySQL's documented restrictions.

## 5. TRUNCATE and AUTO_INCREMENT

One important characteristic of TRUNCATE is that it resets the AUTO_INCREMENT counter.

Consider a table definition containing an AUTO_INCREMENT column.

```sql
CREATE TABLE table_name (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100)
);
```

Suppose the table has received several automatically generated IDs.

After executing:

```sql
TRUNCATE TABLE table_name;
```

The AUTO_INCREMENT counter is reset to its starting value, normally 1 unless another starting value has been configured.

### Important Points

1. TRUNCATE removes all existing rows.
2. The AUTO_INCREMENT counter is reset.
3. The next automatically generated value starts from the configured starting value.
4. This differs from deleting individual rows.
5. The behavior is documented for InnoDB and MyISAM as well as other supported storage engines.

**Important:** Do not assume that DELETE and TRUNCATE have identical AUTO_INCREMENT behavior.

## 6. TRUNCATE Does Not Support WHERE

TRUNCATE always removes all rows from the specified table.

It does not support a WHERE clause.

### Valid Syntax

```sql
TRUNCATE TABLE table_name;
```

### Invalid Syntax

```sql
TRUNCATE TABLE table_name
WHERE condition;
```

The second statement is invalid because TRUNCATE does not support WHERE.

If only selected records need to be removed, use DELETE with an appropriate WHERE condition.

For example, using the established EMP table:

```sql
DELETE FROM EMP
WHERE EMP_ID = 1;
```

This removes only the matching EMP record, provided the statement is successfully executed.

**Warning:** This DELETE example is for understanding syntax. Do not execute it if you need to retain that record.

## 7. TRUNCATE and Foreign-Key Constraints

Foreign-key relationships are an important restriction when using TRUNCATE.

A foreign key establishes a relationship between a child table and a referenced parent table.

### 7.1 Referenced Parent Table

Consider this conceptual relationship:

- Parent table: `parent_table`
- Child table: `child_table`
- Foreign key: `child_table.parent_id` references `parent_table.id`

If another table references the table being truncated, MySQL does not permit TRUNCATE for InnoDB and NDB tables under the documented foreign-key restriction.

For example:

```sql
TRUNCATE TABLE parent_table;
```

This can fail when another table has a foreign-key constraint referencing `parent_table`.

### 7.2 Why Does MySQL Restrict TRUNCATE?

TRUNCATE is not processed as a sequence of ordinary row-by-row DELETE operations.

Therefore, MySQL does not perform the normal foreign-key deletion behavior that would occur with DELETE.

This prevents TRUNCATE from bypassing the integrity requirements of referencing tables.

### 7.3 Self-Referential Foreign Keys

A foreign key that references another column within the same table is a self-referential foreign key.

MySQL permits TRUNCATE for a table with a self-referential foreign key, subject to the documented conditions.

### 7.4 Important Warning About FOREIGN_KEY_CHECKS

Disabling foreign-key checks should not be treated as a general solution for truncating a referenced InnoDB or NDB table.

The documented restriction still applies.

If the table is referenced by another table, examine the relationship and choose an appropriate operation.

## 8. TRUNCATE and DELETE Triggers

TRUNCATE does not activate DELETE triggers.

For example, if a table has an AFTER DELETE trigger, executing:

```sql
TRUNCATE TABLE table_name;
```

does not cause that DELETE trigger to execute for each removed row.

By comparison:

```sql
DELETE FROM table_name;
```

performs a DELETE operation on the table's rows and activates applicable DELETE triggers.

This difference is important when a database uses triggers for auditing, logging, or other business logic.

## 9. TRUNCATE and Transactions

TRUNCATE causes an implicit commit in MySQL.

An implicit commit means MySQL ends the active transaction as though COMMIT had been executed before processing the statement.

Therefore, TRUNCATE cannot be rolled back like an ordinary transactional DELETE operation.

### Example

```sql
START TRANSACTION;

UPDATE EMP
SET SALARY = 40000
WHERE EMP_ID = 1;

TRUNCATE TABLE table_name;

ROLLBACK;
```

The TRUNCATE statement causes an implicit commit.

Consequently:

1. The earlier UPDATE can be committed before TRUNCATE executes.
2. TRUNCATE removes all rows from the specified table.
3. The later ROLLBACK cannot undo the completed TRUNCATE.
4. The earlier UPDATE cannot be rolled back because it was already committed.

**Important:** This is a transaction-behavior illustration. It is not an instruction to truncate any of the established practice tables.

## 10. TRUNCATE and Atomic DDL

MySQL 8.4 supports atomic DDL for supported operations and storage engines.

Atomic DDL means that an operation is handled atomically with respect to server failures: it is either completed or recovered as not completed, rather than being left partially applied.

This is different from user transaction rollback.

Remember the distinction:

| Atomic DDL | Transaction rollback |
|---|---|
| Protects supported DDL operations against partial completion during server failure | Undoes supported uncommitted transactional changes |
| Relates to the server's DDL recovery behavior | Relates to a user's transaction |
| Does not make TRUNCATE user-rollbackable | Can undo eligible uncommitted DML operations |

Therefore, even though TRUNCATE can benefit from atomic DDL, it cannot ordinarily be undone using ROLLBACK.

## 11. TRUNCATE and Foreign-Key Checks: Important Distinction

Do not confuse these two situations:

1. A table contains a foreign key that references another table.
2. Another table contains a foreign key that references the table being truncated.

The important TRUNCATE restriction for InnoDB and NDB is the second situation: another table references the table being truncated.

A self-referential foreign key is permitted under the documented rules.

Always inspect the actual relationship direction before deciding whether TRUNCATE is permitted.

## 12. TRUNCATE and Table Locks

TRUNCATE cannot be performed if the current session holds an active table lock on the table.

For example, table locks acquired using LOCK TABLES can prevent a TRUNCATE operation.

This is another reason to understand the table's current usage and locking state before executing TRUNCATE.

## 13. TRUNCATE and Partitioned Tables

MySQL supports TRUNCATE on partitioned tables.

When a partitioned table is truncated:

- All rows are removed.
- The table definition remains.
- Its partitioning definition is preserved.
- The data and index files are dropped and recreated as part of the operation.

TRUNCATE applies to the entire table. It is not a command for truncating only one selected partition.

## 14. Privilege Required for TRUNCATE

TRUNCATE TABLE requires the `DROP` privilege on the table.

This is an important distinction.

A user who has permission to delete rows does not automatically have permission to truncate the table.

| Operation | Relevant privilege |
|---|---|
| DELETE FROM table | DELETE |
| TRUNCATE TABLE | DROP |

Always verify the privileges assigned to the account before executing TRUNCATE.

## 15. TRUNCATE and the Number of Affected Rows

TRUNCATE does not provide a meaningful count of the number of deleted rows.

MySQL commonly reports:

```text
Query OK, 0 rows affected
```

This does not mean that the table was already empty.

It means that TRUNCATE does not return a meaningful deleted-row count in the same way as DELETE.

Do not use the affected-row count from TRUNCATE to determine how many records were removed.

## 16. TRUNCATE and Binary Logging

TRUNCATE is treated as a DDL statement for binary logging and replication.

It is logged as a statement rather than as individual row-deletion events.

This is different from the row-based logging behavior that may be used for ordinary DML operations.

This distinction matters when understanding replication and database recovery.

## 17. Difference Between TRUNCATE, DELETE, and DROP

These three statements are frequently confused because all of them can result in records no longer being available.

However, their purposes and behaviors are different.

| Feature | TRUNCATE | DELETE | DROP |
|---|---|---|---|
| Category in MySQL | DDL | DML | DDL |
| Main purpose | Removes all rows | Removes selected or all rows | Removes an object |
| Removes all rows | Yes | Yes, if WHERE is omitted | Yes, when dropping a table |
| Removes selected rows | No | Yes | No |
| Supports WHERE | No | Yes | No |
| Retains table structure | Yes | Yes | No, for DROP TABLE |
| Resets AUTO_INCREMENT | Yes | Depends on storage engine and circumstances | Table is removed |
| Fires DELETE triggers | No | Yes, for affected rows | No |
| Ordinary transaction rollback | No | Yes, before commit for transactional tables | No |
| Requires DROP privilege | Yes | No; requires DELETE | Yes, for DROP TABLE |

### 17.1 TRUNCATE Example

```sql
TRUNCATE TABLE table_name;
```

Removes all rows and retains the table.

### 17.2 DELETE Example

```sql
DELETE FROM EMP
WHERE EMP_ID = 1;
```

Removes only the matching record and retains the EMP table.

### 17.3 DROP Example

```sql
DROP TABLE table_name;
```

Removes the table object and its stored records.

## 18. Difference Between TRUNCATE and DELETE Without WHERE

Both statements can remove all rows, but they are not identical.

| TRUNCATE TABLE | DELETE FROM table_name |
|---|---|
| DDL | DML |
| Removes all rows | Removes all rows when WHERE is omitted |
| Does not use row-by-row DELETE processing | Deletes rows using DML processing |
| Causes an implicit commit | Can participate in a transaction |
| Cannot ordinarily be rolled back | Can be rolled back before commit with InnoDB |
| Does not activate DELETE triggers | Activates applicable DELETE triggers |
| Resets AUTO_INCREMENT | InnoDB and MyISAM generally do not reset it through DELETE |
| Requires DROP privilege | Requires DELETE privilege |

### Important Performance Note

TRUNCATE is generally faster when the intention is to empty a table completely and its restrictions permit the operation.

DELETE may be more appropriate when:

- Only selected rows must be removed.
- DELETE triggers must execute.
- The operation must participate in a transaction.
- Foreign-key relationships prevent TRUNCATE.

## 19. When Should We Use TRUNCATE?

Use TRUNCATE when:

1. Every row in the table must be removed.
2. The table structure must remain.
3. DELETE triggers do not need to execute.
4. The foreign-key restrictions permit the operation.
5. The operation does not need ordinary transaction rollback.
6. The required DROP privilege is available.

Do not use TRUNCATE when only selected rows need to be removed.

In that situation, DELETE with WHERE is the appropriate command.

## 20. Common Mistakes

### Mistake 1: Assuming TRUNCATE removes the table

TRUNCATE removes all rows but retains the table definition.

### Mistake 2: Assuming TRUNCATE supports WHERE

TRUNCATE does not support WHERE. It always empties the entire table.

### Mistake 3: Assuming TRUNCATE is DML

In MySQL, TRUNCATE is classified as DDL.

### Mistake 4: Assuming ROLLBACK can restore truncated rows

TRUNCATE causes an implicit commit and cannot ordinarily be undone using ROLLBACK.

### Mistake 5: Assuming TRUNCATE fires DELETE triggers

It does not activate DELETE triggers.

### Mistake 6: Assuming TRUNCATE and DELETE reset AUTO_INCREMENT identically

TRUNCATE resets the AUTO_INCREMENT counter. DELETE behavior depends on the storage engine and circumstances.

### Mistake 7: Assuming TRUNCATE works on every foreign-key-related table

InnoDB and NDB tables cannot be truncated when other tables have foreign-key constraints referencing them.

### Mistake 8: Assuming TRUNCATE requires DELETE privilege

TRUNCATE TABLE requires the DROP privilege.

### Mistake 9: Assuming 0 rows affected means no rows were removed

TRUNCATE does not return a meaningful deleted-row count.

### Mistake 10: Confusing atomic DDL with transaction rollback

Atomic DDL protects supported operations against partial completion during server failure. It does not make TRUNCATE reversible through user ROLLBACK.

## 21. Interview Questions and Answers

**Q1. What is TRUNCATE in MySQL?**

TRUNCATE TABLE is a DDL statement used to remove all rows from a table while retaining its structure.

**Q2. What is the syntax of TRUNCATE?**

```sql
TRUNCATE TABLE table_name;
```

**Q3. Is TABLE mandatory in TRUNCATE syntax?**

No. MySQL also permits `TRUNCATE table_name`.

**Q4. Is TRUNCATE DDL or DML in MySQL?**

TRUNCATE is classified as DDL.

**Q5. Does TRUNCATE remove the table structure?**

No. It retains the table definition.

**Q6. Does TRUNCATE support WHERE?**

No. TRUNCATE always removes all rows.

**Q7. What happens to AUTO_INCREMENT after TRUNCATE?**

The AUTO_INCREMENT counter is reset to its starting value.

**Q8. Does TRUNCATE cause an implicit commit?**

Yes. TRUNCATE TABLE causes an implicit commit.

**Q9. Can TRUNCATE be rolled back?**

No. It cannot ordinarily be undone using ROLLBACK.

**Q10. Does TRUNCATE fire DELETE triggers?**

No. TRUNCATE does not activate ON DELETE triggers.

**Q11. What privilege is required for TRUNCATE TABLE?**

The DROP privilege is required on the table.

**Q12. What is the difference between TRUNCATE and DELETE?**

TRUNCATE removes all rows as a DDL operation. DELETE is a DML operation that can remove selected rows or all rows and can participate in transactions.

**Q13. What is the difference between TRUNCATE and DROP?**

TRUNCATE removes all rows while retaining the table. DROP removes the table object itself.

**Q14. Can TRUNCATE remove selected records?**

No. Use DELETE with WHERE to remove selected records.

**Q15. Can a referenced InnoDB table be truncated?**

No. MySQL does not permit truncating an InnoDB table when another table has a foreign-key constraint referencing it.

**Q16. Can a table with a self-referential foreign key be truncated?**

Yes, under MySQL's documented TRUNCATE rules.

**Q17. Can TRUNCATE be used with partitioned tables?**

Yes. It removes the table's rows while preserving the partitioning definition.

**Q18. Does TRUNCATE return the number of deleted rows?**

No meaningful deleted-row count is returned. MySQL commonly reports zero rows affected.

**Q19. Is TRUNCATE generally faster than DELETE without WHERE?**

Yes. TRUNCATE is generally faster for emptying a table because it avoids ordinary row-by-row DML deletion processing.

**Q20. Does disabling foreign-key checks always allow TRUNCATE on a referenced InnoDB table?**

No. Disabling foreign-key checks should not be treated as a workaround for the documented TRUNCATE restriction.

**Q21. What is atomic DDL?**

Atomic DDL protects supported DDL operations from being left partially completed when a server failure occurs.

**Q22. Does atomic DDL mean TRUNCATE can be rolled back by the user?**

No. Atomic DDL and user transaction rollback are different concepts.

**Q23. Can TRUNCATE be executed while the session holds an active table lock on the table?**

No. TRUNCATE cannot be performed while the session holds an active table lock on that table.

**Q24. Does TRUNCATE remove indexes?**

No. The table's index definitions remain as part of the retained table definition.

**Q25. Does TRUNCATE remove constraints?**

No. The table definition, including its constraints, remains.

## 22. Summary

TRUNCATE TABLE is a DDL statement used to remove all rows from a table while retaining its structure.

Remember these important points:

1. TRUNCATE removes all rows.
2. The table definition remains.
3. It does not support WHERE, ORDER BY, or LIMIT.
4. It resets the AUTO_INCREMENT counter.
5. It does not activate DELETE triggers.
6. It causes an implicit commit.
7. It cannot ordinarily be rolled back.
8. It requires the DROP privilege.
9. InnoDB and NDB foreign-key relationships can prevent truncation.
10. It is generally faster than DELETE without WHERE when the intention is to empty the entire table.
11. It can be used with partitioned tables while preserving their partitioning definition.
12. Atomic DDL does not mean that a user can undo TRUNCATE using ROLLBACK.

## 23. Official MySQL Documentation

The following official MySQL 8.4 Reference Manual sections explain TRUNCATE and its related behavior.

1. [TRUNCATE TABLE Statement](https://dev.mysql.com/doc/refman/8.4/en/truncate-table.html)
2. [Statements That Cause an Implicit Commit](https://dev.mysql.com/doc/refman/8.4/en/implicit-commit.html)
3. [DELETE Statement](https://dev.mysql.com/doc/refman/8.4/en/delete.html)
4. [Atomic DDL](https://dev.mysql.com/doc/refman/8.4/en/atomic-ddl.html)
5. [InnoDB and Online DDL](https://dev.mysql.com/doc/refman/8.4/en/innodb-online-ddl.html)
