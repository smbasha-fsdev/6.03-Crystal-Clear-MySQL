# COMMIT Command in MySQL

## 1. Introduction

The `COMMIT` command is used to permanently save the changes made during the current transaction.

When we execute DML statements such as `INSERT`, `UPDATE`, or `DELETE` inside a transaction, the changes can be saved using `COMMIT`.

After a successful commit, the transaction is completed and its changes cannot be undone using an ordinary `ROLLBACK` of that transaction.

## 2. Purpose of COMMIT

The main purposes of the `COMMIT` command are:

- To save transaction changes permanently.
- To complete the current transaction.
- To make committed changes visible to other transactions according to the transaction isolation rules.
- To ensure that successful database operations are saved.

## 3. Basic Syntax

```sql
COMMIT;
```

The `COMMIT` statement saves the changes made during the current transaction.

## 4. How COMMIT Works

Consider the following general transaction structure:

```sql
START TRANSACTION;

-- Execute DML statements.

COMMIT;
```

**Explanation:**

1. `START TRANSACTION` begins a transaction.
2. DML statements perform database modifications.
3. `COMMIT` saves the changes.
4. The current transaction ends.

The comments represent places where appropriate DML statements can be executed.

## 5. Example Using the Existing EMP Table

The following example demonstrates transaction completion using the existing `EMP` table.

```sql
START TRANSACTION;

SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE EMP_ID = 1;

COMMIT;
```

**Explanation:**

- `START TRANSACTION` begins the transaction.
- `SELECT` retrieves the specified employee's details.
- `COMMIT` successfully ends the transaction.

This example only retrieves data. It does not modify the `EMP` table.

## 6. COMMIT After DML Operations

The following example shows the general structure of saving DML changes.

```sql
START TRANSACTION;

-- INSERT statement
-- UPDATE statement
-- DELETE statement

COMMIT;
```

When the required DML statements execute successfully, `COMMIT` saves their changes.

**Important:** Use actual DML statements only when you intend to modify the data. Do not execute sample modifications on the established practice tables without understanding their effects.

## 7. What Happens After COMMIT?

After a successful `COMMIT`:

- The current transaction is completed.
- Its changes are saved.
- The transaction's locks are released as applicable.
- Other transactions can see the committed changes according to their isolation level.
- An ordinary `ROLLBACK` cannot undo the completed transaction.

If we need to make further changes, we can start another transaction.

## 8. COMMIT and ROLLBACK Comparison

| COMMIT | ROLLBACK |
|---|---|
| Saves transaction changes. | Cancels uncommitted transaction changes. |
| Completes the current transaction. | Can cancel the whole current transaction. |
| Makes changes permanent. | Restores the transactional changes to their previous state. |
| Used when operations should be saved. | Used when operations should be cancelled. |

## 9. Important Points to Remember

- `COMMIT` is commonly classified under TCL.
- It saves changes made during the current transaction.
- It is commonly used after DML operations.
- It completes the current transaction.
- A committed transaction cannot be undone using an ordinary `ROLLBACK`.
- InnoDB supports transactional commits.
- Autocommit mode is enabled by default in MySQL, so individual statements outside an explicit transaction are generally committed automatically when successful.
- Many DDL statements cause implicit commits.

## 10. Common Mistakes

**Mistake 1: Assuming COMMIT can undo changes**

`COMMIT` saves changes. It does not cancel them.

Use `ROLLBACK` to cancel uncommitted transaction changes.

**Mistake 2: Trying to roll back after COMMIT**

Once a transaction has been committed, an ordinary `ROLLBACK` cannot undo its changes.

**Mistake 3: Forgetting autocommit mode**

MySQL enables autocommit by default.

Therefore, a successful DML statement executed outside an explicit transaction is generally committed automatically.

## 11. Interview Questions and Answers

**Q1. What is the COMMIT command?**

`COMMIT` is a TCL command used to permanently save changes made during the current transaction.

**Q2. What happens after COMMIT?**

The transaction is completed and its changes are saved.

**Q3. Can we roll back a transaction after COMMIT?**

No. An ordinary `ROLLBACK` cannot undo an already committed transaction.

**Q4. Which commands are commonly followed by COMMIT?**

DML commands such as `INSERT`, `UPDATE`, and `DELETE` when executed inside an explicit transaction.

**Q5. What is the difference between COMMIT and ROLLBACK?**

`COMMIT` saves transaction changes, whereas `ROLLBACK` cancels uncommitted changes.

**Q6. Is autocommit enabled by default in MySQL?**

Yes. MySQL enables autocommit by default.

**Q7. Does COMMIT modify table records by itself?**

No. It saves changes made by statements in the transaction. If no data-changing statement was executed, there may be no data modifications to save.

**Q8. Can COMMIT be used with InnoDB tables?**

Yes. InnoDB supports transactions and the `COMMIT` command.
