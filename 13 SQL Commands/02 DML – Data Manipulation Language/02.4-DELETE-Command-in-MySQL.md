# DELETE Statement in MySQL

## 1. Introduction to DELETE

`DELETE` is a DML (Data Manipulation Language) statement in MySQL used to remove existing rows from a table.

After inserting records into a table, we may sometimes need to remove records that are no longer required.

For example, we may need to:

- Delete a particular employee record.
- Delete records that satisfy a condition.
- Delete multiple records from a table.
- Delete records using a subquery.
- Delete records using JOIN conditions.
- Delete selected rows in a particular order using LIMIT.

The DELETE statement removes rows from a table. It does not remove the table structure itself.

## 2. Basic Syntax of DELETE

```sql
DELETE FROM table_name
WHERE condition;
```

### Explanation

- `DELETE` specifies that rows must be removed.
- `FROM` identifies the table from which rows must be deleted.
- `table_name` is the target table.
- `WHERE` specifies the condition for selecting rows to delete.
- `condition` determines which rows qualify for deletion.

### Important

The WHERE clause is optional in MySQL.

If WHERE is omitted, all rows in the target table are deleted.

The table structure remains available after deleting its rows.

**Warning:** Always examine the WHERE condition before executing DELETE on important tables.

## 3. Deleting a Single Row

We can delete one particular row by using a condition that uniquely identifies it.

### Syntax

```sql
DELETE FROM table_name
WHERE primary_key_column = value;
```

### Example Using EMP

```sql
DELETE FROM EMP
WHERE EMP_ID = employee_id;
```

`employee_id` is a placeholder, not an actual EMP record.

### Explanation

1. DELETE identifies the operation.
2. FROM specifies EMP as the target table.
3. WHERE identifies the record to remove.
4. MySQL deletes the row satisfying the condition, if it exists.

### Important

Using a PRIMARY KEY in the WHERE condition is generally safer when deleting one particular record because a PRIMARY KEY uniquely identifies a row.

## 4. Deleting Multiple Rows

DELETE can remove multiple rows that satisfy a condition.

### Syntax

```sql
DELETE FROM table_name
WHERE condition;
```

### Example Using EMP

```sql
DELETE FROM EMP
WHERE DEPT_ID = department_id;
```

The department identifier is a placeholder.

### Explanation

1. MySQL examines rows in EMP.
2. It evaluates the WHERE condition.
3. Every row satisfying the condition is selected for deletion.
4. The matching rows are deleted.

If several rows satisfy the condition, all those rows can be deleted.

If no rows satisfy the condition, no rows are deleted.

## 5. DELETE Without WHERE

The WHERE clause is optional.

When WHERE is omitted, DELETE removes every row from the target table.

### Syntax

```sql
DELETE FROM table_name;
```

### Example

```sql
DELETE FROM EMP;
```

This statement targets all rows in EMP.

**Warning:** Do not execute this example against your practice table. It is included only to explain the effect of omitting WHERE.

### Important Points

1. All rows are deleted.
2. The table structure remains.
3. Columns and their definitions remain.
4. Indexes and constraints remain.
5. The table can receive new rows later.
6. For InnoDB, the operation can be rolled back if it is part of an uncommitted transaction.

### Interview Question

**What happens if WHERE is omitted in DELETE?**

All rows in the target table are deleted, but the table itself remains.

## 6. DELETE Using Comparison Operators

Comparison operators can be used in the WHERE condition to select rows.

| Operator | Meaning |
|---|---|
| `=` | Equal to |
| `!=` | Not equal to |
| `<>` | Not equal to |
| `>` | Greater than |
| `<` | Less than |
| `>=` | Greater than or equal to |
| `<=` | Less than or equal to |

### Example

```sql
DELETE FROM EMP
WHERE SALARY > salary_limit;
```

This targets rows whose salary is greater than the specified limit.

The value is a placeholder.

## 7. DELETE Using Logical Operators

Logical operators combine multiple conditions.

### 7.1 AND

All specified conditions must be TRUE.

```sql
DELETE FROM EMP
WHERE DEPT_ID = department_id
AND JOB_ID = 'job_identifier';
```

