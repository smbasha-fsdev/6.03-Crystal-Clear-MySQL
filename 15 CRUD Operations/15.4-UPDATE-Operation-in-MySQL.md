# UPDATE Operation in MySQL

## 1. Introduction

UPDATE is the third operation in CRUD.

CRUD stands for:

- **C – Create:** Add new records.
- **R – Read:** Retrieve existing records.
- **U – Update:** Modify existing records.
- **D – Delete:** Remove existing records.

In MySQL, the **UPDATE statement** performs the Update operation by modifying existing records in a table.

Unlike INSERT, which adds new rows, UPDATE changes values in rows that already exist.

## 2. Purpose of the UPDATE Operation

The Update operation is used when existing information needs to be corrected or changed.

Examples include:

- Changing an employee's salary.
- Updating an employee's phone number.
- Correcting an employee's email address.
- Changing an employee's department assignment.
- Updating multiple column values in a record.

For example, when an employee receives a salary revision, an application can use the UPDATE operation to modify the employee's salary in the database.

## 3. SQL Statement Used for UPDATE

MySQL uses the `UPDATE` statement to perform the Update operation.

### Basic Syntax

```sql
UPDATE table_name
SET column1 = value1,
    column2 = value2
WHERE condition;
```

### Explanation

| Keyword / Part | Explanation |
|---|---|
| `UPDATE` | Specifies the table whose records must be modified. |
| `table_name` | Specifies the existing table. |
| `SET` | Specifies the columns and their new values. |
| `column1 = value1` | Assigns a new value to the first column. |
| `WHERE` | Specifies the condition used to identify the rows to update. |
| `condition` | Determines which rows are affected. |

**Important:** The WHERE clause is not mandatory syntactically, but it is extremely important when only selected rows should be updated.

## 4. Understanding UPDATE Using the EMP Table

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

Suppose we need to modify information about an existing employee.

We can use the UPDATE statement with a suitable condition to identify the required employee.

### General Template

```sql
UPDATE EMP
SET column_name = new_value
WHERE EMP_ID = <existing_emp_id>;
```

Replace `column_name`, `new_value`, and `<existing_emp_id>` with valid values for the intended update.

The employee ID condition identifies the target row, assuming EMP_ID uniquely identifies an employee.

## 5. UPDATE a Single Column

We can modify one column in an existing record using UPDATE.

### Syntax

```sql
UPDATE table_name
SET column_name = new_value
WHERE condition;
```

### Explanation

- UPDATE identifies the table.
- SET specifies the column to modify.
- The assignment provides the new value.
- WHERE identifies the row or rows to update.

If the WHERE condition matches one row, that row is updated.

If it matches multiple rows, all matching rows are updated.

## 6. UPDATE Multiple Columns

We can modify multiple columns in the same UPDATE statement.

### Syntax

```sql
UPDATE table_name
SET column1 = value1,
    column2 = value2,
    column3 = value3
WHERE condition;
```

### Explanation

1. MySQL identifies the target table.
2. It evaluates the WHERE condition.
3. It identifies all matching rows.
4. It assigns the specified new values to the matching rows.
5. It checks applicable data types and constraints.
6. If the statement succeeds, the changes are applied.

Updating multiple columns in one statement avoids writing separate UPDATE statements for each column.

## 7. UPDATE Multiple Rows

An UPDATE statement can modify multiple rows when the WHERE condition matches more than one record.

### Syntax

```sql
UPDATE table_name
SET column_name = new_value
WHERE condition;
```

The condition determines how many rows are affected.

For example, a condition based on department ID could match several employees.

**Important:** Before updating multiple rows, always verify the condition with a SELECT query.

## 8. UPDATE Without WHERE

The WHERE clause is optional in the UPDATE statement.

If we omit WHERE, MySQL updates every row in the specified table.

### Syntax

```sql
UPDATE table_name
SET column_name = new_value;
```

### Explanation

- MySQL identifies the specified table.
- There is no condition restricting the rows.
- The specified column is updated for all rows.

**Warning:** An UPDATE statement without WHERE can unintentionally modify the entire table. Use it only when changing every row is genuinely intended.

## 9. UPDATE Using WHERE With Different Conditions

The WHERE clause can use different operators to identify the rows that need modification.

Common operators include:

- Comparison operators.
- Logical operators.
- BETWEEN.
- IN.
- LIKE.
- IS NULL.
- IS NOT NULL.

The following examples show the general structure using placeholders. Replace them with appropriate values and conditions before execution.

