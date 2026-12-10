# SQL Command Categories and Their Differences in MySQL

## 1. Introduction

SQL commands are commonly classified according to the operations they perform on a relational database.

The five commonly taught categories are:

1. DDL – Data Definition Language
2. DML – Data Manipulation Language
3. DQL – Data Query Language
4. DCL – Data Control Language
5. TCL – Transaction Control Language

Although these categories are related, each has a different responsibility.

This document compares the categories, explains their differences, and clarifies situations where their behavior may overlap.

## 2. Overview of the Five Categories

| Category | Full Form | Main Responsibility | Common Statements |
|---|---|---|---|
| DDL | Data Definition Language | Defines and changes database structures | CREATE, ALTER, DROP, TRUNCATE, RENAME TABLE |
| DML | Data Manipulation Language | Adds, modifies, and removes records | INSERT, UPDATE, DELETE, REPLACE |
| DQL | Data Query Language | Retrieves information | SELECT |
| DCL | Data Control Language | Manages privileges and permissions | GRANT, REVOKE |
| TCL | Transaction Control Language | Controls transactions | START TRANSACTION, COMMIT, ROLLBACK, SAVEPOINT |

**Note:** This is a common educational classification. SQL references and database vendors do not always use exactly the same categories. In particular, SELECT is sometimes classified as DML instead of DQL.

## 3. Difference Between DDL and DML

DDL and DML are two important categories, but they perform different types of operations.

### 3.1 DDL – Structure Management

DDL is used to define and modify database structures.

Common statements:

- CREATE
- ALTER
- DROP
- TRUNCATE
- RENAME TABLE

Example:

```sql
ALTER TABLE EMP
ADD EMAIL VARCHAR(100);
```

This modifies the structure of the existing EMP table by adding a column.

### 3.2 DML – Data Manipulation

DML is used to manipulate records stored in tables.

Common statements:

- INSERT
- UPDATE
- DELETE
- REPLACE

Example:

```sql
UPDATE EMP
SET SALARY = 40000
WHERE EMP_ID = 1;
```

This modifies the salary of the record whose EMP_ID is 1.

### 3.3 Comparison

| DDL | DML |
|---|---|
| Primarily manages database structures | Manipulates stored records |
| CREATE defines an object | INSERT adds records |
| ALTER modifies an object definition | UPDATE modifies records |
| DROP removes an object | DELETE removes selected records |
| TRUNCATE removes all rows from a table | DELETE can remove selected or all rows |
| Many DDL statements cause implicit commits | Transactional DML can generally be rolled back before commit in InnoDB |

**Important:** DDL and DML transaction behavior must be understood using MySQL's actual rules. Do not assume that every statement in either category behaves identically.

## 4. Difference Between DML and DQL

DML and DQL are distinguished in many educational materials according to whether the statement modifies or retrieves data.

### 4.1 DML

DML statements manipulate stored data.

Examples:

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, DEPT_ID, JOB_ID, SALARY)
VALUES
(21, 'Ravi', 'Kumar', 21, 'IT_PROG', 30000);
```

```sql
UPDATE EMP
SET SALARY = 35000
WHERE EMP_ID = 21;
```

```sql
DELETE FROM EMP
WHERE EMP_ID = 21;
```

These examples demonstrate data-manipulation operations. The illustrative record with EMP_ID 21 is not part of the established practice data.

### 4.2 DQL

DQL is commonly used to describe data-retrieval statements.

Example:

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP;
```

This retrieves the specified columns from EMP.

### 4.3 Comparison

| DML | DQL |
|---|---|
| Manipulates stored data | Retrieves information |
| INSERT adds records | SELECT retrieves records |
| UPDATE modifies records | SELECT can filter records |
| DELETE removes records | SELECT can sort and group results |
| Can change stored data | Does not directly modify the source records |

### 4.4 Important Classification Difference

The distinction between DML and DQL is not universal.

Some references classify SELECT as DML because it operates on data. Other references separate it into DQL to make the difference between data manipulation and data retrieval easier to understand.

Throughout this documentation, SELECT is studied under DQL as a separate learning category.

## 5. Difference Between DCL and Other Categories

DCL is different from DDL, DML, and DQL because its main purpose is managing access privileges.

### 5.1 DCL Commands

- GRANT
- REVOKE

Example:

```sql
GRANT SELECT
ON company_db.EMP
TO 'user1'@'localhost';
```

This grants the specified account permission to retrieve records from the EMP table in the company_db database.

Example:

```sql
REVOKE SELECT
ON company_db.EMP
FROM 'user1'@'localhost';
```

This removes the specified privilege from the account.

### 5.2 Comparison

| DCL | Other Categories |
|---|---|
| Manages database privileges | Manage structures, data, retrieval, or transactions |
| GRANT assigns privileges | CREATE defines structures |
| REVOKE removes privileges | INSERT adds records |
| Controls what an account is permitted to do | Performs the corresponding database operation |

DCL does not create or modify table records merely by assigning or removing privileges.

## 6. Difference Between TCL and Other Categories

TCL is concerned with transaction management.

A transaction is a logical unit of database operations.