### 7.2 OR

At least one condition must be TRUE.

```sql
DELETE FROM EMP
WHERE DEPT_ID = department_id
OR JOB_ID = 'job_identifier';
```

### 7.3 NOT

NOT reverses a condition.

```sql
DELETE FROM EMP
WHERE NOT (DEPT_ID = department_id);
```

### Important

Use parentheses when combining multiple AND and OR conditions so that the intended logic is clear.

## 8. DELETE Using IN and NOT IN

IN checks whether a value matches any value in a specified list or subquery.

### 8.1 IN

```sql
DELETE FROM EMP
WHERE DEPT_ID IN (value1, value2, value3);
```

This targets rows whose DEPT_ID matches one of the supplied values.

### 8.2 NOT IN

```sql
DELETE FROM EMP
WHERE DEPT_ID NOT IN (value1, value2, value3);
```

This targets rows whose DEPT_ID does not match any value in the list.

### Important

NULL values in a NOT IN list or subquery can affect the result because SQL uses three-valued logic.

Understand NULL behavior before using NOT IN in DELETE statements.

## 9. DELETE Using BETWEEN

BETWEEN checks whether a value falls within an inclusive range.

### Syntax

```sql
DELETE FROM table_name
WHERE numeric_column BETWEEN lower_value AND upper_value;
```

### Example Using EMP

```sql
DELETE FROM EMP
WHERE SALARY BETWEEN lower_limit AND upper_limit;
```

Both boundary values are included.

The condition is logically equivalent to:

```sql
WHERE SALARY >= lower_limit
AND SALARY <= upper_limit
```

## 10. DELETE Using LIKE

LIKE performs pattern matching on character values.

### Syntax

```sql
DELETE FROM table_name
WHERE character_column LIKE 'pattern';
```

### Wildcards

| Wildcard | Meaning |
|---|---|
| `%` | Matches zero or more characters |
| `_` | Matches exactly one character |

### Example Using EMP

```sql
DELETE FROM EMP
WHERE F_NAME LIKE 'A%';
```

This targets first names beginning with A.

### Important

The case sensitivity of LIKE depends on the column's collation and applicable comparison rules.

## 11. DELETE Using IS NULL and IS NOT NULL

IS NULL checks whether a column contains NULL.

IS NOT NULL checks whether a column contains a non-NULL value.

### IS NULL

```sql
DELETE FROM EMP
WHERE MANAGER_ID IS NULL;
```

### IS NOT NULL

```sql
DELETE FROM EMP
WHERE MANAGER_ID IS NOT NULL;
```

These are syntax examples only. Do not execute them against the established EMP records without first checking which rows match.

### Important

Do not use:

```sql
WHERE MANAGER_ID = NULL
```

Use IS NULL or IS NOT NULL for NULL checks.

## 12. DELETE Using a Subquery

A subquery can be used inside the WHERE clause of DELETE.

A subquery is a query written inside another SQL statement.

### General Syntax

```sql
DELETE FROM target_table
WHERE column_name IN (
    SELECT column_name
    FROM source_table
    WHERE condition
);
```

### Explanation

1. The inner SELECT retrieves values from the source table.
2. The outer DELETE uses those values to identify rows.
3. The WHERE condition determines which rows qualify.
4. Matching rows are deleted from the target table.

### Important Points

- A subquery can return one or multiple values when used with IN.
- The returned values must be compatible with the outer comparison.
- The subquery must be valid in the DELETE statement's context.
- Foreign-key constraints may prevent deletion of referenced rows.

### MySQL Target-Table Restriction

MySQL restricts modifying a table while directly selecting from the same table in certain subquery forms.

For example, a DELETE statement cannot always directly select from its own target table in a subquery.

A derived-table approach can be used in supported cases:

```sql
DELETE FROM target_table
WHERE column_name IN (
    SELECT column_name
    FROM (
        SELECT column_name
        FROM target_table
        WHERE condition
    ) AS derived_result
);
```

The derived table provides an intermediate query result. Whether this approach is valid depends on the statement, query structure, and MySQL's derived-table handling rules.

