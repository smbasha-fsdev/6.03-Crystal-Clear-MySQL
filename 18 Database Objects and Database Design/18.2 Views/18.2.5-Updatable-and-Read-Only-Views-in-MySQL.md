# Updatable and Read-Only Views in MySQL

## 1. Introduction

In MySQL, a view is a virtual table based on a SELECT statement.

Some views allow us to perform data modification operations through the view. These are called **updatable views**.

Other views allow only data retrieval and do not permit modification through the view. These are commonly called **read-only views**.

Understanding the difference is important because a view does not always behave like a normal base table.

This document covers:

1. What an updatable view is.
2. What a read-only view is.
3. Conditions for an updatable view.
4. Updating data through a view.
5. Inserting data through a view.
6. Deleting data through a view.
7. WITH CHECK OPTION.
8. LOCAL and CASCADED check options.
9. Common reasons a view becomes read-only.

## 2. What Is an Updatable View?

An updatable view is a view through which certain data modification statements can be performed.

For example, consider a view created using columns from the `EMP` table.

```sql
CREATE VIEW employee_basic_details AS
SELECT
    emp_id,
    f_name,
    l_name,
    salary
FROM emp;
```

This view selects columns directly from a single base table.

We can retrieve data from it:

```sql
SELECT *
FROM employee_basic_details;
```

We can also perform permitted modifications through it.

For example, the following illustrates the UPDATE syntax:

```sql
UPDATE employee_basic_details
SET salary = new_salary
WHERE emp_id = target_emp_id;
```

Here:

- `employee_basic_details` is the view.
- `salary` is a column exposed by the view.
- `new_salary` represents a valid replacement value.
- `target_emp_id` represents the intended employee ID.

The modification is applied to the underlying `EMP` table.

**Important:** This is a syntax illustration. Replace the placeholders with appropriate values only when you intentionally want to modify your data.

## 3. What Is a Read-Only View?

A read-only view is a view through which MySQL does not permit data modification.

We can retrieve records from it, but modification statements such as INSERT, UPDATE, and DELETE are not permitted through that view.

Consider a view that calculates the average salary for each department:

```sql
CREATE VIEW department_average_salary AS
SELECT
    dept_id,
    AVG(salary) AS average_salary
FROM emp
GROUP BY dept_id;
```

We can retrieve the result:

```sql
SELECT *
FROM department_average_salary;
```

However, the view contains aggregated values rather than a direct representation of individual base-table rows.

Therefore, MySQL does not consider this view updatable.

## 4. Conditions for an Updatable View

MySQL permits updates through a view only when the view definition satisfies its updatability rules.

Some important conditions and restrictions are listed below.

### 4.1 Direct Column References

A view based on direct references to columns of a single base table can generally be updatable.

Example:

```sql
CREATE VIEW employee_contact_details AS
SELECT
    emp_id,
    f_name,
    l_name,
    phone_number
FROM emp;
```

The selected columns directly refer to columns in `EMP`.

### 4.2 No Aggregate Functions

Views containing aggregate functions such as the following are not updatable:

- `SUM()`
- `AVG()`
- `COUNT()`
- `MIN()`
- `MAX()`

Example:

```sql
CREATE VIEW employee_salary_summary AS
SELECT
    dept_id,
    SUM(salary) AS total_salary
FROM emp
GROUP BY dept_id;
```

This view summarizes multiple employee rows into department-level results.

It is not updatable.

### 4.3 No GROUP BY

A view containing a `GROUP BY` clause is not updatable.

Example:

```sql
CREATE VIEW department_employee_count AS
SELECT
    dept_id,
    COUNT(*) AS employee_count
FROM emp
GROUP BY dept_id;
```

The result represents groups rather than individual base-table rows.

### 4.4 No DISTINCT

A view containing `DISTINCT` is not updatable.

Example:

```sql
CREATE VIEW employee_departments AS
SELECT DISTINCT dept_id
FROM emp;
```

DISTINCT removes duplicate values, so the result does not directly represent individual base-table rows.

### 4.5 No UNION or UNION ALL

Views containing UNION or UNION ALL are not updatable.

These operations combine result sets from multiple SELECT statements.

### 4.6 No Window Functions

A view containing window functions is not updatable.

Window functions calculate values across related rows while retaining row-level results. However, their presence makes the view non-updatable under MySQL's rules.

### 4.7 No Certain Subqueries

A view containing certain subqueries in its SELECT list or FROM clause is not updatable.

The exact effect depends on the query structure and MySQL's updatability rules.

### 4.8 No Certain Derived or Computed Columns

A view containing expressions or calculated columns cannot necessarily be updated through those expressions.

For example:

```sql
CREATE VIEW employee_annual_salary AS
SELECT
    emp_id,
    salary,
    salary * 12 AS annual_salary
FROM emp;
```

The `annual_salary` column is calculated from `salary`.

We cannot directly assign a value to the calculated `annual_salary` column through the view.

