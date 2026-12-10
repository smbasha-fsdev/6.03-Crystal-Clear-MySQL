# DML – Data Manipulation Language in MySQL

## 1. Introduction to DML

DML stands for **Data Manipulation Language**.

DML consists of SQL statements used to insert, modify, delete, and replace data stored in database tables.

A database table contains rows and columns.

- A row represents one record.
- A column represents an attribute of that record.
- DML statements operate on the records stored in tables.

For example, consider the established `EMP` table.

It contains employee information such as:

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

DML statements can be used to insert new records, modify existing employee information, or delete records.

**Important:** DML primarily works with the data stored inside database objects. It does not define the table's overall structure.

## 2. Why Do We Need DML?

After creating a table, we need SQL statements to manage the records stored inside it.

For example, we may need to:

1. Insert a new record.
2. Change an existing record.
3. Delete a record.
4. Replace an existing record.
5. Insert a record or update it when a duplicate key is encountered.

DML statements provide these operations.

Without DML, we could create database tables but would not have the normal SQL operations required to manage their records.

## 3. Main DML Statements in MySQL

The important data manipulation statements covered in this section are:

| Statement | Purpose |
|---|---|
| INSERT | Adds new rows to a table |
| UPDATE | Modifies existing rows |
| DELETE | Removes rows from a table |
| REPLACE | Inserts a row or replaces an existing row when a PRIMARY KEY or UNIQUE KEY conflict occurs |
| INSERT IGNORE | Attempts insertion while ignoring certain errors, including applicable duplicate-key errors |
| INSERT ... ON DUPLICATE KEY UPDATE | Inserts a row or updates an existing row when a PRIMARY KEY or UNIQUE KEY conflict occurs |
| UPDATE with JOIN | Updates rows using a join with another table |
| DELETE with JOIN | Deletes rows using a join with another table |

These statements and variations are explained individually in their respective files.

## 4. INSERT Statement

INSERT is used to add new rows to an existing table.

### Basic Syntax

```sql
INSERT INTO table_name
(column1, column2, column3)
VALUES
(value1, value2, value3);
```

### Explanation

- `INSERT INTO` identifies the target table.
- `table_name` specifies the table receiving the data.
- The column list specifies the columns into which values will be inserted.
- `VALUES` introduces the values.
- Each value corresponds to its respective column.

