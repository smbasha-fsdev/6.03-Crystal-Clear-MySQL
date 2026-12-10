# Transactions in MySQL

## 1. Introduction

A transaction in MySQL is a logical unit of work consisting of one or more SQL statements that are executed together.

A transaction helps ensure that related database operations are completed successfully as a group.

If all operations are successful, we can save the changes using `COMMIT`.

If something goes wrong before committing, we can cancel the uncommitted changes using `ROLLBACK`.

## 2. Why Are Transactions Required?

Consider a bank transfer in which money must be transferred from one account to another.

The transfer involves two operations:

1. Deduct money from the sender's account.
2. Add the same amount to the receiver's account.

Both operations must succeed for the transfer to be completed correctly.

If money is deducted from the sender but not added to the receiver, the database may contain an incorrect result.

Transactions help manage such related operations as one logical unit of work.

## 3. ACID Properties of Transactions

Database transactions are commonly explained using four ACID properties.

ACID stands for:

- Atomicity
- Consistency
- Isolation
- Durability

### 3.1 Atomicity

Atomicity means that a transaction is treated as one indivisible unit.

Either all the operations in the transaction are committed, or the uncommitted changes are rolled back.

**Example:**

During a bank transfer:

- Money must be deducted from the sender.
- Money must be added to the receiver.

Both operations should succeed together.

### 3.2 Consistency

Consistency means that a transaction should move the database from one valid state to another valid state.

It should preserve the database rules and constraints.

**Example:**

If a table has a constraint that prevents negative salary values, a transaction must not leave the table in a state that violates that constraint.

### 3.3 Isolation

Isolation means that concurrent transactions should not interfere with one another in a way that produces invalid results.

MySQL InnoDB provides transaction isolation levels to control how concurrent transactions interact.

The actual behavior depends on the selected isolation level.

### 3.4 Durability

Durability means that once a transaction is successfully committed, its changes are intended to remain saved even if a system failure occurs.

InnoDB uses mechanisms such as redo logging to support durability.

## 4. Transaction Support in MySQL

MySQL supports transactions through storage engines.

The most commonly used transactional storage engine is **InnoDB**.

InnoDB supports:

- `COMMIT`
- `ROLLBACK`
- `SAVEPOINT`
- Transaction isolation
- Foreign key constraints
- Crash recovery

Not every MySQL storage engine supports transactions.

Therefore, transaction behavior depends on the storage engine used by the table.

## 5. Basic Transaction Flow

A transaction generally follows this sequence:

1. Begin a transaction.
2. Execute one or more SQL statements.
3. Check whether the operations produced the expected result.
4. Execute `COMMIT` if the changes should be saved.
5. Execute `ROLLBACK` if the uncommitted changes should be cancelled.

**General flow:**

```sql
START TRANSACTION;

-- Execute SQL statements.

COMMIT;
```

If the changes should be cancelled instead:

```sql
START TRANSACTION;

-- Execute SQL statements.

ROLLBACK;
```

## 6. Example Using the Existing EMP Table

The following example demonstrates a transaction using the existing `EMP` table.

It uses a read-only statement to demonstrate transaction execution without changing any records.

```sql
START TRANSACTION;

SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE EMP_ID = 1;

COMMIT;
```

**Explanation:**

- `START TRANSACTION` begins the transaction.
- `SELECT` retrieves the specified employee's information.
- `COMMIT` ends the transaction successfully.

Since this example only retrieves data, it does not modify the `EMP` table.

## 7. Transaction and DML Commands

Transactions are particularly useful when executing DML statements.

The following DML commands can participate in an InnoDB transaction:

| Command | Transaction behavior |
|---|---|
| `INSERT` | Inserted records can be committed or rolled back. |
| `UPDATE` | Updated values can be committed or rolled back. |
| `DELETE` | Deleted records can be committed or rolled back. |

**General example:**

```sql
START TRANSACTION;

-- INSERT statement
-- UPDATE statement
-- DELETE statement

COMMIT;
```

The comments represent places where appropriate DML statements can be executed.

If an error occurs before committing, the transaction can be rolled back.

## 8. COMMIT and ROLLBACK

Two important transaction commands are:

| COMMIT | ROLLBACK |
|---|---|
| Saves the current transaction's changes. | Cancels uncommitted changes. |
| Ends the current transaction. | Ends the current transaction when rolling back the whole transaction. |
| Changes become permanent within the database transaction. | Changes made during the transaction are cancelled. |

Basic syntax:

```sql
COMMIT;
```

```sql
ROLLBACK;
```

## 9. Implicit Commit in MySQL

An implicit commit occurs when MySQL automatically commits the current transaction because of certain statements or operations.

Many DDL statements cause implicit commits.

Examples include:

- `CREATE TABLE`
- `ALTER TABLE`
- `DROP TABLE`
- `TRUNCATE TABLE`

**Important:** A normal `ROLLBACK` cannot undo an ordinary DDL statement after it has caused an implicit commit.

Therefore, transaction examples should use transactional DML operations on InnoDB tables.

## 10. Important Points to Remember

- A transaction is a logical unit of work.
- Transactions help maintain data consistency.
- ACID stands for Atomicity, Consistency, Isolation, and Durability.
- InnoDB is MySQL's commonly used transactional storage engine.
- `START TRANSACTION` begins a transaction.
- `COMMIT` saves the changes.
- `ROLLBACK` cancels uncommitted changes.
- DML statements can participate in InnoDB transactions.
- Many DDL statements cause implicit commits.
- Transaction behavior depends on the storage engine and statement type.

## 11. Interview Questions and Answers

**Q1. What is a transaction in MySQL?**

A transaction is a logical unit of work containing one or more SQL statements that are executed together.

**Q2. Why are transactions required?**

Transactions help maintain data consistency when multiple related database operations must be completed together.

**Q3. What are ACID properties?**

ACID represents Atomicity, Consistency, Isolation, and Durability.

**Q4. What is Atomicity?**

Atomicity means that a transaction is treated as one indivisible unit. All its changes are committed together, or uncommitted changes are rolled back.

**Q5. What is Consistency?**

Consistency ensures that a transaction preserves database rules and moves the database from one valid state to another.

**Q6. What is Isolation?**

Isolation controls how concurrent transactions interact so that they do not produce invalid results.

**Q7. What is Durability?**

Durability means that successfully committed changes are intended to remain saved even after a system failure.

**Q8. Which storage engine supports transactions in MySQL?**

InnoDB supports transactions.

**Q9. Can INSERT, UPDATE, and DELETE be rolled back?**

Yes. When executed within a transaction on a transactional storage engine such as InnoDB, their uncommitted changes can be rolled back.

**Q10. Can ordinary DDL statements be rolled back in MySQL?**

Generally, no. Many DDL statements cause implicit commits, so a normal rollback cannot undo them.

**Q11. What is an implicit commit?**

An implicit commit is an automatic commit performed by MySQL when certain statements or operations are executed.

**Q12. What happens after COMMIT?**

The transaction's changes are saved, and the transaction is completed.
