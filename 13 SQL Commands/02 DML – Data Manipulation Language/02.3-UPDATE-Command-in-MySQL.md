# UPDATE Statement in MySQL

## 1. Introduction to UPDATE

`UPDATE` is a DML (Data Manipulation Language) statement in MySQL used to modify existing records in a table.

After inserting records into a table, we may need to change their values.

For example, we may need to:

- Change an employee's salary.
- Update an employee's department.
- Correct an employee's name.
- Modify multiple columns in a single record.
- Update multiple records that satisfy a condition.
- Update values using expressions or subqueries.

The UPDATE statement modifies existing rows. It does not insert new rows or create a table.

## 2. Basic Syntax of UPDATE

```sql
UPDATE table_name
SET column1 = value1,
    column2 = value2
WHERE condition;
```

### Explanation

- `UPDATE` specifies that existing records must be modified.
- `table_name` identifies the table to update.
- `SET` specifies the columns and their new values.
- `WHERE` specifies which rows must be updated.
- `condition` determines which records qualify for the update.

### Important

The WHERE clause is optional in MySQL.

However, omitting WHERE updates every row in the table.

Always check the condition before executing an UPDATE statement.

## 3. Updating a Single Column

We can update only one column in a table.

### Syntax

```sql
UPDATE table_name
SET column_name = new_value
WHERE condition;
```

### Example Using EMP

```sql
UPDATE EMP
SET SALARY = new_value
WHERE EMP_ID = employee_id;
```

The values above are placeholders, not actual EMP records.

### Explanation

1. UPDATE identifies the table.
2. SET specifies the column to modify.
3. The new value is assigned to SALARY.
4. WHERE identifies the employee whose record must be updated.

Only the matching record is targeted.

## 4. Updating Multiple Columns

We can update multiple columns in a single UPDATE statement.

### Syntax

```sql
UPDATE table_name
SET column1 = value1,
    column2 = value2,
    column3 = value3
WHERE condition;
```

### Example Using EMP

```sql
UPDATE EMP
SET F_NAME = new_first_name,
    L_NAME = new_last_name,
    SALARY = new_salary
WHERE EMP_ID = employee_id;
```

The values are placeholders.

### Explanation

- F_NAME receives the new first name.
- L_NAME receives the new last name.
- SALARY receives the new salary.
- WHERE identifies the record to modify.

All specified column assignments belong to the same UPDATE statement.

### Important Point

Updating multiple columns in one statement is generally preferable to executing separate UPDATE statements when all changes belong to the same operation.

## 5. Updating Multiple Rows

UPDATE can modify multiple records that satisfy a WHERE condition.

### Syntax

```sql
UPDATE table_name
SET column_name = new_value
WHERE condition;
```

The condition may match one row, several rows, or no rows.

### Example Using EMP

```sql
UPDATE EMP
SET SALARY = new_salary
WHERE DEPT_ID = department_id;
```

The values are placeholders.

### Explanation

1. MySQL examines the rows in EMP.
2. It evaluates the WHERE condition for each row.
3. Rows satisfying the condition are selected for updating.
4. The specified SALARY value is assigned to those rows.

### Important

If five rows satisfy the condition, five rows may be updated.

If no rows satisfy the condition, no rows are updated.

The number of affected rows is reported by MySQL.

## 6. Updating Without WHERE

The WHERE clause is optional.

If WHERE is omitted, MySQL updates every row in the specified table.

### Syntax

```sql
UPDATE table_name
SET column_name = new_value;
```

### Explanation

The SET assignment applies to all rows in the table.

### Example

```sql
UPDATE EMP
SET SALARY = new_salary;
```

This statement targets every row in EMP.

**Warning:** Do not execute this example against your practice table. It is a syntax illustration showing why WHERE must be used carefully.

### Important Interview Point

What happens if WHERE is omitted in UPDATE?

**Answer:** All rows in the target table are updated.