**Important:** Do not assume every self-referencing DELETE subquery is valid. Check the exact MySQL restriction and query form.

## 13. DELETE Using EXISTS

EXISTS checks whether a subquery returns at least one row.

It can be used in the WHERE clause of DELETE.

### Syntax

```sql
DELETE FROM target_table
WHERE EXISTS (
    SELECT 1
    FROM source_table
    WHERE matching_condition
);
```

### Explanation

1. MySQL evaluates the EXISTS condition.
2. The subquery checks whether matching rows exist.
3. If EXISTS is TRUE for an outer row, that row qualifies for deletion.
4. If EXISTS is FALSE, that row is not deleted.

### Important

EXISTS is a condition. It does not return the actual rows from the subquery as a value list.

The complete EXISTS and NOT EXISTS concepts are covered in Folder 12.

## 14. DELETE with ORDER BY

MySQL supports ORDER BY in single-table DELETE statements.

ORDER BY determines the order in which matching rows are considered for deletion.

### Syntax

```sql
DELETE FROM table_name
WHERE condition
ORDER BY column_name;
```

### Example Using EMP

```sql
DELETE FROM EMP
WHERE DEPT_ID = department_id
ORDER BY EMP_ID;
```

The department identifier is a placeholder.

### Important Points

1. ORDER BY is supported in single-table DELETE.
2. It controls the order in which matching rows are processed.
3. It does not determine which rows qualify; WHERE does that.
4. Without a limiting clause, all matching rows are deleted regardless of ordering.

## 15. DELETE with LIMIT

MySQL supports LIMIT in single-table DELETE statements.

LIMIT restricts the number of rows deleted.

### Syntax

```sql
DELETE FROM table_name
WHERE condition
LIMIT number_of_rows;
```

### Example Using EMP

```sql
DELETE FROM EMP
WHERE DEPT_ID = department_id
LIMIT number_of_rows;
```

The values are placeholders.

### Explanation

1. MySQL identifies rows satisfying the WHERE condition.
2. LIMIT restricts the number of rows deleted.
3. No more than the specified number of matching rows is deleted.

### Important Points

- LIMIT is supported in single-table DELETE.
- It limits the number of rows deleted.
- Without ORDER BY, the specific rows selected may not be predictable.
- Use ORDER BY when a particular deletion order is required.

## 16. DELETE with ORDER BY and LIMIT

ORDER BY and LIMIT can be used together in single-table DELETE.

This is useful when deleting a limited number of matching rows according to a specified order.

### Syntax

```sql
DELETE FROM table_name
WHERE condition
ORDER BY column_name
LIMIT number_of_rows;
```

### Example Using EMP

```sql
DELETE FROM EMP
WHERE DEPT_ID = department_id
ORDER BY EMP_ID
LIMIT number_of_rows;
```

The values are placeholders.

### Explanation

1. WHERE identifies matching rows.
2. ORDER BY arranges the matching rows according to EMP_ID.
3. LIMIT restricts the number of rows deleted.
4. Only the selected number of matching rows is deleted.

### Important

Use a deterministic ordering, preferably involving a unique key, when the exact rows to delete matter.

## 17. DELETE IGNORE

MySQL supports the IGNORE modifier in DELETE syntax.

### Syntax

```sql
DELETE IGNORE FROM table_name
WHERE condition;
```

### Purpose

IGNORE changes the handling of certain errors encountered during deletion.

For example, when a deletion encounters certain errors involving duplicate-key or data-conversion behavior in applicable execution contexts, MySQL may convert certain errors into warnings and continue processing.

### Important Points

1. IGNORE does not suppress every possible error.
2. Foreign-key restrictions can still prevent deletion.
3. Other statement errors can still cause failure.
4. The exact behavior depends on the error and storage engine.

**Important:** Do not use IGNORE as a general solution for deletion errors.

## 18. DELETE Modifiers

MySQL supports modifiers in DELETE syntax.

### 18.1 LOW_PRIORITY

LOW_PRIORITY delays DELETE execution until other readers have finished accessing the table.

