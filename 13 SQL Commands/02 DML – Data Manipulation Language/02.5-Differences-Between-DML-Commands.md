# Differences Between DML Commands in MySQL

## 1. Introduction to DML Commands

DML stands for **Data Manipulation Language**.

DML commands are used to manipulate the data stored inside database tables.

The three fundamental DML commands commonly taught are:

1. INSERT – inserts new records into a table.
2. UPDATE – modifies existing records in a table.
3. DELETE – removes existing records from a table.

These commands operate on table data. They do not normally change the table's structure.

## 2. INSERT Command

INSERT is used to add new records into an existing table.

### Syntax

```sql
INSERT INTO table_name
(column1, column2, column3)
VALUES
(value1, value2, value3);
```

### Example Using EMP

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, EMAIL, PHONE_NUMBER,
 HIRE_DATE, JOB_ID, SALARY, COMMISSION_PCT,
 MANAGER_ID, DEPT_ID)
VALUES
(value1, value2, value3, value4, value5,
 value6, value7, value8, value9,
 value10, value11);
```

The values above are placeholders, not actual employee records.

### Explanation

1. INSERT specifies that a new record must be added.
2. INTO identifies the destination table.
3. The column list identifies the columns receiving values.
4. VALUES supplies the data.
5. MySQL attempts to insert the new record.
6. The insertion must satisfy the table's constraints and data types.

### Important Points

- INSERT adds new records.
- INSERT does not modify existing records.
- INSERT can add one or multiple rows.
- A column list is recommended.
- Values must be compatible with the corresponding columns.

## 3. UPDATE Command

UPDATE is used to modify existing records in a table.

### Syntax

```sql
UPDATE table_name
SET column1 = value1,
    column2 = value2