## 7. Updating Using Arithmetic Expressions

UPDATE supports arithmetic expressions.

This allows us to calculate a new value from the existing value.

### Syntax

```sql
UPDATE table_name
SET numeric_column = numeric_column + value
WHERE condition;
```

### Common Arithmetic Operations

| Operator | Meaning |
|---|---|
| `+` | Addition |
| `-` | Subtraction |
| `*` | Multiplication |
| `/` | Division |
| `%` | Modulo |

### Example Using EMP

```sql
UPDATE EMP
SET SALARY = SALARY + increment_amount
WHERE EMP_ID = employee_id;
```

The values are placeholders.

### Explanation

If the existing salary is represented by `SALARY`, MySQL calculates the new value by adding the specified increment.

Other examples of calculations include:

```sql
UPDATE EMP
SET SALARY = SALARY - deduction_amount
WHERE EMP_ID = employee_id;
```

```sql
UPDATE EMP
SET SALARY = SALARY * multiplier
WHERE EMP_ID = employee_id;
```

These are syntax illustrations only.

### Important

The calculated result must be compatible with the destination column's data type and constraints.

## 8. Updating Using Functions

UPDATE can use MySQL functions to calculate new column values.

### General Syntax

```sql
UPDATE table_name
SET column_name = function_name(column_name)
WHERE condition;
```

### Example Using a String Function

```sql
UPDATE EMP
SET F_NAME = UPPER(F_NAME)
WHERE condition;
```

This converts the selected first-name values to uppercase.

### Example Using a Date Function

```sql
UPDATE table_name
SET date_column = CURRENT_DATE()
WHERE condition;
```

This assigns the current date to the selected rows, provided the destination column accepts the value.

### Important Points

1. Functions can be used in SET assignments.
2. The returned value must be compatible with the destination column.
3. The WHERE clause determines which rows are modified.
4. Function behavior depends on the function and its input values.

The complete functions are explained separately in the Functions folder.

## 9. Updating with NULL

UPDATE can assign NULL to a column when that column permits NULL values.

### Syntax

```sql
UPDATE table_name
SET column_name = NULL
WHERE condition;
```

### Important Points

1. NULL represents an absent or unknown value.
2. NULL is written without quotation marks.
3. A NOT NULL column cannot accept NULL.
4. NULL is different from zero or an empty string.

### Example of Checking NULL

```sql
SELECT *
FROM EMP
WHERE MANAGER_ID IS NULL;
```

This SELECT statement illustrates how NULL values are checked. It does not modify data.

## 10. Updating with DEFAULT

MySQL supports the DEFAULT keyword in UPDATE assignments.

It assigns the default value defined for the specified column.

### Syntax

```sql
UPDATE table_name
SET column_name = DEFAULT
WHERE condition;
```

### Example

```sql
UPDATE table_name
SET column1 = DEFAULT,
    column2 = new_value
WHERE condition;
```

### Important Points

- DEFAULT requests the column's defined default value.
- DEFAULT is different from NULL.
- The column definition determines the default behavior.
- If the column has no usable default, the operation may fail depending on its definition and applicable MySQL rules.

## 11. Updating with Comparison Operators

UPDATE conditions can use comparison operators to select rows.

### Common Comparison Operators

| Operator | Meaning |
|---|---|
| `=` | Equal to |
| `!=` | Not equal to |
| `<>` | Not equal to |
| `>` | Greater than |
| `<` | Less than |
| `>=` | Greater than or equal to |
| `<=` | Less than or equal to |

### Example

```sql
UPDATE EMP
SET SALARY = new_salary
WHERE SALARY > salary_limit;
```

This targets employees whose existing salary is greater than the specified limit.

The values are placeholders.

## 12. Updating with Logical Operators

Logical operators allow multiple conditions to be combined.

### AND

All specified conditions must be TRUE.

