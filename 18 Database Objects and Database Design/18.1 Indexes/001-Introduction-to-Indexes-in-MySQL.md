# Introduction to Indexes in MySQL

## 1. What Is an Index in MySQL?

An **index** is a database object that helps MySQL find rows in a table more efficiently.

It works similarly to the index at the back of a textbook. Instead of reading every page to find a topic, we use the index to locate the relevant page.

In the same way, MySQL can use an index to locate matching rows without examining every row in a table.

Indexes are created on one or more columns of a table.

## 2. Why Do We Need Indexes?

Consider a table containing thousands or millions of records.

Suppose we execute:

```sql
SELECT *
FROM emp
WHERE emp_id = 10;
```

Without a suitable index, MySQL may need to examine many rows to find the record whose `EMP_ID` is 10.

This is commonly called a **Full Table Scan**.

With a suitable index on `EMP_ID`, MySQL can locate the matching record more efficiently.

### Main purposes of indexes

1. Improve data retrieval performance.
2. Help MySQL locate rows that match search conditions.
3. Improve the performance of certain JOIN operations.
4. Help queries that filter rows using `WHERE`.
5. Help queries that sort or group data when the index is suitable.
6. Support uniqueness rules when a UNIQUE index is used.

## 3. How Does an Index Work?

MySQL stores index information separately from the table's ordinary row data.

For InnoDB tables, indexes generally use a data structure called a **B-tree**, specifically a B+ tree implementation.

An index stores indexed column values in an organized structure along with information that helps locate the corresponding table rows.

For example, consider an index on the `EMP_ID` column.

Conceptually, the index helps MySQL navigate to the entry for `EMP_ID = 10` instead of checking every row one by one.

The exact internal storage and lookup process depends on the storage engine and index type.

## 4. What Happens Without an Index?

Suppose we execute:

```sql
SELECT *
FROM emp
WHERE emp_id = 10;
```

If no suitable index exists, MySQL may perform a full table scan.

### Full Table Scan

A full table scan means MySQL examines the table's rows to find records satisfying the query condition.

For a small table, this may be perfectly acceptable.

For a very large table, examining many unnecessary rows can increase query execution time.

## 5. What Happens With an Index?

Suppose an index exists on `EMP_ID`.

When we execute:

```sql
SELECT *
FROM emp
WHERE emp_id = 10;
```

MySQL's query optimizer may choose that index to locate the required row.

The index can reduce the amount of data MySQL needs to examine.

However, having an index does not guarantee that MySQL will always use it. The optimizer chooses an execution plan based on factors such as table size, available indexes, statistics, and query conditions.

## 6. Advantages of Indexes

- Faster searching and filtering in suitable queries.
- Improved performance for many JOIN operations.
- Faster retrieval when an appropriate index supports the query.
- UNIQUE indexes prevent duplicate indexed key values.
- Indexes can help with sorting and grouping operations.

## 7. Disadvantages of Indexes

Indexes also have costs.

1. **Additional storage:** Indexes require disk space.
2. **Slower data modification:** INSERT, UPDATE, and DELETE operations may need to maintain affected indexes.
3. **Maintenance overhead:** Too many unnecessary indexes can increase database maintenance costs.
4. **Memory usage:** Frequently accessed index pages may use buffer pool memory.

Therefore, indexes should be created based on actual query requirements.

## 8. When Should We Create an Index?

Indexes are often useful on columns frequently used in:

- `WHERE` conditions.
- JOIN conditions.
- `ORDER BY` clauses.
- `GROUP BY` clauses.
- UNIQUE constraints.

The decision depends on the query workload and data distribution.

We should not create indexes on every column automatically.

## 9. How to Check Whether a Query Uses an Index?

We can use the `EXPLAIN` statement to inspect the execution plan of a query.

Example:

```sql
EXPLAIN
SELECT *
FROM emp
WHERE emp_id = 10;
```

`EXPLAIN` displays information about how MySQL plans to execute the query.

Important columns include:

| Column | Meaning |
|---|---|
| `type` | Access method used to retrieve rows. |
| `possible_keys` | Indexes that may be considered. |
| `key` | Index selected by the optimizer, if any. |
| `rows` | Estimated number of rows MySQL expects to examine. |
| `Extra` | Additional execution-plan information. |

The exact output depends on the table definition, indexes, statistics, and MySQL version.

## 10. Important Points to Remember

1. An index is a database object associated with a table.
2. Indexes help MySQL locate data efficiently.
3. An index can contain one column or multiple columns.
4. Indexes require additional storage.
5. INSERT, UPDATE, and DELETE operations may become more expensive when indexes need to be maintained.
6. MySQL does not necessarily use an available index for every query.
7. InnoDB commonly uses B+ tree indexes for ordinary indexes.
8. `EXPLAIN` helps us understand the query execution plan.
9. Indexes should be created according to actual query requirements.

## 11. Interview Questions and Answers

### Q1. What is an index in MySQL?

An index is a database object that helps MySQL find records more efficiently without necessarily scanning the entire table.

### Q2. Why are indexes used?

Indexes are used to improve data retrieval performance, particularly for suitable search, filtering, joining, sorting, and grouping operations.

### Q3. What is a Full Table Scan?

A Full Table Scan occurs when MySQL examines the table's rows to find records that satisfy a query condition.

### Q4. Do indexes improve INSERT, UPDATE, and DELETE performance?

Not generally. These operations may become slower because MySQL must maintain the affected indexes.

### Q5. Do indexes consume storage?

Yes. Indexes require additional storage apart from the table's ordinary row data.

### Q6. Does MySQL always use an available index?

No. The MySQL optimizer decides whether an index is appropriate for a particular query.

### Q7. Which data structure is commonly used for InnoDB indexes?

InnoDB commonly uses B+ tree structures for ordinary indexes.

### Q8. Which statement helps us inspect query execution plans?

The `EXPLAIN` statement.

### Q9. Should we create indexes on every table column?

No. Unnecessary indexes consume storage and increase the cost of data modification operations.

### Q10. Can an index contain multiple columns?

Yes. An index containing multiple columns is called a composite index or multi-column index.

## Conclusion

Indexes are important database objects in MySQL that help improve query performance.

They reduce the amount of data that may need to be examined when retrieving records. However, they also require storage and maintenance.

Understanding indexes helps us design efficient tables and write better-performing SQL queries.
