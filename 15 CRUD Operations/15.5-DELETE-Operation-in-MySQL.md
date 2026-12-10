# DELETE Operation in MySQL

## 1. Introduction

DELETE is the fourth and final operation in CRUD.

CRUD stands for:

- **C – Create:** Add new records.
- **R – Read:** Retrieve existing records.
- **U – Update:** Modify existing records.
- **D – Delete:** Remove existing records.

In MySQL, the **DELETE statement** performs the Delete operation by removing existing rows from a table.

Unlike UPDATE, which modifies values in existing rows, DELETE removes the selected rows themselves.

## 2. Purpose of the DELETE Operation

The Delete operation is used when records are no longer required or need to be removed from a database table.

Examples include:

- Removing an outdated employee record.
- Removing an incorrect record entered by mistake.
- Removing records that are no longer required.
- Deleting selected records that satisfy a condition.

**Important:** Deleting a row removes its stored data from the table. It is different from deleting an individual column or dropping the entire table.

## 3. SQL Statement Used for DELETE

MySQL uses the `DELETE` statement to perform the Delete operation.

### Basic Syntax

```sql
DELETE FROM table_name
WHERE condition;
```

### Explanation

| Keyword / Part | Explanation |
|---|---|
| `DELETE` | Specifies that rows should be removed. |
| `FROM` | Introduces the table from which rows will be deleted. |
| `table_name` | Specifies the target table. |
| `WHERE` | Specifies the condition used to identify rows. |
| `condition` | Determines which rows should be deleted. |

**Important:** The WHERE clause is not mandatory syntactically. However, it is essential when only selected records should be deleted.

## 4. Understanding DELETE Using the EMP Table

Our established `EMP` table contains the following columns:

1. `EMP_ID`
2. `F_NAME`
3. `L_NAME`
4. `EMAIL`
5. `PHONE_NUMBER`
6. `HIRE_DATE`
7. `JOB_ID`
8. `SALARY`
9. `COMMISSION_PCT`
10. `MANAGER_ID`
11. `DEPT_ID`

Suppose we need to remove a particular employee record.

We can use the DELETE statement with a condition that identifies the intended employee.

### General Template

```sql
DELETE FROM EMP
WHERE EMP_ID = <existing_emp_id>;
```

Replace `<existing_emp_id>` with the ID of the intended existing employee.

Because EMP_ID identifies an employee uniquely, this condition is intended to select one employee record.

## 5. DELETE a Single Row

A DELETE statement can remove one row when its WHERE condition identifies exactly one record.

### Syntax

```sql
DELETE FROM table_name
WHERE condition;
```

### Explanation

1. MySQL identifies the specified table.
2. It evaluates the WHERE condition.
3. It identifies the rows that satisfy the condition.
4. It removes the matching rows.
5. The remaining rows stay in the table.

If the condition matches one row, one row is deleted.

If the condition matches multiple rows, all matching rows are deleted.

## 6. DELETE Multiple Rows

A single DELETE statement can remove multiple rows when the WHERE condition matches multiple records.

### Syntax

```sql
DELETE FROM table_name
WHERE condition;
```

### General Example

```sql
DELETE FROM EMP
WHERE DEPT_ID = <department_id>;
```

This statement removes every employee record that belongs to the specified department.

**Important:** Before deleting multiple records, execute a SELECT statement using the same WHERE condition to verify exactly which rows will be affected.

## 7. DELETE Without WHERE

The WHERE clause is optional in a DELETE statement.

If WHERE is omitted, MySQL deletes all rows from the specified table.

### Syntax

```sql
DELETE FROM table_name;
```

### Explanation

- MySQL identifies the specified table.
- No condition restricts the rows.
- Every row in the table is deleted.

The table structure remains available after the deletion.

**Warning:** A DELETE statement without WHERE can remove every record from the table. Use it only when removing all rows is genuinely intended.

## 8. DELETE Using Different Conditions

The WHERE clause can use different operators to identify the rows that should be deleted.

Common conditions include:

- Comparison operators.
- Logical operators.
- BETWEEN.
- IN.
- LIKE.
- IS NULL.
- IS NOT NULL.

The following examples use placeholders. Replace them with valid values and verify the matching rows before execution.

### 8.1 DELETE Using Equality

```sql
DELETE FROM EMP
WHERE EMP_ID = <existing_emp_id>;
```

This identifies a record using its employee ID.

### 8.2 DELETE Using AND

```sql
DELETE FROM EMP
WHERE DEPT_ID = <department_id>
AND JOB_ID = '<job_id>';
```

Both conditions must be true for a row to be deleted.

### 8.3 DELETE Using OR

```sql
DELETE FROM EMP
WHERE DEPT_ID = <department_id_1>
OR DEPT_ID = <department_id_2>;
```