Its effect is relevant mainly to storage engines that use table-level locking, such as MyISAM.

It does not provide the same behavior for InnoDB.

### 18.2 QUICK

QUICK is a modifier available for certain DELETE operations.

It can affect index maintenance behavior for storage engines such as MyISAM.

It is not a general performance improvement and is not useful for InnoDB.

### 18.3 IGNORE

IGNORE changes the handling of certain errors encountered during DELETE.

### Important

These modifiers have storage-engine-specific behavior. Do not assume they provide identical results across all MySQL storage engines.

## 19. DELETE with JOIN

MySQL supports deleting rows using JOIN conditions.

This is commonly called DELETE with JOIN or multi-table DELETE.

### General Syntax

```sql
DELETE target_table
FROM target_table
JOIN source_table
ON target_table.common_column = source_table.common_column
WHERE condition;
```

### Explanation

- DELETE identifies the table whose rows must be removed.
- FROM introduces the tables involved in the statement.
- JOIN combines related rows.
- ON specifies the relationship.
- WHERE optionally restricts the matching rows.

### Example Using Established Tables

The established EMP and DEPT tables have this relationship:

`EMP.DEPT_ID = DEPT.DEPT_ID`

A DELETE with JOIN can use this relationship to identify employee rows for deletion based on department information.

The actual statement must clearly identify which table's rows should be deleted.

### Important

In multi-table DELETE, the tables named in the DELETE target list determine which tables have rows removed.

Joining a table does not automatically mean that its rows are also deleted.

The complete DELETE with JOIN topic is explained in its own dedicated file.

## 20. Multi-Table DELETE Syntax Variations

MySQL supports more than one syntax form for multi-table DELETE.

### 20.1 DELETE ... FROM ... USING

```sql
DELETE target_table
FROM target_table
JOIN source_table
ON matching_condition;
```

### 20.2 DELETE ... USING

```sql
DELETE FROM target_table
USING target_table
JOIN source_table
ON matching_condition;
```

Both forms can be used for multi-table DELETE operations.

### 20.3 Deleting from Multiple Target Tables

```sql
DELETE target_table1, target_table2
FROM target_table1
JOIN target_table2
ON matching_condition
WHERE condition;
```

This form specifies multiple target tables.

### Important Points

1. Multi-table DELETE can remove rows from one or more target tables.
2. The target list determines which tables are modified.
3. JOIN conditions determine how related rows are matched.
4. Multi-table DELETE does not support ORDER BY or LIMIT.
5. Foreign-key constraints can affect whether deletion succeeds.

## 21. Single-Table DELETE vs Multi-Table DELETE

| Single-table DELETE | Multi-table DELETE |
|---|---|
| Deletes rows from one target table | Can delete rows from multiple target tables |
| Supports WHERE | Supports WHERE |
| Supports ORDER BY | Does not support ORDER BY |
| Supports LIMIT | Does not support LIMIT |
| Can use subqueries | Can use joins and subqueries |
| Uses one deletion target | Can specify multiple deletion targets |

### Important

A statement can join multiple tables but still delete rows from only one table.

The DELETE target list determines which table rows are removed.

## 22. DELETE with PARTITION

MySQL supports deleting rows from partitioned tables using a PARTITION clause.

### Syntax

```sql
DELETE FROM table_name
PARTITION (partition_name)
WHERE condition;
```

### Important Points

1. The PARTITION clause identifies the partition or partitions from which rows can be deleted.
2. The WHERE condition selects the rows to remove.
3. Only matching rows in the specified partitions are deleted.
4. If no rows match, no rows are deleted.
5. Partition names must exist in the table definition.

Partitioning is a separate table-level topic. This section explains only its use with DELETE.

## 23. DELETE and Foreign Key Constraints

Foreign-key constraints maintain relationships between tables.

The established practice tables contain this relationship:

`EMP.DEPT_ID` references `DEPT.DEPT_ID`.

This means EMP is the child table and DEPT is the referenced parent table for this relationship.

### What Happens When Deleting a Parent Row?

If a DEPT row is referenced by one or more EMP rows, deleting that department may be restricted by the foreign-key rule.

