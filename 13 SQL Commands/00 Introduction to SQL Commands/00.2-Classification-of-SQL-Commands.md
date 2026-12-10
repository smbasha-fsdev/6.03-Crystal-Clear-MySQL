# Classification of SQL Commands in MySQL

## 1. Introduction

SQL (Structured Query Language) provides different statements for communicating with a relational database.

These statements perform different operations, such as defining database structures, manipulating records, retrieving information, managing permissions, and controlling transactions.

For easier understanding and learning, SQL statements are commonly classified into five major categories:

1. DDL – Data Definition Language
2. DML – Data Manipulation Language
3. DQL – Data Query Language
4. DCL – Data Control Language
5. TCL – Transaction Control Language

Each category has a specific purpose.

**Important:** This five-category classification is a common educational convention. It is not a strict universal classification used identically by every database vendor or SQL reference. In particular, some references classify `SELECT` as DML rather than treating DQL as a separate category.

## 2. Five Major Categories of SQL Commands

| Category | Full Form | Main Purpose |
|---|---|---|
| DDL | Data Definition Language | Defines and changes database structures |
| DML | Data Manipulation Language | Inserts, modifies, and removes data |
| DQL | Data Query Language | Retrieves information |
| DCL | Data Control Language | Manages user privileges |
| TCL | Transaction Control Language | Controls database transactions |

Let's understand each category.

## 3. DDL – Data Definition Language

DDL stands for **Data Definition Language**.

DDL statements are used to create, modify, and remove database structures.

They primarily work with database objects rather than individual records.

### 3.1 Common DDL Commands

| Command | Purpose |
|---|---|
| CREATE | Creates database objects |
| ALTER | Modifies the structure of existing objects |
| DROP | Removes database objects |
| TRUNCATE | Removes all rows from a table while retaining its table structure |
| RENAME TABLE | Changes the name of a table |

### 3.2 Examples

**CREATE**

Creates a database object.

```sql
CREATE TABLE EMP_COPY (
    EMP_ID INT,
    F_NAME VARCHAR(50)
);
```

**ALTER**

Modifies an existing table structure.

```sql
ALTER TABLE EMP_COPY
ADD EMAIL VARCHAR(100);
```

**TRUNCATE**

Removes all rows from a table but retains its structure.

```sql
TRUNCATE TABLE EMP_COPY;
```

**DROP**

Removes a database object.

```sql
DROP TABLE EMP_COPY;
```

The examples above demonstrate DDL syntax. `EMP_COPY` is only an illustrative object name; the established practice tables remain `EMP`, `DEPT`, and `J_GRADE`.

### 3.3 Important Characteristics of DDL in MySQL

1. DDL statements are used primarily for database structure management.
2. Many DDL statements cause an implicit commit.
3. Ordinary transaction rollback generally cannot undo a completed DDL operation.
4. The exact behavior depends on the statement, MySQL version, and object type.
5. DDL statements can require appropriate database privileges.

## 4. DML – Data Manipulation Language

DML stands for **Data Manipulation Language**.

DML statements are used to insert, modify, and delete records stored in database tables.

### 4.1 Common DML Commands

| Command | Purpose |
|---|---|
| INSERT | Adds new records |
| UPDATE | Modifies existing records |
| DELETE | Removes selected records |
| REPLACE | Inserts a new record or replaces an existing conflicting record according to unique-key conflicts |

MySQL also provides additional DML variations, such as:

- `INSERT IGNORE`
- `INSERT ... ON DUPLICATE KEY UPDATE`
- `INSERT ... SELECT`
- `UPDATE` with joins
- `DELETE` with joins

These variations will be explained in their respective command documentation.

### 4.2 Examples

**INSERT**

Adds a new record.

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, DEPT_ID, JOB_ID, SALARY)
VALUES
(21, 'Ravi', 'Kumar', 21, 'IT_PROG', 30000);
```

**UPDATE**

Modifies an existing record.

```sql
UPDATE EMP
SET SALARY = 35000
WHERE EMP_ID = 21;
```

**DELETE**

Removes a record that satisfies the specified condition.

```sql
DELETE FROM EMP
WHERE EMP_ID = 21;
```

These statements demonstrate syntax only. The example record is illustrative; it is not part of the established EMP practice data.

### 4.3 Important Characteristics of DML in MySQL

1. DML statements operate on table data.
2. `INSERT` adds records.
3. `UPDATE` changes existing records.
4. `DELETE` removes records.
5. Transactional DML operations can generally be rolled back before they are committed when using a transactional storage engine such as InnoDB.
6. With autocommit enabled, a successful standalone statement is normally committed automatically.
7. The `WHERE` clause is important when modifying or deleting only selected records.

## 5. DQL – Data Query Language

DQL stands for **Data Query Language**.

It is a commonly used educational category for statements that retrieve information from a database.

The primary statement is:

- `SELECT`

### 5.1 SELECT Statement

The `SELECT` statement retrieves data from one or more tables or other supported query sources.

Example:

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP;
```