Rows matching either department condition are deleted.

### 8.4 DELETE Using BETWEEN

```sql
DELETE FROM EMP
WHERE SALARY BETWEEN <minimum_salary> AND <maximum_salary>;
```

This identifies rows whose salaries fall within the specified inclusive range.

### 8.5 DELETE Using IN

```sql
DELETE FROM EMP
WHERE EMP_ID IN (<emp_id_1>, <emp_id_2>);
```

This identifies rows whose employee IDs match any value in the list.

### 8.6 DELETE Using LIKE

```sql
DELETE FROM EMP
WHERE F_NAME LIKE '<pattern>';
```

This identifies rows whose first names match the specified pattern.

### 8.7 DELETE Using IS NULL

```sql
DELETE FROM EMP
WHERE COMMISSION_PCT IS NULL;
```

This identifies rows where the commission percentage is NULL.

**Important:** DELETE permanently removes the matching rows after the transaction is committed. Always verify the selected rows before execution.

## 9. Verifying Records Before DELETE

Before removing records, it is good practice to retrieve the target rows using SELECT.

### Step 1: Identify the Target Record

```sql
SELECT *
FROM EMP
WHERE EMP_ID = <existing_emp_id>;
```

### Step 2: Review the Retrieved Information

Check:

- Whether the correct employee is selected.
- Whether the employee ID is correct.
- Whether the intended row should actually be deleted.
- Whether the deletion could affect related records.

### Step 3: Execute DELETE

```sql
DELETE FROM EMP
WHERE EMP_ID = <existing_emp_id>;
```

### Step 4: Verify the Deletion

```sql
SELECT *
FROM EMP
WHERE EMP_ID = <existing_emp_id>;
```

If the deletion was successful and committed, the query should return no matching row.

## 10. DELETE and Foreign Key Constraints

Our practice tables include a relationship between EMP and DEPT.

`EMP.DEPT_ID` references `DEPT.DEPT_ID`.

This is a foreign key relationship.

When deleting records, foreign key constraints must be considered.

### Example: Deleting a Department

Suppose we attempt to delete a department that still has employees referencing it.

The deletion may fail because those employee records depend on the department record.

The exact behavior depends on the foreign key's configured action.

Common foreign key actions include:

| Action | Meaning |
|---|---|
| `RESTRICT` | Prevents deleting a referenced parent row. |
| `NO ACTION` | In MySQL, behaves like RESTRICT for InnoDB foreign keys. |
| `CASCADE` | Deletes referencing child rows when the parent row is deleted. |
| `SET NULL` | Sets referencing foreign key values to NULL, if the column permits it. |

**Important:** Do not assume that deleting a parent record automatically deletes its child records. The foreign key definition determines the behavior.

## 11. DELETE Within a Transaction

When using a transactional storage engine such as InnoDB, DELETE can be performed inside an explicit transaction.

This allows us to review the result before committing the deletion.

### General Syntax

```sql
START TRANSACTION;

DELETE FROM EMP
WHERE EMP_ID = <existing_emp_id>;

SELECT *
FROM EMP
WHERE EMP_ID = <existing_emp_id>;

COMMIT;
```

### Explanation

- `START TRANSACTION` begins the transaction.
- DELETE removes the matching row within the transaction.
- SELECT allows us to check whether the row is still present in the current transaction.
- COMMIT makes the deletion permanent.

### Using ROLLBACK

If we decide not to keep the deletion, we can use ROLLBACK instead of COMMIT.

```sql
START TRANSACTION;

DELETE FROM EMP
WHERE EMP_ID = <existing_emp_id>;

ROLLBACK;
```

ROLLBACK cancels the uncommitted deletion.

After a successful rollback, the deleted row is restored as part of the transaction rollback.

**Important:** This rollback behavior applies when the deletion is part of an active transaction using a transactional storage engine such as InnoDB. It cannot undo a deletion that has already been committed.

## 12. Difference Between DELETE and TRUNCATE

DELETE and TRUNCATE both remove rows, but they work differently.

| DELETE | TRUNCATE |
|---|---|
| It is a DML statement. | It is a DDL statement in MySQL. |
| Can remove selected rows using WHERE. | Removes all rows from the table. |
| Can remove all rows when WHERE is omitted. | Does not support WHERE. |
| Supports transactional rollback for InnoDB when used in an active transaction before commit. | Causes an implicit commit and cannot be undone using an ordinary transaction rollback. |
| Removes rows using row-deletion behavior. | Uses a table-level operation to empty the table. |
| Does not reset AUTO_INCREMENT by itself. | Resets the AUTO_INCREMENT counter. |

**Remember:** DELETE removes rows, whereas TRUNCATE empties the table using a DDL operation.