```sql
UPDATE EMP
SET SALARY = new_salary
WHERE DEPT_ID = department_id
AND JOB_ID = 'job_identifier';
```

### OR

At least one condition must be TRUE.

```sql
UPDATE EMP
SET SALARY = new_salary
WHERE DEPT_ID = department_id
OR JOB_ID = 'job_identifier';
```

### NOT

NOT reverses a condition.

```sql
UPDATE EMP
SET SALARY = new_salary
WHERE NOT (DEPT_ID = department_id);
```

### Important

Always understand how AND, OR, and NOT combine conditions before updating data.

Use parentheses when necessary to make the intended condition clear.

## 13. Updating with IN and NOT IN

IN checks whether a value matches any value in a specified list or subquery.

### IN Example

```sql
UPDATE EMP
SET SALARY = new_salary
WHERE DEPT_ID IN (value1, value2, value3);
```

This targets rows whose DEPT_ID matches one of the specified values.

### NOT IN Example

```sql
UPDATE EMP
SET SALARY = new_salary
WHERE DEPT_ID NOT IN (value1, value2, value3);
```

This targets rows whose DEPT_ID does not match any value in the list.

### Important

NULL values in a NOT IN list or subquery can affect the result because SQL uses three-valued logic.

Understand NULL behavior before using NOT IN.

## 14. Updating with BETWEEN

BETWEEN checks whether a value falls within an inclusive range.

### Syntax

```sql
UPDATE table_name
SET column_name = new_value
WHERE numeric_column BETWEEN lower_value AND upper_value;
```

### Example Using EMP

```sql
UPDATE EMP
SET SALARY = new_salary
WHERE SALARY BETWEEN lower_limit AND upper_limit;
```

Both boundary values are included in the range.

For example, the condition is logically equivalent to:

```sql
WHERE SALARY >= lower_limit
AND SALARY <= upper_limit
```

## 15. Updating with LIKE

LIKE is used for pattern matching.

### Syntax

```sql
UPDATE table_name
SET column_name = new_value
WHERE character_column LIKE 'pattern';
```

### Wildcards

| Wildcard | Meaning |
|---|---|
| `%` | Matches zero or more characters |
| `_` | Matches exactly one character |

### Example Using EMP

```sql
UPDATE EMP
SET F_NAME = new_name
WHERE F_NAME LIKE 'A%';
```

This targets first names beginning with A.

### Important

LIKE matching behavior can depend on the column's collation, including its case-sensitivity rules.

## 16. Updating with IS NULL and IS NOT NULL

IS NULL checks whether a column contains NULL.

IS NOT NULL checks whether a column contains a non-NULL value.

### IS NULL

```sql
UPDATE EMP
SET MANAGER_ID = manager_id_value
WHERE MANAGER_ID IS NULL;
```

### IS NOT NULL

```sql
UPDATE EMP
SET MANAGER_ID = manager_id_value
WHERE MANAGER_ID IS NOT NULL;
```

### Important

Do not use:

```sql
WHERE MANAGER_ID = NULL
```

Ordinary equality comparisons with NULL do not work as NULL checks.

Use IS NULL or IS NOT NULL.

## 17. Updating with a Subquery

UPDATE can use a subquery to determine which rows must be updated or to calculate the new value.

A subquery is a query written inside another SQL statement.

### General Syntax

```sql
UPDATE table_name
SET column_name = (
    SELECT expression
    FROM source_table
    WHERE condition
)
WHERE condition;
```

### Important Points

1. The subquery can provide the new value.
2. The outer WHERE clause determines which rows are updated.
3. A scalar subquery used as a value must return one column and no more than one row.
4. If a scalar subquery returns more than one row, MySQL reports an error.
5. If a scalar subquery returns no rows, its result is NULL.
6. The resulting value must satisfy the destination column's rules.

### Example Using Established Tables

The EMP and DEPT tables are related through DEPT_ID.

A subquery can retrieve information from DEPT while an UPDATE modifies EMP.

