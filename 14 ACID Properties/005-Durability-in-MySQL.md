# 14.5 Durability in MySQL

## 1. What Is Durability?

**Durability** is the fourth and final property of ACID.

Durability means that once a transaction has been successfully committed, its changes remain saved even if the database server crashes or restarts.

In simple words:

**Once committed, the data should remain saved.**

Durability protects committed database changes from being lost due to system failures.

## 2. Why Is Durability Required?

Consider a banking application.

A customer transfers ₹1,000 from Account A to Account B.

The transaction completes successfully, and MySQL executes:

```sql
COMMIT;
```

Now both account balances have been updated and the transaction is committed.

Imagine that the database server crashes immediately afterward.

When the database server starts again, the committed transaction should still be reflected in the database.

This is the purpose of Durability.

It helps ensure that committed changes survive system failures.

## 3. How Does MySQL Support Durability?

MySQL supports durability through transactional storage engines such as **InnoDB**.

InnoDB uses several mechanisms to protect committed changes.

Important mechanisms include:

1. Redo Logs
2. Doublewrite Buffer
3. Crash Recovery

### 3.1 Redo Logs

Redo logs are an important part of InnoDB's recovery mechanism.

They record changes that InnoDB needs to preserve and reapply during recovery.

When a transaction commits, InnoDB follows its configured redo-log flushing and synchronization behavior.

If a crash occurs, redo logs help recover committed changes that may not yet have been fully written to the database data files.

**Purpose:** Redo logs help recover committed database changes after a crash.

### 3.2 Doublewrite Buffer

The InnoDB doublewrite mechanism helps protect database pages from partial writes.

A partial page write can happen when a system failure interrupts a page write operation.

InnoDB uses the doublewrite mechanism to help recover valid pages when such a problem occurs.

**Purpose:** The doublewrite mechanism helps protect database pages against incomplete writes.

### 3.3 Crash Recovery

Crash recovery is the process through which InnoDB restores the database to a consistent state after an unexpected server failure.

During recovery, InnoDB uses its recovery mechanisms, including redo logs and undo information, to handle database changes appropriately.

For example:

- Committed transactions are recovered as required.
- Incomplete transactions are rolled back.
- The database is brought back to a consistent state.

## 4. Understanding Durability with a Real-World Example

Consider a banking transaction.

A customer transfers ₹1,000 from Account A to Account B.

Before the transaction:

| Account | Balance |
|---|---:|
| Account A | ₹5,000 |
| Account B | ₹3,000 |
| Total | ₹8,000 |

After the successful transaction:

| Account | Balance |
|---|---:|
| Account A | ₹4,000 |
| Account B | ₹4,000 |
| Total | ₹8,000 |

MySQL commits the transaction.

Now imagine that the database server unexpectedly shuts down.

After the server restarts, the committed changes should still be available:

| Account | Balance |
|---|---:|
| Account A | ₹4,000 |
| Account B | ₹4,000 |
| Total | ₹8,000 |

The committed transaction is not supposed to disappear simply because the server restarted.

This demonstrates Durability.

## 5. Basic MySQL Transaction Example

Consider the following transaction structure:

```sql
START TRANSACTION;

-- Execute the required database operations.

COMMIT;
```

After `COMMIT` successfully completes, the transaction is committed.

Its changes are expected to survive a database crash or restart, subject to the configured durability guarantees.

**Important:** `COMMIT` is the transaction command that completes the transaction. Redo logging and recovery mechanisms help InnoDB preserve and recover the committed changes.

## 6. Durability Configuration in MySQL

InnoDB's durability behavior depends partly on its configuration.

One important system variable is:

`innodb_flush_log_at_trx_commit`

It controls how InnoDB flushes and synchronizes redo log data.

The common values are:

| Value | General behavior |
|---|---|
| 0 | Redo log writing and flushing are generally performed about once per second by the background process. |
| 1 | Redo log data is written and flushed to stable storage at each transaction commit. |
| 2 | Redo log data is written to the operating system at each commit, while flushing to stable storage is generally performed about once per second. |

### 6.1 Check the Current Setting

```sql
SHOW VARIABLES LIKE 'innodb_flush_log_at_trx_commit';
```

### 6.2 Understand the Default Setting

The default value is generally `1`.

With this setting, InnoDB writes and flushes the redo log at each transaction commit.

