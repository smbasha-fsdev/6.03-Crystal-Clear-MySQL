# MySQL SQL Command Categories

## 1. What are SQL Commands?

**SQL Commands** are instructions written in Structured Query Language (SQL) to communicate with a Relational Database Management System (RDBMS).

SQL commands are used to create database objects, manipulate records, retrieve data, control user permissions, and manage transactions.

SQL commands are commonly classified into the following categories:

1. DDL – Data Definition Language
2. DML – Data Manipulation Language
3. DQL – Data Query Language
4. DCL – Data Control Language
5. TCL – Transaction Control Language

## 2. DDL – Data Definition Language

**DDL (Data Definition Language)** commands are used to define and modify database structures and objects.

Important DDL commands:

- CREATE
- ALTER
- DROP
- TRUNCATE
- RENAME

### 2.1 CREATE

The `CREATE` command is used to create database objects such as databases, tables, views, and indexes.

**Example:**

```sql
CREATE DATABASE company;
```

This statement creates a database named `company`.

### 2.2 ALTER

The `ALTER` command is used to modify the structure of an existing database object.

**Example:**

```sql
ALTER TABLE EMP
ADD EMAIL VARCHAR(100);
```

This statement adds an `EMAIL` column to the EMP table.

### 2.3 DROP

The `DROP` command is used to permanently remove database objects.

**Example:**

```sql
DROP TABLE EMP;
```

This statement removes the EMP table and its data.

### 2.4 TRUNCATE

The `TRUNCATE` command removes all records from a table while keeping the table structure.

**Example:**

```sql
TRUNCATE TABLE EMP;
```

This statement removes all rows from the EMP table.

### 2.5 RENAME

The `RENAME TABLE` statement is used to change a table's name.

**Example:**

```sql
RENAME TABLE EMP TO EMPLOYEE;
```

This statement renames the EMP table to EMPLOYEE.

## 3. DML – Data Manipulation Language

**DML (Data Manipulation Language)** commands are used to insert, modify, and delete records in database tables.

Important DML commands:

- INSERT
- UPDATE
- DELETE

### 3.1 INSERT

The `INSERT` command is used to add new records to a table.

**Example:**

```sql
INSERT INTO EMP (EMPNO, ENAME, SAL)
VALUES (101, 'ALLEN', 1600);
```

This statement inserts a new employee record into the EMP table.

### 3.2 UPDATE

The `UPDATE` command is used to modify existing records in a table.

**Example:**

```sql
UPDATE EMP
SET SAL = 2000
WHERE EMPNO = 101;
```

This statement updates the salary of the employee whose employee number is 101.

### 3.3 DELETE

The `DELETE` command is used to remove records from a table.

**Example:**

```sql
DELETE FROM EMP
WHERE EMPNO = 101;
```

This statement deletes the employee record whose employee number is 101.

**Important:** Without a WHERE condition, an UPDATE or DELETE statement can affect every row in the table.

## 4. DQL – Data Query Language

**DQL (Data Query Language)** is commonly used to retrieve data from database tables.

The primary command is:

- SELECT

### 4.1 SELECT

The `SELECT` command is used to retrieve records from one or more tables.

**Example:**

```sql
SELECT * FROM EMP;
```

This statement retrieves all columns and rows from the EMP table.

Another example:

```sql
SELECT ENAME, SAL
FROM EMP;
```

This statement retrieves only the ENAME and SAL columns.

**Note:** SELECT is commonly classified as DQL in educational SQL command classifications.

## 5. DCL – Data Control Language

**DCL (Data Control Language)** commands are used to manage database access permissions.

Important commands:

- GRANT
- REVOKE

### 5.1 GRANT

The `GRANT` command gives privileges to a database user.

**Example:**

```sql
GRANT SELECT ON company.EMP
TO 'user1'@'localhost';
```

This statement grants SELECT permission on the EMP table to the specified MySQL account.

### 5.2 REVOKE

The `REVOKE` command removes previously granted privileges.

**Example:**

```sql
REVOKE SELECT ON company.EMP
FROM 'user1'@'localhost';
```

This statement removes the SELECT privilege from the specified account.

## 6. TCL – Transaction Control Language