WHERE condition;
```

### Example Using EMP

```sql
UPDATE EMP
SET SALARY = new_salary
WHERE EMP_ID = employee_id;
```

The values are placeholders.

### Explanation

1. UPDATE identifies the table whose records must be modified.
2. SET specifies the columns and their new values.
3. WHERE identifies the records to be modified.
4. MySQL evaluates the condition.
5. Matching records are updated.

### Important Points

- UPDATE modifies existing records.
- UPDATE does not insert new records.
- UPDATE can modify one or multiple columns.
- UPDATE can modify one or multiple rows.
- WHERE is used to identify the required records.

### UPDATE Without WHERE

```sql
UPDATE EMP
SET SALARY = new_salary;
```

This updates the SALARY column for every row in EMP.

**Warning:** Without WHERE, all rows in the table are targeted.

## 4. DELETE Command

DELETE is used to remove existing records from a table.

### Syntax

```sql
DELETE FROM table_name
WHERE condition;
```

### Example Using EMP

```sql
DELETE FROM EMP
WHERE EMP_ID = employee_id;
```

The employee identifier is a placeholder.

### Explanation

1. DELETE specifies that records must be removed.
2. FROM identifies the target table.
3. WHERE identifies the records to be deleted.
4. MySQL evaluates the condition.
5. Matching records are deleted.

### Important Points

- DELETE removes existing records.
- DELETE does not insert new records.
- DELETE does not modify the values of retained records.
- DELETE can remove one or multiple rows.
- WHERE identifies the records to be removed.

### DELETE Without WHERE

```sql
DELETE FROM EMP;
```

This deletes all records from EMP.

**Important:** The EMP table structure remains. Only its rows are deleted.

## 5. Main Differences Between INSERT, UPDATE, and DELETE

| Feature | INSERT | UPDATE | DELETE |
|---|---|---|---|
| Purpose | Adds new records | Modifies existing records | Removes existing records |
| Operation | Insertion | Modification | Deletion |
| Adds new rows | Yes | No | No |
| Modifies existing rows | No | Yes | No |
| Removes rows | No | No | Yes |
| WHERE clause | Not used in basic VALUES syntax | Used to identify rows | Used to identify rows |
| SET clause | Not used in basic VALUES syntax | Used to assign new values | Not used |
| VALUES clause | Used in basic INSERT syntax | Not used | Not used |
| Table structure | Remains unchanged | Remains unchanged | Remains unchanged |

## 6. Difference Based on Number of Rows

### INSERT

INSERT can add one or multiple new rows.

```sql
INSERT INTO table_name
(column1, column2)
VALUES
(value1, value2),
(value3, value4);
```

Two rows are supplied for insertion.

### UPDATE

UPDATE can modify one or multiple existing rows depending on the WHERE condition.

```sql
UPDATE table_name
SET column1 = new_value
WHERE condition;
```

Every row satisfying the condition is targeted.

### DELETE

DELETE can remove one or multiple existing rows depending on the WHERE condition.

```sql
DELETE FROM table_name
WHERE condition;
```

Every row satisfying the condition is targeted for deletion.

## 7. Difference Based on WHERE Clause

WHERE is important in UPDATE and DELETE because it identifies the rows affected by the operation.

### INSERT

In a basic INSERT ... VALUES statement, WHERE is not required.

```sql
INSERT INTO table_name
(column1, column2)
VALUES
(value1, value2);
```

### UPDATE

WHERE identifies the records whose values must be modified.

```sql
UPDATE EMP
SET SALARY = new_salary
WHERE EMP_ID = employee_id;
```

### DELETE

WHERE identifies the records that must be removed.

```sql
DELETE FROM EMP
WHERE EMP_ID = employee_id;
```

### Important Interview Question

**What happens if WHERE is omitted in UPDATE and DELETE?**

- UPDATE without WHERE targets all rows for modification.
- DELETE without WHERE targets all rows for deletion.

Always check the WHERE condition before executing these statements.

## 8. Difference Between INSERT, UPDATE, and DELETE Based on SET

SET is used in UPDATE to assign new values to columns.

### INSERT

The basic INSERT ... VALUES syntax uses VALUES to supply new data.

### UPDATE

The SET clause specifies which columns must receive new values.

```sql
UPDATE EMP
SET SALARY = new_salary
WHERE EMP_ID = employee_id;
```

### DELETE

DELETE does not use SET because it removes rows instead of modifying column values.

## 9. Difference Between INSERT, UPDATE, and DELETE Based on Table Structure

All three commands manipulate table data rather than changing the table definition.

Consider the EMP table.

It contains columns such as:

- EMP_ID
- F_NAME
- L_NAME
- EMAIL
- PHONE_NUMBER
- HIRE_DATE
- JOB_ID
- SALARY
- COMMISSION_PCT
- MANAGER_ID
- DEPT_ID

### INSERT

Adds a new row to the existing EMP structure.

### UPDATE

Changes values in existing EMP rows.

### DELETE

Removes selected EMP rows while keeping the EMP structure.

The table definition remains unchanged by these ordinary operations.

## 10. Difference Between DML and DDL

DML and DDL are two different categories of SQL statements.

| DML | DDL |
|---|---|
| Data Manipulation Language | Data Definition Language |
| Manipulates table data | Defines or changes database objects |
| INSERT, UPDATE, DELETE | CREATE, ALTER, DROP, TRUNCATE, RENAME |
| Works with rows | Works with database object definitions and structures |
| Does not normally change table structure | Can change table structure |

### Example

DML:

```sql
UPDATE EMP
SET SALARY = new_salary
WHERE EMP_ID = employee_id;
```

DDL:

```sql
ALTER TABLE table_name
ADD column_name data_type;
```

The first modifies table data. The second changes the table definition.

## 11. Difference Between DELETE and TRUNCATE

DELETE and TRUNCATE can both remove all rows from a table, but their behavior is different.

| DELETE | TRUNCATE |
|---|---|
| DML statement | DDL statement in MySQL |
| Can delete selected rows using WHERE | Removes all rows from the table |
| Supports WHERE | Does not support WHERE |
| Supports ORDER BY and LIMIT in single-table syntax | Does not support these clauses |
| Can be rolled back in an uncommitted InnoDB transaction | Causes an implicit commit and cannot be rolled back like ordinary transactional DML |
| Does not normally reset AUTO_INCREMENT | Resets AUTO_INCREMENT to its initial value |
| DELETE triggers execute for deleted rows | DELETE triggers are not activated |

### Important

Use DELETE when you need to remove selected records.

Use TRUNCATE when you need to empty an entire table and understand its DDL and transaction behavior.

## 12. Difference Between DELETE and DROP

| DELETE | DROP |
|---|---|
| DML statement | DDL statement |
| Removes rows | Removes a database object |
| Table structure remains | Table structure is removed |
| Supports WHERE | Does not support WHERE |
| Can be rolled back in an uncommitted InnoDB transaction | Normally causes an implicit commit and cannot be undone using ordinary ROLLBACK |

### Important

DELETE removes data from a table.

DROP TABLE removes the table itself.

## 13. Transaction Support in DML

DML operations can participate in transactions when the storage engine supports transactions.

InnoDB supports transactions.

The three fundamental DML commands can be used inside an explicit transaction.

### Example Using UPDATE

```sql
START TRANSACTION;

UPDATE EMP
SET SALARY = new_salary
WHERE EMP_ID = employee_id;

ROLLBACK;
```

ROLLBACK cancels the uncommitted transactional change.

### Example Using INSERT

```sql
START TRANSACTION;

INSERT INTO table_name
(column1, column2)
VALUES
(value1, value2);

ROLLBACK;
```

The uncommitted insertion is rolled back.

### Example Using DELETE

```sql
START TRANSACTION;

DELETE FROM EMP
WHERE EMP_ID = employee_id;