### 9.1 UPDATE Using Equality

```sql
UPDATE EMP
SET SALARY = <new_salary>
WHERE EMP_ID = <existing_emp_id>;
```

This identifies an employee using an employee ID.

### 9.2 UPDATE Using AND

```sql
UPDATE EMP
SET SALARY = <new_salary>
WHERE DEPT_ID = <department_id>
AND JOB_ID = '<job_id>';
```

Both conditions must be true for a row to be updated.

### 9.3 UPDATE Using OR

```sql
UPDATE EMP
SET SALARY = <new_salary>
WHERE DEPT_ID = <department_id_1>
OR DEPT_ID = <department_id_2>;
```

Rows matching either department condition are updated.

### 9.4 UPDATE Using BETWEEN

```sql
UPDATE EMP
SET SALARY = <new_salary>
WHERE SALARY BETWEEN <minimum_salary> AND <maximum_salary>;
```

This identifies rows whose salaries fall within the specified inclusive range.

### 9.5 UPDATE Using IN

```sql
UPDATE EMP
SET DEPT_ID = <new_department_id>
WHERE EMP_ID IN (<emp_id_1>, <emp_id_2>);
```

This identifies rows whose employee IDs match any value in the list.

### 9.6 UPDATE Using IS NULL

```sql
UPDATE EMP
SET COMMISSION_PCT = <commission_value>
WHERE COMMISSION_PCT IS NULL;
```

This identifies rows where the commission percentage is NULL.

**Important:** The supplied new values must satisfy the column's data type and constraints. In particular, the new department ID must reference an existing department if the foreign key constraint requires it.

## 10. UPDATE With Expressions

We can use expressions in the SET clause instead of assigning only fixed values.

For example, a salary can be calculated using its existing value.

### General Syntax

```sql
UPDATE EMP
SET SALARY = SALARY + <increase_amount>
WHERE EMP_ID = <existing_emp_id>;
```

### Explanation

- `SALARY` on the right side represents the existing salary.
- `<increase_amount>` represents the amount to add.
- The expression calculates the new salary.
- The WHERE condition identifies the employee.

Similarly, an expression can decrease a value:

```sql
UPDATE EMP
SET SALARY = SALARY - <decrease_amount>
WHERE EMP_ID = <existing_emp_id>;
```

Expressions must be compatible with the column's data type and business rules.

## 11. Difference Between UPDATE and INSERT

| INSERT | UPDATE |
|---|---|
| Adds new rows. | Modifies existing rows. |
| Uses `INSERT INTO`. | Uses `UPDATE`. |
| Does not require an existing target row. | Requires matching existing rows to make a change. |
| Can add one or multiple rows. | Can modify one or multiple matching rows. |
| Does not replace existing rows in its normal form. | Changes values in existing rows. |

## 12. Verifying Records Before UPDATE

Before modifying records, it is good practice to retrieve the target rows using SELECT.

### Step 1: Identify the Target Record

```sql
SELECT *
FROM EMP
WHERE EMP_ID = <existing_emp_id>;
```

### Step 2: Review the Retrieved Information

Check:

- Whether the correct employee is selected.
- Whether the intended column is present.
- Whether the existing value is correct.
- Whether the condition matches only the intended records.

### Step 3: Perform the UPDATE

```sql
UPDATE EMP
SET SALARY = <new_salary>
WHERE EMP_ID = <existing_emp_id>;
```

### Step 4: Verify the Updated Record

```sql
SELECT *
FROM EMP
WHERE EMP_ID = <existing_emp_id>;
```

This helps confirm whether the intended change was applied.

## 13. UPDATE Within a Transaction

When using a transactional storage engine such as InnoDB, UPDATE can be performed inside an explicit transaction.

A transaction allows us to review changes before making them permanent.

### General Syntax

```sql
START TRANSACTION;

UPDATE EMP
SET SALARY = <new_salary>
WHERE EMP_ID = <existing_emp_id>;

SELECT *
FROM EMP
WHERE EMP_ID = <existing_emp_id>;

COMMIT;
```

### Explanation

- `START TRANSACTION` begins the transaction.
- UPDATE performs the modification.
- SELECT allows us to inspect the result.
- COMMIT makes the transaction's changes permanent.

If we decide not to keep the changes, we can use ROLLBACK instead of COMMIT, provided the transaction is still active and the changes have not already been committed.

### ROLLBACK Syntax