## 13. Difference Between DELETE and DROP

DELETE and DROP are also different operations.

| DELETE | DROP |
|---|---|
| Removes rows from a table. | Removes the database object itself. |
| Table structure remains. | Table structure is removed. |
| Can use WHERE to select rows. | Does not use WHERE. |
| It is a DML statement. | It is a DDL statement. |

**Remember:** DELETE removes records; DROP removes the table itself.

## 14. Common Mistakes During DELETE

### 14.1 Forgetting the WHERE Clause

**Reason:** All rows are deleted when WHERE is omitted.

**How to avoid it:** Use a suitable WHERE condition when only selected records should be removed.

### 14.2 Using an Incorrect WHERE Condition

**Reason:** The condition identifies unintended rows or more rows than expected.

**How to avoid it:** Execute SELECT using the same condition before running DELETE.

### 14.3 Ignoring Foreign Key Constraints

**Reason:** A parent record cannot be deleted while dependent child records exist under restrictive foreign key rules.

**How to avoid it:** Understand the foreign key relationship and its configured deletion action.

### 14.4 Confusing DELETE With DROP

**Reason:** DELETE removes records, whereas DROP removes the table structure.

**How to avoid it:** Choose the statement based on whether the requirement is to remove rows or the entire table.

### 14.5 Confusing DELETE With TRUNCATE

**Reason:** Both remove rows, but TRUNCATE removes all rows and has different transaction and AUTO_INCREMENT behavior.

**How to avoid it:** Use DELETE when selected rows need to be removed.

### 14.6 Forgetting to Verify the Deletion

**Reason:** The statement may delete a different number of rows than intended.

**How to avoid it:** Review the matching records before deletion and verify the result afterward.

## 15. Important Points to Remember

1. DELETE is the fourth operation in CRUD.
2. MySQL uses the DELETE statement to remove existing rows.
3. DELETE FROM specifies the target table.
4. WHERE identifies the rows to delete.
5. One DELETE statement can remove one or multiple rows.
6. Omitting WHERE deletes all rows from the table.
7. The table structure remains after DELETE.
8. Foreign key constraints can prevent deletion of referenced parent records.
9. Foreign key actions determine how related records are handled.
10. InnoDB supports transactional DELETE operations.
11. COMMIT makes the deletion permanent.
12. ROLLBACK cancels an uncommitted deletion.
13. DELETE is different from TRUNCATE and DROP.
14. Always verify the target records before executing DELETE.

## 16. Interview Questions and Answers

### Q1. What is the Delete operation in CRUD?

**Answer:** The Delete operation removes existing records from a database table. In MySQL, it is performed using the DELETE statement.

### Q2. Which SQL statement is used for the Delete operation?

**Answer:** DELETE.

### Q3. What is the purpose of DELETE FROM?

**Answer:** It specifies the table from which records should be removed.

### Q4. What is the purpose of the WHERE clause in DELETE?

**Answer:** WHERE identifies the rows that should be deleted.

### Q5. What happens if we execute DELETE without WHERE?

**Answer:** All rows from the specified table are deleted, but the table structure remains.

### Q6. Can DELETE remove multiple rows?

**Answer:** Yes. DELETE removes every row that satisfies the specified WHERE condition.

### Q7. Can we roll back a DELETE statement?

**Answer:** Yes. If DELETE is executed inside an active transaction using a transactional storage engine such as InnoDB, ROLLBACK can cancel the uncommitted deletion.

### Q8. What is the difference between DELETE and TRUNCATE?

**Answer:** DELETE is a DML statement that can remove selected rows using WHERE. TRUNCATE is a DDL statement that removes all rows and causes an implicit commit.

### Q9. What is the difference between DELETE and DROP?

**Answer:** DELETE removes rows while retaining the table structure. DROP removes the table itself, including its structure.

### Q10. What happens when we delete a parent record referenced by a child record?

**Answer:** The deletion behavior depends on the foreign key action. It may be restricted, cascade to child rows, or set the child foreign key to NULL.

### Q11. Does DELETE reset the AUTO_INCREMENT counter?

**Answer:** No. A normal DELETE statement does not reset the AUTO_INCREMENT counter.

### Q12. How can we verify records before deleting them?

**Answer:** We can execute a SELECT statement using the same WHERE condition to inspect the rows that would be deleted.

### Q13. Which CRUD operation uses DELETE?

**Answer:** The Delete operation.

## 17. Conclusion

The Delete operation is used to remove existing records from database tables. MySQL provides the DELETE statement to perform this operation.

Understanding DELETE syntax, WHERE conditions, multiple-row deletion, foreign key constraints, transactions, COMMIT, and ROLLBACK is essential for safely removing database records.

Always verify the target records before executing DELETE, especially when working with important application data.
