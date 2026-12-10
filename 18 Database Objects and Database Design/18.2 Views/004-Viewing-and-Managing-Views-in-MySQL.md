# Viewing and Managing Views in MySQL

## 1. Introduction

After creating views in MySQL, we need to know how to inspect their definitions, list existing views, modify them, and remove them when they are no longer required.

MySQL provides several statements for managing views.

This document covers:

1. Listing views.
2. Viewing view definitions.
3. Describing view columns.
4. Creating views if they do not exist.
5. Replacing existing views.
6. Altering views.
7. Dropping views.
8. Understanding dependencies and privileges.

## 2. Listing Views Using SHOW FULL TABLES

MySQL provides `SHOW FULL TABLES` to list tables and views in the selected database.

### Syntax

```sql
SHOW FULL TABLES;
```

### Example

```sql
USE your_database_name;

SHOW FULL TABLES;
```

The output includes:

- `Tables_in_database_name`
- `Table_type`

The `Table_type` column identifies whether an object is a `BASE TABLE` or a `VIEW`.

### Example output structure

| Tables_in_database_name | Table_type |
|---|---|
| emp | BASE TABLE |
| dept | BASE TABLE |
| employee_details | VIEW |

The names shown above illustrate the output format.

## 3. Listing Only Views Using INFORMATION_SCHEMA

MySQL provides the `INFORMATION_SCHEMA.VIEWS` system view, which contains information about views.

### Example

```sql
SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.VIEWS
WHERE TABLE_SCHEMA = DATABASE();
```

### Explanation

- `INFORMATION_SCHEMA.VIEWS` contains metadata about views.
- `TABLE_SCHEMA` identifies the database.
- `TABLE_NAME` identifies the view.
- `DATABASE()` returns the current default database name.
- The WHERE condition limits the result to the current database.

This query lists the views in the selected database that are visible through the metadata interface.

## 4. Viewing the Definition of a View

We can use `SHOW CREATE VIEW` to inspect the SQL definition of an existing view.

### Syntax

```sql
SHOW CREATE VIEW view_name;
```

### Example

```sql
SHOW CREATE VIEW employee_details;
```

This displays information such as:

- View name.
- CREATE VIEW statement.
- SELECT query used to define the view.
- View algorithm.
- Security type.
- Character set and collation information.

It is useful when we need to understand how an existing view was created.

## 5. Describing a View

We can use `DESCRIBE` or `DESC` to inspect the columns exposed by a view.

### Syntax

```sql
DESCRIBE view_name;
```

### Example

```sql
DESCRIBE employee_details;
```

We can also use:

```sql
DESC employee_details;
```

The output provides information such as:

- Column name.
- Data type.
- NULL allowance.
- Key information.
- Default value.
- Extra information.

This helps us understand the structure of the view's result.

## 6. Creating a View Only If It Does Not Exist

MySQL supports `CREATE VIEW IF NOT EXISTS`.

### Syntax

```sql
CREATE VIEW IF NOT EXISTS view_name AS
SELECT column_list
FROM table_name;
```

### Example

```sql
CREATE VIEW IF NOT EXISTS employee_details AS
SELECT emp_id, f_name, l_name, salary
FROM emp;
```

### Explanation

- If the view does not exist, MySQL creates it.
- If an object with the same name already exists, MySQL does not replace its definition.
- The existing view definition remains unchanged.

**Important:** `IF NOT EXISTS` is not a method for updating an existing view.

## 7. Replacing an Existing View Using CREATE OR REPLACE

MySQL supports `CREATE OR REPLACE VIEW`.

It creates a view if it does not exist or replaces its existing definition if it already exists.

### Syntax

```sql
CREATE OR REPLACE VIEW view_name AS
SELECT column_list
FROM table_name;
```

### Example

```sql
CREATE OR REPLACE VIEW employee_details AS
SELECT
    emp_id,
    f_name,
    l_name,
    job_id,
    salary
FROM emp;
```

### Explanation

If `employee_details` does not exist, MySQL creates it.

If it already exists, MySQL replaces its definition with the new SELECT statement.

The existing view name is retained.

### Important point

Before replacing a view, verify that dependent queries and applications can work with the new column structure.

## 8. Modifying a View Using ALTER VIEW

MySQL also provides `ALTER VIEW` to modify an existing view definition.

### Syntax

```sql
ALTER VIEW view_name AS
SELECT column_list
FROM table_name;
```

### Example

```sql
ALTER VIEW employee_details AS
SELECT
    emp_id,
    f_name,
    l_name,
    job_id
FROM emp;
```

This changes the SELECT definition of the existing view.

The view name remains the same.

### CREATE OR REPLACE VIEW vs ALTER VIEW

| Feature | CREATE OR REPLACE VIEW | ALTER VIEW |
|---|---|---|
| Creates a missing view | Yes | No |
| Replaces an existing definition | Yes | Yes |
| Requires an existing view | No | Yes |
| Main purpose | Create or replace | Modify an existing view |

## 9. Dropping a View

If a view is no longer required, we can remove it using `DROP VIEW`.

### Syntax

```sql
DROP VIEW view_name;
```

### Example

```sql
DROP VIEW employee_details;
```

This removes the view definition from the database.

It does not delete the rows stored in the underlying `EMP` table.

### Important point

Dropping a view does not mean dropping its underlying tables.

## 10. Dropping a View Only If It Exists

MySQL supports `DROP VIEW IF EXISTS`.

### Syntax

```sql
DROP VIEW IF EXISTS view_name;
```