The result depends on the configured ON DELETE action.

Common actions include:

- RESTRICT
- NO ACTION
- CASCADE
- SET NULL

### RESTRICT and NO ACTION

Deletion is rejected when dependent child rows exist, subject to the foreign-key action and engine behavior.

For InnoDB, NO ACTION is treated as RESTRICT.

### CASCADE

Deleting the referenced parent row automatically deletes related child rows.

### SET NULL

Deleting the referenced parent row sets the corresponding child foreign-key values to NULL, provided the child column permits NULL.

### Important

Never assume that deleting a parent row automatically deletes its child rows.

The actual behavior depends on the foreign-key definition.

## 24. DELETE and Triggers

DELETE statements can activate applicable DELETE triggers.

MySQL supports:

- BEFORE DELETE triggers.
- AFTER DELETE triggers.

### BEFORE DELETE

Executes before a row is deleted.

It can be used to perform checks or other permitted operations before deletion.

### AFTER DELETE

Executes after the row has been successfully deleted.

### Important Points

1. Triggers execute according to their timing and event.
2. A multi-row DELETE can activate triggers for the affected rows.
3. Trigger errors can cause the DELETE operation to fail.
4. Trigger behavior depends on the storage engine and statement execution.

The complete trigger topic is covered separately.

## 25. DELETE and Transactions

DELETE can participate in transactions when the storage engine supports transactions.

InnoDB supports transactional DELETE operations.

### Example Using Placeholders

```sql
START TRANSACTION;

DELETE FROM EMP
WHERE EMP_ID = employee_id;

ROLLBACK;
```

### Explanation

1. START TRANSACTION begins a transaction.
2. DELETE attempts to remove the selected row.
3. ROLLBACK cancels the uncommitted deletion.

### Using COMMIT

```sql
START TRANSACTION;

DELETE FROM EMP
WHERE EMP_ID = employee_id;

COMMIT;
```

COMMIT makes the deletion permanent within the transaction.

**Important:** These examples use placeholders and are not intended to delete the established EMP records.

## 26. DELETE and AUTOCOMMIT

MySQL normally has autocommit enabled.

When autocommit is enabled, a successful standalone DELETE is committed automatically.

When an explicit transaction is active, the DELETE can remain uncommitted until COMMIT or ROLLBACK.

### Important

- AUTOCOMMIT controls automatic transaction commits.
- COMMIT saves the transaction.
- ROLLBACK cancels uncommitted transactional changes.
- These transaction operations are explained in the TCL section.

## 27. DELETE and Storage Engines

DELETE behavior depends partly on the storage engine.

### InnoDB

- Supports transactions.
- Supports ROLLBACK.
- Supports row-level locking.
- Enforces foreign-key constraints.
- Provides crash recovery mechanisms.

### Nontransactional Storage Engines

A nontransactional storage engine does not provide the same rollback guarantees as InnoDB.

A DELETE operation on a nontransactional table cannot generally be undone using ROLLBACK.

**Important:** Check the storage engine when transaction behavior matters.

## 28. DELETE and Locking

DELETE modifies existing rows and requires appropriate locks.

InnoDB uses row-level locking for many DELETE operations.

### Important Points

1. DELETE can acquire exclusive locks on rows being removed.
2. Concurrent transactions may need to wait for locks.
3. Locking behavior depends on the query, indexes, isolation level, and execution plan.
4. Large DELETE operations can affect other transactions.
5. Appropriate indexes can help reduce unnecessary row scanning and locking.

## 29. DELETE and Safe Update Mode

MySQL clients such as MySQL Workbench can provide Safe Update Mode.

This feature helps prevent accidental DELETE and UPDATE operations that could affect too many rows.

Depending on the client configuration, a DELETE may be rejected when it does not use an appropriate key condition or LIMIT.

### Important

Safe Update Mode is a client/session safety feature.

It is not a replacement for writing correct WHERE conditions.

A DELETE statement can still be logically incorrect even when Safe Update Mode is enabled.

## 30. DELETE and Privileges

DELETE requires the DELETE privilege on the target table or relevant columns.

### Important Points

