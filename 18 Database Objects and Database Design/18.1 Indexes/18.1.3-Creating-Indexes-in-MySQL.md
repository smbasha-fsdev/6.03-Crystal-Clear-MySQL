# Creating Indexes in MySQL

## 1. Introduction

In MySQL, we can create indexes to improve data retrieval performance.

An index can be created when a table is created or added to an existing table.

MySQL provides different ways to create indexes depending on the requirement.

The commonly used methods are:

1. Creating an index using `CREATE INDEX`.
2. Creating an index using `CREATE UNIQUE INDEX`.
3. Creating an index using `CREATE TABLE`.
4. Creating an index using `ALTER TABLE`.

## 2. Creating a Regular Index Using CREATE INDEX

The `CREATE INDEX` statement is used to create a regular (non-unique) index on an existing table.

### Syntax

```sql
CREATE INDEX index_name
ON table_name (column_name);
```

### Explanation

- `CREATE INDEX` – Creates a new index.
- `index_name` – Name assigned to the index.
- `ON` – Specifies the table on which the index is created.
- `table_name` – Name of the existing table.
- `column_name` – Column on which the index is created.

### Example

```sql
CREATE INDEX idx_emp_dept_id
ON emp (dept_id);
```

This creates an index named `idx_emp_dept_id` on the `DEPT_ID` column of the `EMP` table.

The index may help queries that filter or join using `DEPT_ID`.

For example:

```sql
SELECT *
FROM emp
WHERE dept_id = 22;
```

MySQL's optimizer decides whether to use the index for this query.

## 3. Creating a Unique Index

A UNIQUE index prevents duplicate indexed key values.

We use `CREATE UNIQUE INDEX` to create a unique index on an existing table.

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

Duplicate non-NULL email values are not permitted.

**Important:** This statement succeeds only if the existing data satisfies the uniqueness requirement. Also, this example assumes an equivalent UNIQUE index does not already exist.

## 4. Creating a Composite Index

A composite index is created using two or more columns.

### Syntax

```sql
CREATE INDEX index_name
ON table_name (column1, column2);
```

### Example

```sql
CREATE INDEX idx_emp_dept_salary
ON emp (dept_id, salary);
```

This creates an index using:

1. `DEPT_ID`
2. `SALARY`

The order of columns matters because MySQL can generally use the index efficiently for its leftmost column and leftmost combinations of columns.

For example:

```sql
SELECT *
FROM emp
WHERE dept_id = 22;
```

```sql
SELECT *
FROM emp
WHERE dept_id = 22
AND salary > 30000;
```

Both queries can potentially benefit from this index.

A query that filters only by `SALARY` generally cannot use this composite index as efficiently.

## 5. Creating an Index While Creating a Table

We can define indexes directly inside a `CREATE TABLE` statement.

This is useful when designing a new table.

### Syntax

```sql
CREATE TABLE table_name (
    column1 datatype,
    column2 datatype,
    INDEX index_name (column_name)
);
```

### Example

```sql
CREATE TABLE example_table (
    id INT,
    name VARCHAR(100),
    INDEX idx_name (name)
);
```

This creates:

- A table named `example_table`.
- An `id` column.
- A `name` column.
- A regular index named `idx_name` on `name`.

The example is a syntax demonstration, not a new practice table for the repository's SQL exercises.

### Creating a UNIQUE index inside CREATE TABLE

```sql
CREATE TABLE example_table (
    id INT,
    email VARCHAR(100),
    UNIQUE INDEX idx_email (email)
);
```

This creates a UNIQUE index on the `email` column.

## 6. Creating an Index Using ALTER TABLE

We can also add an index to an existing table using `ALTER TABLE`.

### 6.1 Adding a Regular Index

Syntax:

```sql
ALTER TABLE table_name
ADD INDEX index_name (column_name);
```

Example:

```sql
ALTER TABLE emp
ADD INDEX idx_emp_dept_id (dept_id);
```

This adds a regular index to the `DEPT_ID` column of the `EMP` table.

### 6.2 Adding a UNIQUE Index

Syntax:

```sql
ALTER TABLE table_name
ADD UNIQUE INDEX index_name (column_name);
```

Example:

```sql
ALTER TABLE emp
ADD UNIQUE INDEX idx_emp_email (email);
```

This adds a UNIQUE index on the `EMAIL` column.

The existing data must satisfy the uniqueness requirement.

### 6.3 Adding a Composite Index

Syntax:

```sql
ALTER TABLE table_name
ADD INDEX index_name (column1, column2);
```

Example:

```sql
ALTER TABLE emp
ADD INDEX idx_emp_dept_salary (dept_id, salary);
```

This adds a composite index using `DEPT_ID` and `SALARY`.

## 7. Creating an Index on Multiple Columns

An index can contain more than two columns.

### Syntax

```sql
CREATE INDEX index_name
ON table_name (column1, column2, column3);
```

The order of the columns determines the index's leftmost prefixes.

For example:

```sql
CREATE INDEX idx_example
ON table_name (column1, column2, column3);
```

This index can generally support searches using:

- `column1`
- `column1` and `column2`
- `column1`, `column2`, and `column3`

It is not generally as effective for searching only by `column2` or only by `column3`.

The optimizer may still consider other access methods depending on the query.

## 8. Important Rules While Creating Indexes

1. The table must exist when using `CREATE INDEX`.
2. The index name must be unique within the table.
3. A regular index allows duplicate values.
4. A UNIQUE index prevents duplicate indexed key values.
5. Existing data must satisfy a new UNIQUE index's requirements.
6. Composite index column order matters.
7. Indexes require additional storage.
8. Creating unnecessary indexes can increase the cost of INSERT, UPDATE, and DELETE operations.
9. Index definitions must use columns that exist in the specified table.
10. The storage engine and column data types determine which index features are supported.

## 9. How to Verify Whether an Index Was Created

After creating an index, we can use `SHOW INDEX`.

### Syntax

```sql
SHOW INDEX FROM table_name;
```

### Example

```sql
SHOW INDEX FROM emp;
```

This displays index information for the `EMP` table.

Important output columns include:

| Column | Meaning |
|---|---|
| `Table` | Table containing the index. |
| `Non_unique` | `0` means unique; `1` means non-unique. |
| `Key_name` | Name of the index. |
| `Seq_in_index` | Position of the column within the index. |
| `Column_name` | Indexed column name. |
| `Index_type` | Index structure type reported by MySQL. |

For a composite index, `SHOW INDEX` displays one row for each indexed column.

The `Seq_in_index` column helps identify the order of the columns.

## 10. Common Mistakes

### Mistake 1: Creating a UNIQUE index when duplicate values exist

```sql
CREATE UNIQUE INDEX idx_emp_email
ON emp (email);
```

If duplicate non-NULL email values already exist, MySQL rejects the statement.

### Mistake 2: Confusing CREATE INDEX with CREATE TABLE

`CREATE INDEX` adds an index to an existing table.

An index can also be defined inside `CREATE TABLE` when creating a new table.

### Mistake 3: Ignoring column order in a composite index

An index on `(dept_id, salary)` is not equivalent to an index on `(salary, dept_id)`.

Choose the order according to the queries that need support.

### Mistake 4: Creating unnecessary indexes

Every additional index requires storage and may increase the cost of modifying table data.

Create indexes based on actual query requirements.

## 11. Interview Questions and Answers

### Q1. How do you create an index in MySQL?

Using the `CREATE INDEX` statement:

```sql
CREATE INDEX index_name
ON table_name (column_name);
```

### Q2. How do you create a UNIQUE index?

Using:

```sql
CREATE UNIQUE INDEX index_name
ON table_name (column_name);
```

### Q3. Can we create an index while creating a table?

Yes. We can define an index inside the `CREATE TABLE` statement.

### Q4. Can we add an index to an existing table using ALTER TABLE?

Yes. We can use `ALTER TABLE ... ADD INDEX`.

### Q5. How do you create a composite index?

Specify multiple columns inside the index definition:

```sql
CREATE INDEX idx_name
ON table_name (column1, column2);
```

### Q6. How do you check the indexes of a table?

Using:

```sql
SHOW INDEX FROM table_name;
```

### Q7. What does Non_unique = 0 mean in SHOW INDEX?

It indicates that the index is unique.

### Q8. Can a UNIQUE index be created if duplicate values already exist?

No. MySQL rejects the creation if existing non-NULL indexed key values violate the uniqueness requirement.

### Q9. Does the order of columns matter in a composite index?

Yes. Column order determines the leftmost prefixes that can be used efficiently.

### Q10. Can a table have multiple indexes?

Yes. A table can have multiple indexes, subject to MySQL's limits and the table's design.

## Conclusion

MySQL allows indexes to be created using `CREATE INDEX`, `CREATE UNIQUE INDEX`, `CREATE TABLE`, and `ALTER TABLE`.

We should choose the appropriate index type and column order according to the table structure and query requirements.

After creating an index, `SHOW INDEX` can be used to verify its definition.
