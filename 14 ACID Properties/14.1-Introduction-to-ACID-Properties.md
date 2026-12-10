# 14.1 Introduction to ACID Properties in MySQL

## 1. What Are ACID Properties?

ACID properties are a set of four important principles that help ensure database transactions are processed reliably and correctly.

The word **ACID** represents:

1. **A – Atomicity**
2. **C – Consistency**
3. **I – Isolation**
4. **D – Durability**

These properties are especially important when multiple database operations must work together as one logical transaction.

For example, consider a banking transaction in which money is transferred from one account to another.

Two operations are required:

- Deduct money from the sender's account.
- Add the same money to the receiver's account.

Both operations must be completed successfully. If one operation succeeds but the other fails, the database could contain incorrect financial information.

ACID properties help prevent such problems.

## 2. What Is a Database Transaction?

A **transaction** is a logical unit of work containing one or more database operations that are treated as a single unit.

A transaction can contain operations such as:

- INSERT
- UPDATE
- DELETE
- SELECT

In MySQL, transactions are supported by transactional storage engines such as **InnoDB**.

A transaction is generally completed using:

- `COMMIT` – Permanently saves the transaction's changes.
- `ROLLBACK` – Cancels uncommitted changes.
- `SAVEPOINT` – Creates a point within a transaction to which we can roll back.

### Basic transaction syntax

```sql
START TRANSACTION;

-- Execute database operations.

COMMIT;
```

If an error occurs before committing, we can cancel the uncommitted changes:

```sql
START TRANSACTION;

-- Execute database operations.

ROLLBACK;
```

## 3. Why Are ACID Properties Important?

Without proper transaction management, database operations can result in problems such as:

- Partial completion of related operations.
- Invalid or inconsistent data.
- Unexpected interference between concurrent transactions.
- Loss of committed data after a system failure.

ACID properties help address these problems.

| Property | Main purpose |
|---|---|
| Atomicity | Ensures all operations in a transaction succeed or none of their changes are committed. |
| Consistency | Ensures a transaction preserves database rules and constraints. |
| Isolation | Controls how concurrent transactions interact with one another. |
| Durability | Ensures committed changes survive system failures, subject to the database's durability configuration. |

## 4. Understanding ACID with a Banking Example

Imagine that a customer transfers ₹1,000 from Account A to Account B.

The transaction requires two operations:

1. Deduct ₹1,000 from Account A.
2. Add ₹1,000 to Account B.

The four ACID properties apply as follows:

### A – Atomicity

Both operations must succeed together.

If money is deducted from Account A but cannot be added to Account B, the transaction should be rolled back.

### C – Consistency

The transaction must preserve the database's rules.

For example, the transfer must not violate applicable account constraints or business rules.

### I – Isolation

If multiple customers perform transactions simultaneously, one transaction should not incorrectly interfere with another.

### D – Durability

After the transaction is successfully committed, its changes should remain saved even if the database server subsequently restarts or crashes, subject to the configured durability guarantees.

## 5. ACID Properties and MySQL

MySQL supports ACID transactions through transactional storage engines.

**InnoDB** is the primary transactional storage engine used for this purpose.

Important points:

- InnoDB supports transactions.
- InnoDB supports `COMMIT` and `ROLLBACK`.
- InnoDB supports row-level locking and transaction isolation levels.
- InnoDB uses mechanisms such as undo logs and redo logs to support transaction processing and recovery.
- MySQL's default autocommit setting is ON. Explicit transactions can be started using `START TRANSACTION`.

Remember that ACID guarantees depend on the storage engine and database configuration. Not every MySQL storage engine provides transactional support.

## 6. ACID Properties vs SQL Commands

ACID properties are not SQL commands.

They are principles that describe the reliability requirements of database transactions.

| ACID Property | Related MySQL Concepts |
|---|---|
| Atomicity | Transactions, COMMIT, ROLLBACK |
| Consistency | Constraints, data types, validation rules, transactions |
| Isolation | Transaction isolation levels, locking |
| Durability | COMMIT, redo logs, crash recovery |

These SQL features and mechanisms help implement ACID behavior, but the ACID properties themselves are not commands.

## 7. Important Points to Remember

1. ACID stands for Atomicity, Consistency, Isolation, and Durability.
2. ACID properties help maintain reliable database transactions.
3. Atomicity means a transaction is treated as an all-or-nothing unit.
4. Consistency means database rules must remain satisfied.
5. Isolation manages the interaction between concurrent transactions.
6. Durability protects committed changes against failures.
7. InnoDB supports ACID transactions in MySQL.
8. `COMMIT` completes a transaction.
9. `ROLLBACK` cancels uncommitted transactional changes.
10. ACID properties are concepts, not SQL commands.

## 8. Interview Questions and Answers

**Q1. What are ACID properties?**

ACID properties are four principles that help ensure reliable database transactions: Atomicity, Consistency, Isolation, and Durability.

**Q2. What does ACID stand for?**

- A – Atomicity
- C – Consistency
- I – Isolation
- D – Durability

**Q3. Why are ACID properties important?**

They help maintain data correctness and reliability when database transactions are executed.

**Q4. Which MySQL storage engine supports ACID transactions?**

InnoDB supports ACID transactions in MySQL.

**Q5. Are ACID properties SQL commands?**

No. They are transaction reliability principles.

**Q6. What is the difference between COMMIT and ROLLBACK?**

- `COMMIT` saves the transaction's changes.
- `ROLLBACK` cancels uncommitted changes.

**Q7. Does MySQL support ACID properties?**

Yes. MySQL supports ACID transactions through transactional storage engines such as InnoDB.

**Q8. What happens if a transaction fails before COMMIT?**

For an InnoDB transaction, uncommitted changes can generally be cancelled using `ROLLBACK`. In the event of a server failure, InnoDB recovery mechanisms handle incomplete transactions.

**Q9. Is ACID applicable only to banking applications?**

No. ACID properties are important in many applications, including banking, shopping, inventory management, reservation systems, and other applications that require reliable transactions.

**Q10. What is the difference between Atomicity and Durability?**

- Atomicity ensures that a transaction's operations are treated as an all-or-nothing unit.
- Durability ensures that successfully committed changes remain saved.