This provides strong durability for committed transactions.

However, actual protection also depends on the operating system, storage hardware, and whether the storage device correctly honors flush requests.

### 6.3 Important Note About Value 0 and Value 2

Values `0` and `2` can improve performance in some workloads, but they may allow recently committed transactions to be lost after certain system or operating-system failures.

Therefore, the choice of setting involves a trade-off between performance and durability.

## 7. Durability vs Atomicity

Both properties help protect transaction reliability, but they have different purposes.

| Atomicity | Durability |
|---|---|
| Ensures transaction changes are handled as an all-or-nothing unit. | Ensures committed changes remain saved. |
| Focuses on complete or cancelled transactions. | Focuses on preserving committed transactions. |
| Commonly associated with transaction rollback and recovery. | Commonly associated with redo logs and crash recovery. |
| Example: Both parts of a transfer are handled together. | Example: A committed transfer remains saved after a server restart. |

**Remember:**

- Atomicity: All or Nothing.
- Durability: Once Committed, Remains Saved.

## 8. Important Points to Remember

1. Durability is the fourth ACID property.
2. Durability protects committed transaction changes.
3. InnoDB supports durability through logging and recovery mechanisms.
4. Redo logs help recover committed changes.
5. The doublewrite mechanism helps protect against incomplete page writes.
6. Crash recovery helps restore the database after an unexpected failure.
7. `COMMIT` completes a transaction.
8. `innodb_flush_log_at_trx_commit` controls important redo-log flushing behavior.
9. The default value is generally `1`.
10. Durability also depends on the underlying operating system and storage hardware.

## 9. Common Mistakes and Misunderstandings

### Mistake 1: Thinking Durability means data can never be lost under any circumstances

Durability protects committed transactions against expected system failures, subject to the configured durability guarantees.

It does not protect against every possible problem, such as hardware destruction, storage corruption, accidental deletion, or disasters affecting the entire system.

Backups and disaster-recovery procedures are also necessary.

### Mistake 2: Thinking COMMIT alone physically writes every data page to the database files

No. InnoDB uses redo logging and background processes. Committing a transaction does not mean every modified data page must immediately be written to its final data file.

### Mistake 3: Thinking Redo Logs and Undo Logs have the same purpose

- Redo logs help reapply changes during recovery.
- Undo logs help reverse changes and support consistent reads.

### Mistake 4: Thinking a server restart should remove committed changes

A normal server restart should not remove successfully committed transactions.

InnoDB recovery mechanisms help restore the database state.

### Mistake 5: Thinking the default durability configuration is independent of hardware

The effectiveness of log flushing also depends on the operating system and storage hardware correctly honoring synchronization requests.

## 10. Interview Questions and Answers

**Q1. What is Durability in ACID properties?**

Durability ensures that successfully committed transaction changes remain saved even after a database server crash or restart, subject to the configured durability guarantees.

**Q2. Which is the fourth ACID property?**

Durability.

**Q3. How does MySQL support Durability?**

MySQL InnoDB supports durability through redo logs, doublewrite protection, and crash-recovery mechanisms.

**Q4. What is a Redo Log?**

A redo log records changes that InnoDB uses to recover database modifications after a crash.

**Q5. What is the purpose of the Doublewrite Buffer?**

It helps protect database pages against incomplete writes caused by system failures.

**Q6. What is Crash Recovery?**

Crash recovery is the process of restoring the database to a consistent state after an unexpected failure.

**Q7. Which MySQL variable controls important InnoDB redo-log flushing behavior?**

`innodb_flush_log_at_trx_commit`.

**Q8. What is the default value of innodb_flush_log_at_trx_commit?**

The default value is generally `1`.

**Q9. What is the difference between Redo Logs and Undo Logs?**

Redo logs help reapply changes during recovery, while undo logs help reverse changes and support consistent reads.

**Q10. What is the difference between Atomicity and Durability?**

Atomicity ensures that transaction changes are handled as an all-or-nothing unit. Durability ensures that committed changes remain saved.

**Q11. Does COMMIT guarantee protection against every possible disaster?**

No. Durability depends on database configuration and the underlying system. Backups and disaster-recovery procedures are also important.

**Q12. Why is Durability important in banking applications?**

It helps ensure that completed financial transactions are not lost after a database server failure or restart.
