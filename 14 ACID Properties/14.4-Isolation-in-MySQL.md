# 14.4 Isolation in MySQL

## 1. What Is Isolation?

**Isolation** is the third property of ACID.

Isolation means that multiple transactions executing at the same time should not interfere with one another in a way that produces incorrect results.

Each transaction should behave as though it is executing independently, according to the selected transaction isolation level.

In simple words:

**Isolation controls how concurrent transactions interact with each other.**

It helps prevent one transaction from incorrectly affecting the results of another transaction.

## 2. Why Is Isolation Required?

Imagine that two customers are accessing the same bank account at the same time.

The account balance is ₹10,000.

- Transaction T1 attempts to withdraw ₹3,000.
- Transaction T2 attempts to withdraw ₹2,000.

Both transactions must work with the account data correctly.

If concurrent transactions are not properly controlled, they may read outdated values or overwrite each other's changes.

This can result in incorrect account balances.

Isolation helps manage concurrent transactions and maintain reliable results.

## 3. What Is Concurrency?

**Concurrency** means multiple transactions are executing during overlapping periods.

For example:

- Transaction T1 updates an employee's salary.
- Transaction T2 reads employee information.
- Transaction T3 updates another employee's department.

These transactions may execute at the same time.

A database management system must control their interaction to prevent unwanted results.

## 4. Problems That Can Occur Without Proper Isolation

There are several concurrency problems that database systems must manage.

### 4.1 Dirty Read

A **Dirty Read** occurs when one transaction reads data modified by another transaction before that modification has been committed.

Example:

1. Transaction T1 updates an employee's salary.
2. T1 has not committed the change.
3. Transaction T2 reads the updated salary.
4. T1 executes ROLLBACK.

Now T2 has read a value that was never committed.

That value is called dirty data.

### 4.2 Non-Repeatable Read

A **Non-Repeatable Read** occurs when the same transaction reads the same row twice and gets different values because another transaction modified and committed that row between the reads.

Example:

1. Transaction T1 reads an employee's salary.
2. Transaction T2 updates that salary and commits.
3. Transaction T1 reads the same employee's salary again.
4. T1 receives a different value.

The same row produced different results within one transaction.

### 4.3 Phantom Read

A **Phantom Read** occurs when a transaction executes the same search condition again and finds a different set of rows because another transaction inserted, deleted, or modified rows in a way that changes the search result.

Example:

1. Transaction T1 searches for employees whose salary is greater than ₹30,000.
2. Transaction T2 inserts or modifies an employee so that the employee satisfies that condition and commits.
3. Transaction T1 executes the same search again.
4. An additional matching row may appear.

The newly appearing row is called a phantom row.

## 5. Transaction Isolation Levels in MySQL

MySQL InnoDB supports four standard transaction isolation levels.

They control how much one transaction is isolated from changes made by other concurrent transactions.

The four isolation levels are:

1. READ UNCOMMITTED
2. READ COMMITTED
3. REPEATABLE READ
4. SERIALIZABLE

### 5.1 READ UNCOMMITTED

READ UNCOMMITTED is the lowest isolation level.

At this level, a transaction may read uncommitted changes made by another transaction.

Therefore, dirty reads are possible.

Example:

```sql
SET SESSION TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
```

### 5.2 READ COMMITTED

READ COMMITTED allows a transaction to read only committed data.

A transaction does not read another transaction's uncommitted changes.

However, if another transaction commits an update between two reads, the same row may produce different values.

Therefore:

- Dirty reads are prevented.
- Non-repeatable reads are possible.
- Phantom reads are possible under the SQL standard model.

Example:

```sql
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
```

### 5.3 REPEATABLE READ

REPEATABLE READ ensures that repeated consistent reads within the same transaction see the same snapshot of data.

InnoDB uses this isolation level by default in MySQL.

It prevents:

- Dirty reads.
- Non-repeatable reads.

InnoDB also uses mechanisms such as next-key locking for locking reads to help prevent phantom rows in relevant situations.

Example:

```sql
SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;
```

### 5.4 SERIALIZABLE

SERIALIZABLE is the highest standard isolation level.

It provides the strongest isolation among the four standard levels.

It makes concurrent transactions behave more like transactions executed one after another.

In InnoDB, SERIALIZABLE applies additional locking behavior to prevent certain concurrency anomalies.

It can reduce concurrency and increase locking overhead.

Example:

```sql
SET SESSION TRANSACTION ISOLATION LEVEL SERIALIZABLE;
```

## 6. Comparison of Isolation Levels

The following table shows the standard SQL isolation-level behavior for the three common anomalies.

| Isolation Level | Dirty Read | Non-Repeatable Read | Phantom Read |
|---|---|---|---|
| READ UNCOMMITTED | Possible | Possible | Possible |
| READ COMMITTED | Prevented | Possible | Possible |
| REPEATABLE READ | Prevented | Prevented | Prevented by the standard model |
| SERIALIZABLE | Prevented | Prevented | Prevented |

**MySQL InnoDB note:** InnoDB's REPEATABLE READ provides snapshot-based consistent reads and uses next-key locking for relevant locking reads. Do not assume every type of read uses exactly the same mechanism.

## 7. How to Check the Transaction Isolation Level in MySQL

Use the following statement to check the session isolation level:

```sql
SELECT @@transaction_isolation;
```

