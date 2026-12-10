# SELECT Statement in MySQL

## 1. Introduction

The `SELECT` statement is the primary statement used in MySQL to retrieve data from database tables.

It allows us to view all records, retrieve selected columns, and fetch information based on specified conditions.

The `SELECT` statement reads data without modifying the original table.

## 2. Basic Syntax

```sql
SELECT column1, column2, ...
FROM table_name;
```

**Explanation:**

- `SELECT` specifies the columns whose data we want to retrieve.
- `column1, column2` represent the required column names.
- `FROM` identifies the table from which data is retrieved.
- `table_name` represents the name of the table.

## 3. Selecting All Columns

The asterisk (`*`) represents all columns in a table.

**Syntax:**

```sql
SELECT *
FROM table_name;
```

**Example:**

```sql
SELECT *
FROM EMP;
```

This retrieves all columns and records from the existing `EMP` table.

## 4. Selecting Specific Columns

We can specify only the columns we need instead of retrieving every column.

**Example:**

```sql
SELECT F_NAME, L_NAME, SALARY
FROM EMP;
```

**Explanation:**

- `F_NAME` retrieves employee first names.
- `L_NAME` retrieves employee last names.
- `SALARY` retrieves employee salaries.
- Only these three columns are included in the result.

## 5. Selecting a Single Column

We can retrieve only one column from a table.

**Example:**

```sql
SELECT F_NAME
FROM EMP;
```

This retrieves the first names of all employees.

## 6. Selecting Calculated Values

The `SELECT` statement can also retrieve expressions and calculated values.

**Example:**

```sql
SELECT F_NAME, SALARY, SALARY * 12
FROM EMP;
```

**Explanation:**

- `F_NAME` retrieves the employee's first name.
- `SALARY` retrieves the monthly salary.
- `SALARY * 12` calculates the annual salary using the monthly salary.

The calculated expression appears as a result column. It does not update the stored salary.

## 7. Selecting Constant Values

We can also retrieve constant values without referring to a table.

**Example:**

```sql
SELECT 100;
```

**Output:**

| 100 |
|---:|
| 100 |

Another example:

```sql
SELECT 'Hello MySQL';
```

**Output:**

| Hello MySQL |
|---|
| Hello MySQL |

In MySQL, a simple `SELECT` statement containing only expressions or constants does not require a `FROM` clause.

## 8. Important Rules

1. The `SELECT` keyword is used to retrieve data.
2. The `FROM` clause identifies the source table when retrieving table data.
3. Use `*` to retrieve all columns.
4. Use comma-separated column names to retrieve specific columns.
5. Expressions can be included in the `SELECT` list.
6. A calculated expression does not modify the original table data.
7. Column names must exist in the referenced table.
8. A simple `SELECT` containing only constants or expressions can be executed without a table in MySQL.

## 9. Common Mistakes

**Mistake 1: Missing comma between column names**

Incorrect:

```sql
SELECT F_NAME L_NAME
FROM EMP;
```

This is not the same as selecting two separate columns. MySQL can interpret `L_NAME` as an alias for `F_NAME`.

Correct:

```sql
SELECT F_NAME, L_NAME
FROM EMP;
```

**Mistake 2: Using an incorrect column name**

Incorrect:

```sql
SELECT FIRST_NAME
FROM EMP;
```

The established `EMP` table uses `F_NAME`, not `FIRST_NAME`.

Correct:

```sql
SELECT F_NAME
FROM EMP;
```

**Mistake 3: Using SELECT when intending to modify data**

`SELECT` only retrieves data. To insert, modify, or delete records, use the appropriate DML statement.

## 10. Interview Questions and Answers

**Q1. What is the purpose of the SELECT statement?**

The `SELECT` statement retrieves data from one or more database tables.

**Q2. How do you retrieve all columns from a table?**

```sql
SELECT *
FROM EMP;
```

**Q3. How do you retrieve specific columns?**

```sql
SELECT F_NAME, SALARY
FROM EMP;
```

**Q4. What does the asterisk (*) represent in SELECT?**

It represents all columns of the specified table.

**Q5. Can we use SELECT without the FROM clause in MySQL?**

Yes. We can use `SELECT` without `FROM` when retrieving constants or evaluating expressions.

**Q6. Can SELECT modify the original table records?**

No. `SELECT` retrieves data but does not modify the stored records.

**Q7. Can we perform calculations inside a SELECT statement?**

Yes. We can use arithmetic expressions such as `SALARY * 12` in the `SELECT` list.

**Q8. Does SELECT always return every row from a table?**

No. Clauses such as `WHERE` can filter rows, and `LIMIT` can restrict the number of rows returned.

## 11. Related Learning Material

The detailed lessons for retrieving data are maintained separately in the repository's **03 RETRIEVING THE DATA** section.

Refer to that section for detailed explanations and examples of:

- SELECT with conditions.
- Column aliases.
- DISTINCT.
- Arithmetic and comparison operations.
- Filtering and sorting records.
- Aggregate functions.
- GROUP BY and HAVING.
- Joins and subqueries.
- Other SELECT variations.

This file provides the basic introduction to the `SELECT` statement as part of the SQL Commands classification.
