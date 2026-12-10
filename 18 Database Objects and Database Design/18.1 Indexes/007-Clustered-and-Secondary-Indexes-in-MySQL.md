# Clustered and Secondary Indexes in MySQL

## 1. Introduction

MySQL supports different ways of organizing and accessing table data through indexes.

In the InnoDB storage engine, two important index concepts are:

1. Clustered Index
2. Secondary Index

Understanding these indexes helps us understand how InnoDB stores table records and retrieves data.

## 2. What Is a Clustered Index?

A **Clustered Index** is an index that determines how the actual table rows are organized and stored.

In InnoDB, the table data is stored within the clustered index structure.

The leaf nodes of the clustered index contain the complete row data.

### Important characteristics

1. InnoDB stores table rows in the clustered index.
2. The PRIMARY KEY is used as the clustered index when one is defined.
3. A table can have only one clustered index.
4. The clustered index is generally implemented using a B+ tree.
5. Searching through the clustered index can retrieve the complete row directly.

### Example

Consider the existing `EMP` table.

Its `EMP_ID` column identifies each employee record.

If `EMP_ID` is defined as the PRIMARY KEY, InnoDB uses it as the clustered index.

Conceptually, the clustered index organizes the table records using the primary key values.

## 3. How Does InnoDB Choose the Clustered Index?

InnoDB follows this order when selecting the clustered index:

1. If a PRIMARY KEY exists, InnoDB uses it as the clustered index.
2. If no PRIMARY KEY exists, InnoDB uses the first suitable UNIQUE index whose indexed columns are all NOT NULL.
3. If neither exists, InnoDB creates a hidden clustered index using an internal row identifier.

The hidden row identifier is generated internally by InnoDB.

It is not an ordinary user-defined column.

## 4. What Is a Secondary Index?

A **Secondary Index** is any InnoDB index that is not the clustered index.

It provides an additional way to locate rows using columns other than the clustered index key.

### Important characteristics

1. A table can have multiple secondary indexes.
2. Secondary indexes store their indexed column values.
3. InnoDB secondary index records also contain the corresponding primary key columns.
4. The primary key value helps InnoDB locate the complete row in the clustered index.
5. Secondary indexes require additional storage.

### Example

Suppose we create an index on `DEPT_ID`:

```sql
CREATE INDEX idx_emp_dept_id
ON emp (dept_id);
```

If `EMP_ID` is the primary key, this is a secondary index.

Its index records contain the indexed `DEPT_ID` values and the corresponding primary key values.

## 5. How Does a Secondary Index Retrieve a Complete Row?

Consider the query:

```sql
SELECT *
FROM emp
WHERE dept_id = 22;
```

Assume that:

- `EMP_ID` is the primary key.
- A secondary index exists on `DEPT_ID`.

### Conceptual execution flow

1. MySQL's optimizer considers the available indexes.
2. If the optimizer chooses the `DEPT_ID` secondary index, InnoDB searches that index for matching department values.
3. The secondary index entries provide the corresponding `EMP_ID` values.
4. InnoDB uses those primary key values to locate the complete rows in the clustered index.
5. The requested columns are returned.

This process may involve accessing both the secondary index and the clustered index.

The optimizer can choose a different execution plan depending on the query and available statistics.

## 6. Difference Between Clustered and Secondary Indexes

| Feature | Clustered Index | Secondary Index |
|---|---|---|
| Purpose | Organizes and stores table rows. | Provides an additional way to locate rows. |
| Number per table | One. | Multiple are possible. |
| InnoDB leaf nodes | Contain complete row data. | Contain indexed values and primary key columns. |
| Primary key | Used as clustered index when defined. | Primary key columns are included in secondary index records. |
| Row retrieval | Can retrieve complete rows directly. | May require a lookup in the clustered index. |
| Storage | Contains the table's row data. | Requires additional storage. |

## 7. What Happens When a Table Has No Primary Key?

A primary key is strongly recommended for InnoDB tables.

However, InnoDB allows a table to exist without one.

In that situation:

- If a suitable UNIQUE index exists with all indexed columns declared NOT NULL, InnoDB uses it as the clustered index.
- Otherwise, InnoDB creates a hidden clustered index using an internal row identifier.

The hidden identifier is used internally and is not directly available as a normal table column.

## 8. What Is a Covering Index?

A **Covering Index** is an index that contains all the columns required by a particular query.

When an index covers a query, MySQL may retrieve the required information directly from the index without accessing the clustered index for the complete row.

### Example

Suppose this composite index exists:

```sql
CREATE INDEX idx_emp_dept_salary
ON emp (dept_id, salary);
```

Consider this query:

```sql
SELECT dept_id, salary
FROM emp
WHERE dept_id = 22;
```

The index contains both columns required by the query.

Therefore, it may act as a covering index.

The optimizer can potentially retrieve the required values directly from the secondary index.

**Important:** A covering index is a property of a particular query and index combination. It is not a separate index type that must be created using a special command.

## 9. Why Is the Primary Key Important in InnoDB?

The primary key plays an important role in InnoDB storage.

1. It identifies each row uniquely.
2. It becomes the clustered index.
3. Its values are included in secondary index records.
4. It helps InnoDB locate complete rows through secondary indexes.
5. A very large primary key can increase the storage required by secondary indexes.

Therefore, choosing an appropriate primary key is important when designing InnoDB tables.

## 10. Important Points to Remember

1. InnoDB stores table rows in the clustered index.
2. The primary key becomes the clustered index when defined.
3. A table has only one clustered index.
4. Secondary indexes provide additional data access paths.
5. Secondary index records contain primary key columns.
6. Secondary index lookups may require an additional clustered index lookup.
7. A table without a suitable primary key or UNIQUE index receives a hidden clustered index.
8. A covering index contains all columns required by a query.
9. A covering index can avoid additional clustered index lookups.
10. Clustered and secondary indexes are important concepts specific to understanding InnoDB storage.

## 11. Common Mistakes

### Mistake 1: Assuming every index is a clustered index

In InnoDB, only one index is used as the clustered index. Other indexes are secondary indexes.

### Mistake 2: Assuming secondary indexes contain complete rows

InnoDB secondary index records contain indexed values and primary key columns, not the complete table rows.

### Mistake 3: Assuming a table can have multiple clustered indexes

An InnoDB table has only one clustered index.

### Mistake 4: Assuming a table must always have a primary key

InnoDB permits tables without primary keys, but it creates a hidden clustered index if no suitable UNIQUE index is available.

### Mistake 5: Confusing a covering index with a separate index type

A covering index is an existing index that contains all columns needed by a particular query.

## 12. Interview Questions and Answers

### Q1. What is a clustered index?

A clustered index is the index structure in which InnoDB stores the complete table rows.

### Q2. What is a secondary index?

A secondary index is an index other than the clustered index. It provides an additional way to locate table records.

### Q3. How many clustered indexes can an InnoDB table have?

An InnoDB table can have only one clustered index.

### Q4. Which index becomes the clustered index in InnoDB?

The PRIMARY KEY becomes the clustered index when one is defined.

### Q5. What happens if a table has no primary key?

InnoDB uses a suitable NOT NULL UNIQUE index if one exists. Otherwise, it creates a hidden clustered index.

### Q6. What information is stored in a secondary index?

It stores indexed column values along with the corresponding primary key columns.

### Q7. Why does InnoDB include primary key columns in secondary indexes?

The primary key values help InnoDB locate the complete row in the clustered index.

### Q8. What is a covering index?

A covering index contains all columns required by a particular query, potentially allowing MySQL to retrieve the result without an additional clustered index lookup.

### Q9. Can a table have multiple secondary indexes?

Yes. An InnoDB table can have multiple secondary indexes.

### Q10. Why should we choose a suitable primary key?

The primary key determines the clustered index and is included in secondary index records. A suitable primary key helps with storage efficiency and row retrieval.

## Conclusion

Clustered and secondary indexes are important parts of InnoDB's storage architecture.

The clustered index stores the complete table rows, while secondary indexes provide additional ways to locate them.

Understanding their differences helps us understand how MySQL stores records and retrieves data efficiently.