### Example Using the Established EMP Table

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, DEPT_ID, JOB_ID, SALARY)
VALUES
(value1, value2, value3, value4, value5, value6);
```

The values shown here are placeholders to explain the syntax. They are not actual records and should not be executed as written.

### Important Points

1. INSERT adds new rows.
2. It can insert one row or multiple rows.
3. It can insert values into selected columns.
4. It can also insert data using a SELECT query.
5. Column names and supplied values must match in number and compatible data types.

## 5. UPDATE Statement

UPDATE is used to modify existing records in a table.

### Basic Syntax

```sql
UPDATE table_name
SET column_name = value
WHERE condition;
```

### Explanation

- `UPDATE` identifies the table to modify.
- `SET` specifies the column and its new value.
- `WHERE` identifies which rows should be updated.

### Example Using the Established EMP Table

```sql
UPDATE EMP
SET SALARY = new_salary
WHERE EMP_ID = 1;
```

Here:

- EMP is the target table.
- SALARY is the column being modified.
- `new_salary` is a placeholder for the new value.
- EMP_ID = 1 identifies the intended record.

### Important Warning

If WHERE is omitted, UPDATE applies to every row in the table.

```sql
UPDATE EMP
SET SALARY = new_salary;
```

This statement updates the SALARY value for all rows in EMP.

Always verify the WHERE condition before executing an UPDATE statement.

## 6. DELETE Statement

DELETE is used to remove existing rows from a table.

### Basic Syntax

```sql
DELETE FROM table_name
WHERE condition;
```

### Explanation

- `DELETE FROM` identifies the table from which rows should be removed.
- `table_name` specifies the target table.
- `WHERE` identifies the rows to delete.

### Example Using the Established EMP Table

```sql
DELETE FROM EMP
WHERE EMP_ID = 1;
```

This statement removes the EMP record whose EMP_ID is 1, provided no applicable constraint or other restriction prevents the deletion.

### DELETE Without WHERE

```sql
DELETE FROM EMP;
```

This removes all rows from EMP but retains the table definition.

### Important Warning

Never omit WHERE accidentally when the intention is to delete only selected records.

## 7. REPLACE Statement

REPLACE is a MySQL-specific data manipulation statement.

It attempts to insert a new row.

If the new row conflicts with an existing PRIMARY KEY or UNIQUE index value, the conflicting existing row or rows are deleted and the new row is inserted.

### Basic Syntax

```sql
REPLACE INTO table_name
(column1, column2, column3)
VALUES
(value1, value2, value3);
```

### Important Points

1. If no conflicting PRIMARY KEY or UNIQUE value exists, REPLACE behaves like an insertion.
2. If a conflict exists, the conflicting row or rows are deleted before the new row is inserted.
3. REPLACE is not the same as UPDATE.
4. The operation can activate DELETE and INSERT triggers when applicable.
5. Foreign-key constraints can affect whether the replacement succeeds.
6. REPLACE requires the relevant INSERT and DELETE privileges.

**Important:** REPLACE can remove and reinsert a row rather than simply modifying selected columns. This can have consequences for AUTO_INCREMENT values, triggers, and foreign-key relationships.

## 8. INSERT IGNORE

INSERT IGNORE attempts to insert rows while treating certain errors as warnings rather than terminating the statement.

One important use is handling duplicate-key errors.

### Basic Syntax

```sql
INSERT IGNORE INTO table_name
(column1, column2)
VALUES
(value1, value2);
```

### Important Points

1. INSERT IGNORE does not mean that every error is ignored.
2. Certain errors are converted into warnings.
3. Duplicate-key rows may be skipped.
4. Other invalid values may be adjusted or handled according to MySQL's rules.
5. The statement's behavior depends on the error type and SQL mode.

**Important:** INSERT IGNORE should not be used as a substitute for understanding and correcting data errors.

## 9. INSERT ... ON DUPLICATE KEY UPDATE

MySQL provides `INSERT ... ON DUPLICATE KEY UPDATE` to insert a row or update an existing row when a PRIMARY KEY or UNIQUE index conflict occurs.

### Basic Syntax

```sql
INSERT INTO table_name
(column1, column2)
VALUES
(value1, value2)
ON DUPLICATE KEY UPDATE
column2 = new_value;
```

### How It Works

1. MySQL attempts to insert the new row.
2. If no PRIMARY KEY or UNIQUE index conflict occurs, the row is inserted.
3. If an applicable duplicate-key conflict occurs, the UPDATE clause is executed.
4. The specified columns of the existing row are updated.

### Important Points

- It is a MySQL-supported insert variation.
- It handles applicable PRIMARY KEY and UNIQUE index conflicts.
- It does not replace every type of constraint validation.
- It is different from REPLACE because it updates the conflicting row instead of deleting and reinserting it.

## 10. UPDATE with JOIN

MySQL supports UPDATE statements that use JOIN operations.

This allows a table to be updated using related data from another table.

### General Syntax

```sql
UPDATE table1
JOIN table2
ON table1.common_column = table2.common_column
SET table1.column_name = value
WHERE condition;
```

### Purpose

UPDATE with JOIN is useful when:

1. The rows to update depend on another table.
2. Related table information is required to identify the target rows.
3. A single joined UPDATE is more suitable than separate statements.

The complete syntax, supported join variations, execution behavior, and examples are covered in the dedicated UPDATE with JOIN file.

## 11. DELETE with JOIN

MySQL also supports DELETE statements that use JOIN operations.

This allows rows from a specified target table to be deleted based on matching conditions involving another table.

### General Syntax

```sql
DELETE table1
FROM table1
JOIN table2
ON table1.common_column = table2.common_column
WHERE condition;
```

### Purpose

DELETE with JOIN is useful when the rows to delete are identified through a relationship with another table.

**Important:** The target table must be clearly specified. MySQL also supports multiple-table DELETE syntax, which has different forms and will be explained separately.

## 12. DML and the WHERE Clause

WHERE is an important clause used with UPDATE and DELETE to identify the rows affected by the statement.

### UPDATE with WHERE

```sql
UPDATE EMP
SET SALARY = new_salary
WHERE EMP_ID = 1;
```

Only rows satisfying the condition are updated.

### DELETE with WHERE

```sql
DELETE FROM EMP
WHERE EMP_ID = 1;
```

Only rows satisfying the condition are deleted.

### What Happens When WHERE Is Omitted?

| Statement | Result without WHERE |
|---|---|
| INSERT | Not applicable in the same way; INSERT uses its own row-selection syntax |
| UPDATE | All rows in the target table are updated |
| DELETE | All rows in the target table are deleted |
| REPLACE | Its behavior depends on the supplied row values and key conflicts |

**Important:** WHERE is not mandatory in every DML statement. Its role depends on the statement's syntax.

## 13. DML and Transactions

One important advantage of DML is that supported DML operations can participate in transactions.

In MySQL, transaction behavior depends on the storage engine.

For example, InnoDB supports transactions.

A transaction allows multiple operations to be treated as one logical unit of work.

The important transaction commands include:

- START TRANSACTION
- COMMIT
- ROLLBACK
- SAVEPOINT

These commands are covered separately in the TCL section.

### Example

```sql
START TRANSACTION;

