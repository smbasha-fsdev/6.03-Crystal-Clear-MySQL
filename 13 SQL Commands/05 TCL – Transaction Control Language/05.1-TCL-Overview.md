# TCL – Transaction Control Language

## 1. Introduction to TCL

TCL stands for **Transaction Control Language**.

It is a category of SQL commands used to manage transactions in a database.

A transaction is a logical unit of work that consists of one or more SQL statements executed as a single operation.

TCL commands help control whether changes made during a transaction should be permanently saved or cancelled.

## 2. What Is a Transaction?

A transaction is a group of database operations treated as one logical unit of work.

For example, consider transferring money from one bank account to another.

The transfer involves two operations:

1. Deducting money from the sender's account.
2. Adding the same money to the receiver's account.

Both operations should be completed successfully for the transfer to be considered successful.

If an error occurs before the transaction is committed, the changes can be rolled back.

This example explains why transaction management is important.

## 3. Purpose of TCL

The main purposes of TCL are:

- To manage database transactions.
- To save changes permanently using `COMMIT`.
- To cancel uncommitted changes using `ROLLBACK`.
- To create intermediate points using `SAVEPOINT`.
- To maintain data consistency during transaction processing.

## 4. Common TCL Commands

The commonly taught TCL commands are:

| Command | Purpose |
|---|---|
| `START TRANSACTION` | Begins a transaction explicitly. |
| `BEGIN` | Starts a transaction. |
| `COMMIT` | Permanently saves the changes made in the current transaction. |
| `ROLLBACK` | Cancels uncommitted changes in the current transaction. |
| `SAVEPOINT` | Creates a named point within a transaction. |
| `ROLLBACK TO SAVEPOINT` | Rolls back changes made after a specified savepoint. |
| `RELEASE SAVEPOINT` | Removes a savepoint from the current transaction. |

In MySQL, `BEGIN` and `START TRANSACTION` can both be used to begin a transaction.

## 5. COMMIT Command

The `COMMIT` command permanently saves the changes made during the current transaction.

**Basic syntax:**

```sql
COMMIT;
```

After a successful commit, the transaction's changes are saved and are no longer available for cancellation using an ordinary rollback of that transaction.

## 6. ROLLBACK Command

The `ROLLBACK` command cancels changes made during the current transaction that have not been committed.

**Basic syntax:**

```sql
ROLLBACK;
```

It returns the database to the state before the current transaction began, subject to the transaction's operations and database-engine behavior.

## 7. SAVEPOINT Command

The `SAVEPOINT` command creates a named point within a transaction.

It allows us to roll back part of a transaction instead of cancelling the entire transaction.

**Basic syntax:**

```sql
SAVEPOINT savepoint_name;
```

We can return to that point using:

```sql
ROLLBACK TO SAVEPOINT savepoint_name;
```

## 8. Important MySQL Transaction Note

Transaction behavior depends on the storage engine and the type of SQL statement.

For example:

- InnoDB supports transactions.
- Ordinary DML operations such as `INSERT`, `UPDATE`, and `DELETE` can participate in InnoDB transactions.
- MySQL DDL statements such as `CREATE`, `ALTER`, and `DROP` generally cause implicit commits.
- A normal `ROLLBACK` cannot be used to undo an ordinary DDL statement that has already caused an implicit commit.

For learning transaction fundamentals, use transactional tables such as InnoDB tables.

## 9. Important Points to Remember

- TCL stands for Transaction Control Language.
- TCL is used to manage database transactions.
- A transaction is a logical unit of work.
- `START TRANSACTION` begins a transaction.
- `BEGIN` can also begin a transaction in MySQL.
- `COMMIT` saves transaction changes.
- `ROLLBACK` cancels uncommitted transaction changes.
- `SAVEPOINT` creates an intermediate point within a transaction.
- `ROLLBACK TO SAVEPOINT` rolls back only part of a transaction.
- Transaction support depends on the storage engine.
- Ordinary MySQL DDL statements generally cause implicit commits.

## 10. Interview Questions and Answers

**Q1. What is TCL?**

TCL stands for Transaction Control Language. It is used to manage database transactions.

**Q2. What is a transaction?**

A transaction is a logical unit of work containing one or more database operations treated as a single operation.

**Q3. Which command is used to save transaction changes?**

The `COMMIT` command.

**Q4. Which command is used to cancel uncommitted transaction changes?**

The `ROLLBACK` command.

**Q5. What is the purpose of SAVEPOINT?**

It creates a named intermediate point within a transaction, allowing partial rollback.

**Q6. What is the difference between COMMIT and ROLLBACK?**

`COMMIT` saves the transaction changes, whereas `ROLLBACK` cancels uncommitted changes.

**Q7. What is the difference between BEGIN and START TRANSACTION in MySQL?**

Both can be used to begin a transaction explicitly.

**Q8. Does ROLLBACK undo every SQL statement?**

No. Its effect depends on the transaction, storage engine, and statements executed. Ordinary MySQL DDL statements generally cause implicit commits and cannot be undone using a normal rollback.

**Q9. Which MySQL storage engine supports transactions?**

InnoDB supports transactions.

**Q10. Why are transactions important?**

Transactions help maintain data consistency by allowing related database operations to be committed together or rolled back when necessary.