```sql
START TRANSACTION;

UPDATE EMP
SET SALARY = <new_salary>
WHERE EMP_ID = <existing_emp_id>;

ROLLBACK;
```

ROLLBACK cancels the uncommitted transactional changes.

**Important:** MySQL's default autocommit setting is ON. An UPDATE executed outside an explicit transaction is normally committed automatically when the statement succeeds. Transaction behavior also depends on the storage engine.

## 14. Common Mistakes During UPDATE

### 14.1 Forgetting the WHERE Clause

**Reason:** The UPDATE statement modifies every row when WHERE is omitted.

**How to avoid it:** Include a suitable WHERE condition when only selected records should be updated.

### 14.2 Using an Incorrect WHERE Condition

**Reason:** The condition identifies the wrong rows or more rows than intended.

**How to avoid it:** Run a SELECT query using the same condition before executing UPDATE.

### 14.3 Updating a Primary Key Incorrectly

**Reason:** The new value may violate a primary key or unique constraint.

**How to avoid it:** Verify uniqueness and related foreign key dependencies before changing key values.

### 14.4 Assigning an Incompatible Data Type

**Reason:** The supplied value is incompatible with the destination column.

**How to avoid it:** Check the column definition and provide an appropriate value.

### 14.5 Violating a Foreign Key Constraint

**Reason:** An updated foreign key value does not reference an existing parent record.

**How to avoid it:** Verify that the referenced record exists before updating the foreign key.

### 14.6 Forgetting to Verify the Updated Data

**Reason:** The UPDATE statement may execute successfully but affect a different number of rows than expected.

**How to avoid it:** Review the affected-row information and run SELECT to verify the result.

## 15. Important Points to Remember

1. UPDATE is the third operation in CRUD.
2. MySQL uses the UPDATE statement to modify existing records.
3. SET specifies the new column values.
4. WHERE identifies the rows to update.
5. UPDATE can modify one column or multiple columns.
6. One UPDATE statement can affect multiple rows.
7. Omitting WHERE updates all rows in the table.
8. Expressions can be used to calculate new values.
9. SELECT can be used to verify records before and after an update.
10. InnoDB supports transactional UPDATE operations.
11. COMMIT makes transactional changes permanent.
12. ROLLBACK cancels uncommitted transactional changes.
13. Always verify the target rows before executing an UPDATE statement.

## 16. Interview Questions and Answers

### Q1. What is the Update operation in CRUD?

**Answer:** The Update operation modifies existing records in a database table. In MySQL, it is performed using the UPDATE statement.

### Q2. Which SQL statement is used for the Update operation?

**Answer:** UPDATE.

### Q3. What is the purpose of the SET clause?

**Answer:** SET specifies the columns and their new values.

### Q4. What is the purpose of the WHERE clause in UPDATE?

**Answer:** WHERE identifies the rows that should be modified.

### Q5. What happens if we execute UPDATE without WHERE?

**Answer:** All rows in the specified table are updated.

### Q6. Can UPDATE modify multiple columns?

**Answer:** Yes. Multiple column assignments can be specified in the SET clause.

### Q7. Can UPDATE modify multiple rows?

**Answer:** Yes. Every row matching the WHERE condition can be updated.

### Q8. Can we use expressions in UPDATE?

**Answer:** Yes. Expressions can calculate new values using existing column values and other compatible expressions.

### Q9. What is the difference between INSERT and UPDATE?

**Answer:** INSERT adds new records, whereas UPDATE modifies existing records.

### Q10. Can UPDATE be rolled back in MySQL?

**Answer:** Yes, if the changes are part of an active transaction using a transactional storage engine such as InnoDB and have not already been committed.

### Q11. What is the purpose of COMMIT?

**Answer:** COMMIT makes the changes in the current transaction permanent.

### Q12. What is the purpose of ROLLBACK?

**Answer:** ROLLBACK cancels uncommitted changes in the current transaction.

### Q13. How can we verify an UPDATE operation?

**Answer:** We can execute a SELECT statement using the same identifying condition to retrieve and inspect the updated record.

### Q14. Which CRUD operation uses UPDATE?

**Answer:** The Update operation.

## 17. Conclusion

The Update operation is used to modify existing records in database tables. MySQL provides the UPDATE statement to perform this operation.

Understanding the UPDATE syntax, SET clause, WHERE conditions, multiple-column updates, expressions, transactions, COMMIT, and ROLLBACK is essential for safely modifying database information.

Always verify the target records before executing UPDATE, especially when working with important application data.