However, the exact statement must respect the relationship, returned values, and destination column definitions.

The complete subquery concepts and execution flow are explained in Folder 12.

## 18. Updating with EXISTS

EXISTS checks whether a subquery returns at least one row.

It can be used in the WHERE clause of UPDATE.

### Syntax

```sql
UPDATE table_name
SET column_name = new_value
WHERE EXISTS (
    SELECT 1
    FROM source_table
    WHERE matching_condition
);
```

### Explanation

1. MySQL evaluates the EXISTS condition.
2. The subquery checks whether matching rows exist.
3. If EXISTS is TRUE, the outer row qualifies for updating.
4. If EXISTS is FALSE, the outer row is not updated.

### Important

EXISTS is a condition, not a value-producing expression.

The complete EXISTS and NOT EXISTS concepts are covered in the Subqueries folder.

## 19. Updating with ORDER BY and LIMIT

MySQL supports ORDER BY and LIMIT in single-table UPDATE statements.

These clauses help control which rows are selected for updating.

### Syntax

```sql
UPDATE table_name
SET column_name = new_value
WHERE condition
ORDER BY column_name
LIMIT number_of_rows;
```

### ORDER BY

ORDER BY determines the order in which matching rows are considered for the update.

### LIMIT

LIMIT restricts the number of matching rows to be updated.

### Example Using EMP

```sql
UPDATE EMP
SET SALARY = new_salary
WHERE DEPT_ID = department_id
ORDER BY EMP_ID
LIMIT number_of_rows;
```

The values are placeholders.

### Important Points

1. ORDER BY and LIMIT are supported for single-table UPDATE.
2. LIMIT restricts the number of rows matched for updating.
3. ORDER BY helps determine which matching rows are selected.
4. Without a deterministic ordering, the selected rows may not be predictable.
5. Do not assume these clauses are available in multi-table UPDATE syntax.

## 20. UPDATE with IGNORE

MySQL supports the IGNORE modifier in UPDATE.

### Syntax

```sql
UPDATE IGNORE table_name
SET column_name = new_value
WHERE condition;
```

### Purpose

IGNORE changes how certain errors are handled during the UPDATE operation.

For example, certain duplicate-key or data-conversion problems may be converted into warnings, allowing processing to continue where MySQL permits.

### Important Points

1. IGNORE does not suppress every possible error.
2. Some invalid values may be adjusted according to MySQL rules.
3. Certain rows may be skipped.
4. The statement can still fail for errors that IGNORE does not handle.
5. The exact behavior depends on the error and storage engine.

**Warning:** IGNORE should not be used simply to hide data-quality problems.

## 21. UPDATE Modifiers

MySQL supports modifiers in UPDATE syntax.

### 21.1 LOW_PRIORITY

LOW_PRIORITY delays the UPDATE until other readers have finished accessing the table.

Its effect is relevant mainly to storage engines using table-level locking.

It does not provide the same behavior for InnoDB.

### 21.2 IGNORE

IGNORE changes the handling of certain errors encountered during UPDATE.

### Important

Do not assume that modifiers provide the same behavior across all storage engines.

## 22. UPDATE with JOIN

MySQL supports updating a table using data from another table through a join.

This is commonly called UPDATE with JOIN or multi-table UPDATE.

### General Syntax

```sql
UPDATE table1
JOIN table2
ON table1.common_column = table2.common_column
SET table1.column_name = table2.column_name
WHERE condition;
```

### Explanation

1. UPDATE identifies the target table or tables.
2. JOIN combines related rows.
3. ON specifies the relationship between the tables.
4. SET assigns the new values.
5. WHERE optionally restricts the matching rows.

### Important Points

- MySQL supports single-table and multiple-table UPDATE forms.
- A multi-table UPDATE can modify columns in more than one table.
- The join condition determines which rows are related.
- Careless join conditions can cause unintended updates.
- Multi-table UPDATE does not support ORDER BY or LIMIT in the same way as single-table UPDATE.