This retrieves the employee ID, first name, and salary from the `EMP` table.

### 5.2 SELECT with a Condition

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > 30000;
```

This retrieves records where the salary is greater than 30000.

### 5.3 SELECT with Sorting

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
ORDER BY SALARY DESC;
```

This retrieves employee records and sorts them by salary in descending order.

### 5.4 Important Characteristics of DQL

1. `SELECT` retrieves information.
2. It does not directly insert, update, or delete stored records.
3. It can retrieve selected columns or all columns.
4. It supports filtering, sorting, grouping, joins, subqueries, and other query features.
5. A SELECT statement can read from tables, views, derived tables, common table expressions, and other supported query sources.

**Classification note:** Some SQL references include `SELECT` under DML because it operates on data. In this documentation, DQL is treated as a separate learning category to make data retrieval easier to study.

The detailed SELECT, filtering, sorting, grouping, functions, joins, and subquery lessons are maintained in their respective documentation sections rather than duplicated here.

## 6. DCL – Data Control Language

DCL stands for **Data Control Language**.

DCL statements are used to manage database access privileges.

They help database administrators control which operations users are allowed to perform.

### 6.1 Common DCL Commands

| Command | Purpose |
|---|---|
| GRANT | Assigns privileges to users or roles |
| REVOKE | Removes privileges from users or roles |

### 6.2 GRANT Example

```sql
GRANT SELECT
ON company_db.EMP
TO 'user1'@'localhost';
```

This grants the specified account the `SELECT` privilege on the `EMP` table in the `company_db` database.

The account must exist or be handled according to the MySQL version and account-management rules.

### 6.3 REVOKE Example

```sql
REVOKE SELECT
ON company_db.EMP
FROM 'user1'@'localhost';
```

This removes the specified `SELECT` privilege from the account.

### 6.4 Important Characteristics of DCL

1. DCL manages privileges and permissions.
2. `GRANT` assigns privileges.
3. `REVOKE` removes privileges.
4. Privileges can be assigned at different levels, including global, database, table, column, and routine levels, subject to MySQL support.
5. Administrative privileges may be required to execute these statements.

## 7. TCL – Transaction Control Language

TCL stands for **Transaction Control Language**.

TCL is a commonly used learning category for statements that manage database transactions.

A transaction is a logical unit of database operations that is handled as a group.

### 7.1 Important TCL Statements

| Statement | Purpose |
|---|---|
| START TRANSACTION | Begins a transaction |
| BEGIN | Starts a transaction |
| COMMIT | Permanently commits the current transaction |
| ROLLBACK | Undoes uncommitted transactional changes |
| SAVEPOINT | Creates a named point within a transaction |
| ROLLBACK TO SAVEPOINT | Rolls back changes made after a savepoint |
| RELEASE SAVEPOINT | Removes a savepoint |
| SET TRANSACTION | Configures transaction characteristics |

### 7.2 START TRANSACTION Example

```sql
START TRANSACTION;
```

Begins a transaction.

### 7.3 COMMIT Example

```sql
COMMIT;
```

Commits the current transaction.

### 7.4 ROLLBACK Example

```sql
ROLLBACK;
```

Rolls back the current transaction's uncommitted changes.

### 7.5 SAVEPOINT Example

```sql
SAVEPOINT sp1;
```

Creates a savepoint named `sp1` inside the current transaction.

### 7.6 Important Characteristics of TCL

1. Transaction-control statements manage transaction boundaries and behavior.
2. `COMMIT` saves transactional changes.
3. `ROLLBACK` undoes uncommitted changes.
4. Savepoints allow partial rollback within a transaction.
5. Transaction behavior depends on the storage engine.
6. InnoDB supports transactions.
7. MyISAM does not provide transactional rollback.
8. DDL statements that cause implicit commits cannot generally be undone by a subsequent ordinary `ROLLBACK`.

## 8. Comparison of All Five Categories

| Feature | DDL | DML | DQL | DCL | TCL |
|---|---|---|---|---|---|
| Full form | Data Definition Language | Data Manipulation Language | Data Query Language | Data Control Language | Transaction Control Language |
| Main purpose | Structure management | Data modification | Data retrieval | Permission management | Transaction management |
| Common statements | CREATE, ALTER, DROP, TRUNCATE | INSERT, UPDATE, DELETE, REPLACE | SELECT | GRANT, REVOKE | COMMIT, ROLLBACK, SAVEPOINT |
| Main area | Database objects | Table records | Query results | Access privileges | Transactions |
| Example operation | Creating a table | Inserting a record | Retrieving records | Granting SELECT | Committing changes |

## 9. Important Differences Between DDL and DML

