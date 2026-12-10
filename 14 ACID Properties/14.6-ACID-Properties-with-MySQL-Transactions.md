# 14.6 ACID Properties with MySQL Transactions

## 1. Introduction

ACID properties describe the four important principles that help ensure database transactions are reliable.

ACID stands for:

1. **Atomicity** – All or Nothing.
2. **Consistency** – Database rules must remain satisfied.
3. **Isolation** – Concurrent transactions must interact safely.
4. **Durability** – Committed changes must remain saved.

In the previous topics, we studied each property separately.

In this topic, we will understand how all four properties work together in MySQL transactions.

## 2. What Is a Transaction?

A transaction is a logical unit of work containing one or more database operations.

These operations are treated as one unit.

For example, an application may need to:

1. Update an employee's salary.
2. Update another related employee record.
3. Verify that the required changes are correct.
4. Commit the transaction.

If the required operations cannot be completed successfully, the application can roll back the uncommitted changes.

MySQL supports transactions through transactional storage engines such as InnoDB.

## 3. How ACID Properties Work Together

Consider an application that needs to perform multiple related database operations.

All four ACID properties have different responsibilities.

| ACID Property | Responsibility |
|---|---|
| Atomicity | Ensures that the transaction's changes are handled as an all-or-nothing unit. |
| Consistency | Ensures that database rules and constraints remain satisfied. |
| Isolation | Controls how the transaction interacts with other concurrent transactions. |
| Durability | Protects successfully committed changes against failures. |

These properties work together to provide reliable transaction processing.

## 4. Understanding All Four Properties with an Example

Consider an application that updates employee information in the `EMP` table.

Suppose two related updates must be completed as part of one business operation.

The application should not save only one update if the second required update fails.

Let's understand how ACID applies.

### 4.1 Atomicity

Both required updates should be handled as one transaction.

- If both updates succeed, the application can commit.
- If an update fails, the application can roll back the uncommitted changes.

This prevents partial completion of the transaction.

### 4.2 Consistency

The updates must preserve the database's defined rules.

For example:

- Primary key values must remain unique.
- Foreign key relationships must remain valid.
- NOT NULL and other applicable constraints must be satisfied.
- Additional business rules must be validated by the application or database logic.

A transaction should not leave the database in an invalid state.

### 4.3 Isolation

Other transactions may access the same employee records while the updates are being performed.

Isolation controls how concurrent transactions interact with these changes.

It helps prevent problems such as dirty reads and conflicting updates.

### 4.4 Durability

After the application successfully commits the transaction, the changes should remain saved.

If the database server crashes and restarts, InnoDB recovery mechanisms help restore committed changes.

## 5. MySQL Transaction Commands Used with ACID

The following commands are important when working with transactions.

### 5.1 START TRANSACTION

Begins a new transaction.

Syntax:

```sql
START TRANSACTION;
```

### 5.2 COMMIT

Completes the transaction and saves its changes.

Syntax:

```sql
COMMIT;
```

### 5.3 ROLLBACK

Cancels uncommitted transactional changes.

Syntax:

```sql
ROLLBACK;
```

### 5.4 SAVEPOINT

Creates a named point within a transaction.

Syntax:

```sql
SAVEPOINT savepoint_name;
```

### 5.5 ROLLBACK TO SAVEPOINT

Rolls back changes made after a particular savepoint without ending the entire transaction.

Syntax:

```sql
ROLLBACK TO SAVEPOINT savepoint_name;
```

## 6. Complete Transaction Structure Using the EMP Table

We will use the existing `EMP` table from the practice database.

Its relevant columns include:

- `EMP_ID`
- `F_NAME`
- `L_NAME`
- `SALARY`
- `DEPT_ID`

The following example demonstrates the structure of a transaction containing two related updates.

**Important:** Replace the placeholders with appropriate existing employee IDs and application-approved salary adjustments before executing. This is a template, not a ready-to-run update.

```sql
START TRANSACTION;

-- First required update
UPDATE EMP
SET SALARY = SALARY + <first_salary_adjustment>
WHERE EMP_ID = <first_existing_employee_id>;

-- Second required update
UPDATE EMP
SET SALARY = SALARY + <second_salary_adjustment>
WHERE EMP_ID = <second_existing_employee_id>;

-- Verify the affected employee records
SELECT EMP_ID, F_NAME, L_NAME, SALARY
FROM EMP
WHERE EMP_ID IN (<first_existing_employee_id>,
                 <second_existing_employee_id>);

-- If all required operations and validations succeed:
COMMIT;

-- If the transaction must be cancelled instead:
-- ROLLBACK;
```

The angle-bracketed values are explanatory placeholders. Replace them with actual values before execution.

