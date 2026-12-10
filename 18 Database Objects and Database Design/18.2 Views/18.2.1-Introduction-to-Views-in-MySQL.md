# Introduction to Views in MySQL

## 1. Introduction

A **View** in MySQL is a virtual table based on the result of a SQL query.

It allows us to save a SELECT query under a name and use that name whenever we need the result.

A view can retrieve data from one or more existing tables.

Unlike an ordinary table, a regular view does not store its query result as a separate physical copy of the data. Instead, MySQL uses the view definition to retrieve the underlying data when the view is queried.

Views are useful for:

- Simplifying complex SQL queries.
- Reusing frequently executed queries.
- Restricting access to selected columns or rows.
- Presenting data from multiple tables in a convenient format.
- Providing a logical layer between applications and underlying tables.

## 2. What Is a View?

Suppose we frequently execute the following query to retrieve employee details:

```sql
SELECT emp_id, f_name, l_name, salary
FROM emp;
```

Instead of writing this query repeatedly, we can create a view with a meaningful name.

For example:

```sql
CREATE VIEW employee_details AS
SELECT emp_id, f_name, l_name, salary
FROM emp;
```

Now we can retrieve the same information using:

```sql
SELECT *
FROM employee_details;
```

Here:

- `employee_details` is the view name.
- `emp` is the underlying table.
- The SELECT statement defines which columns the view displays.

## 3. Why Do We Use Views?

### 3.1 Query Simplification

Views allow us to save frequently used queries.

Instead of repeatedly writing a complex query, we can create a view and query it whenever required.

### 3.2 Data Security

Views can expose only selected columns or rows.

For example, an application user may need employee names and department details but should not need access to salary information.

A view can expose only the required columns.

However, creating a view alone does not provide access control. Appropriate privileges must also be granted to users.

### 3.3 Query Reusability

A saved view can be used by multiple queries and applications.

This reduces repeated query-writing work.

### 3.4 Data Abstraction

Applications can access a view without needing to know the complete structure of the underlying tables.

The view provides a logical representation of the data.

## 4. Syntax for Creating a View

### Basic Syntax

```sql
CREATE VIEW view_name AS
SELECT column1, column2, ...
FROM table_name
WHERE condition;
```

### Explanation

| Syntax part | Description |
|---|---|
| `CREATE VIEW` | Creates a new view. |
| `view_name` | Specifies the name of the view. |
| `AS` | Introduces the SELECT statement defining the view. |
| `SELECT` | Specifies the columns or expressions to retrieve. |
| `FROM` | Specifies the underlying table or tables. |
| `WHERE` | Optionally filters the rows included by the view query. |

## 5. Creating a Simple View

Let's create a view using the existing `EMP` table.

```sql
CREATE VIEW employee_details AS
SELECT emp_id, f_name, l_name, job_id, salary
FROM emp;
```

This creates a view named `employee_details`.

It exposes the following columns:

- `EMP_ID`
- `F_NAME`
- `L_NAME`
- `JOB_ID`
- `SALARY`

The underlying data continues to come from the `EMP` table.

## 6. Retrieving Data from a View

After creating a view, we can query it using SELECT.

```sql
SELECT *
FROM employee_details;
```

We can also retrieve selected columns:

```sql
SELECT f_name, salary
FROM employee_details;
```

We can apply conditions:

```sql
SELECT *
FROM employee_details
WHERE salary > 30000;
```

We can also use ORDER BY:

```sql
SELECT *
FROM employee_details
ORDER BY salary DESC;
```

A view can be queried similarly to a table for supported SQL operations.

## 7. Creating a View with a WHERE Condition

A view can include a WHERE condition in its definition.

For example:

```sql
CREATE VIEW high_salary_employees AS
SELECT emp_id, f_name, l_name, salary
FROM emp
WHERE salary > 30000;
```

This view represents employees whose salary is greater than 30000.

We can retrieve its data using:

```sql
SELECT *
FROM high_salary_employees;
```

The WHERE condition is part of the view definition.

When the view is queried, the underlying query is used to retrieve the qualifying records.

## 8. Creating a View Using Multiple Tables

A view can be created using a JOIN between multiple tables.

For example, the existing `EMP` and `DEPT` tables are related through `DEPT_ID`.

We can create a view that displays employee and department information.

