# SAVEPOINT Command in MySQL

## 1. Introduction

A `SAVEPOINT` is used to create an intermediate point inside an active transaction.

It allows us to roll back only a specific portion of a transaction instead of cancelling the entire transaction.

For example, if a transaction contains multiple operations and we want to cancel only the operations performed after a particular point, we can use `SAVEPOINT` with `ROLLBACK TO SAVEPOINT`.

## 2. Purpose of SAVEPOINT

The main purposes of SAVEPOINT are:

- To create intermediate points inside a transaction.
- To perform partial rollback.
- To preserve changes made before a savepoint.
- To cancel unwanted changes made after a savepoint.
- To provide better control over transaction operations.

## 3. SAVEPOINT Syntax

```sql
SAVEPOINT savepoint_name;
```

**Explanation:**

- `SAVEPOINT` is the keyword used to create an intermediate point.
- `savepoint_name` is the name assigned to that point.

A savepoint can be created only while a transaction is active.

## 4. ROLLBACK TO SAVEPOINT Syntax

```sql
ROLLBACK TO SAVEPOINT savepoint_name;
```

This statement cancels changes made after the specified savepoint while preserving changes made before it.

The transaction remains active after this operation.

## 5. RELEASE SAVEPOINT Syntax

```sql
RELEASE SAVEPOINT savepoint_name;
```

This statement removes the specified savepoint.

It does not roll back or commit the transaction.

## 6. How SAVEPOINT Works

Consider the following transaction structure:

```sql
START TRANSACTION;

-- First set of DML operations.

SAVEPOINT sp1;

-- Second set of DML operations.

SAVEPOINT sp2;

-- Third set of DML operations.

ROLLBACK TO SAVEPOINT sp2;

COMMIT;
```

**Explanation:**

1. `START TRANSACTION` begins a transaction.
2. The first set of DML operations is executed.
3. `SAVEPOINT sp1` creates the first intermediate point.
4. The second set of DML operations is executed.
5. `SAVEPOINT sp2` creates another intermediate point.
6. The third set of DML operations is executed.
7. `ROLLBACK TO SAVEPOINT sp2` cancels changes made after `sp2`.
8. `COMMIT` saves the remaining transaction changes.

The operations performed before `sp2` remain part of the transaction.

## 7. Example of Partial Rollback

The following example demonstrates the transaction flow using the existing `EMP` table.

```sql
START TRANSACTION;

SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE EMP_ID = 1;

SAVEPOINT sp1;

SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE EMP_ID = 2;

ROLLBACK TO SAVEPOINT sp1;

COMMIT;
```

**Explanation:**

- The transaction begins.
- The first SELECT retrieves employee details.
- `sp1` creates a savepoint.
- The second SELECT retrieves another employee's details.
- The transaction rolls back to `sp1`.
- The transaction is committed.

**Important:** This example demonstrates the syntax and transaction flow only. Both SELECT statements are read-only, so there are no data modifications to undo.

## 8. Multiple SAVEPOINTS in a Transaction

We can create multiple savepoints inside a single transaction.

```sql
START TRANSACTION;

-- First set of DML operations.

SAVEPOINT sp1;

-- Second set of DML operations.

SAVEPOINT sp2;

-- Third set of DML operations.

SAVEPOINT sp3;

ROLLBACK TO SAVEPOINT sp2;

COMMIT;
```

**Explanation:**

- `sp1`, `sp2`, and `sp3` are intermediate points in the same transaction.
- Rolling back to `sp2` cancels changes made after `sp2`.
- Changes made before `sp2` remain.
- The transaction can then be committed or rolled back completely.

## 9. Releasing a SAVEPOINT

We can remove a savepoint when it is no longer required.

**Syntax:**

```sql
RELEASE SAVEPOINT savepoint_name;
```

**Example:**

```sql
START TRANSACTION;

SAVEPOINT sp1;

RELEASE SAVEPOINT sp1;

COMMIT;
```

**Explanation:**

1. A transaction begins.
2. `sp1` is created.
3. `RELEASE SAVEPOINT sp1` removes the savepoint.
4. `COMMIT` completes the transaction.

Releasing a savepoint does not undo any transaction changes.

## 10. Important MySQL Notes

- A savepoint can be created only inside an active transaction.
- Multiple savepoints can exist within one transaction.
- Savepoint names are case-insensitive in MySQL.
- Creating another savepoint with the same name replaces the existing savepoint with that name.
- `ROLLBACK TO SAVEPOINT` does not end the transaction.
- `RELEASE SAVEPOINT` removes a savepoint without committing or rolling back the transaction.
- A full `COMMIT` or `ROLLBACK` removes all savepoints in the transaction.
- A savepoint is not a separately committed transaction.
- Savepoints are supported by transactional storage engines such as InnoDB.

## 11. Difference Between SAVEPOINT and ROLLBACK

| SAVEPOINT | ROLLBACK |
|---|---|
| Creates an intermediate point in a transaction. | Cancels uncommitted transaction changes. |
| Does not cancel any changes when created. | Cancels changes when executed. |
| Allows partial rollback when used with `ROLLBACK TO SAVEPOINT`. | A full rollback cancels the entire current transaction. |
| Does not end the transaction. | A full rollback ends the transaction. |

## 12. Common Mistakes

**Mistake 1: Creating a SAVEPOINT without starting a transaction**

A savepoint must be created inside an active transaction.

**Mistake 2: Assuming SAVEPOINT automatically saves data**

A savepoint does not permanently save changes. It only marks an intermediate point inside the transaction.

**Mistake 3: Assuming ROLLBACK TO SAVEPOINT ends the transaction**

It does not end the transaction. We can continue executing statements and later use `COMMIT` or full `ROLLBACK`.

**Mistake 4: Assuming RELEASE SAVEPOINT rolls back changes**

`RELEASE SAVEPOINT` only removes the savepoint. It does not cancel transaction changes.

## 13. Interview Questions and Answers

**Q1. What is a SAVEPOINT in MySQL?**

A SAVEPOINT is an intermediate point created inside an active transaction to support partial rollback.

**Q2. Why do we use SAVEPOINT?**

We use it to cancel selected transaction changes without cancelling the entire transaction.

**Q3. Which command is used to roll back to a savepoint?**

```sql
ROLLBACK TO SAVEPOINT savepoint_name;
```

**Q4. Can we create multiple savepoints in one transaction?**

Yes. We can create multiple savepoints with different names.

**Q5. Does ROLLBACK TO SAVEPOINT end the transaction?**

No. The transaction remains active.

**Q6. What is RELEASE SAVEPOINT?**

It removes a specified savepoint without committing or rolling back the transaction.

**Q7. What happens if we create a savepoint with an existing savepoint name?**

The existing savepoint with that name is replaced by the new savepoint.

**Q8. Are savepoints permanent?**

No. Savepoints exist only during the active transaction and are removed when the transaction ends.
