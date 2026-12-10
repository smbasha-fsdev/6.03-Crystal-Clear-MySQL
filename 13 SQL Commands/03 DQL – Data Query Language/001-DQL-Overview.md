# DQL – Data Query Language

## 1. Introduction to DQL

DQL stands for **Data Query Language**.

It is used to retrieve or fetch data from database tables without modifying the stored records.

In MySQL, the `SELECT` statement is the primary statement used for retrieving data.

For example, we can use `SELECT` to:

- Retrieve all columns from a table.
- Retrieve specific columns.
- Retrieve records that satisfy a condition.
- Sort retrieved records.
- Group records and calculate summary values.
- Retrieve data from multiple tables.

## 2. Purpose of DQL

The main purpose of DQL is to read and retrieve information stored in a database.

Consider the existing `EMP` table. We can retrieve employee information using:

```sql
SELECT * FROM EMP;
```

This statement retrieves all columns and rows from the `EMP` table.

To retrieve only employee names and salaries:

```sql
SELECT F_NAME, SALARY
FROM EMP;
```

This statement retrieves only the specified columns.

Both statements retrieve data without changing the original table records.

## 3. Main Statement Used in DQL

The primary statement used in DQL is:

| Statement | Purpose |
|---|---|
| `SELECT` | Retrieves data from one or more tables. |

The `SELECT` statement supports several clauses and operations to control how data is retrieved.

Some commonly used clauses include:

| Clause | Purpose |
|---|---|
| `WHERE` | Filters records based on a condition. |
| `ORDER BY` | Sorts the retrieved records. |
| `GROUP BY` | Groups records based on specified columns or expressions. |
| `HAVING` | Filters grouped results. |
| `LIMIT` | Restricts the number of rows returned. |

These clauses are explained in detail in the existing **Retrieving the Data** section of this repository.

## 4. Does DQL Modify Database Records?

No. DQL is used to retrieve data.

For example:

```sql
SELECT * FROM EMP;
```

The statement displays the records but does not insert, update, or delete any records.

Compare this with the DML statements:

| Command | Purpose |
|---|---|
| `SELECT` | Retrieves records. |
| `INSERT` | Adds new records. |
| `UPDATE` | Modifies existing records. |
| `DELETE` | Removes records. |

## 5. DQL and DML Classification in SQL

You may encounter different classifications of SQL statements in books, tutorials, and training materials.

Some learning resources classify `SELECT` separately under DQL, while others include it under DML.

For this repository, we follow the commonly taught five-category classification:

1. DDL – Data Definition Language
2. DML – Data Manipulation Language
3. DQL – Data Query Language
4. DCL – Data Control Language
5. TCL – Transaction Control Language

This classification is a learning convention. MySQL does not require users to declare a statement as DQL or DML when executing it.

## 6. Important Points to Remember

- DQL stands for Data Query Language.
- DQL is used to retrieve data from database tables.
- `SELECT` is the primary DQL statement.
- `SELECT` does not modify the stored records.
- The `WHERE` clause filters records.
- The `ORDER BY` clause sorts records.
- The `GROUP BY` clause groups records.
- The `HAVING` clause filters grouped results.
- The `LIMIT` clause restricts the number of returned rows.
- DQL is commonly taught as a separate category from DML.

## 7. Interview Questions and Answers

**Q1. What is DQL?**

DQL stands for Data Query Language. It is used to retrieve data from database tables.

**Q2. Which statement is primarily used in DQL?**

The `SELECT` statement.

**Q3. Does DQL modify table records?**

No. DQL retrieves data without modifying the stored records.

**Q4. Can we retrieve specific columns using DQL?**

Yes. We can specify the required column names in the `SELECT` statement.

**Q5. What is the difference between DQL and DML?**

DQL is used to retrieve data, whereas DML is used to insert, update, and delete records.

**Q6. Is SELECT always classified separately under DQL?**

No. Some learning resources classify `SELECT` under DQL, while others include it under DML. In this repository, we follow the separate DQL classification for learning purposes.
