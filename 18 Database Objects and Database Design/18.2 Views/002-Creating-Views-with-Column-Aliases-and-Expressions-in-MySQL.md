# Creating Views with Column Aliases and Expressions in MySQL

## 1. Introduction

A MySQL view is defined using a SELECT statement. The SELECT statement can include column aliases, expressions, calculations, and functions.

These features help us present data with meaningful column names and derived values.

For example, instead of displaying the original column name `F_NAME`, we can display it as `FIRST_NAME` in a view.

We can also create calculated columns using arithmetic expressions.

This document explains how to create views using:

1. Column aliases.
2. Expressions.
3. Calculated columns.
4. SQL functions.
5. Explicit view column names.

## 2. Creating a View with Column Aliases

A column alias gives a column or expression a temporary display name in a query result.

We can use the same concept when defining a view.

### Syntax

```sql
CREATE VIEW view_name AS
SELECT
    column_name AS alias_name
FROM table_name;
```

### Example

```sql
CREATE VIEW employee_basic_details AS
SELECT
    emp_id AS employee_id,
    f_name AS first_name,
    l_name AS last_name
FROM emp;
```

Here:

| Original column | Alias |
|---|---|
| `EMP_ID` | `EMPLOYEE_ID` |
| `F_NAME` | `FIRST_NAME` |
| `L_NAME` | `LAST_NAME` |

The view exposes the aliases as its column names.

### Retrieving the View

```sql
SELECT *
FROM employee_basic_details;
```

The result uses the view's column names.

## 3. Specifying View Column Names Explicitly

MySQL also allows us to specify the view's column names immediately after the view name.

### Syntax

```sql
CREATE VIEW view_name (column1, column2, column3) AS
SELECT
    expression1,
    expression2,
    expression3
FROM table_name;
```

The number of specified view column names must match the number of columns returned by the SELECT statement.

### Example

```sql
CREATE VIEW employee_names (employee_id, first_name, last_name) AS
SELECT emp_id, f_name, l_name
FROM emp;
```

Here, the view column names are explicitly defined in the CREATE VIEW statement.

We can retrieve the view using:

```sql
SELECT *
FROM employee_names;
```

### Important point

When explicit view column names are provided, they define the names exposed by the view. They do not change the original column names in the underlying table.

## 4. Creating a View with Calculated Columns

A view can contain expressions that calculate values from existing columns.

### Example

```sql
CREATE VIEW employee_annual_salary AS
SELECT
    emp_id,
    f_name,
    salary,
    salary * 12 AS annual_salary
FROM emp;
```

### Explanation

- `EMP_ID` displays the employee identifier.
- `F_NAME` displays the employee's first name.
- `SALARY` displays the existing salary.
- `SALARY * 12` calculates annual salary based on the monthly salary.
- `ANNUAL_SALARY` is the alias for the calculated expression.

Retrieve the view:

```sql
SELECT *
FROM employee_annual_salary;
```

The `ANNUAL_SALARY` value is calculated from the underlying salary value when the view is queried.

This example assumes that `SALARY` represents a monthly amount.

## 5. Creating a View with Multiple Expressions

A view can contain more than one calculated column.

### Example

```sql
CREATE VIEW employee_salary_calculations AS
SELECT
    emp_id,
    f_name,
    salary,
    salary * 12 AS annual_salary,
    salary + 5000 AS revised_salary
FROM emp;
```

### Explanation

| Expression | Purpose |
|---|---|
| `salary * 12` | Calculates annual salary using a monthly salary. |
| `salary + 5000` | Calculates a value after adding 5000 to the existing salary. |

These are illustrative calculations. They do not update the original salary stored in `EMP`.

## 6. Creating a View Using SQL Functions

A SELECT statement defining a view can use SQL functions.

For example, the `UPPER()` function converts text to uppercase.

```sql
CREATE VIEW employee_uppercase_names AS
SELECT
    emp_id,
    UPPER(f_name) AS uppercase_name
FROM emp;
```

Retrieve the view:

```sql
SELECT *
FROM employee_uppercase_names;
```

The view displays the employee's first name in uppercase.

Another example uses `CONCAT()`:

```sql
CREATE VIEW employee_full_names AS
SELECT
    emp_id,
    CONCAT(f_name, ' ', l_name) AS full_name
FROM emp;
```

