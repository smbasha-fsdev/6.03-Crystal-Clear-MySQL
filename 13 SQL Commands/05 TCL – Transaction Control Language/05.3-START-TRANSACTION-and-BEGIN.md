# START TRANSACTION and BEGIN in MySQL

## 1. Introduction

In MySQL, `START TRANSACTION` and `BEGIN` are used to explicitly start a transaction.

A transaction is a logical unit of work containing one or more SQL statements.

After starting a transaction, we can execute SQL statements and decide whether to save or cancel the changes using:

- `COMMIT` – Saves the transaction changes.
- `ROLLBACK` – Cancels uncommitted transaction changes.

Both `START TRANSACTION` and `BEGIN` can be used to begin a transaction in MySQL.

## 2. START TRANSACTION Statement

The `START TRANSACTION` statement explicitly begins a new transaction.

**Syntax:**

```sql
START TRANSACTION;
```

**Example:**

```sql
START TRANSACTION;

SELECT EMP_ID, F_NAME, SALARY
FROM EMP;

COMMIT;
```

**Explanation:**

1. `START TRANSACTION` begins a transaction.
2. `SELECT` retrieves employee information.
3. `COMMIT` successfully ends the transaction.

This example retrieves data without modifying the `EMP` table.

## 3. BEGIN Statement

The `BEGIN` statement can also be used to start a transaction in MySQL.

**Syntax:**

```sql
BEGIN;
```

**Example:**

```sql
BEGIN;

SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP;

COMMIT;
```

**Explanation:**

1. `BEGIN` starts a transaction.
2. `SELECT` retrieves employee information.
3. `COMMIT` ends the transaction.

## 4. Difference Between START TRANSACTION and BEGIN

In MySQL, both statements can be used to begin a transaction.

| START TRANSACTION | BEGIN |
|---|---|
| Explicitly starts a transaction. | Also starts a transaction. |
| More descriptive and commonly used in transaction examples. | Shorter alternative. |
| Supports transaction characteristics such as `WITH CONSISTENT SNAPSHOT` and access modes. | Does not provide the same transaction-characteristic syntax. |
| Used in ordinary SQL transaction control. | Also used in ordinary SQL transaction control. |

**Important:** MySQL also supports `BEGIN ... END` as a compound statement block in stored programs. That is different from using `BEGIN` by itself to start a transaction.

## 5. Starting a Transaction and Rolling It Back

A transaction can be started and then cancelled using `ROLLBACK`.

**Example:**

```sql
START TRANSACTION;

SELECT EMP_ID, F_NAME
FROM EMP;

ROLLBACK;
```

**Explanation:**

- `START TRANSACTION` begins the transaction.
- `SELECT` retrieves data.
- `ROLLBACK` ends the transaction.

Since this example contains only a read operation, there are no data modifications to undo.

## 6. Starting a Transaction with DML Operations

The following is a general structure for executing DML statements inside a transaction.

```sql
START TRANSACTION;

-- Execute INSERT, UPDATE, or DELETE statements.

COMMIT;
```

If the changes should not be saved, use:

```sql
START TRANSACTION;

-- Execute INSERT, UPDATE, or DELETE statements.

ROLLBACK;
```

These examples show the transaction structure without introducing artificial records or modifying the established practice tables.

For transactional behavior, the table must use a transactional storage engine such as InnoDB.

## 7. Important Points to Remember

- `START TRANSACTION` explicitly begins a transaction.
- `BEGIN` can also start a transaction in MySQL.
- Both are used to begin a transaction.
- `COMMIT` saves the transaction changes.
- `ROLLBACK` cancels uncommitted changes.
- Starting a transaction does not automatically modify table records.
- Transaction behavior depends on the storage engine and SQL statements.
- `BEGIN ... END` in stored programs is a compound statement block and should not be confused with transaction control.

## 8. Interview Questions and Answers

**Q1. What is START TRANSACTION?**

`START TRANSACTION` is a MySQL statement used to explicitly begin a new transaction.

**Q2. What is BEGIN in MySQL?**

`BEGIN` can be used to start a transaction.

**Q3. Are START TRANSACTION and BEGIN the same?**

Both can start a transaction in MySQL, although their supported syntax differs when specifying transaction characteristics.

**Q4. Which command is used to save transaction changes?**

`COMMIT`.

**Q5. Which command is used to cancel uncommitted transaction changes?**

`ROLLBACK`.

**Q6. Can we execute SELECT inside a transaction?**

Yes. We can execute `SELECT` statements inside a transaction.

**Q7. Does START TRANSACTION modify records?**

No. It only begins a transaction. Records are modified only when appropriate data-changing statements are executed.

**Q8. What is the difference between BEGIN and BEGIN ... END?**

`BEGIN` by itself can start a transaction. `BEGIN ... END` defines a compound statement block in stored programs.