```sql
CREATE VIEW employee_department_details AS
SELECT
    e.emp_id,
    e.f_name,
    e.l_name,
    d.dept_name
FROM emp e
INNER JOIN dept d
    ON e.dept_id = d.dept_id;
```

Retrieve the view:

```sql
SELECT *
FROM employee_department_details;
```

This view combines information from:

- `EMP`
- `DEPT`

The view definition contains the JOIN condition.

## 9. Does a View Store Data?

A regular MySQL view does not store its query result as a separate physical copy of the underlying table data.

It stores the SELECT statement that defines the view.

When we query the view, MySQL uses its definition to retrieve data from the underlying tables.

### Example

Suppose we create:

```sql
CREATE VIEW employee_names AS
SELECT emp_id, f_name, l_name
FROM emp;
```

Later, a row in the underlying `EMP` table is updated.

A subsequent query against `employee_names` reflects the updated underlying data, subject to the view definition and transaction visibility.

Therefore, a regular view presents data from its underlying tables rather than maintaining an independent copy.

## 10. View vs Table

| Feature | Table | Regular View |
|---|---|---|
| Meaning | Stores data in the database. | Presents data using a saved SELECT query. |
| Physical data storage | Stores its own table data. | Does not store a separate result copy. |
| Creation | Created using CREATE TABLE. | Created using CREATE VIEW. |
| Data source | Contains its own stored rows. | Retrieves data from underlying tables or views. |
| Querying | Supports SELECT. | Supports SELECT for its defined result. |
| Indexes | Can have indexes. | Does not have its own ordinary table indexes. |
| Purpose | Stores database records. | Simplifies access and presents data logically. |

## 11. Important Characteristics of MySQL Views

1. A view is a named database object.
2. A view is defined using a SELECT statement.
3. A regular view does not store a separate copy of its result.
4. A view can reference one or multiple tables.
5. A view can contain JOIN operations.
6. A view can contain WHERE conditions.
7. A view can be queried using SELECT.
8. A view can be created using another view, subject to MySQL restrictions.
9. Some views are updatable, while others are read-only.
10. A view can help restrict which columns or rows users can access when appropriate privileges are configured.

## 12. Common Mistakes

### Mistake 1: Thinking a regular view stores a separate copy of the data

A regular view stores its definition, not a separate physical copy of its query result.

### Mistake 2: Thinking a view is always updatable

Some views support data modifications, while others are not updatable because of their query structure.

### Mistake 3: Assuming a view automatically provides security

A view can expose selected information, but database privileges must be configured correctly.

### Mistake 4: Thinking a view is an ordinary table

A view is a separate database object defined by a query. It is not an ordinary base table.

### Mistake 5: Assuming a view always improves performance

A view provides query organization and abstraction. It does not automatically make the underlying query execute faster.

## 13. Interview Questions and Answers

### Q1. What is a View in MySQL?

A view is a virtual table defined by a SELECT query. It presents data from one or more underlying tables.

### Q2. Why do we use views?

Views simplify complex queries, support query reuse, provide data abstraction, and can help restrict access to selected information.

### Q3. Does a regular view store data?

No. A regular view stores its SELECT definition rather than a separate physical copy of its result.

### Q4. Can a view be created using multiple tables?

Yes. A view can use JOIN operations to retrieve data from multiple tables.

### Q5. Can we query a view using SELECT?

Yes. A view can be queried using SELECT, similar to a table.

### Q6. Can we create a view with a WHERE condition?

Yes. A SELECT statement defining a view can contain a WHERE condition.

### Q7. Is a view the same as a table?

No. A table stores its own data, while a regular view presents data using a saved query.

### Q8. Can we create a view on top of another view?

Yes. MySQL supports views that reference other views, subject to its view restrictions.

### Q9. Does creating a view automatically improve query performance?

No. A view primarily provides a logical interface and query reuse. Performance depends on the underlying query and execution plan.

### Q10. Are all MySQL views updatable?

No. Some views are updatable, while others are not, depending on their definitions and MySQL's updatability rules.

## Conclusion

A View is an important MySQL database object that provides a virtual representation of data.

It allows us to save SELECT queries, simplify data retrieval, combine information from multiple tables, and present only the required information.

Understanding views is useful for database development, query organization, and access management.
