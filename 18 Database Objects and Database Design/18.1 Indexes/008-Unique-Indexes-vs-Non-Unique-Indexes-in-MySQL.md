# Unique Indexes vs Non-Unique Indexes in MySQL

## 1. Introduction

MySQL supports indexes that either enforce uniqueness or allow duplicate indexed key values.

The two important categories are:

1. Unique Index
2. Non-Unique Index

Both can help MySQL retrieve records efficiently, but they differ in how they handle duplicate values.

## 2. What Is a Unique Index?

A **Unique Index** ensures that duplicate indexed key values are not allowed.

It is used when a column or combination of columns must contain unique values.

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

This creates a UNIQUE index on the `EMAIL` column of the `EMP` table.

MySQL prevents duplicate non-NULL email values.

### Important characteristics

1. Duplicate non-NULL indexed values are not allowed.
2. A table can have multiple UNIQUE indexes.
3. A UNIQUE index can contain one or multiple columns.
4. Nullable columns are permitted.
5. Multiple NULL values are permitted for a single nullable indexed column.
6. MySQL automatically creates a unique index when a UNIQUE constraint is defined.

## 3. What Is a Non-Unique Index?

A **Non-Unique Index** is an index that allows duplicate indexed key values.

It helps MySQL locate records using indexed columns without enforcing uniqueness.

It is also called a regular index.

### Syntax

```sql
CREATE INDEX index_name
ON table_name (column_name);
```

### Example

```sql
CREATE INDEX idx_emp_dept_id
ON emp (dept_id);
```

This creates a regular index on the `DEPT_ID` column.

Multiple employees can belong to the same department, so duplicate department values are allowed.

### Important characteristics

1. Duplicate indexed values are allowed.
2. It can be created on one or multiple columns.
3. It can help improve data retrieval performance.
4. It does not enforce uniqueness.
5. It requires additional storage.

## 4. Difference Between Unique and Non-Unique Indexes

| Feature | Unique Index | Non-Unique Index |
|---|---|---|
| Duplicate indexed values | Not allowed for duplicate non-NULL key values. | Allowed. |
| NULL values | Permitted if columns are nullable. | Permitted if columns are nullable. |
| Main purpose | Enforces uniqueness and supports retrieval. | Supports retrieval. |
| Multiple indexes per table | Multiple are allowed. | Multiple are allowed. |
| Composite columns | Supported. | Supported. |
| Storage requirement | Requires additional storage. | Requires additional storage. |

## 5. Understanding Duplicate Values

Consider a UNIQUE index on the `EMAIL` column.

```sql
CREATE UNIQUE INDEX idx_emp_email
ON emp (email);
```

Suppose the table contains:

| EMAIL |
|---|
| akash@example.com |
| john@example.com |
| meghana@example.com |

If we attempt to insert another row with `john@example.com`, MySQL rejects the operation because that non-NULL value already exists.

Now consider a regular index on `DEPT_ID`.

```sql
CREATE INDEX idx_emp_dept_id
ON emp (dept_id);
```

The `DEPT_ID` column can contain repeated values because multiple employees may belong to the same department.

The regular index allows these duplicate values.

## 6. Unique Index on Multiple Columns

A UNIQUE index can be created using multiple columns.

### Syntax

```sql
CREATE UNIQUE INDEX index_name
ON table_name (column1, column2);
```

The combination of indexed values must be unique when all indexed components are non-NULL.

For example:

```sql
CREATE UNIQUE INDEX idx_example
ON table_name (column1, column2);
```

The combination of `column1` and `column2` cannot be duplicated when both values are non-NULL.

Individual values may repeat.

For example, the same `column1` value can appear in different rows if the combination with `column2` remains unique.

## 7. Unique Index and Primary Key

A PRIMARY KEY automatically creates a unique index.

However, a PRIMARY KEY and a UNIQUE index are not identical.

| Feature | Primary Key | Unique Index |
|---|---|---|
| Duplicate values | Not allowed. | Not allowed for duplicate non-NULL key values. |
| NULL values | Not allowed. | Nullable columns can contain NULL. |
| Number per table | One PRIMARY KEY constraint. | Multiple UNIQUE indexes. |
| Automatic index | Yes. | Yes, when defined as a UNIQUE constraint. |
| Purpose | Uniquely identifies each row. | Enforces uniqueness. |

## 8. How to Identify Unique and Non-Unique Indexes

We can use `SHOW INDEX` to inspect index information.

### Syntax

```sql
SHOW INDEX FROM table_name;
```

### Example

```sql
SHOW INDEX FROM emp;
```

One important output column is `Non_unique`.

| Non_unique | Meaning |
|---:|---|
| 0 | Unique index |
| 1 | Non-unique index |

For example:

- `Non_unique = 0` indicates a unique index.
- `Non_unique = 1` indicates a non-unique index.

The `PRIMARY` index also appears as unique.

## 9. When Should We Use Each Index?

### Use a UNIQUE Index When:

- A column must contain unique values.
- Duplicate identifiers must be prevented.
- A combination of columns must be unique.
- A business rule requires uniqueness.

### Use a Non-Unique Index When:

- A column contains repeated values.
- Queries frequently filter using that column.
- A column is used in suitable JOIN conditions.
- A query workload benefits from an additional data access path.

The correct index depends on the data rules and query workload.

## 10. Common Mistakes

### Mistake 1: Assuming a UNIQUE index allows no NULL values

MySQL permits NULL values in UNIQUE indexes when the indexed columns are nullable.

### Mistake 2: Assuming a non-unique index prevents duplicates

A regular index allows duplicate values.

### Mistake 3: Assuming a UNIQUE index and PRIMARY KEY are identical

A PRIMARY KEY cannot contain NULL values, and only one PRIMARY KEY constraint is allowed per table.

### Mistake 4: Assuming a composite UNIQUE index requires every individual column to be unique

Only the combination of indexed values must be unique when all components are non-NULL.

### Mistake 5: Assuming a UNIQUE index always makes queries faster than a regular index

Both index types can support data retrieval. Their main difference is the uniqueness rule they enforce.

## 11. Interview Questions and Answers

### Q1. What is a UNIQUE index?

A UNIQUE index prevents duplicate non-NULL indexed key values.

### Q2. What is a Non-Unique index?

A Non-Unique index allows duplicate indexed key values and helps retrieve records.

### Q3. What is the difference between UNIQUE and Non-Unique indexes?

A UNIQUE index enforces uniqueness, whereas a Non-Unique index allows duplicates.

### Q4. Can a table have multiple UNIQUE indexes?

Yes. A table can have multiple UNIQUE indexes.

### Q5. Can a UNIQUE index contain NULL values?

Yes. MySQL permits NULL values in UNIQUE indexes when the indexed columns are nullable.

### Q6. Can a Non-Unique index contain duplicate values?

Yes. Allowing duplicate values is its defining characteristic.

### Q7. Can we create a UNIQUE index on multiple columns?

Yes. It is called a composite UNIQUE index.

### Q8. How do you identify a UNIQUE index using SHOW INDEX?

Check the `Non_unique` column. A value of `0` indicates a unique index.

### Q9. Does a PRIMARY KEY automatically create a UNIQUE index?

Yes. MySQL automatically creates a unique index for the primary key.

### Q10. Which index should be used for a column containing repeated values?

A regular Non-Unique index can be used when query requirements justify indexing that column.

## Conclusion

Unique and Non-Unique indexes serve different purposes.

A UNIQUE index enforces uniqueness, while a Non-Unique index allows duplicate values.

Choosing the correct index depends on the data integrity requirements and the queries executed against the table.