1. Table-level DELETE privilege allows deleting rows from the table.
2. Column-level privileges do not generally provide DELETE permission because deletion operates on rows.
3. DELETE statements that read other tables through subqueries or joins may also require appropriate SELECT privileges.
4. Multi-table DELETE requires the appropriate privileges for the tables involved in the operation.

## 31. DELETE and Affected Rows

After executing DELETE, MySQL reports information about the number of deleted rows.

### Example Execution Message

A client may display a message similar to:

```text
Query OK, rows affected: 3
```

This indicates that three rows were deleted.

### Important Points

1. If three rows are deleted, the affected-row count is generally three.
2. If no rows satisfy the WHERE condition, zero rows are deleted.
3. Deleted rows are no longer available in the table after the operation is committed.
4. In an explicit transaction, uncommitted deletions can still be rolled back when supported by the storage engine.

Unlike UPDATE, DELETE does not have a distinction between matched rows and unchanged rows: a successfully deleted row is removed.

## 32. DELETE vs TRUNCATE vs DROP

These three statements have different purposes.

| Feature | DELETE | TRUNCATE | DROP |
|---|---|---|---|
| Purpose | Removes rows | Removes all rows | Removes the table object |
| WHERE | Supported | Not supported | Not applicable |
| Selected rows | Yes | No | No |
| Table structure | Preserved | Preserved | Removed |
| Index definitions | Preserved | Preserved | Removed with table |
| Foreign-key restrictions | Depend on relationships and actions | Has specific restrictions | Has specific restrictions |
| Triggers | DELETE triggers can execute | Does not activate DELETE triggers | Does not execute DELETE triggers |
| AUTO_INCREMENT | Normally not reset by ordinary DELETE | Reset to its initial value for the table | Table and its counter are removed |
| Transaction behavior | Can be rolled back for uncommitted InnoDB changes | Causes an implicit commit and is not undone by ordinary ROLLBACK | DDL implicit-commit behavior applies |
| Typical use | Removing selected or all rows | Quickly emptying a table | Removing the table itself |

### Important Difference

**DELETE**

Removes rows and supports WHERE.

**TRUNCATE**

Removes all rows without processing a WHERE condition.

**DROP**

Removes the table object itself, including its definition.

### Important MySQL Note

TRUNCATE TABLE is a DDL statement in MySQL, not an ordinary transactional DELETE.

For InnoDB, ordinary ROLLBACK cannot undo a completed TRUNCATE TABLE operation.

## 33. DELETE vs TRUNCATE: Detailed Explanation

Although both DELETE and TRUNCATE can empty a table, their internal behavior is different.

### DELETE

```sql
DELETE FROM table_name;
```

- Deletes rows using the DELETE statement.
- Can delete selected rows using WHERE.
- Activates applicable DELETE triggers.
- Can be rolled back before commit when using a transactional storage engine.
- Does not normally reset the AUTO_INCREMENT counter.

### TRUNCATE

```sql
TRUNCATE TABLE table_name;
```

- Removes all rows.
- Does not support WHERE.
- Does not activate DELETE triggers.
- Causes an implicit commit.
- Resets the AUTO_INCREMENT counter to its initial value.
- Is treated as DDL in MySQL.

## 34. DELETE and AUTO_INCREMENT

Ordinary DELETE does not normally reset the AUTO_INCREMENT counter.

### Example Syntax

```sql
DELETE FROM table_name;
```

After deleting all rows, the next generated AUTO_INCREMENT value is not necessarily reset to the first value.

### TRUNCATE Difference

```sql
TRUNCATE TABLE table_name;
```

TRUNCATE resets the AUTO_INCREMENT counter to its initial value for the table.

### Important

Do not confuse deleting all rows with resetting the AUTO_INCREMENT counter.

## 35. Common DELETE Errors

| Error situation | Explanation |
|---|---|
| Safe update mode error | Client safety settings reject the statement |
| Cannot delete or update a parent row | A foreign-key relationship prevents deletion |
| Access denied | Required DELETE privilege is missing |
| Unknown table or column | Referenced object or column does not exist |
| Subquery returns multiple rows | A scalar subquery returns more than one row |
| Lock wait timeout | The operation waited too long for a required lock |
| Deadlock found | Transactions conflict in a way that produces a deadlock |
| Cannot delete from target table | The query violates a MySQL target-table restriction |

