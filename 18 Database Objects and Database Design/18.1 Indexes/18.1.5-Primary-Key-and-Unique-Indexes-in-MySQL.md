# Primary Key and Unique Indexes in MySQL

## 1. Introduction

Primary Key and UNIQUE indexes are used to enforce uniqueness in MySQL tables.

Both prevent duplicate indexed key values, but they have important differences.

- A PRIMARY KEY uniquely identifies every row in a table.
- A UNIQUE index ensures that indexed key values are unique.

Understanding these differences is important when designing database tables.

## 2. Primary Key

A **Primary Key** is a column or combination of columns that uniquely identifies each row in a table.

When we define a PRIMARY KEY, MySQL automatically creates a corresponding unique index.

### Important characteristics

1. A table can have only one PRIMARY KEY constraint.
2. Duplicate primary key values are not allowed.
3. Primary key columns cannot contain NULL values.
4. A primary key can contain one column or multiple columns.
5. A primary key can be referenced by foreign key constraints.
6. InnoDB uses the primary key as its clustered index.

### Syntax: Defining a Primary Key During Table Creation

```sql
CREATE TABLE table_name (
    column1 INT PRIMARY KEY,
    column2 VARCHAR(100)
);
```

### Syntax: Defining a Primary Key Separately

```sql
CREATE TABLE table_name (
    column1 INT,
    column2 VARCHAR(100),
    PRIMARY KEY (column1)
);
```

### Example Using the Existing EMP Table

The `EMP_ID` column identifies employee records in the established `EMP` table.

We can inspect its primary key definition using:

```sql
SHOW INDEX FROM emp;
```

If `EMP_ID` is defined as the primary key, the output includes an index named `PRIMARY`.

## 3. Unique Index

A **UNIQUE Index** ensures that duplicate indexed key values are not allowed.

It is useful when a column or combination of columns must contain unique values but is not the table's primary key.

### Important characteristics

1. Duplicate indexed key values are not allowed.
2. A table can have multiple UNIQUE indexes.
3. A UNIQUE index can contain one or multiple columns.
4. Nullable columns can be included in a UNIQUE index.
5. For a single nullable column, multiple NULL values are permitted by MySQL.
6. A UNIQUE index is automatically created when a UNIQUE constraint is defined.

### Syntax

```sql
CREATE UNIQUE INDEX index_name
ON table_name (column_name);
```

### Example

```sql
CREATE UNIQUE INDEX idx_emp_email
ON emp (email);
```

This creates a UNIQUE index on the `EMAIL` column.

MySQL prevents duplicate non-NULL email values.

**Important:** This example is for understanding syntax. Execute it only if the existing data satisfies the uniqueness requirement and an equivalent index does not already exist.

## 4. Difference Between PRIMARY KEY and UNIQUE Index

| Feature | PRIMARY KEY | UNIQUE Index |
|---|---|---|
| Purpose | Uniquely identifies each row. | Prevents duplicate indexed key values. |
| Number per table | Only one primary key. | Multiple UNIQUE indexes are allowed. |
| Duplicate values | Not allowed. | Not allowed for indexed key values. |
| NULL values | Not allowed. | Nullable columns can contain NULL values. |
| Automatic index | Yes. | Yes. |
| Foreign key reference | Can be referenced. | Can also be referenced when the referenced key meets MySQL's foreign key requirements. |
| InnoDB role | Used as the clustered index. | Usually a secondary index. |

## 5. Can a Table Have Multiple UNIQUE Indexes?

Yes.

A table can have multiple UNIQUE indexes, provided each index has a valid definition.

For example, a table could have:

- A PRIMARY KEY on `EMP_ID`.
- A UNIQUE index on `EMAIL`.
- Another UNIQUE index on a different column or column combination.

The primary key and UNIQUE indexes enforce different uniqueness requirements.

## 6. Can a UNIQUE Index Contain NULL Values?

Yes.

MySQL permits NULL values in UNIQUE indexes.

For a UNIQUE index on a single nullable column, multiple rows can contain NULL because NULL is treated as a special value rather than an ordinary value equal to another NULL.

For example, conceptually:

| Email |
|---|
| user1@example.com |
| user2@example.com |
| NULL |
| NULL |

This is permitted by a UNIQUE index on that nullable column.

However, duplicate non-NULL values are rejected.