Retrieve the view:

```sql
SELECT *
FROM employee_full_names;
```

The `CONCAT()` function combines the first and last names into one result column.

## 7. Creating a View with Conditional Expressions

A view can use a CASE expression to display a calculated category.

### Example

```sql
CREATE VIEW employee_salary_categories AS
SELECT
    emp_id,
    f_name,
    salary,
    CASE
        WHEN salary >= 50000 THEN 'High'
        WHEN salary >= 30000 THEN 'Medium'
        ELSE 'Low'
    END AS salary_category
FROM emp;
```

### Explanation

The CASE expression checks the salary:

1. If salary is greater than or equal to 50000, the result is `High`.
2. Otherwise, if salary is greater than or equal to 30000, the result is `Medium`.
3. Otherwise, the result is `Low`.

Retrieve the view:

```sql
SELECT *
FROM employee_salary_categories;
```

The category is calculated when the view is queried. The original salary column is not modified.

## 8. Combining Aliases, Expressions, and Functions

We can combine multiple SELECT features in one view.

### Example

```sql
CREATE VIEW employee_display_details AS
SELECT
    emp_id AS employee_id,
    CONCAT(f_name, ' ', l_name) AS full_name,
    UPPER(job_id) AS job_title,
    salary AS monthly_salary,
    salary * 12 AS annual_salary
FROM emp;
```

This view presents:

- Employee identifier with an alias.
- Full name using CONCAT().
- Uppercase job identifier using UPPER().
- Monthly salary with a descriptive alias.
- Calculated annual salary.

Retrieve the view:

```sql
SELECT *
FROM employee_display_details;
```

This approach can make frequently used query results easier to understand.

## 9. Important Rules and Considerations

1. View column names must be unique within the view.
2. Explicit view column names must match the number of SELECT columns.
3. Column aliases help make view output easier to understand.
4. Expressions can be included in the SELECT statement defining a view.
5. Calculated columns do not automatically modify underlying table values.
6. Functions used in the view are evaluated as part of query execution, subject to their normal SQL behavior.
7. A view definition must satisfy MySQL's view restrictions.
8. If an expression has no suitable column name, provide an alias to make the view definition clear and usable.

## 10. Common Mistakes

### Mistake 1: Providing a different number of view column names

The number of explicit view column names must match the number of columns returned by the SELECT statement.

### Mistake 2: Forgetting aliases for calculated columns

Use meaningful aliases for expressions so that the view exposes understandable column names.

### Mistake 3: Assuming an expression updates the original table

An expression such as `salary * 12` calculates a result. It does not change the original salary.

### Mistake 4: Confusing view column names with underlying table column names

Aliases and explicit view column names change the names exposed through the view, not the underlying table definition.

### Mistake 5: Using duplicate column names in a view

Ensure that every column exposed by the view has a distinct name.

## 11. Interview Questions and Answers

### Q1. Can we use column aliases while creating a view?

Yes. We can use aliases in the SELECT statement defining a view.

### Q2. Can we specify view column names in CREATE VIEW?

Yes. MySQL allows column names to be specified after the view name.

### Q3. Must the number of view column names match the SELECT columns?

Yes. Both counts must match.

### Q4. Can a view contain calculated columns?

Yes. A view can contain arithmetic expressions and other supported SQL expressions.

### Q5. Can we use functions while creating a view?

Yes. Functions such as UPPER() and CONCAT() can be used in its SELECT definition, subject to MySQL restrictions.

### Q6. Does a calculated column update the original table?

No. It produces a calculated result and does not automatically update the underlying table.

### Q7. Can we use CASE in a view?

Yes. A CASE expression can calculate values within the SELECT statement defining a view.

### Q8. What is the purpose of column aliases in views?

They provide meaningful names for the columns exposed by the view.

### Q9. Can a view expose a different column name from its underlying table?

Yes. We can use SELECT aliases or explicitly specify view column names.

### Q10. Can we combine CONCAT() and arithmetic expressions in one view?

Yes. A view can contain multiple expressions and functions in its SELECT statement.

## Conclusion

MySQL views can expose meaningful column names and calculated values using aliases, expressions, and SQL functions.

These features help create readable and reusable views without changing the underlying table structure or automatically modifying stored data.