For example, an application may perform several data modifications that should be committed together.

### 6.1 Important Transaction Statements

| Statement | Purpose |
|---|---|
| START TRANSACTION | Begins a transaction |
| BEGIN | Begins a transaction |
| COMMIT | Commits the current transaction |
| ROLLBACK | Rolls back uncommitted transactional changes |
| SAVEPOINT | Creates a point within a transaction |
| ROLLBACK TO SAVEPOINT | Rolls back to a specified savepoint |
| RELEASE SAVEPOINT | Removes a savepoint |
| SET TRANSACTION | Configures transaction characteristics |

### 6.2 Example

```sql
START TRANSACTION;

UPDATE EMP
SET SALARY = 40000
WHERE EMP_ID = 1;

UPDATE EMP
SET SALARY = 50000
WHERE EMP_ID = 2;

COMMIT;
```

Explanation:

1. `START TRANSACTION` begins a transaction.
2. The first UPDATE modifies the salary for EMP_ID 1.
3. The second UPDATE modifies the salary for EMP_ID 2.
4. `COMMIT` commits the transactional changes.

If an error occurs before committing, the transaction can be rolled back when the affected tables use a transactional storage engine such as InnoDB.

Example:

```sql
START TRANSACTION;

UPDATE EMP
SET SALARY = 40000
WHERE EMP_ID = 1;

ROLLBACK;
```

The uncommitted salary change is rolled back, assuming the table uses InnoDB and the transaction has not already been committed.

### 6.3 Comparison

| TCL | Other Categories |
|---|---|
| Controls transaction boundaries and behavior | Define structures, manipulate data, retrieve results, or manage privileges |
| COMMIT saves transactional changes | INSERT adds records |
| ROLLBACK undoes uncommitted transactional changes | DELETE removes records |
| SAVEPOINT establishes a rollback point | ALTER changes an object definition |

## 7. Complete Comparison of the Five Categories

| Feature | DDL | DML | DQL | DCL | TCL |
|---|---|---|---|---|---|
| Main purpose | Structure management | Data manipulation | Data retrieval | Permission management | Transaction management |
| Works primarily with | Database objects | Table records | Query results | Accounts and privileges | Transactions |
| Common statements | CREATE, ALTER, DROP | INSERT, UPDATE, DELETE | SELECT | GRANT, REVOKE | COMMIT, ROLLBACK |
| Changes object structure | Yes | No | No | No | No |
| Changes stored records | Not its primary purpose | Yes | No direct modification | No | Controls whether transactional changes are committed or rolled back |
| Retrieves records | Not its primary purpose | Not its primary purpose | Yes | No | No |
| Manages privileges | No | No | No | Yes | No |
| Controls transactions | Some statements cause implicit commits | Participates in transactions | Can execute within a transaction | Not its primary purpose | Yes |

## 8. Important Differences Between Similar SQL Statements

Some SQL statements may appear similar because they produce related results, but their purposes and behavior are different.

### 8.1 DELETE vs TRUNCATE vs DROP

| Feature | DELETE | TRUNCATE | DROP |
|---|---|---|---|
| Common category | DML | DDL | DDL |
| Main purpose | Removes records | Removes all rows | Removes the table object |
| Supports WHERE | Yes | No | No |
| Removes selected records | Yes | No | Not applicable |
| Retains table structure | Yes | Yes | No |
| Ordinary rollback in MySQL | Possible before commit with InnoDB | Generally cannot undo the completed operation | Generally cannot undo the completed operation |
| Auto-increment behavior | Normally does not reset the counter | Resets the counter for the truncated table | The table and its counter are removed |

The exact behavior of these statements, including foreign-key restrictions and implicit commits, is covered in their respective command documentation.

### 8.2 INSERT vs UPDATE

| INSERT | UPDATE |
|---|---|
| Adds new records | Modifies existing records |
| Uses VALUES or a query source, depending on the syntax | Uses SET to assign new values |
| Can insert multiple records | Can update multiple matching records |
| Does not require an existing target record | Normally modifies records already present |

### 8.3 COMMIT vs ROLLBACK

| COMMIT | ROLLBACK |
|---|---|
| Commits the current transaction | Undoes uncommitted transactional changes |
| Makes transactional changes permanent | Discards changes made in the current transaction |
| Ends the current transaction | Ends the current transaction when rolling back the whole transaction |

### 8.4 GRANT vs REVOKE

| GRANT | REVOKE |
|---|---|
| Assigns privileges | Removes privileges |
| Gives an account specified permissions | Withdraws specified permissions |
| Used for permission management | Used for permission management |

## 9. Important MySQL Transaction Considerations

The behavior of SQL statements depends on the storage engine and transaction rules.

### 9.1 InnoDB

InnoDB is a transactional storage engine.

It supports:

- Transactions
- COMMIT
- ROLLBACK
- SAVEPOINT
- Row-level locking
- Foreign-key constraints

DML changes made within an active InnoDB transaction can generally be rolled back before commit.

### 9.2 MyISAM

MyISAM does not provide transactional rollback.

Therefore, COMMIT and ROLLBACK cannot provide the same transactional protection for MyISAM table changes that they provide for InnoDB.