For composite UNIQUE indexes, MySQL's NULL behavior also matters: multiple rows can be permitted when at least one indexed component is NULL.

## 7. Composite Primary Key

A **Composite Primary Key** is a primary key created using two or more columns.

The combination of those columns must uniquely identify each row.

### Syntax

```sql
CREATE TABLE table_name (
    column1 INT,
    column2 INT,
    column3 VARCHAR(100),
    PRIMARY KEY (column1, column2)
);
```

In this example:

- `column1` is the first primary key column.
- `column2` is the second primary key column.
- The combination of both columns must be unique.
- Neither primary key column can contain NULL.

A composite primary key is useful when no single column alone is sufficient to uniquely identify a row.

## 8. Composite UNIQUE Index

A composite UNIQUE index ensures that the combination of multiple indexed columns is unique.

### Syntax

```sql
CREATE UNIQUE INDEX index_name
ON table_name (column1, column2);
```

The combination of `column1` and `column2` cannot be duplicated when both values are non-NULL.

Unlike a composite primary key, a composite UNIQUE index can include nullable columns.

## 9. Primary Key and UNIQUE Index in InnoDB

InnoDB uses a clustered index to organize table records.

The primary key is the clustered index when one is defined.

If no primary key exists, InnoDB selects an appropriate non-NULL UNIQUE index as the clustered index when available. Otherwise, it creates a hidden clustered index.

Secondary indexes in InnoDB contain the primary key columns as part of their index records. This helps InnoDB locate the corresponding clustered record.

## 10. Common Mistakes

### Mistake 1: Creating more than one PRIMARY KEY constraint

A table can have only one PRIMARY KEY constraint.

However, that primary key can contain multiple columns.

### Mistake 2: Assuming UNIQUE and PRIMARY KEY are identical

Both enforce uniqueness, but a primary key cannot contain NULL values and only one primary key can exist per table.

### Mistake 3: Assuming UNIQUE indexes allow duplicate non-NULL values

A UNIQUE index rejects duplicate non-NULL indexed key values.

### Mistake 4: Assuming a UNIQUE index permits only one NULL

MySQL allows multiple NULL values in a UNIQUE index.

### Mistake 5: Forgetting composite key column order

A composite key uses the combination of its columns. The order is part of the index definition and affects index access.

## 11. Interview Questions and Answers

### Q1. What is a Primary Key?

A Primary Key is a column or combination of columns that uniquely identifies every row in a table.

### Q2. What is a UNIQUE index?

A UNIQUE index ensures that duplicate indexed key values are not allowed.

### Q3. How many primary keys can a table have?

A table can have only one PRIMARY KEY constraint.

### Q4. Can a table have multiple UNIQUE indexes?

Yes. A table can have multiple UNIQUE indexes.

### Q5. What is the main difference between PRIMARY KEY and UNIQUE?

A primary key cannot contain NULL values and only one primary key constraint is allowed per table. Multiple UNIQUE indexes are allowed, and nullable UNIQUE columns can contain multiple NULL values.

### Q6. Can a UNIQUE index contain NULL values?

Yes. MySQL allows NULL values in UNIQUE indexes. A single nullable column can contain multiple NULL values.

### Q7. What is a composite primary key?

A composite primary key uses two or more columns together to uniquely identify each row.

### Q8. Can a composite UNIQUE index contain multiple columns?

Yes. A UNIQUE index can contain two or more columns.

### Q9. Does a PRIMARY KEY automatically create an index?

Yes. MySQL automatically creates a unique index for a primary key.

### Q10. Can a UNIQUE index be referenced by a foreign key?

Yes. A suitable UNIQUE index can be referenced by a foreign key, subject to MySQL's foreign key requirements.

### Q11. What is the clustered index in InnoDB?

The clustered index organizes the table's row data. InnoDB uses the primary key as the clustered index when one is defined.

### Q12. Can we create a PRIMARY KEY on multiple columns?

Yes. This is called a composite primary key.

## Conclusion

PRIMARY KEY and UNIQUE indexes both enforce uniqueness in MySQL.

A PRIMARY KEY uniquely identifies each row and does not allow NULL values. A UNIQUE index enforces uniqueness on its indexed columns and can allow multiple NULL values.

Understanding their differences helps us design reliable database structures.
