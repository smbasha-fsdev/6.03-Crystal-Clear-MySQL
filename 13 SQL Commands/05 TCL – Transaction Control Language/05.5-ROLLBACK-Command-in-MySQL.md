# ROLLBACK Command in MySQL

## 1. Introduction

The `ROLLBACK` command is used to cancel changes made during the current transaction that have not been committed.

It helps restore the database to its state before the transaction began, or to a specified savepoint when using `ROLLBACK TO SAVEPOINT`.

For example, if we execute an `UPDATE` statement inside a transaction but later decide not to save the change, we can use `ROLLBACK`.

## 2. Purpose of ROLLBACK

The main purposes of the `ROLLBACK` command are:

- To cancel uncommitted transaction changes.
- To recover from mistakes made during a transaction.
- To prevent unwanted data modifications from being saved.
- To maintain database consistency.
- To cancel all or part of a transaction.

## 3. Basic Syntax

```sql id="x1a7c9"
ROLLBACK;
```

This cancels the changes made during the current transaction that have not been committed.

## 4. How ROLLBACK Works

Consider the following general transaction structure:

```sql id="m2k5v8"
START TRANSACTION;

-- Execute DML statements.

ROLLBACK;
```

**Explanation:**

1. `START TRANSACTION` begins a transaction.
2. DML statements perform database modifications.
3. `ROLLBACK` cancels the uncommitted changes.
4. The current transaction ends.

The comments represent places where appropriate DML statements can be executed.

## 5. Example Using the Existing EMP Table

The following example demonstrates a transaction using the existing `EMP` table.

```sql id="c7n3q4"
START TRANSACTION;

SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE EMP_ID = 1;

ROLLBACK;
```

**Explanation:**

- `START TRANSACTION` begins the transaction.
- `SELECT` retrieves the specified employee's details.
- `ROLLBACK` ends the transaction.

Since this example only retrieves data, there are no data modifications to undo.

## 6. ROLLBACK After DML Operations

The following example shows the general structure of cancelling DML changes.

```sql id="b9v2k6"
START TRANSACTION;

-- INSERT statement
-- UPDATE statement
-- DELETE statement

ROLLBACK;
```

If the DML statements modify transactional tables such as InnoDB tables, `ROLLBACK` cancels their uncommitted changes.

The original data is restored to its state before the transaction began.

## 7. ROLLBACK to a SAVEPOINT

MySQL also supports partial rollback using savepoints.

A savepoint is an intermediate point created within a transaction.

**Example:**

```sql id="k5d8p1"
START TRANSACTION;

-- First set of DML operations.

SAVEPOINT sp1;

-- Additional DML operations.

ROLLBACK TO SAVEPOINT sp1;

COMMIT;
```

**Explanation:**

1. `START TRANSACTION` begins the transaction.
2. The first set of DML operations is executed.
3. `SAVEPOINT sp1` creates an intermediate point.
4. Additional DML operations are executed.
5. `ROLLBACK TO SAVEPOINT sp1` cancels changes made after that savepoint.
6. `COMMIT` saves the remaining transaction changes.

The transaction remains active after `ROLLBACK TO SAVEPOINT`.

## 8. What Happens After ROLLBACK?

After a full `ROLLBACK`:

- The current transaction ends.
- Uncommitted changes made during that transaction are cancelled.
- The database returns to its state before the transaction began.
- Transaction locks are released as applicable.
- A new transaction can be started.

After `ROLLBACK TO SAVEPOINT`:

- Changes made after the specified savepoint are cancelled.
- Changes made before that savepoint remain part of the transaction.
- The transaction remains active.

## 9. Difference Between COMMIT and ROLLBACK

| COMMIT | ROLLBACK |
|---|---|
| Saves transaction changes. | Cancels uncommitted transaction changes. |
| Completes the current transaction. | Completes the current transaction when used without a savepoint. |
| Makes changes permanent. | Restores the previous transactional state. |
| Used when changes should be saved. | Used when changes should be cancelled. |

## 10. Important MySQL Notes

- `ROLLBACK` works with transactional storage engines such as InnoDB.
- Changes made to nontransactional tables cannot be undone by transaction rollback.
- A normal `ROLLBACK` cannot undo a transaction that has already been committed.
- Many MySQL DDL statements cause implicit commits.
- `ROLLBACK TO SAVEPOINT` performs a partial rollback without ending the transaction.
- When autocommit is enabled and no explicit transaction is active, a successful statement is generally committed automatically.

## 11. Common Mistakes

**Mistake 1: Using ROLLBACK after COMMIT**

Incorrect expectation:

```sql id="q4w8e2"
START TRANSACTION;

-- Execute DML statements.

COMMIT;

ROLLBACK;
```

The `ROLLBACK` cannot undo the changes already committed.

**Mistake 2: Assuming ROLLBACK undoes every SQL statement**

A normal rollback cannot undo ordinary DDL statements that have caused implicit commits.

**Mistake 3: Confusing full rollback with savepoint rollback**

`ROLLBACK` cancels the whole current transaction.

`ROLLBACK TO SAVEPOINT` cancels only the changes made after the specified savepoint.

## 12. Interview Questions and Answers

**Q1. What is the ROLLBACK command?**

`ROLLBACK` is a TCL command used to cancel uncommitted changes made during a transaction.

**Q2. What happens after ROLLBACK?**

The current transaction ends, and its uncommitted changes are cancelled.

**Q3. Can ROLLBACK undo committed changes?**

No. An ordinary rollback cannot undo changes after they have been committed.

**Q4. Which storage engine supports ROLLBACK in MySQL?**

InnoDB supports transactional rollback.

**Q5. What is the difference between ROLLBACK and ROLLBACK TO SAVEPOINT?**

`ROLLBACK` cancels the entire current transaction, whereas `ROLLBACK TO SAVEPOINT` cancels only the changes made after the specified savepoint.

**Q6. Does ROLLBACK end a transaction?**

A full `ROLLBACK` ends the current transaction. `ROLLBACK TO SAVEPOINT` does not end it.

**Q7. Can DDL statements be undone using ROLLBACK?**

Generally, no. Many MySQL DDL statements cause implicit commits.

**Q8. What is the purpose of ROLLBACK?**

It helps cancel unwanted uncommitted changes and maintain database consistency.