### Example

```sql
DROP VIEW IF EXISTS employee_details;
```

### Explanation

- If the view exists, MySQL drops it.
- If the view does not exist, MySQL produces a warning instead of an error for the missing view.

This is useful in scripts that may run more than once.

## 11. Dropping Multiple Views

We can drop multiple views in one statement.

### Syntax

```sql
DROP VIEW view_name1, view_name2, view_name3;
```

### Example

```sql
DROP VIEW employee_details, employee_names;
```

We can also use `IF EXISTS`:

```sql
DROP VIEW IF EXISTS employee_details, employee_names;
```

This removes the specified views that exist.

Use this statement carefully because it permanently removes the specified view definitions.

## 12. Understanding View Dependencies

A view can depend on one or more underlying tables or other views.

For example:

```sql
CREATE VIEW employee_department_view AS
SELECT
    e.emp_id,
    e.f_name,
    d.dept_name
FROM emp e
INNER JOIN dept d
    ON e.dept_id = d.dept_id;
```

This view depends on:

- `EMP`
- `DEPT`

If an underlying table or referenced object is changed or removed, the view may become invalid or unusable.

MySQL does not automatically guarantee that every dependent view or application will continue working after such changes.

Before modifying or dropping an underlying object, inspect the views and applications that depend on it.

## 13. Viewing View Metadata

The `INFORMATION_SCHEMA.VIEWS` table provides additional metadata.

### Example

```sql
SELECT
    TABLE_NAME,
    VIEW_DEFINITION,
    CHECK_OPTION,
    IS_UPDATABLE,
    DEFINER,
    SECURITY_TYPE
FROM INFORMATION_SCHEMA.VIEWS
WHERE TABLE_SCHEMA = DATABASE();
```

### Explanation

| Column | Meaning |
|---|---|
| `TABLE_NAME` | Name of the view. |
| `VIEW_DEFINITION` | View's SELECT definition, subject to metadata visibility and display limitations. |
| `CHECK_OPTION` | Check option associated with the view. |
| `IS_UPDATABLE` | Indicates whether MySQL considers the view updatable. |
| `DEFINER` | Account associated with the view's definer security context. |
| `SECURITY_TYPE` | Security mode, such as DEFINER or INVOKER. |

The displayed metadata depends on the user's privileges and MySQL's metadata visibility rules.

## 14. Important Rules and Considerations

1. `SHOW FULL TABLES` can list both tables and views.
2. `SHOW CREATE VIEW` displays a view's definition.
3. `DESCRIBE` displays the columns exposed by a view.
4. `CREATE VIEW IF NOT EXISTS` does not replace an existing definition.
5. `CREATE OR REPLACE VIEW` creates or replaces a view.
6. `ALTER VIEW` modifies an existing view.
7. `DROP VIEW` removes a view definition.
8. `DROP VIEW IF EXISTS` avoids an error when the specified view is missing.
9. Dropping a view does not delete data from its underlying tables.
10. View changes should be checked for their impact on dependent objects and applications.

## 15. Common Mistakes

### Mistake 1: Assuming CREATE VIEW IF NOT EXISTS updates an existing view

It does not replace the existing definition.

### Mistake 2: Using ALTER VIEW for a view that does not exist

ALTER VIEW requires an existing view.

### Mistake 3: Assuming DROP VIEW deletes underlying table data

DROP VIEW removes only the view definition.

### Mistake 4: Confusing SHOW FULL TABLES with a view-only listing

SHOW FULL TABLES displays both base tables and views. Check the `Table_type` column.

### Mistake 5: Ignoring dependent views

Changing an underlying table can affect views that depend on its columns or structure.

### Mistake 6: Assuming every view definition is visible to every user

Metadata visibility depends on privileges and MySQL's metadata access rules.

## 16. Interview Questions and Answers

### Q1. How do you list views in MySQL?

Use:

```sql
SHOW FULL TABLES;
```

Check the `Table_type` column for `VIEW`.

### Q2. How do you list only views in the current database?

Query `INFORMATION_SCHEMA.VIEWS` using the current database name.

### Q3. How do you view a view's SQL definition?

Use:

```sql
SHOW CREATE VIEW view_name;
```

### Q4. How do you describe a view?

Use:

```sql
DESCRIBE view_name;
```

### Q5. What is CREATE VIEW IF NOT EXISTS?

It creates a view only when an object with that name does not already exist. It does not replace an existing view definition.

### Q6. What is CREATE OR REPLACE VIEW?

It creates a view if it is missing or replaces the definition of an existing view.

### Q7. What is ALTER VIEW?

It modifies the definition of an existing view.

### Q8. How do you delete a view?

Use:

```sql
DROP VIEW view_name;
```

### Q9. What is the purpose of DROP VIEW IF EXISTS?

It drops the view if it exists and avoids an error when the view is missing.

### Q10. Does dropping a view delete the underlying table data?

No. It removes only the view definition.

### Q11. Can multiple views be dropped in one statement?

Yes. Multiple view names can be specified in one DROP VIEW statement.

### Q12. Where can we find view metadata?

The `INFORMATION_SCHEMA.VIEWS` system view contains metadata about views.

## Conclusion

MySQL provides several statements for inspecting, modifying, replacing, and deleting views.

Understanding `SHOW FULL TABLES`, `SHOW CREATE VIEW`, `ALTER VIEW`, `CREATE OR REPLACE VIEW`, and `DROP VIEW` helps us manage views safely throughout a database application's lifecycle.