| DDL | DML |
|---|---|
| Primarily manages database structures | Manages stored records |
| Examples include CREATE and ALTER | Examples include INSERT and UPDATE |
| Many statements cause implicit commits | Transactional DML can generally be rolled back before commit in InnoDB |
| Changes object definitions or structures | Changes table data |

**Important:** Do not assume every DDL or DML statement has identical transaction behavior. MySQL's implicit-commit rules, storage engine, and autocommit settings matter.

## 10. Important Differences Between DML and DQL

| DML | DQL |
|---|---|
| Used to manipulate stored data | Used to retrieve information |
| Includes INSERT, UPDATE, and DELETE in the common teaching classification | Primarily represented by SELECT |
| Can change stored records | Does not directly change the retrieved source records |

Some references classify `SELECT` as DML. Therefore, the distinction between DML and DQL is based on the educational classification adopted in this documentation.

## 11. Can One SQL Statement Belong to More Than One Category?

SQL command classification is not always universally standardized.

For example:

- `SELECT` is commonly taught as DQL, but some references classify it as DML.
- `INSERT ... SELECT` inserts records using the result of a query. The overall statement performs data manipulation even though it contains a SELECT query.
- `CREATE TABLE ... SELECT` creates a table and populates it using query results. It is a CREATE statement with a SELECT component.

Therefore, classify statements based on their primary operation and the convention being used.

## 12. Common Mistakes

### Mistake 1: Assuming DDL and DML are identical

DDL primarily manages database structures, while DML primarily manipulates stored records.

### Mistake 2: Assuming SELECT always belongs to DQL

DQL is a common educational category, but some references include SELECT under DML.

### Mistake 3: Assuming ROLLBACK can undo every SQL operation

Ordinary rollback cannot generally undo completed DDL operations that caused an implicit commit.

### Mistake 4: Assuming DELETE and TRUNCATE perform the same operation

Both remove rows, but they differ in behavior, transaction handling, and other characteristics.

### Mistake 5: Assuming every database supports identical SQL syntax

MySQL, Oracle Database, SQL Server, and PostgreSQL have differences in syntax, supported features, and execution behavior.

## 13. Interview Questions and Answers

**Q1. What are SQL commands?**

SQL commands are instructions used to communicate with a relational database and perform operations such as defining structures, manipulating records, retrieving data, managing privileges, and controlling transactions.

**Q2. How many major categories of SQL commands are commonly taught?**

Five: DDL, DML, DQL, DCL, and TCL.

**Q3. What is DDL?**

DDL stands for Data Definition Language. It is used to define and modify database structures.

**Q4. Name common DDL commands.**

CREATE, ALTER, DROP, TRUNCATE, and RENAME TABLE.

**Q5. What is DML?**

DML stands for Data Manipulation Language. It is used to insert, update, and delete records.

**Q6. Name common DML commands.**

INSERT, UPDATE, DELETE, and REPLACE.

**Q7. What is DQL?**

DQL stands for Data Query Language. It is commonly used to describe data-retrieval statements, primarily SELECT.

**Q8. Is SELECT DML or DQL?**

It depends on the classification convention. Many educational references classify SELECT as DQL, while some SQL references include it under DML.

**Q9. What is DCL?**

DCL stands for Data Control Language. It manages database privileges and permissions.

**Q10. Name the common DCL commands.**

GRANT and REVOKE.

**Q11. What is TCL?**

TCL stands for Transaction Control Language. It manages database transactions.

**Q12. Name important TCL statements.**

START TRANSACTION, BEGIN, COMMIT, ROLLBACK, SAVEPOINT, ROLLBACK TO SAVEPOINT, RELEASE SAVEPOINT, and SET TRANSACTION.

**Q13. Which category does CREATE belong to?**

DDL.

**Q14. Which category does UPDATE belong to?**

DML.

**Q15. Which category does SELECT belong to?**

It is commonly taught as DQL, although some references classify it as DML.

**Q16. Which category does GRANT belong to?**

DCL.

**Q17. Which category does COMMIT belong to?**

TCL.

**Q18. Can ROLLBACK undo a completed MySQL DDL statement?**

Generally, no. Many MySQL DDL statements cause an implicit commit.

**Q19. What is the difference between DELETE and DROP?**

DELETE removes records from a table, whereas DROP removes the database object itself.

**Q20. What is the difference between TRUNCATE and DROP?**

TRUNCATE removes all rows while retaining the table structure. DROP removes the table itself.

## 14. Summary

The five commonly taught SQL command categories organize SQL statements according to their primary purpose:

- **DDL:** Defines and modifies database structures.
- **DML:** Inserts, updates, and deletes stored records.
- **DQL:** Retrieves information.
- **DCL:** Manages privileges and permissions.
- **TCL:** Controls transactions.

Understanding these categories helps us identify which SQL statement is appropriate for a particular database operation and provides a foundation for learning MySQL in detail.