Exact error wording can vary by MySQL version and circumstances.

## 36. Common Mistakes

### Mistake 1: Forgetting WHERE

Without WHERE, every row in the target table is deleted.

### Mistake 2: Using an Incorrect Condition

An incorrect condition may delete unintended rows.

### Mistake 3: Assuming DELETE Removes the Table

DELETE removes rows, not the table structure.

### Mistake 4: Confusing DELETE and TRUNCATE

DELETE supports WHERE, whereas TRUNCATE removes all rows.

### Mistake 5: Assuming DELETE Resets AUTO_INCREMENT

Ordinary DELETE does not normally reset the AUTO_INCREMENT counter.

### Mistake 6: Assuming DELETE Activates TRUNCATE Triggers

TRUNCATE does not activate DELETE triggers.

### Mistake 7: Ignoring FOREIGN KEY Constraints

Deleting a referenced parent row may be restricted or may affect child rows according to the configured ON DELETE action.

### Mistake 8: Assuming Every DELETE Can Be Rolled Back

Rollback depends on transaction state and storage engine support.

### Mistake 9: Assuming LIMIT Selects Predictable Rows Without ORDER BY

Without a deterministic ordering, the specific matching rows deleted by LIMIT may not be predictable.

### Mistake 10: Using NOT IN Without Understanding NULL

NULL values can affect NOT IN results.

### Mistake 11: Assuming JOIN Deletes Every Joined Table

Only tables specified in the DELETE target list have rows deleted.

### Mistake 12: Using IGNORE to Hide Errors

IGNORE changes the handling of certain errors; it does not make every deletion valid.

## 37. Best Practices

1. Always inspect the WHERE condition before executing DELETE.
2. Run a SELECT with the same condition to check which rows will be affected.
3. Use a PRIMARY KEY condition when deleting one particular record.
4. Use transactions for important deletions when the storage engine supports them.
5. Use ORDER BY with LIMIT when the exact rows to delete matter.
6. Understand foreign-key relationships before deleting parent records.
7. Avoid unrestricted DELETE statements on important tables.
8. Back up important data before large deletion operations.
9. Verify the number of affected rows.
10. Understand the difference between DELETE, TRUNCATE, and DROP.
11. Test complex DELETE statements in a safe environment.
12. Avoid disabling foreign-key checks as a substitute for maintaining referential integrity.

## 38. Interview Questions and Answers

**Q1. What is DELETE in MySQL?**

DELETE is a DML statement used to remove existing rows from a table.

**Q2. What is the basic syntax of DELETE?**

```sql
DELETE FROM table_name
WHERE condition;
```

**Q3. Is WHERE mandatory in DELETE?**

No. Without WHERE, all rows in the target table are deleted.

**Q4. Does DELETE remove the table structure?**

No. DELETE removes rows but preserves the table structure.

**Q5. Can DELETE remove one particular row?**

Yes. A suitable WHERE condition, preferably using a PRIMARY KEY, can identify the row.

**Q6. Can DELETE remove multiple rows?**

Yes. All rows satisfying the WHERE condition can be deleted.

**Q7. Can DELETE use comparison operators?**

Yes. Operators such as =, !=, <>, >, <, >=, and <= can be used in conditions.

**Q8. Can DELETE use logical operators?**

Yes. AND, OR, and NOT can be used in the WHERE condition.

**Q9. Can DELETE use a subquery?**

Yes. Subqueries can be used in DELETE conditions, subject to MySQL's restrictions.

**Q10. What is EXISTS in DELETE?**

EXISTS checks whether a subquery returns at least one row and can be used to determine which rows qualify for deletion.

**Q11. Can DELETE use ORDER BY?**

Yes. Single-table DELETE supports ORDER BY.

**Q12. Can DELETE use LIMIT?**

Yes. Single-table DELETE supports LIMIT to restrict the number of rows deleted.

