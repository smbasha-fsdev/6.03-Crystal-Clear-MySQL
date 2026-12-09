# Column Aliases in MySQL

## 1. What is an Alias?

An **alias** is a temporary name given to a column or table in a SQL query.

In simple words:

> An alias is an alternative name used to make column names or table names easier to understand.

For example, consider the following query:

```sql
SELECT F_NAME
FROM EMP;
```

The output column heading is:

| F_NAME |
|---|
| Akash |
| Prabhakaran |
| DEEP |

Here, the column heading is `F_NAME`, which is the actual column name in the table.

Suppose we want the output heading to display `FIRST_NAME` instead of `F_NAME`.

We can use a column alias.

## 2. What is a Column Alias?

A **column alias** is a temporary alternative name assigned to a column or calculated expression in a SELECT statement.

### Syntax

```sql
SELECT column_name AS alias_name
FROM table_name;
```

- `SELECT` retrieves the column.
- `column_name` represents the original column name.
- `AS` introduces the alias.
- `alias_name` represents the temporary name.

## 3. Example 1: Giving an Alias to a Column

### SQL Query

```sql
SELECT F_NAME AS FIRST_NAME
FROM EMP;
```

### Output

| FIRST_NAME |
|---|
| Akash |
| Prabhakaran |
| DEEP |
| Ashwin |
| John |
| Shashi |
| Andy |
| Daniel |
| Adam |
| Meghana |
| Madavan |
| Braven |
| Mamatha |
| Savitha |
| Mrudul |
| Pankaj |
| Janardhan |
| Sardhar |
| Jinnath |

### Explanation

- `F_NAME` is the original column name in the EMP table.
- `AS` is used to assign an alias.
- `FIRST_NAME` is the alias.
- MySQL displays `FIRST_NAME` as the output column heading.
- The original table column remains `F_NAME`.

**Important:** An alias does not rename the actual column in the table. It changes only the heading displayed in that query's result.

## 4. Example 2: Using AS Keyword is Optional

In MySQL, the `AS` keyword is optional when assigning a column alias.

### Query 1: Using AS

```sql
SELECT F_NAME AS FIRST_NAME
FROM EMP;
```

### Query 2: Without AS

```sql
SELECT F_NAME FIRST_NAME
FROM EMP;
```

Both queries produce the same output.

| FIRST_NAME |
|---|
| Akash |
| Prabhakaran |
| DEEP |
| Ashwin |
| John |

**Remember:** Using `AS` is recommended because it makes the query easier to read.

## 5. Example 3: Giving an Alias to Multiple Columns

We can assign different aliases to multiple columns in the same SELECT statement.

### SQL Query

```sql
SELECT EMP_ID AS EMPLOYEE_ID,
       F_NAME AS FIRST_NAME,
       L_NAME AS LAST_NAME,
       SALARY AS MONTHLY_SALARY
FROM EMP;
```

### Output

| EMPLOYEE_ID | FIRST_NAME | LAST_NAME | MONTHLY_SALARY |
|---:|---|---|---:|
| 1 | Akash | Pandey | 34000.00 |
| 2 | Prabhakaran | Ganeshan | 45000.00 |
| 3 | DEEP | Nair | 55000.00 |
| 4 | Ashwin | K | 36000.00 |
| 5 | John | Williams | 18000.00 |

The query returns all 19 records; only the first five rows are shown here.

### Explanation

- `EMP_ID AS EMPLOYEE_ID` changes the displayed heading to `EMPLOYEE_ID`.
- `F_NAME AS FIRST_NAME` changes the displayed heading to `FIRST_NAME`.
- `L_NAME AS LAST_NAME` changes the displayed heading to `LAST_NAME`.
- `SALARY AS MONTHLY_SALARY` changes the displayed heading to `MONTHLY_SALARY`.

## 6. Example 4: Giving an Alias to a Calculated Column

We can also assign an alias to an arithmetic expression.

### SQL Query

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY,
       SALARY + 5000 AS INCREASED_SALARY
FROM EMP;
```

### Output

| EMP_ID | F_NAME | SALARY | INCREASED_SALARY |
|---:|---|---:|---:|
| 1 | Akash | 34000.00 | 39000.00 |
| 2 | Prabhakaran | 45000.00 | 50000.00 |
| 3 | DEEP | 55000.00 | 60000.00 |
| 4 | Ashwin | 36000.00 | 41000.00 |
| 5 | John | 18000.00 | 23000.00 |

The query returns all 19 records; only the first five rows are shown here.

### Explanation

- `SALARY` displays the original salary.
- `SALARY + 5000` calculates the salary after adding 5000.
- `INCREASED_SALARY` is the alias for the calculated column.
- The original salary in the EMP table is not modified.

## 7. Example 5: Giving an Alias with Spaces

Sometimes we want an alias containing multiple words.

For example:

```text
EMPLOYEE FIRST NAME
MONTHLY SALARY
ANNUAL SALARY
```

To use spaces in an alias, we can enclose the alias in backticks.

### SQL Query

```sql
SELECT F_NAME AS `EMPLOYEE FIRST NAME`,
       SALARY AS `MONTHLY SALARY`
