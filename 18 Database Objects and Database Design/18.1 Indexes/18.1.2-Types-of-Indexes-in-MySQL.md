# Types of Indexes in MySQL

## 1. Introduction

MySQL supports different types of indexes to improve data retrieval and enforce data rules.

Each index type serves a particular purpose.

The commonly used index types in MySQL are:

1. Primary Key Index
2. Unique Index
3. Regular (Non-Unique) Index
4. Composite Index
5. Full-Text Index
6. Spatial Index

These types differ in their purpose, supported data, and usage.

## 2. Primary Key Index

A **Primary Key Index** is an index created automatically when we define a PRIMARY KEY constraint on a table.

A primary key uniquely identifies each row in a table.

### Important characteristics

- A primary key does not allow duplicate values.
- A primary key does not allow NULL values.
- A table can have only one PRIMARY KEY constraint.
- A primary key can contain one column or multiple columns.
- InnoDB uses a clustered index for the primary key.

### Syntax

```sql
CREATE TABLE table_name (
    column_name datatype PRIMARY KEY
);
```

We can also define a primary key separately:

```sql
CREATE TABLE table_name (
    column1 datatype,
    column2 datatype,
    PRIMARY KEY (column1)
);
```

### Example

The `EMP` table has an `EMP_ID` column that identifies employee records. If that column is defined as its primary key, MySQL automatically creates the corresponding primary key index.

## 3. Unique Index

A **Unique Index** ensures that duplicate values are not allowed in the indexed column or combination of columns.

It is useful when a column must contain unique values.

### Important characteristics

- Duplicate indexed key values are not allowed.
- A UNIQUE index can be created on one or multiple columns.
- A UNIQUE index can allow NULL values, depending on the indexed columns and their definitions.
- For a single nullable column, MySQL permits multiple NULL values in a UNIQUE index.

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

MySQL will reject duplicate non-NULL email values.

**Important:** Create this index only if the existing data satisfies the uniqueness requirement and an equivalent index does not already exist.

## 4. Regular (Non-Unique) Index

A **Regular Index**, also called a **Non-Unique Index**, helps MySQL locate rows using indexed column values.

Unlike a UNIQUE index, it allows duplicate values.

### Important characteristics

- Duplicate values are allowed.
- It can improve searches using the indexed column.
- It can be created on one or multiple columns.
- It does not enforce uniqueness.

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

It may help queries that search or join using `DEPT_ID`.

For example:

```sql
SELECT *
FROM emp
WHERE dept_id = 22;
```

The optimizer may choose the index when it considers it beneficial.

## 5. Composite Index

A **Composite Index**, also called a **Multi-Column Index**, is an index created using two or more columns.

It is useful when queries frequently search using combinations of columns.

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

This creates a composite index using:

1. `DEPT_ID` – First column
2. `SALARY` – Second column

### Understanding Column Order

The order of columns in a composite index is important.

For the index:

```sql
CREATE INDEX idx_emp_dept_salary
ON emp (dept_id, salary);
```

MySQL can generally use the index for searches involving:

- `DEPT_ID`
- `DEPT_ID` and `SALARY` together

However, it generally cannot use this index as efficiently for a search using only `SALARY`.

This behavior is called the **Leftmost Prefix Principle**.

### Example queries

Query using the first column:

```sql
SELECT *
FROM emp
WHERE dept_id = 22;
```

Query using both columns:

```sql
SELECT *
FROM emp
WHERE dept_id = 22
AND salary > 30000;
```

Query using only the second column:

```sql
SELECT *
FROM emp
WHERE salary > 30000;
```

The composite index beginning with `DEPT_ID` is generally not suitable for efficiently searching only by `SALARY`.

The optimizer may choose another available index or perform a table scan.

## 6. Full-Text Index

A **FULLTEXT Index** is used for text-search operations on supported character-based columns.

It is designed to search for words and terms within text rather than simply comparing an entire column value.

### Supported column types

MySQL supports FULLTEXT indexes on:

- `CHAR`
- `VARCHAR`
- `TEXT`

### Syntax

```sql
CREATE FULLTEXT INDEX index_name
ON table_name (column_name);
```

### Example

```sql
CREATE FULLTEXT INDEX idx_emp_name
ON emp (f_name);
```