However, the presence of a calculated column does not automatically make every other column in the view non-updatable. Other eligible columns may still be updated.

### 4.9 Join Views

Some views based on joins are updatable, but MySQL applies additional restrictions.

A join view is generally updatable only when the modification can be unambiguously associated with an eligible underlying table.

For a join view, only one underlying table can be modified by a given data modification statement through that view.

A view that joins multiple tables is therefore not automatically read-only, but its updateability is more restricted than a simple single-table view.

## 5. Checking Whether a View Is Updatable

MySQL provides the `IS_UPDATABLE` column in `INFORMATION_SCHEMA.VIEWS`.

### Syntax

```sql
SELECT
    TABLE_NAME,
    IS_UPDATABLE
FROM INFORMATION_SCHEMA.VIEWS
WHERE TABLE_SCHEMA = DATABASE();
```

### Explanation

- `TABLE_NAME` displays the view name.
- `IS_UPDATABLE` indicates whether MySQL considers the view updatable.
- `DATABASE()` returns the current database name.

Possible values:

| Value | Meaning |
|---|---|
| YES | MySQL considers the view updatable. |
| NO | MySQL considers the view non-updatable. |

This metadata indicates whether the view definition is considered updatable. Actual modification also depends on privileges, constraints, and the specific operation.

## 6. Updating Data Through an Updatable View

We can use UPDATE through an updatable view.

### Syntax

```sql
UPDATE view_name
SET column_name = value
WHERE condition;
```

### Example

```sql
UPDATE employee_basic_details
SET salary = new_salary
WHERE emp_id = target_emp_id;
```

### Explanation

1. MySQL identifies the view.
2. It maps the requested column to the underlying base table.
3. It identifies the matching row using the WHERE condition.
4. It applies the update to the underlying table, subject to permissions and constraints.

The change is reflected when we query the view again because the view retrieves data from the underlying table.

**Important:** Updating a view does not create a separate copy of the row.

## 7. Inserting Data Through an Updatable View

An eligible view can also allow INSERT operations.

### Syntax

```sql
INSERT INTO view_name (column1, column2)
VALUES (value1, value2);
```

### Example

```sql
INSERT INTO employee_basic_details
    (emp_id, f_name, l_name, salary)
VALUES
    (new_emp_id, 'FirstName', 'LastName', new_salary);
```

This is an illustration of the syntax, not a command to run against the existing practice data.

### Important considerations

- The supplied columns must be available through the view.
- The underlying table must permit the insertion.
- Required base-table columns that are not exposed by the view must be able to receive valid default or generated values.
- Primary-key, foreign-key, NOT NULL, and other constraints must be satisfied.
- A view using WITH CHECK OPTION may impose additional restrictions.

## 8. Deleting Data Through an Updatable View

An eligible view can allow DELETE operations.

### Syntax

```sql
DELETE FROM view_name
WHERE condition;
```

### Example

```sql
DELETE FROM employee_basic_details
WHERE emp_id = target_emp_id;
```

This deletes the matching row from the underlying `EMP` table.

It does not merely hide the row from the view.

**Important:** DELETE through a view is a real deletion from the base table. Always verify the WHERE condition before executing a DELETE statement.

## 9. What Is WITH CHECK OPTION?

`WITH CHECK OPTION` is used when creating an updatable view.

It prevents INSERT or UPDATE operations through the view from producing rows that do not satisfy the view's WHERE condition.

### Syntax

```sql
CREATE VIEW view_name AS
SELECT column_list
FROM table_name
WHERE condition
WITH CHECK OPTION;
```

### Example

```sql
CREATE VIEW department_22_employees AS
SELECT
    emp_id,
    f_name,
    l_name,
    dept_id,
    salary
FROM emp
WHERE dept_id = 22
WITH CHECK OPTION;
```

This view displays employees whose `DEPT_ID` is 22.

The CHECK OPTION ensures that an INSERT or UPDATE performed through this view cannot produce a row that fails the view condition.

For example, an attempt to change a row's `DEPT_ID` through this view to a value other than 22 is rejected.

### Without WITH CHECK OPTION

If the view does not use WITH CHECK OPTION, an update through the view may change a row so that it no longer satisfies the view's WHERE condition.

The row can disappear from the view's result after the update, even though it still exists in the underlying table.

## 10. LOCAL and CASCADED CHECK OPTION

MySQL supports two forms of CHECK OPTION:

1. LOCAL
2. CASCADED

These are relevant when a view is created from another view.

### 10.1 LOCAL CHECK OPTION

LOCAL checks the condition of the current view.

### Syntax

```sql
CREATE VIEW view_name AS
SELECT column_list
FROM another_view
WHERE condition
WITH LOCAL CHECK OPTION;
```

It checks the condition defined in the current view. It does not automatically apply the check option to underlying views that do not themselves specify it.

### 10.2 CASCADED CHECK OPTION