### Using the Established EMP and DEPT Tables

The established tables have this relationship:

`EMP.DEPT_ID = DEPT.DEPT_ID`

This relationship can be used in an UPDATE with JOIN.

The complete UPDATE with JOIN topic is explained in its own dedicated file.

## 23. Single-Table UPDATE vs Multi-Table UPDATE

| Single-table UPDATE | Multi-table UPDATE |
|---|---|
| Modifies one target table | Can modify multiple target tables |
| Can use WHERE | Can use WHERE |
| Supports ORDER BY | Does not support ORDER BY |
| Supports LIMIT | Does not support LIMIT |
| Can use subqueries | Can use joins and subqueries |
| Uses one target table | Uses multiple table references |

### Important

A statement that joins several tables does not necessarily update all of them.

The columns listed in SET determine which tables are modified.

## 24. UPDATE and Assignment Evaluation Order

MySQL has an important behavior concerning assignment evaluation in single-table UPDATE statements.

For a single-table UPDATE, assignments are generally evaluated from left to right.

This can affect the result when one assignment uses a column that has already been modified by an earlier assignment.

### Conceptual Example

```sql
UPDATE table_name
SET column1 = column1 + value,
    column2 = column1
WHERE condition;
```

In a single-table UPDATE, the second assignment can use the updated value of column1.

This is an important MySQL-specific behavior.

### Multi-Table UPDATE

For multiple-table UPDATE statements, there is no general guarantee about the order in which assignments are evaluated.

Avoid relying on assignment order in multi-table UPDATE operations.

## 25. UPDATE and Generated Columns

Generated columns calculate their values from expressions defined in the table structure.

They are not ordinary columns whose values can be freely assigned.

### Important Points

1. Generated column values are calculated by MySQL.
2. They may be VIRTUAL or STORED.
3. An ordinary non-DEFAULT value cannot be assigned to a generated column.
4. If a generated column is explicitly included in an UPDATE assignment, DEFAULT must be used.

Generated-column definitions and behavior belong in the separate database-object documentation.

## 26. UPDATE and Constraints

UPDATE must satisfy the constraints defined on the table.

### PRIMARY KEY

Changing a PRIMARY KEY value is permitted only when the new value satisfies the key's uniqueness and non-NULL requirements.

### UNIQUE

The new value must not violate an applicable UNIQUE index.

### NOT NULL

A NOT NULL column cannot be updated to NULL.

### FOREIGN KEY

Changing a foreign-key value must preserve referential integrity.

### CHECK

The updated row must satisfy applicable enforced CHECK constraints.

### Important

An UPDATE that violates a constraint may fail.

For transactional storage engines, statement failure normally rolls back the changes made by that statement.

## 27. UPDATE and Triggers

UPDATE statements can activate applicable UPDATE triggers.

MySQL supports:

- BEFORE UPDATE triggers.
- AFTER UPDATE triggers.

### BEFORE UPDATE

Executes before the row is updated.

It can be used to validate or modify the new row values.

### AFTER UPDATE

Executes after the row has been successfully updated.

### Important Points

1. Triggers execute according to their defined timing and event.
2. Updating multiple rows can activate triggers for the affected rows.
3. A trigger error can cause the UPDATE operation to fail.
4. Trigger behavior depends on the storage engine and statement execution.

The complete trigger topic is covered separately.

## 28. UPDATE and Transactions

UPDATE can participate in a transaction when the storage engine supports transactions.

InnoDB supports transactional UPDATE operations.

### Example Using Placeholders

```sql
START TRANSACTION;

UPDATE EMP
SET SALARY = new_salary
WHERE EMP_ID = employee_id;

ROLLBACK;
```

### Explanation

1. START TRANSACTION begins a transaction.
2. UPDATE attempts to modify the selected row.
3. ROLLBACK cancels the uncommitted change.

