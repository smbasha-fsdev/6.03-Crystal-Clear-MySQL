# 14.2 Atomicity in MySQL

## 1. What Is Atomicity?

**Atomicity** is the first property of ACID.

Atomicity means that all operations in a transaction are treated as one logical unit of work.

A transaction must be completed entirely or its uncommitted changes must be cancelled.

This is commonly explained as:

**All or Nothing.**

- If all required operations succeed, the transaction can be committed.
- If an operation fails, the transaction can be rolled back so that its uncommitted changes are not saved.

Atomicity prevents a transaction from leaving behind only partially completed changes.

## 2. Why Is Atomicity Required?

Consider a banking application where a customer transfers ₹1,000 from Account A to Account B.

Two operations are required:

1. Deduct ₹1,000 from Account A.
2. Add ₹1,000 to Account B.

Imagine the first operation succeeds, but the second operation fails.

Without atomic transaction handling, the sender's balance could decrease while the receiver's balance remains unchanged.

This would result in an incomplete transfer.

Atomicity ensures that the two operations are handled together as one transaction.

- If both operations succeed, commit the transaction.
- If either operation fails, roll back the transaction.

## 3. How Does Atomicity Work?

Atomicity is implemented through transaction management.

The two important transaction commands are:

- `COMMIT`
- `ROLLBACK`

### COMMIT

`COMMIT` completes the transaction and saves its changes.

### ROLLBACK

`ROLLBACK` cancels the uncommitted changes made by the transaction.

### General transaction flow

```text
START TRANSACTION
        |
        v
Execute Operation 1
        |
        v
Execute Operation 2
        |
        v
Did all required operations succeed?
        |
   +----+----+
   |         |
  YES        NO
   |         |
   v         v
 COMMIT    ROLLBACK
   |         |
   v         v
Save       Cancel
changes    uncommitted
           changes
```

## 4. Understanding Atomicity with a Banking Example

Suppose a banking application transfers ₹1,000 from Account A to Account B.

The transaction contains two operations:

**Operation 1:** Deduct ₹1,000 from Account A.

**Operation 2:** Add ₹1,000 to Account B.

### Scenario 1: Both operations succeed

1. The amount is deducted from Account A.
2. The amount is added to Account B.
3. The transaction is committed.

Result: Both changes are saved.

### Scenario 2: First operation succeeds, second operation fails

1. The amount is deducted from Account A.
2. Adding the amount to Account B fails.
3. The transaction is rolled back.

Result: The uncommitted deduction is cancelled.

### Scenario 3: First operation fails

1. The deduction from Account A fails.
2. The transaction is not completed.
3. The application cancels the transaction.

Result: No partial transfer is committed.

## 5. How Does MySQL Support Atomicity?

MySQL supports transactional atomicity through transactional storage engines such as **InnoDB**.

InnoDB uses transaction-management and recovery mechanisms to help ensure that a transaction is handled as a unit.

Important mechanisms include:

### 5.1 Undo Logs

Undo logs store information that allows InnoDB to reverse changes made by a transaction.

They are important for:

- Rolling back transactions.
- Supporting consistent reads.
- Recovering from incomplete transactions.

### 5.2 Redo Logs

Redo logs record changes that InnoDB needs to preserve and reapply during recovery.

They help recover committed changes after a crash, according to the configured durability guarantees.

**Remember:**

- Undo logs help reverse changes.
- Redo logs help recover changes.

These mechanisms work together with InnoDB transaction processing.

## 6. Basic MySQL Transaction Syntax for Atomicity

The general syntax is:

```sql
START TRANSACTION;

-- Execute the first operation.

-- Execute the second operation.

COMMIT;
```

If an operation fails and the transaction should not continue:

```sql
ROLLBACK;
```

A complete transaction flow can be represented as:

```sql
START TRANSACTION;

-- Operation 1

-- Operation 2

-- If all required operations succeed:
COMMIT;

-- If an operation fails instead:
-- ROLLBACK;
```

The `COMMIT` and `ROLLBACK` alternatives are shown separately. They are not both executed as consecutive commands in the same successful transaction.

## 7. Important Conditions for Atomicity in MySQL

To obtain transactional atomicity, remember these conditions:

1. Use a transactional storage engine such as InnoDB.
2. Execute related operations within the same transaction.
3. Use `COMMIT` only when the required operations have succeeded.
4. Use `ROLLBACK` when the transaction must be cancelled.
5. Avoid committing between operations that must succeed together.
6. Remember that a transaction cannot ordinarily roll back changes already committed.
7. DDL statements can cause implicit commits, so do not mix them casually into a transaction that must be rolled back.

**Important:** Atomicity does not automatically reverse external actions such as sending an email, making an external payment request, or updating another independent system. Those actions need additional application-level handling.

## 8. Atomicity vs Consistency

These two ACID properties are related, but they have different purposes.

| Atomicity | Consistency |
|---|---|
| Ensures a transaction is handled as an all-or-nothing unit. | Ensures database rules and constraints remain satisfied. |
| Focuses on complete or cancelled transactional changes. | Focuses on valid database states before and after a transaction. |
| Uses transaction management mechanisms such as COMMIT and ROLLBACK. | Relies on constraints, data types, validation, and correct transaction logic. |

Example:

- Atomicity ensures that both parts of a transfer are handled together.
- Consistency ensures that the transfer does not violate applicable database rules.

## 9. Common Mistakes and Misunderstandings

### Mistake 1: Thinking Atomicity means every SQL statement is automatically a transaction

Not every SQL statement is automatically grouped with other statements into one transaction.

To group related operations, use an explicit transaction when required.

### Mistake 2: Thinking ROLLBACK can undo committed changes

Ordinary `ROLLBACK` cannot undo changes after they have been committed.

### Mistake 3: Thinking all MySQL storage engines support transactions

Transactional support depends on the storage engine. InnoDB supports transactions, while nontransactional engines do not provide the same rollback behavior.

### Mistake 4: Thinking Atomicity and Consistency mean the same thing

Atomicity concerns whether a transaction's changes are completed or cancelled as a unit.

Consistency concerns whether database rules remain satisfied.

### Mistake 5: Assuming every error automatically rolls back the entire transaction

Not every SQL error automatically rolls back the complete transaction. Application logic must handle errors and decide whether to issue `ROLLBACK`. Some errors may roll back only the failed statement, while certain errors can cause the transaction to be rolled back.

## 10. Important Points to Remember

1. Atomicity is the first property of ACID.
2. Atomicity means All or Nothing.
3. A transaction is treated as one logical unit of work.
4. All required operations should succeed before committing.
5. If the transaction must be cancelled, use `ROLLBACK`.
6. InnoDB supports transactional atomicity.
7. Undo logs help reverse changes.
8. Redo logs help recover changes.
9. `ROLLBACK` cannot ordinarily undo committed changes.
10. Related operations should be included in the same transaction when they must succeed or fail together.

## 11. Interview Questions and Answers

**Q1. What is Atomicity?**

Atomicity is an ACID property that ensures all operations in a transaction are treated as one logical unit. The transaction's changes are committed together or its uncommitted changes are rolled back.

**Q2. What is the simple meaning of Atomicity?**

Atomicity means All or Nothing.

**Q3. Which commands are commonly associated with Atomicity?**

`COMMIT` and `ROLLBACK`.

**Q4. How does MySQL support Atomicity?**

MySQL supports transactional atomicity through transactional storage engines such as InnoDB.

**Q5. What is the purpose of an Undo Log?**

An Undo Log stores information that helps InnoDB reverse transaction changes and support consistent reads.

**Q6. What is the purpose of a Redo Log?**

A Redo Log helps InnoDB recover changes during crash recovery.

**Q7. What happens if one operation in a transaction fails?**

If the transaction cannot safely continue, the application can issue `ROLLBACK` to cancel its uncommitted changes.

**Q8. Can ROLLBACK undo a committed transaction?**

No. Ordinary `ROLLBACK` cannot undo changes that have already been committed.

**Q9. Do all MySQL storage engines support Atomicity?**

No. Transactional atomicity depends on the storage engine. InnoDB supports transactions.

**Q10. What is the difference between Atomicity and Consistency?**

Atomicity ensures that a transaction's changes are handled as an all-or-nothing unit. Consistency ensures that database rules remain satisfied before and after the transaction.