UPDATE EMP
SET SALARY = new_salary
WHERE EMP_ID = 1;

ROLLBACK;
```

If EMP uses InnoDB and the UPDATE succeeds, ROLLBACK can undo the uncommitted change.

The original salary is restored.

### COMMIT Example

```sql
START TRANSACTION;

UPDATE EMP
SET SALARY = new_salary
WHERE EMP_ID = 1;

COMMIT;
```

COMMIT makes the transaction's changes permanent.

**Important:** The examples use a placeholder for the new salary. They explain transaction behavior and are not intended to change the established practice data.

## 14. DML and AUTOCOMMIT

MySQL normally operates with autocommit enabled.

When autocommit is enabled, each successful statement that is part of a transaction is committed automatically when it completes.

For example:

```sql
UPDATE EMP
SET SALARY = new_salary
WHERE EMP_ID = 1;
```

If autocommit is enabled and the statement succeeds, the change is committed automatically.

### Disabling AUTOCOMMIT

```sql
SET autocommit = 0;
```

With autocommit disabled, changes are not automatically committed at the end of each statement. An explicit COMMIT or ROLLBACK is needed to finish the transaction.

### Enabling AUTOCOMMIT

```sql
SET autocommit = 1;
```

This enables automatic transaction commits again.

**Important:** Changing the autocommit setting can affect transaction boundaries. It should be understood before performing data modifications.

## 15. DML and Constraints

DML operations must follow the constraints defined on the target table.

Constraints protect data integrity.

Common constraints include:

- PRIMARY KEY
- FOREIGN KEY
- UNIQUE
- NOT NULL
- CHECK

### Example: PRIMARY KEY

A PRIMARY KEY prevents duplicate key values and does not permit NULL values.

An INSERT operation that attempts to create a duplicate primary key value fails unless a statement variation handles that conflict.

### Example: FOREIGN KEY

A FOREIGN KEY maintains a valid relationship between related tables.

For example, the established EMP table has a DEPT_ID column referencing DEPT.DEPT_ID.

An INSERT or UPDATE operation must satisfy the applicable foreign-key rules.

Likewise, deleting a referenced parent record may be restricted or handled according to the configured foreign-key action.

### Important Point

DML does not bypass constraints merely because the operation changes data rather than table structure.

## 16. DML and Triggers

Triggers are database objects that execute automatically in response to specified table events.

DML statements can activate applicable triggers.

| DML operation | Relevant trigger event |
|---|---|
| INSERT | INSERT trigger |
| UPDATE | UPDATE trigger |
| DELETE | DELETE trigger |
| REPLACE | Can activate DELETE and INSERT triggers when replacement occurs |

For example:

- An INSERT trigger can execute when a row is inserted.
- An UPDATE trigger can execute when a row is updated.
- A DELETE trigger can execute when a row is deleted.

The exact trigger behavior depends on the statement and the event that occurs.

**Important:** TRUNCATE does not activate DELETE triggers because it is a DDL operation rather than an ordinary DELETE statement.

Trigger definitions and complete trigger behavior are documented separately as database-object topics.

## 17. DML vs DDL

DML and DDL are two different SQL command categories.

| Feature | DML | DDL |
|---|---|---|
| Full form | Data Manipulation Language | Data Definition Language |
| Main purpose | Manipulates stored data | Defines or modifies database objects |
| Main focus | Rows and records | Object definitions and structures |
| Examples | INSERT, UPDATE, DELETE, REPLACE | CREATE, ALTER, DROP, TRUNCATE, RENAME |
| WHERE support | Supported by UPDATE and DELETE | Not used in the same way |
| Transaction behavior | Supported by transactional storage engines | Common permanent-object DDL operations cause implicit commits |
| Rollback | Supported for eligible uncommitted transactional changes | Ordinary permanent-table DDL cannot generally be undone using ROLLBACK |

### Easy Difference

- DML changes the data inside a table.
- DDL changes the database object or its definition.

## 18. DML vs DQL

DQL stands for Data Query Language.

It is commonly used to describe SQL statements that retrieve data from database tables.

The SELECT statement is generally taught as DQL.

### DML

DML changes stored data.

Examples:

- INSERT
- UPDATE
- DELETE
- REPLACE

### DQL

DQL retrieves data.

Example:

```sql
SELECT *
FROM EMP;
```

This retrieves records from EMP without modifying them.

### Important Classification Note

SQL command classifications are not completely uniform across all books and teaching materials.

Some references classify SELECT under DML because it operates on data.

Other references teach SELECT separately as DQL.

For this documentation repository:

- INSERT, UPDATE, DELETE, and related data-changing statements are covered under DML.
- SELECT and data-retrieval operations are covered under DQL.
- This keeps the learning structure clear and avoids duplicating the existing SELECT documentation.

## 19. DML and Database Objects

DML statements operate on database objects such as tables and may interact with other objects such as views and triggers.

However, the complete lessons for database objects must remain separate.

For example:

| Database object | Relationship with DML |
|---|---|
| Table | Main target for ordinary INSERT, UPDATE, and DELETE operations |
| View | Certain views support data modification subject to restrictions |
| Trigger | Can execute in response to applicable DML events |
| Index | Helps locate rows and maintain key values during data modification |
| Foreign key | Enforces relationships during data changes |

DML documentation explains how statements interact with these objects. It does not replace their individual lessons.

## 20. Common Mistakes

### Mistake 1: Confusing DML with DDL

DML changes stored data. DDL manages database object definitions.

### Mistake 2: Forgetting WHERE in UPDATE

An UPDATE without WHERE can modify every row.

### Mistake 3: Forgetting WHERE in DELETE

A DELETE without WHERE removes every row from the target table.

### Mistake 4: Assuming DELETE removes the table

DELETE removes rows. DROP TABLE removes the table object.

### Mistake 5: Assuming TRUNCATE is DML

TRUNCATE is classified as DDL in MySQL.

### Mistake 6: Assuming REPLACE is the same as UPDATE

REPLACE can delete conflicting rows and insert a new row. UPDATE modifies existing rows.

### Mistake 7: Assuming INSERT IGNORE ignores every error

It only changes the handling of certain errors. It does not make every invalid insertion successful.

### Mistake 8: Assuming INSERT ... ON DUPLICATE KEY UPDATE handles every constraint violation

It handles applicable duplicate PRIMARY KEY and UNIQUE index conflicts, not every possible data error.

### Mistake 9: Assuming every DML statement can always be rolled back

Rollback depends on the storage engine, transaction state, and whether the changes have already been committed.

### Mistake 10: Ignoring constraints during data manipulation

DML operations must satisfy applicable table constraints.

### Mistake 11: Assuming TRUNCATE activates DELETE triggers

TRUNCATE does not activate DELETE triggers.

### Mistake 12: Treating SELECT as a data-changing DML statement

SELECT retrieves data. This repository documents it separately under DQL for clarity.

## 21. Interview Questions and Answers

**Q1. What is DML?**

DML stands for Data Manipulation Language. It is used to insert, update, delete, and otherwise manipulate data stored in database tables.

**Q2. Name the main DML statements in MySQL.**

INSERT, UPDATE, DELETE, and REPLACE are important data manipulation statements. MySQL also supports variations such as INSERT IGNORE and INSERT ... ON DUPLICATE KEY UPDATE.

**Q3. What is the purpose of INSERT?**

INSERT adds new rows to a table.

**Q4. What is the purpose of UPDATE?**

UPDATE modifies existing rows in a table.

**Q5. What is the purpose of DELETE?**

DELETE removes rows from a table.

**Q6. What is REPLACE in MySQL?**

REPLACE attempts to insert a row. If a PRIMARY KEY or UNIQUE index conflict occurs, conflicting existing rows are deleted and the new row is inserted.

**Q7. What is INSERT IGNORE?**

INSERT IGNORE attempts insertion while treating certain errors as warnings rather than terminating the statement.

**Q8. What is INSERT ... ON DUPLICATE KEY UPDATE?**

It inserts a row or updates an existing row when an applicable PRIMARY KEY or UNIQUE index conflict occurs.

**Q9. What happens when WHERE is omitted from UPDATE?**

All rows in the target table are updated.

**Q10. What happens when WHERE is omitted from DELETE?**

All rows in the target table are deleted.

**Q11. Is DELETE DDL or DML?**

DELETE is DML.

**Q12. Is TRUNCATE DML or DDL in MySQL?**

TRUNCATE is classified as DDL.

**Q13. Can DML statements participate in transactions?**

Yes. DML statements can participate in transactions when the storage engine supports transactions.

**Q14. Can an UPDATE operation be rolled back?**

Yes, if it is an eligible uncommitted transactional operation, such as an UPDATE on an InnoDB table.

**Q15. What is AUTOCOMMIT?**

AUTOCOMMIT is a MySQL setting that controls whether transactions are committed automatically when statements complete.

**Q16. What is the difference between COMMIT and ROLLBACK?**

COMMIT makes eligible transaction changes permanent. ROLLBACK undoes eligible uncommitted changes.

**Q17. Do DML statements follow constraints?**

Yes. DML operations must satisfy applicable PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL, and CHECK constraints.

**Q18. Can DML statements activate triggers?**

Yes. Applicable INSERT, UPDATE, and DELETE triggers can execute in response to corresponding data manipulation operations.

**Q19. What is the difference between REPLACE and INSERT ... ON DUPLICATE KEY UPDATE?**

REPLACE deletes conflicting existing rows and inserts a new row. INSERT ... ON DUPLICATE KEY UPDATE updates the conflicting existing row.

**Q20. What is UPDATE with JOIN?**

It is a MySQL UPDATE form that uses joined table data to identify or determine the rows and values to update.

**Q21. What is DELETE with JOIN?**

It is a MySQL DELETE form that uses joined table data to identify rows to delete.

**Q22. What is the difference between DML and DQL?**

DML changes stored data. DQL retrieves data, commonly using SELECT.

**Q23. Is SELECT always classified as DQL?**

No. SQL classification differs among references. SELECT is commonly taught as DQL, while some classifications include it under DML.

**Q24. Does INSERT always require values for every column?**

No. Values can be supplied for selected columns if the remaining columns can legally receive their defaults or NULL values.

**Q25. Why should we use WHERE carefully in UPDATE and DELETE?**

Because omitting or incorrectly writing WHERE can modify or delete more records than intended.

## 22. Summary

DML stands for Data Manipulation Language.

It is used to manage the data stored inside database tables.

Remember these important statements:

1. INSERT adds new rows.
2. UPDATE modifies existing rows.
3. DELETE removes rows.
4. REPLACE inserts a row or replaces conflicting rows.
5. INSERT IGNORE changes the handling of certain insertion errors.
6. INSERT ... ON DUPLICATE KEY UPDATE handles applicable duplicate-key conflicts by updating an existing row.
7. UPDATE with JOIN modifies rows using joined table data.
8. DELETE with JOIN removes rows using joined table data.
9. WHERE is important when updating or deleting selected records.
10. DML can participate in transactions when supported by the storage engine.
11. DML operations must follow applicable constraints.
12. Applicable DML statements can activate triggers.
13. SELECT is covered separately under DQL in this repository.
14. DML changes stored data, whereas DDL manages database object definitions.

## 23. Official MySQL Documentation

Use the official MySQL 8.4 Reference Manual for statement syntax and behavior.

1. [INSERT Statement](https://dev.mysql.com/doc/refman/8.4/en/insert.html)
2. [UPDATE Statement](https://dev.mysql.com/doc/refman/8.4/en/update.html)
3. [DELETE Statement](https://dev.mysql.com/doc/refman/8.4/en/delete.html)
4. [REPLACE Statement](https://dev.mysql.com/doc/refman/8.4/en/replace.html)
5. [Transactions](https://dev.mysql.com/doc/refman/8.4/en/commit.html)
6. [InnoDB and Transactions](https://dev.mysql.com/doc/refman/8.4/en/innodb-transaction-model.html)
7. [Using Triggers](https://dev.mysql.com/doc/refman/8.4/en/triggers.html)
