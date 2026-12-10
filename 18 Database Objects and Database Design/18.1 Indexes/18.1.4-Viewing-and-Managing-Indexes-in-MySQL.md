# Viewing and Managing Indexes in MySQL

## 1. Introduction

After creating indexes, we may need to inspect, verify, rename, or remove them.

MySQL provides several statements for managing indexes.

The commonly used statements are:

1. `SHOW INDEX`
2. `SHOW CREATE TABLE`
3. `CREATE INDEX`
4. `ALTER TABLE`
5. `DROP INDEX`

This document explains how to view and manage indexes in MySQL.

## 2. Viewing Indexes Using SHOW INDEX

The `SHOW INDEX` statement displays information about the indexes defined on a table.

### Syntax

```sql
SHOW INDEX FROM table_name;
```

### Example

```sql
SHOW INDEX FROM emp;
```

This displays the index information for the `EMP` table.

### Important output columns

| Column | Description |
|---|---|
| `Table` | Name of the table containing the index. |
| `Non_unique` | `0` indicates a unique index; `1` indicates a non-unique index. |
| `Key_name` | Name of the index. |
| `Seq_in_index` | Position of the column within the index. |
| `Column_name` | Name of the indexed column. |
| `Collation` | Index ordering information, such as ascending or descending. |
| `Cardinality` | Estimated number of distinct values in the index. |
| `Index_type` | Index structure type, such as BTREE or FULLTEXT. |
| `Comment` | Additional index information. |

**Important:** `Cardinality` is an estimate, not necessarily the exact number of distinct values. It may change when index statistics are updated.

## 3. Viewing Index Information Using SHOW CREATE TABLE

The `SHOW CREATE TABLE` statement displays the SQL definition used to create a table.

It also shows the table's index definitions.

### Syntax

```sql
SHOW CREATE TABLE table_name;
```

### Example

```sql
SHOW CREATE TABLE emp;
```

The output includes:

- Column definitions.
- Data types.
- NULL and NOT NULL properties.
- Default values.
- Primary key definitions.
- UNIQUE key definitions.
- Other index definitions.
- Foreign key constraints.
- Table options.

This is useful when we want to inspect the overall table structure and its indexes together.

## 4. Viewing Indexes Using INFORMATION_SCHEMA.STATISTICS

MySQL provides metadata about table indexes through the `INFORMATION_SCHEMA.STATISTICS` table.

We can query it to retrieve index information.

### Syntax

```sql
SELECT *
FROM INFORMATION_SCHEMA.STATISTICS
WHERE TABLE_SCHEMA = 'database_name'
AND TABLE_NAME = 'table_name';
```

### Example

```sql
SELECT
    INDEX_NAME,
    COLUMN_NAME,
    NON_UNIQUE,
    SEQ_IN_INDEX,
    INDEX_TYPE
FROM INFORMATION_SCHEMA.STATISTICS
WHERE TABLE_SCHEMA = DATABASE()
AND TABLE_NAME = 'emp';
```

### Explanation

- `INFORMATION_SCHEMA.STATISTICS` contains index metadata.
- `INDEX_NAME` displays the index name.
- `COLUMN_NAME` displays the indexed column.
- `NON_UNIQUE` indicates whether duplicate key values are allowed.
- `SEQ_IN_INDEX` displays the column position within the index.
- `INDEX_TYPE` displays the index structure type.
- `DATABASE()` returns the current database name.

This query displays index information for the `EMP` table in the currently selected database.

## 5. Renaming an Index

MySQL supports renaming an index using `ALTER TABLE ... RENAME INDEX`.

### Syntax

```sql
ALTER TABLE table_name
RENAME INDEX old_index_name TO new_index_name;
```

### Example

```sql
ALTER TABLE emp
RENAME INDEX idx_emp_dept_id TO idx_department;
```

This renames the index `idx_emp_dept_id` to `idx_department`.

**Important:** The old index must exist, and the new name must not conflict with another index name on the same table.

Renaming an index does not change the columns on which the index is defined.

## 6. Dropping an Index

Sometimes an index is no longer required.

We can remove an index using `DROP INDEX`.

### Syntax

```sql
DROP INDEX index_name
ON table_name;
```

### Example

```sql
DROP INDEX idx_department
ON emp;
```

This removes the index named `idx_department` from the `EMP` table.