### Using COMMIT

```sql
START TRANSACTION;

UPDATE EMP
SET SALARY = new_salary
WHERE EMP_ID = employee_id;

COMMIT;
```

COMMIT makes the change permanent within the transaction.

**Important:** These examples use placeholders and are not intended to modify the established EMP records.

## 29. UPDATE and AUTOCOMMIT

MySQL normally has autocommit enabled.

When autocommit is enabled, a successful standalone UPDATE is committed automatically.

When an explicit transaction is active, the UPDATE can remain uncommitted until COMMIT or ROLLBACK.

### Important

- AUTOCOMMIT controls automatic transaction commits.
- COMMIT saves the transaction.
- ROLLBACK cancels uncommitted transactional changes.
- These transaction operations are explained in Folder 05 of SQL Commands.

## 30. UPDATE and Storage Engines

UPDATE behavior depends partly on the storage engine.

### InnoDB

- Supports transactions.
- Supports ROLLBACK.
- Supports row-level locking.
- Enforces foreign-key constraints.
- Provides crash recovery mechanisms.

### Nontransactional Storage Engines

A nontransactional storage engine does not provide the same rollback guarantees as InnoDB.

If an UPDATE fails after some changes have been made, those changes may not be reversible through ROLLBACK.

**Important:** Do not assume every MySQL table uses InnoDB. Check the table's storage engine when transaction behavior matters.

## 31. UPDATE and Locking

UPDATE modifies existing rows and requires appropriate locks.

InnoDB uses row-level locking for many UPDATE operations.

### Important Points

1. UPDATE can acquire exclusive locks on rows being modified.
2. Concurrent transactions may need to wait for locks.
3. Locking behavior depends on the query, indexes, isolation level, and execution plan.
4. Long-running UPDATE operations can affect other transactions.
5. Suitable indexes can help reduce unnecessary row scanning and locking.

## 32. UPDATE and Safe Update Mode

MySQL clients such as MySQL Workbench can provide a setting called Safe Updates.

Safe Update Mode helps prevent accidental UPDATE and DELETE operations that could affect too many rows.

Depending on the client configuration, an UPDATE may be rejected when it does not use an appropriate key condition or LIMIT.

### Important

Safe Update Mode is a client/session safety feature. It is not a replacement for understanding the UPDATE statement.

A statement can still be logically incorrect even when Safe Update Mode is enabled.

## 33. UPDATE and Privileges

UPDATE requires the UPDATE privilege on the target table or relevant columns.

### Important Points

1. Table-level UPDATE privilege allows updating permitted columns in the table.
2. Column-level privileges can restrict which columns may be modified.
3. UPDATE statements that read other tables through subqueries may also require appropriate SELECT privileges.
4. UPDATE with JOIN requires appropriate permissions for the participating operations and referenced objects.

## 34. UPDATE and Affected Rows

After executing UPDATE, MySQL reports information about affected rows.

It is important to distinguish between:

- Rows matched by the WHERE condition.
- Rows whose values actually changed.

Depending on the client and connection settings, the reported affected-row count may reflect changed rows or matched rows.

The CLIENT_FOUND_ROWS connection option affects this behavior.

### Example Execution Message

A client may display a message similar to:

```text
Query OK, rows affected: 0
```

This does not always mean that the WHERE condition matched no rows.

The matching rows may already contain the assigned values.

Use SELECT to verify the actual table contents when necessary.

## 35. Common UPDATE Errors

| Error situation | Explanation |
|---|---|
| Safe update mode error | Client safety settings reject the statement |
| Duplicate entry | New value violates a PRIMARY KEY or UNIQUE index |
| Column cannot be null | NULL is assigned to a NOT NULL column |
| Cannot add or update a child row | Foreign-key relationship is violated |
| Check constraint is violated | Updated row does not satisfy an enforced CHECK constraint |
| Data too long for column | New character value exceeds the permitted length |
| Out of range value | New numeric value exceeds the permitted range |
| Subquery returns more than 1 row | A scalar subquery returns multiple rows |
| Unknown column | Referenced column does not exist or is not available in that query context |
| Access denied | Required privileges are missing |