**Q13. Can multi-table DELETE use ORDER BY and LIMIT?**

No. Multi-table DELETE does not support these clauses.

**Q14. What is DELETE IGNORE?**

It changes the handling of certain errors encountered during DELETE.

**Q15. What is DELETE with JOIN?**

It is a MySQL-supported statement that deletes rows based on relationships between joined tables.

**Q16. Can DELETE remove rows from multiple tables?**

Yes. Multi-table DELETE can specify multiple target tables.

**Q17. What happens if a referenced parent row is deleted?**

The result depends on the foreign-key ON DELETE action, such as RESTRICT, CASCADE, or SET NULL.

**Q18. Does DELETE activate triggers?**

Yes. Applicable BEFORE DELETE and AFTER DELETE triggers can execute.

**Q19. Can DELETE be rolled back?**

Yes, when it is an uncommitted transaction operation on a transactional storage engine such as InnoDB.

**Q20. Does DELETE reset AUTO_INCREMENT?**

Ordinary DELETE does not normally reset the AUTO_INCREMENT counter.

**Q21. What is the difference between DELETE and TRUNCATE?**

DELETE can remove selected rows using WHERE. TRUNCATE removes all rows and is treated as a DDL statement in MySQL.

**Q22. What is the difference between DELETE and DROP?**

DELETE removes rows while preserving the table. DROP removes the table object itself.

**Q23. Does TRUNCATE activate DELETE triggers?**

No. TRUNCATE does not activate DELETE triggers.

**Q24. What is the purpose of QUICK in DELETE?**

QUICK is a modifier that can affect index maintenance behavior for certain storage engines, particularly MyISAM.

**Q25. What is the purpose of LOW_PRIORITY in DELETE?**

It delays the DELETE until other readers have finished accessing the table where the storage engine supports the relevant locking behavior.

**Q26. What happens if no rows match the DELETE condition?**

No rows are deleted, and the affected-row count is zero.

**Q27. What privilege is required for DELETE?**

The executing account needs the appropriate DELETE privilege on the target table.

**Q28. Can DELETE be used with partitioned tables?**

Yes. MySQL supports an optional PARTITION clause for DELETE on partitioned tables.

## 39. Summary

DELETE is a DML statement used to remove existing rows from MySQL tables.

Remember these important points:

1. DELETE removes rows from a table.
2. WHERE selects the rows to delete.
3. Without WHERE, all rows are deleted.
4. The table structure remains after DELETE.
5. DELETE supports comparison and logical operators.
6. DELETE supports IN, NOT IN, BETWEEN, LIKE, IS NULL, and IS NOT NULL.
7. DELETE can use subqueries and EXISTS.
8. Single-table DELETE supports ORDER BY and LIMIT.
9. MySQL supports DELETE IGNORE and certain DELETE modifiers.
10. MySQL supports DELETE with JOIN and multi-table DELETE.
11. Foreign-key constraints can restrict deletion or cause related rows to be affected.
12. DELETE can activate applicable triggers.
13. DELETE can participate in transactions when supported by the storage engine.
14. Ordinary DELETE does not normally reset AUTO_INCREMENT.
15. DELETE, TRUNCATE, and DROP have different purposes and behavior.

## 40. Official MySQL Documentation

Refer to the official MySQL 8.4 Reference Manual:

1. [DELETE Statement](https://dev.mysql.com/doc/refman/8.4/en/delete.html)
2. [DELETE with Multiple Tables](https://dev.mysql.com/doc/refman/8.4/en/delete.html)
3. [Subqueries](https://dev.mysql.com/doc/refman/8.4/en/subqueries.html)
4. [InnoDB Transaction Model](https://dev.mysql.com/doc/refman/8.4/en/innodb-transaction-model.html)
5. [MySQL Triggers](https://dev.mysql.com/doc/refman/8.4/en/triggers.html)
6. [Foreign Key Constraints](https://dev.mysql.com/doc/refman/8.4/en/create-table-foreign-keys.html)
7. [TRUNCATE TABLE Statement](https://dev.mysql.com/doc/refman/8.4/en/truncate-table.html)