The table and its rows remain unchanged.

Only the specified index is removed.

## 7. Dropping an Index Using ALTER TABLE

We can also remove an index using `ALTER TABLE ... DROP INDEX`.

### Syntax

```sql
ALTER TABLE table_name
DROP INDEX index_name;
```

### Example

```sql
ALTER TABLE emp
DROP INDEX idx_department;
```

This performs the same index-removal operation as the previous example.

**Note:** Do not use `DROP INDEX` to remove a PRIMARY KEY. A primary key is removed using `ALTER TABLE ... DROP PRIMARY KEY`, subject to foreign key and other table-definition restrictions.

## 8. Difference Between Viewing and Managing Statements

| Statement | Purpose |
|---|---|
| `SHOW INDEX` | Displays indexes of a table. |
| `SHOW CREATE TABLE` | Displays the table definition, including indexes. |
| `INFORMATION_SCHEMA.STATISTICS` | Provides queryable index metadata. |
| `ALTER TABLE ... RENAME INDEX` | Renames an index. |
| `DROP INDEX ... ON` | Removes an index. |
| `ALTER TABLE ... DROP INDEX` | Removes an index. |

## 9. Important Points to Remember

1. `SHOW INDEX` displays index information for a table.
2. `SHOW CREATE TABLE` displays the complete table definition, including index definitions.
3. `INFORMATION_SCHEMA.STATISTICS` provides index metadata that can be queried.
4. `CARDINALITY` is an estimated value.
5. `ALTER TABLE ... RENAME INDEX` renames an existing index.
6. `DROP INDEX` removes an index without deleting table rows.
7. Dropping an index may affect query performance.
8. A primary key is removed using `DROP PRIMARY KEY`, not ordinary `DROP INDEX`.
9. An index required by a foreign key constraint may not be removable until the dependency is addressed.
10. Index changes modify the table definition and are DDL operations.

## 10. Common Mistakes

### Mistake 1: Forgetting the table name in DROP INDEX

Incorrect:

```sql
DROP INDEX idx_department;
```

Correct:

```sql
DROP INDEX idx_department
ON emp;
```

The `ON table_name` clause is required by MySQL's `DROP INDEX` syntax.

### Mistake 2: Using the wrong index name

Before renaming or dropping an index, check its exact name:

```sql
SHOW INDEX FROM emp;
```

### Mistake 3: Assuming DROP INDEX deletes table data

`DROP INDEX` removes the index only. It does not delete the table or its records.

### Mistake 4: Trying to drop a primary key using DROP INDEX

Use:

```sql
ALTER TABLE table_name
DROP PRIMARY KEY;
```

This removes the primary key definition, but it may fail if other table constraints or foreign key dependencies prevent the change.

## 11. Interview Questions and Answers

### Q1. How do you view all indexes of a table?

Using:

```sql
SHOW INDEX FROM table_name;
```

### Q2. How do you view a table definition along with its indexes?

Using:

```sql
SHOW CREATE TABLE table_name;
```

### Q3. What is INFORMATION_SCHEMA.STATISTICS?

It is a metadata table that provides information about indexes defined in MySQL tables.

### Q4. How do you rename an index?

Using:

```sql
ALTER TABLE table_name
RENAME INDEX old_index_name TO new_index_name;
```

### Q5. How do you delete an index?

Using:

```sql
DROP INDEX index_name
ON table_name;
```

### Q6. Can we drop an index using ALTER TABLE?

Yes. We can use:

```sql
ALTER TABLE table_name
DROP INDEX index_name;
```

### Q7. Does dropping an index delete the table records?

No. It removes only the index, not the table records.

### Q8. How do you drop a primary key?

Using:

```sql
ALTER TABLE table_name
DROP PRIMARY KEY;
```

### Q9. What does the Non_unique column indicate?

It indicates whether the index allows duplicate indexed key values. `0` means unique, while `1` means non-unique.

### Q10. Is Cardinality an exact value?

No. It is an estimate of the number of distinct values in the index.

## Conclusion

MySQL provides statements to inspect, rename, and remove indexes.

`SHOW INDEX`, `SHOW CREATE TABLE`, and `INFORMATION_SCHEMA.STATISTICS` help us inspect index definitions. `ALTER TABLE` and `DROP INDEX` help us manage them.

Understanding these operations is important for maintaining table structures and managing query performance.
