# Differences Between TCL Commands in MySQL

## 1. Introduction

TCL stands for Transaction Control Language.

TCL commands are used to manage transactions and control how database changes are saved or cancelled.

MySQL supports the following important transaction-control statements:

1. `START TRANSACTION`
2. `BEGIN`
3. `COMMIT`
4. `ROLLBACK`
5. `SAVEPOINT`
6. `ROLLBACK TO SAVEPOINT`
7. `RELEASE SAVEPOINT`

These statements help us begin transactions, save changes, cancel changes, and perform partial rollback.

## 2. Comparison of TCL Commands

| Command | Purpose | Effect |
|---|---|---|
| START TRANSACTION | Begins a transaction. | Starts a new transaction. |
| BEGIN | Begins a transaction. | Starts a new transaction. |
| COMMIT | Saves transaction changes. | Completes the transaction. |
| ROLLBACK | Cancels uncommitted changes. | Ends the current transaction. |
| SAVEPOINT | Creates an intermediate point. | Allows partial rollback. |
| ROLLBACK TO SAVEPOINT | Cancels changes after a savepoint. | Keeps the transaction active. |
| RELEASE SAVEPOINT | Removes a savepoint. | Does not commit or roll back changes. |

## 3. Difference Between START TRANSACTION and BEGIN

Both statements can be used to begin a transaction in MySQL.

| START TRANSACTION | BEGIN |
|---|---|
| Begins a new transaction. | Begins a new transaction. |
| Explicitly identifies the transaction-start operation. | Provides an alternative way to begin a transaction. |
| Used as a transaction statement. | Used as a transaction statement. |

**Syntax:**

```sql
START TRANSACTION;
```

```sql
BEGIN;
```

Both statements can be used to start a transaction.

**Important:** `BEGIN ... END` in stored programs is used to define a compound statement block. It is different from the `BEGIN` transaction statement.

## 4. Difference Between COMMIT and ROLLBACK

| COMMIT | ROLLBACK |
|---|---|
| Saves uncommitted transaction changes. | Cancels uncommitted transaction changes. |
| Makes transaction changes permanent. | Restores the previous transactional state. |
| Completes the transaction. | Completes the transaction. |
| Used when changes should be saved. | Used when changes should be cancelled. |

**Syntax:**

```sql
COMMIT;
```

```sql
ROLLBACK;
```

## 5. Difference Between SAVEPOINT and RELEASE SAVEPOINT

| SAVEPOINT | RELEASE SAVEPOINT |
|---|---|
| Creates an intermediate point. | Removes an existing savepoint. |
| Supports partial rollback. | Does not perform rollback. |
| Does not end the transaction. | Does not end the transaction. |

**Syntax:**

```sql
SAVEPOINT sp1;
```

```sql
RELEASE SAVEPOINT sp1;
```

## 6. Difference Between ROLLBACK and ROLLBACK TO SAVEPOINT

| ROLLBACK | ROLLBACK TO SAVEPOINT |
|---|---|
| Cancels the entire current transaction. | Cancels changes made after the specified savepoint. |
| Ends the current transaction. | Keeps the transaction active. |
| Removes all savepoints in the transaction. | Keeps the specified savepoint available. |
| Does not require a savepoint name. | Requires an existing savepoint name. |

**Syntax:**

Full rollback:

```sql
ROLLBACK;
```

Partial rollback:

```sql
ROLLBACK TO SAVEPOINT sp1;
```

## 7. Transaction Flow Using TCL Commands

The following example demonstrates how different TCL statements work together.

```sql
START TRANSACTION;

-- First set of DML operations.

SAVEPOINT sp1;

-- Second set of DML operations.

ROLLBACK TO SAVEPOINT sp1;

COMMIT;
```

**Execution flow:**

1. `START TRANSACTION` begins the transaction.
2. The first set of DML operations is executed.
3. `SAVEPOINT sp1` creates an intermediate point.
4. The second set of DML operations is executed.
5. `ROLLBACK TO SAVEPOINT sp1` cancels the second set of changes.
6. `COMMIT` saves the remaining transaction changes.

This example demonstrates partial rollback followed by committing the remaining changes.

## 8. Important MySQL Transaction Notes

- MySQL uses InnoDB as its default storage engine in standard configurations.
- InnoDB supports transactions.
- Autocommit is enabled by default in MySQL.
- When autocommit is enabled and no explicit transaction is active, successful statements are generally committed automatically.
- `START TRANSACTION` and `BEGIN` can both start a transaction.
- `COMMIT` saves the current transaction changes.
- Full `ROLLBACK` cancels uncommitted transaction changes.
- `SAVEPOINT` allows partial rollback.
- `ROLLBACK TO SAVEPOINT` does not end the transaction.
- `RELEASE SAVEPOINT` removes a savepoint without affecting transaction changes.
- Many DDL statements cause implicit commits, so ordinary transaction rollback cannot generally undo them.
- Transaction behavior depends on the storage engine used by the affected tables.

## 9. Common Mistakes

**Mistake 1: Assuming COMMIT and ROLLBACK perform the same operation**

`COMMIT` saves changes, whereas `ROLLBACK` cancels uncommitted changes.

**Mistake 2: Assuming SAVEPOINT saves data permanently**

A savepoint only creates an intermediate point inside a transaction. It does not permanently save data.

**Mistake 3: Assuming ROLLBACK TO SAVEPOINT ends the transaction**

It performs a partial rollback and keeps the transaction active.

**Mistake 4: Assuming RELEASE SAVEPOINT cancels changes**

It only removes the specified savepoint.

**Mistake 5: Assuming ROLLBACK can undo committed changes**

A normal rollback cannot undo changes that have already been committed.

**Mistake 6: Assuming all SQL statements can be rolled back**

Many DDL statements cause implicit commits in MySQL. Their effects generally cannot be undone using ordinary transaction rollback.

## 10. Interview Questions and Answers

**Q1. What is TCL?**

TCL stands for Transaction Control Language. It is used to manage database transactions.

**Q2. Name the important TCL statements in MySQL.**

`START TRANSACTION`, `BEGIN`, `COMMIT`, `ROLLBACK`, `SAVEPOINT`, `ROLLBACK TO SAVEPOINT`, and `RELEASE SAVEPOINT`.

**Q3. What is the difference between COMMIT and ROLLBACK?**

`COMMIT` permanently saves transaction changes, whereas `ROLLBACK` cancels uncommitted changes.

**Q4. What is the difference between START TRANSACTION and BEGIN?**

Both can be used to begin a transaction in MySQL.

**Q5. What is a SAVEPOINT?**

A savepoint is an intermediate point inside a transaction that allows partial rollback.

**Q6. What is the difference between ROLLBACK and ROLLBACK TO SAVEPOINT?**

Full `ROLLBACK` cancels the entire current transaction, whereas `ROLLBACK TO SAVEPOINT` cancels only changes made after the specified savepoint.

**Q7. What is RELEASE SAVEPOINT?**

It removes a specified savepoint without committing or rolling back the transaction.

**Q8. What is the default autocommit setting in MySQL?**

Autocommit is enabled by default.

**Q9. Can we roll back a committed transaction?**

No. An ordinary `ROLLBACK` cannot undo a transaction that has already been committed.

**Q10. Which MySQL storage engine supports transactions?**

InnoDB supports transactions.

**Q11. Can we roll back DDL statements in MySQL?**

Many DDL statements cause implicit commits, so ordinary rollback generally cannot undo their effects.

**Q12. Does ROLLBACK TO SAVEPOINT end a transaction?**

No. The transaction remains active after a partial rollback.