To check the global isolation level:

```sql
SELECT @@global.transaction_isolation;
```

The result may be:

```text
REPEATABLE-READ
```

In MySQL, InnoDB uses REPEATABLE READ as its default transaction isolation level unless it has been changed.

## 8. How to Change the Transaction Isolation Level

MySQL allows the isolation level to be configured at the session or global level.

### 8.1 Change Session Isolation Level

A session-level setting applies to the current connection.

Example:

```sql
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
```

Check the setting:

```sql
SELECT @@transaction_isolation;
```

### 8.2 Change Global Isolation Level

A global setting changes the default isolation level for new sessions.

Example:

```sql
SET GLOBAL TRANSACTION ISOLATION LEVEL READ COMMITTED;
```

Important points:

- Changing the global setting does not automatically change the isolation level of existing sessions.
- The change affects new sessions that use the global default.
- Changing global settings requires appropriate privileges.
- Configuration changes may need to be considered when restarting the server.

## 9. Isolation and InnoDB

InnoDB uses several mechanisms to manage concurrent transactions.

### 9.1 MVCC

**MVCC** stands for Multi-Version Concurrency Control.

It allows InnoDB to maintain multiple versions of rows so that consistent reads can access an appropriate version of the data.

Benefits include:

- Supporting consistent reads.
- Reducing unnecessary read/write blocking.
- Helping transactions read a consistent snapshot.

### 9.2 Locks

Locks control access to data while transactions are executing.

InnoDB uses different types of locks, including:

- Shared locks.
- Exclusive locks.
- Record locks.
- Gap locks.
- Next-key locks.

These locks help coordinate concurrent access and prevent conflicting operations.

The exact locking behavior depends on the statement, index usage, and isolation level.

## 10. Isolation vs Atomicity vs Consistency

These three ACID properties have different responsibilities.

| Property | Main Purpose |
|---|---|
| Atomicity | Treats transaction changes as an all-or-nothing unit. |
| Consistency | Ensures database rules remain satisfied. |
| Isolation | Controls interactions between concurrent transactions. |

Example:

- Atomicity: Both parts of a money transfer are handled together.
- Consistency: The transfer must preserve the applicable banking rules.
- Isolation: Concurrent transfers must not incorrectly interfere with each other.

## 11. Important Points to Remember

1. Isolation is the third ACID property.
2. Isolation controls concurrent transaction interactions.
3. Concurrency means transactions execute during overlapping periods.
4. Dirty Read means reading uncommitted data.
5. Non-Repeatable Read means reading the same row twice and receiving different values.
6. Phantom Read means a repeated search condition returns a different set of rows.
7. MySQL InnoDB supports four standard isolation levels.
8. REPEATABLE READ is the default InnoDB isolation level in MySQL.
9. MVCC helps provide consistent reads.
10. Locks help coordinate concurrent access to data.

## 12. Common Mistakes and Misunderstandings

### Mistake 1: Thinking Isolation means only one transaction can execute at a time

No. Multiple transactions can execute concurrently. Isolation controls how their operations interact.

### Mistake 2: Thinking READ COMMITTED prevents every concurrency problem

READ COMMITTED prevents dirty reads, but non-repeatable reads and phantom reads can still occur.

### Mistake 3: Thinking REPEATABLE READ is the same as SERIALIZABLE

No. SERIALIZABLE provides stronger isolation and may impose additional locking restrictions.

### Mistake 4: Thinking the isolation level is the same for every MySQL storage engine

Isolation behavior depends on the storage engine. The four standard isolation levels described here are supported by InnoDB.

### Mistake 5: Thinking changing SESSION isolation changes the whole server

No. SESSION changes apply only to the current connection.

## 13. Interview Questions and Answers

**Q1. What is Isolation in ACID properties?**

Isolation controls how concurrent transactions interact with each other so that they do not produce incorrect results.

**Q2. Which is the third ACID property?**

Isolation.

**Q3. What is concurrency?**

Concurrency means multiple transactions execute during overlapping periods.

**Q4. What are the four isolation levels in MySQL InnoDB?**

READ UNCOMMITTED, READ COMMITTED, REPEATABLE READ, and SERIALIZABLE.

**Q5. What is a Dirty Read?**

A Dirty Read occurs when a transaction reads uncommitted changes made by another transaction.

**Q6. What is a Non-Repeatable Read?**

It occurs when the same transaction reads the same row twice but receives different values because another transaction committed an update between the reads.

**Q7. What is a Phantom Read?**

It occurs when repeating a query with the same search condition returns a different set of rows because of changes committed by another transaction.

**Q8. What is the default isolation level of MySQL InnoDB?**

REPEATABLE READ.

**Q9. What is MVCC?**

MVCC stands for Multi-Version Concurrency Control. It maintains multiple row versions to support consistent reads.

**Q10. How can we check the current transaction isolation level?**

```sql
SELECT @@transaction_isolation;
```

**Q11. What is the difference between READ COMMITTED and REPEATABLE READ?**

READ COMMITTED provides a new committed snapshot for each consistent read. REPEATABLE READ uses a consistent snapshot for repeated consistent reads within the same transaction.

**Q12. Which isolation level provides the strongest isolation among the four standard levels?**

SERIALIZABLE.

**Q13. Does changing SESSION isolation affect other connections?**

No. It affects only the current session.