FROM EMP;
```

### Output

| EMPLOYEE FIRST NAME | MONTHLY SALARY |
|---|---:|
| Akash | 34000.00 |
| Prabhakaran | 45000.00 |
| DEEP | 55000.00 |
| Ashwin | 36000.00 |
| John | 18000.00 |

The query returns all 19 records; only the first five rows are shown here.

### Explanation

- Backticks allow spaces and special characters in an identifier such as an alias.
- `EMPLOYEE FIRST NAME` becomes the first output heading.
- `MONTHLY SALARY` becomes the second output heading.

**Important:** In MySQL, backticks are the standard way to quote identifiers. Double quotes can also quote identifiers when the `ANSI_QUOTES` SQL mode is enabled.

## 8. Example 6: Using an Alias with ORDER BY

We can use a column alias in the `ORDER BY` clause.

### SQL Query

```sql
SELECT F_NAME AS FIRST_NAME,
       SALARY AS MONTHLY_SALARY
FROM EMP
ORDER BY MONTHLY_SALARY;
```

### Output

| FIRST_NAME | MONTHLY_SALARY |
|---|---:|
| Jinnath | 9500.00 |
| Daniel | 12000.00 |
| Savitha | 12000.00 |
| John | 18000.00 |
| Mrudul | 19500.00 |
| Madavan | 25000.00 |
| Janardhan | 29500.00 |
| Sardhar | 29500.00 |
| Andy | 28500.00 |
| Akash | 34000.00 |

**Correction to the sample ordering:** The actual ascending order of the complete result is determined by salary. The first ten rows are:

| FIRST_NAME | MONTHLY_SALARY |
|---|---:|
| Jinnath | 9500.00 |
| Daniel | 12000.00 |
| Savitha | 12000.00 |
| John | 18000.00 |
| Mrudul | 19500.00 |
| Madavan | 25000.00 |
| Andy | 28500.00 |
| Janardhan | 29500.00 |
| Sardhar | 29500.00 |
| Akash | 34000.00 |

### Explanation

- `SALARY AS MONTHLY_SALARY` assigns an alias.
- `ORDER BY MONTHLY_SALARY` sorts the result using that alias.
- By default, `ORDER BY` sorts in ascending order.

## 9. Important Rules of Column Aliases

1. A column alias is temporary.
2. It does not change the actual column name in the table.
3. The `AS` keyword is optional when assigning an alias.
4. We can assign aliases to multiple columns.
5. We can assign aliases to calculated expressions.
6. Use backticks when an alias contains spaces or requires identifier quoting.
7. We can use a SELECT column alias in the `ORDER BY` clause.
8. A SELECT column alias generally cannot be used in the `WHERE` clause of the same query because `WHERE` is logically evaluated before the SELECT list.

### Example: Alias in WHERE

The following query is not valid in MySQL:

```sql
SELECT SALARY + 5000 AS INCREASED_SALARY
FROM EMP
WHERE INCREASED_SALARY > 40000;
```

**Reason:** The alias `INCREASED_SALARY` is created in the SELECT list, but the WHERE clause is evaluated before the SELECT list.

### Correct Query

```sql
SELECT SALARY + 5000 AS INCREASED_SALARY
FROM EMP
WHERE SALARY + 5000 > 40000;
```

Here, we repeat the expression in the WHERE clause instead of using the SELECT alias.

## 10. Column Alias vs Actual Column Name

| Actual Column Name | Column Alias |
|---|---|
| Defined when creating the table | Defined inside a query |
| Belongs to the table structure | Belongs to the query result |
| Remains part of the table until the structure is changed | Temporary |
| Example: `F_NAME` | Example: `FIRST_NAME` |
| Does not require SELECT to exist | Used in a SELECT statement |

## 11. Quick Revision

| Concept | Meaning |
|---|---|
| Alias | Temporary alternative name |
| Column Alias | Temporary name assigned to a column or expression |
| `AS` | Introduces an alias |
| Backticks | Used to quote aliases containing spaces or special characters |
| Alias with Expression | Gives a name to a calculated result |
| Alias with ORDER BY | Can be used to sort query results |
| Alias with WHERE | Cannot generally be used in the same query's WHERE clause |

## 12. Important Interview Questions

**1. What is a column alias in MySQL?**

A column alias is a temporary alternative name assigned to a column or expression in a SELECT statement.

**2. Which keyword is used to assign a column alias?**

The `AS` keyword is used, but it is optional in MySQL.

**3. Is the AS keyword mandatory?**

No. Both `SELECT F_NAME AS FIRST_NAME` and `SELECT F_NAME FIRST_NAME` are valid.

**4. Does a column alias permanently rename a column?**

No. It changes only the output heading of that query.

**5. Can we assign aliases to multiple columns?**

Yes. Each selected column can have its own alias.

**6. Can we assign an alias to an arithmetic expression?**

Yes.

```sql
SELECT SALARY + 5000 AS INCREASED_SALARY
FROM EMP;
```

**7. How can we create an alias containing spaces?**

Use backticks.

```sql
SELECT F_NAME AS `EMPLOYEE FIRST NAME`
FROM EMP;
```

**8. Can we use a column alias in ORDER BY?**

Yes. MySQL allows SELECT column aliases in ORDER BY.

**9. Can we use a SELECT column alias in WHERE?**

Generally, no. The WHERE clause is logically evaluated before the SELECT list.

**10. What is the difference between an actual column name and an alias?**

An actual column name belongs to the table structure, whereas an alias is a temporary name used in a query result.

This completes Column Aliases in MySQL.