CASCADED checks the condition of the current view and the conditions of underlying views.

### Syntax

```sql
CREATE VIEW view_name AS
SELECT column_list
FROM another_view
WHERE condition
WITH CASCADED CHECK OPTION;
```

If the underlying view also has a check condition, the cascaded option checks the relevant conditions through the view chain.

### Default behavior

If neither LOCAL nor CASCADED is specified, MySQL uses CASCADED behavior.

### Comparison

| Feature | LOCAL | CASCADED |
|---|---|---|
| Checks current view condition | Yes | Yes |
| Checks underlying view conditions | Only where their own check options apply | Yes, through the view chain |
| Default when omitted | No | Yes |

## 11. Difference Between Updatable and Read-Only Views

| Feature | Updatable View | Read-Only View |
|---|---|---|
| SELECT | Allowed | Allowed |
| INSERT | Allowed when eligible | Not allowed |
| UPDATE | Allowed when eligible | Not allowed |
| DELETE | Allowed when eligible | Not allowed |
| Direct base-table modification | Possible through the view | Not possible through the view |
| Typical example | Simple view selecting columns from one table | View using GROUP BY and aggregate functions |

Actual operations also depend on privileges and constraints.

## 12. Important Points to Remember

1. An updatable view allows eligible INSERT, UPDATE, and DELETE operations.
2. A read-only view permits retrieval but not data modification through the view.
3. A view based on direct column references from one table is generally updatable.
4. Aggregate functions and GROUP BY make a view non-updatable.
5. DISTINCT, UNION, UNION ALL, and window functions make a view non-updatable.
6. A calculated column cannot generally be directly assigned a value through the view.
7. Some join views are updatable, but only one underlying table can be modified by a single modification statement through the view.
8. `INFORMATION_SCHEMA.VIEWS.IS_UPDATABLE` helps check view updatability.
9. WITH CHECK OPTION prevents changes through a view from producing rows outside its condition.
10. CASCADED is the default CHECK OPTION behavior in MySQL.
11. Modifying data through a view modifies the underlying base table.
12. Actual modifications require the appropriate privileges and must satisfy base-table constraints.

## 13. Common Mistakes

### Mistake 1: Assuming every view is updatable

Some views are read-only because of their SELECT definitions.

### Mistake 2: Assuming aggregate views can be updated

A view containing aggregate functions and GROUP BY is not updatable.

### Mistake 3: Thinking an UPDATE through a view changes only the view

A view is virtual. An eligible update modifies the underlying table.

### Mistake 4: Confusing WITH CHECK OPTION with a normal WHERE condition

WHERE controls which rows are displayed. WITH CHECK OPTION additionally checks whether INSERT or UPDATE operations through the view preserve the view condition.

### Mistake 5: Assuming a row deleted through a view is only hidden

DELETE removes the matching underlying row.

### Mistake 6: Assuming all join views are read-only

Some join views are updatable under MySQL's restrictions.

## 14. Interview Questions and Answers

### Q1. What is an updatable view?

An updatable view is a view through which eligible INSERT, UPDATE, and DELETE operations can be performed on underlying tables.

### Q2. What is a read-only view?

A read-only view permits data retrieval but does not allow data modification through the view.

### Q3. Which views are generally not updatable?

Views containing constructs such as aggregate functions, GROUP BY, DISTINCT, UNION, UNION ALL, or window functions are not updatable.

### Q4. Can we update a view?

Yes, if MySQL considers the view updatable and the user has the necessary privileges.

### Q5. Does updating a view update the base table?

Yes. The change is applied to the underlying table.

### Q6. What is WITH CHECK OPTION?

It prevents INSERT or UPDATE operations through a view from creating rows that do not satisfy the view's condition.

### Q7. What is LOCAL CHECK OPTION?

It checks the condition of the current view.

### Q8. What is CASCADED CHECK OPTION?

It checks the current view's condition and the conditions of underlying views in the view chain.

### Q9. What is the default CHECK OPTION in MySQL?

CASCADED is the default when the option is omitted.

### Q10. How do you check whether a view is updatable?

Query `INFORMATION_SCHEMA.VIEWS` and inspect its `IS_UPDATABLE` column.

### Q11. Can a join view be updatable?

Yes, some join views are updatable, but MySQL imposes restrictions. A single modification statement through a join view can modify only one underlying table.

### Q12. Can we insert data through a view?

Yes, when the view is updatable and the insertion satisfies the base-table requirements and constraints.

### Q13. What happens if an update causes a row to stop satisfying the view condition?

Without CHECK OPTION, the update may succeed and the row may disappear from the view's result. With CHECK OPTION, such a change is rejected.

## Conclusion

Updatable views provide a way to modify underlying table data through a view, while read-only views are intended for retrieval.

Understanding view updatability rules, INSERT/UPDATE/DELETE behavior, and WITH CHECK OPTION helps us use MySQL views safely and correctly.