Exact error wording may vary by MySQL version and circumstances.

## 36. Common Mistakes

### Mistake 1: Forgetting WHERE

Without WHERE, every row in the target table is updated.

### Mistake 2: Using the Wrong Condition

An incorrect WHERE condition may update unintended rows.

### Mistake 3: Forgetting Quotes Around String Values

Character string literals normally require quotation marks.

### Mistake 4: Using = NULL

Use IS NULL instead of ordinary equality comparison.

### Mistake 5: Updating a PRIMARY KEY to an Existing Value

This can violate the uniqueness requirement.

### Mistake 6: Ignoring FOREIGN KEY Constraints

An invalid relationship can cause the UPDATE to fail.

### Mistake 7: Assuming ORDER BY and LIMIT Work in Multi-Table UPDATE

These clauses are supported for single-table UPDATE, not the multi-table form.

### Mistake 8: Assuming Every UPDATE Is Automatically Reversible

Rollback depends on transaction state and storage engine support.

### Mistake 9: Assuming Zero Affected Rows Means No Matching Rows

Rows may match the condition but already contain the assigned values.

### Mistake 10: Using UPDATE IGNORE Without Understanding Its Effects

IGNORE changes the handling of certain errors and can hide data-quality problems.

### Mistake 11: Using an Unrestricted Subquery

A scalar subquery must return no more than one row.

### Mistake 12: Assuming Assignment Order in Multi-Table UPDATE

Do not rely on a particular evaluation order for assignments in multi-table UPDATE statements.

## 37. Best Practices

1. Always examine the WHERE condition before executing UPDATE.
2. Use SELECT with the same condition to inspect the target rows first.
3. Specify only the columns that need modification.
4. Use appropriate indexes for frequently updated conditions.
5. Use transactions for important changes when the storage engine supports them.
6. Verify the result after updating.
7. Avoid unrestricted UPDATE statements on important tables.
8. Understand constraints before changing key or relationship columns.
9. Use UPDATE IGNORE only when its error-handling behavior is understood.
10. Keep a backup before performing large or sensitive data modifications.
11. Test complex UPDATE statements in a safe environment before using them on important data.
12. Use explicit conditions and parentheses when combining multiple logical operators.

## 38. Interview Questions and Answers

**Q1. What is UPDATE in MySQL?**

UPDATE is a DML statement used to modify existing rows in a table.

**Q2. What is the basic syntax of UPDATE?**

```sql
UPDATE table_name
SET column_name = new_value
WHERE condition;
```

**Q3. Is WHERE mandatory in UPDATE?**

No. However, without WHERE, all rows in the target table are updated.

**Q4. Can we update multiple columns in one statement?**

Yes. Multiple column assignments can be specified in the SET clause.

**Q5. Can UPDATE modify multiple rows?**

Yes. All rows satisfying the WHERE condition can be updated.

**Q6. Can UPDATE use arithmetic expressions?**

Yes. Expressions can calculate new values using existing column values.

**Q7. Can UPDATE use functions?**

Yes. Supported MySQL functions can be used in SET assignments.

**Q8. Can UPDATE assign NULL?**

Yes, provided the destination column permits NULL.

**Q9. What is the purpose of DEFAULT in UPDATE?**

DEFAULT assigns the default value defined for the specified column.

**Q10. Can UPDATE use a subquery?**

Yes. A subquery can determine the rows to update or provide new values.

**Q11. What happens if a scalar subquery returns multiple rows?**

MySQL reports an error because a scalar subquery must return no more than one row.

**Q12. Can UPDATE use EXISTS?**

Yes. EXISTS can be used in the WHERE clause to check whether matching rows exist.