ROLLBACK;
```

The uncommitted deletion is rolled back.

These examples use placeholders and are for understanding transaction syntax, not for modifying the established practice records.

### Important Points

- COMMIT makes transactional changes permanent.
- ROLLBACK cancels uncommitted transactional changes.
- Autocommit is enabled by default in MySQL.
- Transaction behavior depends on the storage engine.
- Nontransactional storage engines do not provide the same rollback guarantees.

## 14. Common Mistakes

### Mistake 1: Confusing INSERT and UPDATE

INSERT adds a new row.

UPDATE modifies an existing row.

### Mistake 2: Confusing UPDATE and DELETE

UPDATE modifies existing column values.

DELETE removes rows.

### Mistake 3: Forgetting WHERE in UPDATE

Without WHERE, every row can be updated.

### Mistake 4: Forgetting WHERE in DELETE

Without WHERE, every row can be deleted.

### Mistake 5: Thinking DELETE Removes the Table

DELETE removes rows, not the table structure.

### Mistake 6: Thinking TRUNCATE Is the Same as DELETE

Both can remove rows, but they belong to different SQL categories and have different behavior.

### Mistake 7: Thinking DML Changes Table Structure

INSERT, UPDATE, and DELETE manipulate data. They do not normally change the table definition.

## 15. Best Practices

1. Use INSERT to add new records.
2. Use UPDATE to modify existing records.
3. Use DELETE to remove existing records.
4. Always verify WHERE conditions before UPDATE and DELETE.
5. Use primary-key conditions when targeting individual records.
6. Use SELECT to check the rows that match a condition before modifying or deleting them.
7. Use transactions when appropriate.
8. Understand COMMIT and ROLLBACK.
9. Understand the difference between DELETE, TRUNCATE, and DROP.
10. Practise these three commands until their purposes and syntax become clear.

## 16. Interview Questions and Answers

**Q1. What is DML?**

DML stands for Data Manipulation Language. It is used to manipulate data stored in database tables.

**Q2. What are the three fundamental DML commands?**

INSERT, UPDATE, and DELETE.

**Q3. What is the purpose of INSERT?**

INSERT adds new records into a table.

**Q4. What is the purpose of UPDATE?**

UPDATE modifies existing records in a table.

**Q5. What is the purpose of DELETE?**

DELETE removes existing records from a table.

**Q6. What happens if WHERE is omitted in UPDATE?**

All rows in the target table are updated.

**Q7. What happens if WHERE is omitted in DELETE?**

All rows in the target table are deleted.

**Q8. Does DELETE remove the table structure?**

No. DELETE removes rows but keeps the table structure.

**Q9. Can UPDATE modify multiple rows?**

Yes. All rows satisfying the WHERE condition can be updated.

**Q10. Can DELETE remove multiple rows?**

Yes. All rows satisfying the WHERE condition can be deleted.

**Q11. Can INSERT insert multiple rows?**

Yes. Multiple rows can be inserted using one INSERT statement with multiple value lists.

**Q12. Which DML command uses SET?**

UPDATE uses SET to specify the new column values.

**Q13. Which command uses the WHERE clause?**

UPDATE and DELETE use WHERE to identify rows. INSERT ... SELECT can also use WHERE inside its SELECT query.

**Q14. Can DML commands be rolled back?**

Yes, when used within an uncommitted transaction on a transactional storage engine such as InnoDB.

**Q15. What is the difference between DELETE and TRUNCATE?**

DELETE is DML and supports conditional row deletion. TRUNCATE is DDL and removes all rows from a table.

**Q16. What is the difference between DELETE and DROP?**

DELETE removes rows while retaining the table. DROP removes the table object itself.

**Q17. Do INSERT, UPDATE, and DELETE change the table structure?**

No. They manipulate table data rather than changing the table definition.

**Q18. What is the default autocommit behavior in MySQL?**

Autocommit is enabled by default. Successful standalone transactional statements are normally committed automatically.

## 17. Summary

| Command | Main purpose | Result |
|---|---|---|
| INSERT | Add records | New rows are added |
| UPDATE | Modify records | Existing row values are changed |
| DELETE | Remove records | Selected rows are removed |

Remember:

1. INSERT adds new records.
2. UPDATE modifies existing records.
3. DELETE removes existing records.
4. UPDATE and DELETE commonly use WHERE to identify rows.
5. Omitting WHERE from UPDATE or DELETE can affect every row.
6. These three commands manipulate data, not table structure.
7. They can participate in transactions with transactional storage engines.
8. COMMIT saves transactional changes.
9. ROLLBACK cancels uncommitted transactional changes.
10. DELETE, TRUNCATE, and DROP have different purposes and behaviors.

## 18. Official MySQL Documentation

Refer to the official MySQL 8.4 Reference Manual:

1. [INSERT Statement](https://dev.mysql.com/doc/refman/8.4/en/insert.html)
2. [UPDATE Statement](https://dev.mysql.com/doc/refman/8.4/en/update.html)
3. [DELETE Statement](https://dev.mysql.com/doc/refman/8.4/en/delete.html)
4. [TRUNCATE TABLE Statement](https://dev.mysql.com/doc/refman/8.4/en/truncate-table.html)
5. [DROP TABLE Statement](https://dev.mysql.com/doc/refman/8.4/en/drop-table.html)
6. [MySQL Transactional Statements](https://dev.mysql.com/doc/refman/8.4/en/sql-transactional-statements.html)