This creates a FULLTEXT index on the `F_NAME` column.

A FULLTEXT index can be used with functions such as:

- `MATCH()`
- `AGAINST()`

### Important points

- FULLTEXT indexes are designed for text searching.
- They are different from ordinary B-tree indexes.
- Search behavior depends on the FULLTEXT parser, configuration, and search mode.
- They are supported by InnoDB and MyISAM.

## 7. Spatial Index

A **Spatial Index** is used for spatial data, such as geographic or geometric information.

It helps retrieve spatial data using spatial operations.

### Common spatial data types

- `GEOMETRY`
- `POINT`
- `LINESTRING`
- `POLYGON`

### Syntax

```sql
CREATE SPATIAL INDEX index_name
ON table_name (spatial_column);
```

The indexed column must use a supported spatial data type and satisfy the storage engine's requirements.

### Important points

- Spatial indexes are designed for geometric data.
- InnoDB supports spatial indexes.
- InnoDB spatial indexes use R-tree structures.
- Spatial indexes are not intended for ordinary text or numeric searches.

## 8. Difference Between Index Types

| Index Type | Main Purpose |
|---|---|
| Primary Key Index | Uniquely identifies each row and does not allow NULL values. |
| Unique Index | Prevents duplicate indexed key values. |
| Regular Index | Helps retrieve records without enforcing uniqueness. |
| Composite Index | Indexes multiple columns together. |
| Full-Text Index | Supports text-search operations. |
| Spatial Index | Supports spatial data searches. |

## 9. Important Distinction: Index Types and Index Data Structures

Index types describe the purpose or constraints of an index.

Index data structures describe how index information is organized internally.

For example:

| Structure | Usage |
|---|---|
| B-tree family | Used by common InnoDB indexes, including primary, unique, and regular indexes. |
| R-tree | Used by InnoDB spatial indexes. |
| Hash | Used by the MEMORY storage engine for hash indexes. |

Do not confuse a PRIMARY KEY or UNIQUE index with a B-tree or hash structure. They describe different aspects of an index.

## 10. Important Points to Remember

1. A PRIMARY KEY automatically creates a primary key index.
2. A UNIQUE index prevents duplicate indexed key values.
3. A regular index allows duplicate values.
4. A composite index contains two or more columns.
5. Column order matters in a composite index.
6. The leftmost prefix principle is important when using composite indexes.
7. FULLTEXT indexes support text-search operations.
8. SPATIAL indexes support spatial data.
9. Different storage engines support different index structures and capabilities.
10. An index does not guarantee that MySQL will use it for every query.

## 11. Interview Questions and Answers

### Q1. What are the common types of indexes in MySQL?

Primary key, unique, regular, composite, FULLTEXT, and SPATIAL indexes.

### Q2. What is the difference between a PRIMARY KEY and a UNIQUE index?

A table can have only one PRIMARY KEY constraint, and its columns cannot contain NULL values. A table can have multiple UNIQUE indexes, and nullable UNIQUE columns can contain multiple NULL values.

### Q3. What is a regular index?

A regular index is a non-unique index that helps retrieve rows using indexed columns. It allows duplicate values.

### Q4. What is a composite index?

A composite index is an index created using two or more columns.

### Q5. What is the leftmost prefix principle?

It means that a composite index can generally support searches using its first column or a leftmost sequence of its columns.

### Q6. Can a composite index be created on three columns?

Yes. A composite index can contain multiple columns, including three or more columns.

### Q7. What is a FULLTEXT index?

A FULLTEXT index supports text-search operations on supported character-based columns.

### Q8. What is a SPATIAL index?

A SPATIAL index helps retrieve spatial or geometric data efficiently.

### Q9. Which index structure is used by InnoDB for ordinary indexes?

InnoDB commonly uses B+ tree structures for ordinary indexes.

### Q10. Which index structure is used by InnoDB spatial indexes?

InnoDB uses R-tree structures for spatial indexes.

## Conclusion

MySQL provides different index types for different requirements.

Primary key and UNIQUE indexes enforce uniqueness rules, regular indexes support data retrieval, composite indexes support searches involving multiple columns, FULLTEXT indexes support text searches, and SPATIAL indexes support geometric data.

Choosing the correct index type depends on the table structure, data, and queries.