### 9.3 Autocommit

MySQL normally enables autocommit by default.

With autocommit enabled, each successful standalone statement is normally committed automatically unless an explicit transaction is active.

### 9.4 Implicit Commit

Many MySQL DDL statements cause an implicit commit.

This means that transaction boundaries can be affected when DDL statements are executed.

Do not assume that a DDL statement can be undone by executing ROLLBACK afterward.

## 10. Are SQL Command Categories Strictly Defined?

The five categories are useful for learning, but they are not a universal classification system with identical rules across every database.

Some important points:

1. Different books and learning materials may classify SELECT differently.
2. Some SQL statements combine more than one type of operation.
3. MySQL has vendor-specific statements and extensions.
4. A statement's actual behavior is determined by MySQL syntax and implementation, not merely by its educational category.
5. Some statements can cause implicit commits even when they are discussed alongside transaction-related topics.

### Example: CREATE TABLE AS SELECT

```sql
CREATE TABLE EMP_COPY AS
SELECT EMP_ID, F_NAME, SALARY
FROM EMP;
```

This statement creates a table and populates it using the result of a SELECT query.

The overall statement is a CREATE operation, while the SELECT query supplies the data used to populate the new table.

This is an example of why understanding the actual operation is more useful than relying only on category names.

The example uses an illustrative object name, `EMP_COPY`; it is not one of the established practice tables.

## 11. Common Mistakes

### Mistake 1: Treating all SQL commands as data-manipulation commands

Not every SQL statement changes table records. Some define structures, retrieve information, manage privileges, or control transactions.

### Mistake 2: Assuming SELECT is universally classified as DQL

DQL is a common educational classification, but SELECT is also classified under DML in some references.

### Mistake 3: Assuming TRUNCATE and DELETE are identical

Both remove rows, but they differ in syntax, transaction behavior, and other characteristics.

### Mistake 4: Assuming DROP removes only records

DROP removes the database object itself, not merely its records.

### Mistake 5: Assuming every DML statement is automatically committed immediately

An explicit transaction using InnoDB can keep DML changes uncommitted until COMMIT or ROLLBACK.

### Mistake 6: Assuming ROLLBACK can reverse every SQL statement

Many MySQL DDL statements cause implicit commits and cannot generally be undone through ordinary rollback.

### Mistake 7: Assuming command categories determine exact MySQL behavior

The category describes the general purpose of a statement. The MySQL documentation and the statement's actual rules determine its behavior.

## 12. Interview Questions and Answers

**Q1. What are the five commonly taught categories of SQL commands?**

DDL, DML, DQL, DCL, and TCL.

**Q2. What is the main difference between DDL and DML?**

DDL primarily manages database structures, while DML manipulates records stored in tables.

**Q3. What is the difference between DML and DQL?**

DML is used to manipulate stored data, while DQL is commonly used to retrieve information.

**Q4. Is SELECT a DML or DQL statement?**

It depends on the classification convention. Many educational references classify it as DQL, while some references classify it as DML.

**Q5. What is the purpose of DCL?**

DCL manages database privileges and permissions.

**Q6. What is the purpose of TCL?**

TCL manages transactions, including committing changes and rolling back uncommitted changes.

**Q7. What is the difference between DROP and DELETE?**

DROP removes a database object, while DELETE removes records from a table.

**Q8. What is the difference between TRUNCATE and DELETE?**

DELETE can remove selected records using WHERE, whereas TRUNCATE removes all rows without a WHERE clause.

**Q9. Which command is used to save a transaction?**

COMMIT.

**Q10. Which command is used to undo uncommitted transactional changes?**

ROLLBACK.

**Q11. Which command gives privileges to a user?**

GRANT.

**Q12. Which command removes privileges from a user?**

REVOKE.

**Q13. Can a DML statement be rolled back in MySQL?**

Generally, yes, if the table uses a transactional storage engine such as InnoDB and the transaction has not been committed.

**Q14. Can a completed MySQL DDL statement be rolled back using ordinary ROLLBACK?**

Generally, no. Many DDL statements cause an implicit commit.

**Q15. What is the difference between COMMIT and ROLLBACK?**

COMMIT saves the current transaction's changes, whereas ROLLBACK undoes its uncommitted changes.

**Q16. Which storage engine supports transactions in MySQL?**

InnoDB supports transactions. MyISAM does not provide transactional rollback.

**Q17. What is autocommit?**

Autocommit is a MySQL setting that normally commits each successful standalone statement automatically when enabled.

**Q18. Can a single SQL statement combine operations from different categories?**

Yes. For example, CREATE TABLE AS SELECT creates a table and populates it using a SELECT query.

## 13. Summary

The five commonly taught SQL command categories help organize SQL statements according to their main responsibilities.

- DDL manages database structures.
- DML manipulates stored records.
- DQL retrieves information.
- DCL manages privileges.
- TCL controls transactions.

However, category names alone do not explain every detail of statement behavior. To use SQL correctly, we must also understand MySQL syntax, storage engines, transaction rules, implicit commits, and statement-specific restrictions.