### Understanding the execution

1. `START TRANSACTION` begins the transaction.
2. The first UPDATE modifies the first employee's salary.
3. The second UPDATE modifies the second employee's salary.
4. SELECT allows the application to inspect the results.
5. COMMIT saves the transaction if the required checks succeed.
6. ROLLBACK can be used instead of COMMIT if the transaction must be cancelled.

The COMMIT and ROLLBACK alternatives are not executed consecutively.

## 7. Demonstrating Rollback with a Transaction

Consider a transaction in which the application performs an update but later determines that the operation must be cancelled.

The following is a template using the existing `EMP` table.

```sql
START TRANSACTION;

UPDATE EMP
SET SALARY = SALARY + <salary_adjustment>
WHERE EMP_ID = <existing_employee_id>;

-- Inspect the updated record within the transaction
SELECT EMP_ID, F_NAME, L_NAME, SALARY
FROM EMP
WHERE EMP_ID = <existing_employee_id>;

-- Cancel the uncommitted change
ROLLBACK;
```

After a successful rollback, the uncommitted salary change is cancelled.

**Important:** The SELECT statement displays the transaction's current view of the data. The ROLLBACK cancels the update because it has not been committed.

## 8. Demonstrating SAVEPOINT within a Transaction

A SAVEPOINT allows us to roll back part of a transaction rather than cancelling all its changes.

Consider this transaction structure:

```sql
START TRANSACTION;

-- First operation
UPDATE EMP
SET SALARY = SALARY + <first_adjustment>
WHERE EMP_ID = <first_existing_employee_id>;

SAVEPOINT first_update_completed;

-- Second operation
UPDATE EMP
SET SALARY = SALARY + <second_adjustment>
WHERE EMP_ID = <second_existing_employee_id>;

-- Cancel changes made after the savepoint
ROLLBACK TO SAVEPOINT first_update_completed;

-- Save the remaining transaction changes
COMMIT;
```

### Understanding the execution

1. The transaction starts.
2. The first update is performed.
3. A savepoint is created.
4. The second update is performed.
5. `ROLLBACK TO SAVEPOINT` cancels the second update.
6. The first update remains part of the transaction.
7. `COMMIT` saves the remaining transaction changes.

This example demonstrates partial rollback within a transaction.

## 9. Transaction Isolation in MySQL

Isolation controls how concurrent transactions interact.

MySQL InnoDB supports four standard transaction isolation levels:

1. READ UNCOMMITTED
2. READ COMMITTED
3. REPEATABLE READ
4. SERIALIZABLE

The default isolation level for InnoDB in MySQL is REPEATABLE READ.

### Check the current isolation level

```sql
SELECT @@transaction_isolation;
```

### Set the isolation level for the next transaction

```sql
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
```

This statement sets the isolation level for the next transaction in the current session.

To configure the session default:

```sql
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
```

The selected isolation level affects how concurrent transactions read and interact with data.

## 10. How InnoDB Helps Implement ACID Properties

InnoDB uses several internal mechanisms to support reliable transactions.

| Mechanism | Main Purpose |
|---|---|
| Undo Logs | Help reverse changes and support consistent reads. |
| Redo Logs | Help recover changes after a crash. |
| Locks | Coordinate concurrent access to data. |
| MVCC | Supports consistent reads using multiple row versions. |
| Crash Recovery | Restores the database to a consistent state after a failure. |

These mechanisms work together with transaction processing.

### 10.1 Undo Logs

Undo logs contain information that helps reverse transactional changes.

They are important for rollback and consistent reads.

### 10.2 Redo Logs

Redo logs record changes needed for recovery.

They help restore committed changes after a crash.

### 10.3 Locks

Locks coordinate access to database records and help prevent conflicting operations.

### 10.4 MVCC

MVCC stands for Multi-Version Concurrency Control.

It allows consistent reads to access appropriate versions of rows without requiring every read to block concurrent writes.

### 10.5 Crash Recovery

Crash recovery uses InnoDB recovery mechanisms to handle committed and incomplete transactions after an unexpected failure.

## 11. Important Role of AUTOCOMMIT

MySQL has an `autocommit` setting.

By default, autocommit is ON.

Check its current value:

```sql
SELECT @@autocommit;
```

When autocommit is ON, each successful statement that is not part of an explicit transaction is committed automatically.

When an explicit transaction is started using `START TRANSACTION`, its operations are grouped into that transaction until it is completed with COMMIT or ROLLBACK.

This is important because multiple related operations should be grouped into one transaction when they must succeed or fail together.

## 12. Important Limitations and Conditions

Remember these points when working with ACID transactions in MySQL:

1. Use a transactional storage engine such as InnoDB.
2. Group related operations in the same transaction.
3. Validate business rules before committing.
4. Use ROLLBACK when uncommitted changes must be cancelled.
5. Use appropriate isolation levels for concurrent operations.
6. Do not expect ROLLBACK to undo an already committed transaction.
7. Many DDL statements cause implicit commits. Do not assume that ordinary ROLLBACK can undo DDL changes.
8. External operations such as sending emails or calling payment services are not automatically rolled back with a MySQL transaction.
9. Durability depends on the database configuration and underlying storage system.
10. Backups and disaster-recovery plans are still necessary.

## 13. ACID Properties vs Transaction Commands

ACID properties are principles, whereas transaction commands are SQL statements used to manage transactions.

| ACID Property | Related Transaction Concepts |
|---|---|
| Atomicity | COMMIT, ROLLBACK |
| Consistency | Constraints, data types, validation |
| Isolation | Isolation levels, locks, MVCC |
| Durability | COMMIT, redo logs, crash recovery |

Do not confuse the ACID properties with SQL commands.

## 14. Common Mistakes and Misunderstandings

### Mistake 1: Thinking COMMIT and ROLLBACK are ACID properties

They are transaction control commands, not ACID properties.

### Mistake 2: Thinking every SQL operation can be rolled back

Rollback behavior depends on the statement and storage engine. Many DDL statements cause implicit commits.

### Mistake 3: Thinking Atomicity and Consistency are identical

Atomicity handles complete or cancelled transactional changes. Consistency preserves database rules.

### Mistake 4: Thinking Isolation means transactions cannot execute simultaneously

Multiple transactions can execute concurrently. Isolation controls their interaction.

### Mistake 5: Thinking Durability means backups are unnecessary

Durability helps protect committed transactions, but backups are still needed for disaster recovery and other forms of data loss.

### Mistake 6: Thinking every SQL error automatically rolls back the complete transaction

Error handling depends on the type of error and transaction state. Applications should handle failures and explicitly roll back when necessary.

## 15. Important Points to Remember

1. ACID stands for Atomicity, Consistency, Isolation, and Durability.
2. ACID properties help ensure reliable transaction processing.
3. InnoDB supports transactions in MySQL.
4. START TRANSACTION begins a transaction.
5. COMMIT completes a transaction.
6. ROLLBACK cancels uncommitted changes.
7. SAVEPOINT creates a rollback point within a transaction.
8. Isolation levels control concurrent transaction behavior.
9. Undo logs help reverse changes.
10. Redo logs help recover changes.
11. MySQL autocommit is ON by default.
12. ACID properties work together; no single property replaces the others.

## 16. Interview Questions and Answers

**Q1. What are ACID properties?**

ACID properties are four principles that help ensure reliable database transactions: Atomicity, Consistency, Isolation, and Durability.

**Q2. How does MySQL support ACID properties?**

MySQL supports ACID transactions through transactional storage engines such as InnoDB, using transaction management, logging, locking, MVCC, and recovery mechanisms.

**Q3. What is the difference between Atomicity and Consistency?**

Atomicity ensures that transaction changes are handled as an all-or-nothing unit. Consistency ensures that database rules remain satisfied.

**Q4. What is the difference between Isolation and Durability?**

Isolation controls interactions between concurrent transactions. Durability ensures that committed changes remain saved.

**Q5. Which storage engine supports ACID transactions in MySQL?**

InnoDB.

**Q6. What is the purpose of COMMIT?**

COMMIT completes the transaction and saves its changes.

**Q7. What is the purpose of ROLLBACK?**

ROLLBACK cancels uncommitted transactional changes.

**Q8. What is the purpose of SAVEPOINT?**

SAVEPOINT creates a named point within a transaction that can be used for partial rollback.

**Q9. What is the default isolation level of InnoDB in MySQL?**

REPEATABLE READ.

**Q10. What is MVCC?**

MVCC stands for Multi-Version Concurrency Control. It helps provide consistent reads using multiple versions of rows.

**Q11. What is the default autocommit setting in MySQL?**

Autocommit is ON by default.

**Q12. Can ROLLBACK undo a transaction after COMMIT?**

No. Ordinary ROLLBACK cannot undo an already committed transaction.

**Q13. Why are ACID properties important in banking applications?**

They help ensure that financial transactions are processed reliably, database rules are preserved, concurrent operations are managed correctly, and committed changes remain saved.

**Q14. Are ACID properties SQL commands?**

No. They are transaction reliability principles.

**Q15. Can every MySQL storage engine provide ACID transactions?**

No. Transaction support depends on the storage engine. InnoDB supports ACID transactions.