**Q13. Can UPDATE use ORDER BY and LIMIT?**

Yes, in single-table UPDATE syntax.

**Q14. Can multi-table UPDATE use ORDER BY and LIMIT?**

No. The multi-table UPDATE form does not support these clauses.

**Q15. What is UPDATE IGNORE?**

It changes the handling of certain errors encountered during UPDATE.

**Q16. What is UPDATE with JOIN?**

It is a MySQL-supported form of UPDATE that uses joined table data to determine or perform updates.

**Q17. Can UPDATE modify multiple tables?**

Yes. MySQL supports multi-table UPDATE, which can update columns in multiple target tables.

**Q18. Does UPDATE activate triggers?**

Yes. Applicable BEFORE UPDATE and AFTER UPDATE triggers can execute.

**Q19. Can UPDATE be rolled back?**

Yes, if the operation is part of an uncommitted transaction using a transactional storage engine such as InnoDB.

**Q20. What happens when WHERE is omitted?**

Every row in the target table is updated.

**Q21. What is Safe Update Mode?**

It is a client/session safety feature that helps prevent potentially accidental unrestricted UPDATE and DELETE operations.

**Q22. Does UPDATE require a privilege?**

Yes. The executing account needs the appropriate UPDATE privilege.

**Q23. What happens if an UPDATE violates a UNIQUE constraint?**

MySQL normally reports a duplicate-key error.

**Q24. Can an UPDATE change a PRIMARY KEY value?**

Yes, provided the new value satisfies the PRIMARY KEY requirements and other applicable constraints.

**Q25. What is the difference between matched rows and changed rows?**

Matched rows satisfy the WHERE condition. Changed rows are those whose stored values actually change.

**Q26. Does MySQL guarantee assignment evaluation order in multi-table UPDATE?**

No. Do not rely on a particular assignment evaluation order in multi-table UPDATE.

**Q27. What happens if UPDATE assigns NULL to a NOT NULL column?**

The operation fails unless a different applicable statement behavior handles the error.

**Q28. What is the difference between UPDATE and INSERT?**

INSERT adds new rows, whereas UPDATE modifies existing rows.

## 39. Summary

UPDATE is a DML statement used to modify existing records in MySQL.

Remember these important points:

1. UPDATE modifies existing rows.
2. SET specifies the new column values.
3. WHERE determines which rows are updated.
4. Without WHERE, all rows are targeted.
5. Multiple columns can be updated in one statement.
6. Multiple rows can be updated using a suitable condition.
7. UPDATE supports arithmetic expressions and functions.
8. UPDATE supports NULL and DEFAULT assignments.
9. UPDATE can use subqueries and EXISTS.
10. Single-table UPDATE supports ORDER BY and LIMIT.
11. UPDATE IGNORE changes the handling of certain errors.
12. MySQL supports UPDATE with JOIN and multi-table UPDATE.
13. UPDATE must satisfy applicable table constraints.
14. UPDATE can activate triggers.
15. UPDATE can participate in transactions when supported by the storage engine.
16. Safe Update Mode is a client/session safety feature.
17. UPDATE requires appropriate privileges.

## 40. Official MySQL Documentation

Refer to the official MySQL 8.4 Reference Manual:

1. [UPDATE Statement](https://dev.mysql.com/doc/refman/8.4/en/update.html)
2. [UPDATE with JOIN and Multiple Tables](https://dev.mysql.com/doc/refman/8.4/en/update.html)
3. [Subqueries](https://dev.mysql.com/doc/refman/8.4/en/subqueries.html)
4. [InnoDB Transaction Model](https://dev.mysql.com/doc/refman/8.4/en/innodb-transaction-model.html)
5. [MySQL Triggers](https://dev.mysql.com/doc/refman/8.4/en/triggers.html)
6. [MySQL Privileges](https://dev.mysql.com/doc/refman/8.4/en/privileges-provided.html)