**TCL (Transaction Control Language)** commands are used to manage transactions in a database.

Important commands:

- START TRANSACTION
- COMMIT
- ROLLBACK
- SAVEPOINT

### 6.1 START TRANSACTION

The `START TRANSACTION` statement begins a transaction.

**Example:**

```sql
START TRANSACTION;
```

### 6.2 COMMIT

The `COMMIT` command permanently saves the changes made in the current transaction.

**Example:**

```sql
COMMIT;
```

### 6.3 ROLLBACK

The `ROLLBACK` command cancels uncommitted changes in the current transaction.

**Example:**

```sql
ROLLBACK;
```

### 6.4 SAVEPOINT

The `SAVEPOINT` command creates a named point within a transaction.

**Example:**

```sql
SAVEPOINT S1;
```

We can later roll back to that savepoint:

```sql
ROLLBACK TO SAVEPOINT S1;
```

## 7. Practical Transaction Example

Consider an employee salary update.

```sql
START TRANSACTION;

UPDATE EMP
SET SAL = 2500
WHERE EMPNO = 101;

SAVEPOINT S1;

UPDATE EMP
SET SAL = 3000
WHERE EMPNO = 102;

ROLLBACK TO SAVEPOINT S1;

COMMIT;
```

**Explanation:**

1. `START TRANSACTION` begins the transaction.
2. The first UPDATE changes the salary of employee 101.
3. `SAVEPOINT S1` creates a savepoint.
4. The second UPDATE changes the salary of employee 102.
5. `ROLLBACK TO SAVEPOINT S1` cancels changes made after the savepoint.
6. `COMMIT` saves the remaining transaction changes.

**Result:** The salary update for employee 101 is committed, while the update for employee 102 is rolled back.

*This example assumes the EMP table uses a transactional storage engine such as InnoDB.*

## 8. Difference Between SQL Command Categories

| Category | Full Form | Purpose | Commands |
|---|---|---|---|
| DDL | Data Definition Language | Defines and modifies database structures. | CREATE, ALTER, DROP, TRUNCATE, RENAME |
| DML | Data Manipulation Language | Inserts, updates, and deletes records. | INSERT, UPDATE, DELETE |
| DQL | Data Query Language | Retrieves records. | SELECT |
| DCL | Data Control Language | Controls database privileges. | GRANT, REVOKE |
| TCL | Transaction Control Language | Manages transactions. | START TRANSACTION, COMMIT, ROLLBACK, SAVEPOINT |

## 9. Important Notes

1. DDL commands are used to define database structures.
2. DML commands are used to manipulate table records.
3. DQL is commonly used to classify SELECT statements.
4. DCL commands manage user privileges.
5. TCL commands manage database transactions.
6. Transaction behavior depends on the storage engine and transaction settings.
7. In MySQL, many DDL statements cause implicit commits. Therefore, they should not be assumed to be reversible using ROLLBACK.

## 10. Interview Questions

**Q1. What are SQL command categories?**

SQL commands are commonly classified into DDL, DML, DQL, DCL, and TCL.

**Q2. What is DDL?**

DDL stands for Data Definition Language. It is used to create and modify database structures.

**Q3. What is DML?**

DML stands for Data Manipulation Language. It is used to insert, update, and delete records.

**Q4. What is DQL?**

DQL stands for Data Query Language. It is commonly used to retrieve data using SELECT.

**Q5. What is DCL?**

DCL stands for Data Control Language. It is used to manage database privileges.

**Q6. What is TCL?**

TCL stands for Transaction Control Language. It is used to manage database transactions.

**Q7. What is the difference between DELETE and TRUNCATE?**

DELETE removes records and can use a WHERE condition. TRUNCATE removes all records while retaining the table structure.

**Q8. What is the difference between COMMIT and ROLLBACK?**

COMMIT saves the current transaction's changes, whereas ROLLBACK cancels uncommitted changes.

**Q9. What is SAVEPOINT?**

SAVEPOINT creates a named point within a transaction to which we can partially roll back.

**Q10. Can we roll back a TRUNCATE operation in MySQL?**

In MySQL, TRUNCATE TABLE causes an implicit commit and cannot be rolled back as an ordinary transactional DELETE can.
