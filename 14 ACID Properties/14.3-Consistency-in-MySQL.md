# 14.3 Consistency in MySQL

## 1. What Is Consistency?

**Consistency** is the second property of ACID.

Consistency means that a transaction must preserve the database's defined rules and constraints.

A database should move from one valid state to another valid state after a successful transaction.

In simple words:

**Data must remain valid and follow the database rules before and after a transaction.**

A transaction should not leave the database in a state that violates its defined constraints.

## 2. Why Is Consistency Required?

Consider a banking application.

Suppose a customer transfers ₹1,000 from Account A to Account B.

The application may have rules such as:

- An account balance must not be negative.
- The transfer amount must be greater than zero.
- Both accounts must exist.
- The amount deducted from one account must equal the amount added to the other account.

These rules help maintain correct financial information.

If a transaction violates the applicable rules, it should not be accepted.

Consistency helps ensure that database constraints and business rules are preserved.

## 3. Understanding Database Consistency

A database contains different types of rules that define valid data.

Examples include:

1. Primary key rules.
2. Foreign key rules.
3. NOT NULL constraints.
4. UNIQUE constraints.
5. CHECK constraints.
6. Data type restrictions.
7. Application-level business rules.

These rules help prevent invalid data from being stored.

### Example: Primary Key

A primary key uniquely identifies each row in a table.

The same primary key value cannot be inserted into another row.

### Example: NOT NULL

A NOT NULL constraint prevents a column from storing NULL values.

### Example: UNIQUE

A UNIQUE constraint prevents duplicate values in the constrained column or column combination.

### Example: Foreign Key

A foreign key maintains referential integrity between related tables.

### Example: CHECK

A CHECK constraint validates whether inserted or updated values satisfy a specified condition.

## 4. How Does MySQL Maintain Consistency?

MySQL helps maintain consistency through several mechanisms.

### 4.1 Constraints

Constraints define rules that restrict the values stored in a table.

Common constraints include:

- PRIMARY KEY
- FOREIGN KEY
- NOT NULL
- UNIQUE
- CHECK

### 4.2 Data Types

Data types define what kind of values a column can store.

Examples:

- INT
- VARCHAR
- DATE
- DECIMAL

Using appropriate data types helps prevent invalid values and unintended conversions.

### 4.3 Transactions

Transactions group related operations into a single logical unit.

A transaction can be committed when its operations complete successfully and the required rules are satisfied.

### 4.4 Application-Level Validation

Some business rules cannot be expressed completely through database constraints.

Applications may need to validate conditions before executing database operations.

For example:

- A withdrawal amount must be positive.
- A customer must have sufficient balance.
- A discount must not exceed the permitted limit.

**Important:** ACID Consistency does not mean MySQL automatically understands every business rule. Database constraints and correctly implemented application logic work together to maintain valid data.

## 5. Understanding Consistency with MySQL Examples

The following examples demonstrate how constraints help maintain valid data.

They use the established `EMP` and `DEPT` tables.

### 5.1 Primary Key Consistency

The `EMP` table uses `EMP_ID` as its primary key.

Each employee must have a unique employee ID.

For example, this query displays the primary key column:

```sql
DESC EMP;
```

If an INSERT or UPDATE operation attempts to create a duplicate primary key value, MySQL rejects the operation.

### 5.2 Foreign Key Consistency

The `EMP` table contains `DEPT_ID`, which references `DEPT.DEPT_ID`.

This relationship ensures that an employee's department reference points to an existing department, subject to the foreign key rules.

To inspect the table definition:

```sql
SHOW CREATE TABLE EMP;
```

This helps us examine the table's constraints, including its foreign key definition.

### 5.3 NOT NULL Consistency

If a column is defined with a NOT NULL constraint, MySQL does not allow it to store NULL.

To inspect column definitions:

```sql
DESC EMP;
```

The `Null` column in the output indicates whether a column permits NULL values.

### 5.4 UNIQUE Consistency

A UNIQUE constraint prevents duplicate values in the constrained column or combination of columns.

If a new value violates a UNIQUE constraint, MySQL rejects the operation.

### 5.5 CHECK Consistency

A CHECK constraint verifies that a specified condition is satisfied when data is inserted or updated.

For example, a database rule might require a numeric value to be greater than zero.

MySQL enforces supported CHECK constraints in modern MySQL versions, including MySQL 8.0.16 and later.

## 6. Understanding Consistency with a Banking Example

Suppose Account A contains ₹5,000 and Account B contains ₹3,000.

A customer wants to transfer ₹1,000 from Account A to Account B.

Before the transfer:

| Account | Balance |
|---|---:|
| Account A | ₹5,000 |
| Account B | ₹3,000 |
| Total | ₹8,000 |

After a successful transfer:

| Account | Balance |
|---|---:|
| Account A | ₹4,000 |
| Account B | ₹4,000 |
| Total | ₹8,000 |

The total amount remains ₹8,000.

The transaction preserves the applicable banking rules.

Now imagine that the application attempts to withdraw ₹6,000 from Account A.

If the application has a rule that balances cannot become negative, the operation must be rejected.

The database constraints and application logic must work together to enforce these rules.

## 7. Consistency vs Atomicity

Consistency and Atomicity are related, but they have different purposes.

| Atomicity | Consistency |
|---|---|
| Ensures transaction changes are handled as an all-or-nothing unit. | Ensures database rules remain satisfied. |
| Focuses on complete or cancelled transactions. | Focuses on valid database states. |
| Commonly associated with COMMIT and ROLLBACK. | Associated with constraints, data types, and validation rules. |
| Example: Both parts of a transfer must be handled together. | Example: The transfer must not violate the account balance rules. |

**Remember:**

- Atomicity: All or Nothing.
- Consistency: Valid Data and Rules.

## 8. Important Points About Consistency in MySQL

1. Consistency is the second ACID property.
2. It ensures that transactions preserve database rules.
3. Primary keys prevent duplicate primary key values.
4. Foreign keys maintain referential integrity.
5. NOT NULL prevents NULL values in constrained columns.
6. UNIQUE prevents duplicate values within its defined scope.
7. CHECK validates specified conditions.
8. Data types help control the kind of values stored.
9. Application-level validation is required for business rules that are not fully enforced by database constraints.
10. MySQL does not automatically guarantee that every application business rule is correct.

## 9. Common Mistakes and Misunderstandings

### Mistake 1: Thinking Consistency means every column must contain a value

No. A column can allow NULL values when its definition permits them.

Consistency means following the defined rules, not forcing every column to be non-NULL.

### Mistake 2: Thinking Foreign Keys prevent every possible invalid relationship

Foreign keys enforce the relationship defined between the referenced columns. They do not automatically enforce every business rule involving those tables.

### Mistake 3: Thinking ACID Consistency is the same as data consistency in every context

ACID Consistency specifically concerns preserving database-defined rules across transactions.

### Mistake 4: Thinking MySQL automatically validates all business rules

MySQL enforces database constraints, but additional business rules may need application-level validation or database programming logic.

### Mistake 5: Thinking a transaction is consistent simply because it completed successfully

A transaction can execute successfully while still producing logically incorrect results if the application has not correctly implemented the required business rules.

## 10. Interview Questions and Answers

**Q1. What is Consistency in ACID properties?**

Consistency ensures that a successful transaction preserves the database's defined rules and constraints.

**Q2. Which is the second ACID property?**

Consistency.

**Q3. What is the main purpose of Consistency?**

Its purpose is to maintain valid database states before and after transactions.

**Q4. Which MySQL features help maintain Consistency?**

Constraints, data types, transactions, and application-level validation.

**Q5. What is referential integrity?**

Referential integrity ensures that relationships between related tables remain valid. Foreign keys help enforce it.

**Q6. What is the difference between Atomicity and Consistency?**

Atomicity ensures that transaction changes are handled as an all-or-nothing unit. Consistency ensures that database rules remain satisfied.

**Q7. Does MySQL automatically enforce all business rules?**

No. MySQL enforces defined database constraints, while additional business rules may require application-level validation.

**Q8. What is the role of a CHECK constraint?**

A CHECK constraint validates whether a value satisfies a specified condition.

**Q9. Can a transaction complete successfully but still produce logically incorrect data?**

Yes. If the application does not correctly implement the required business rules, a transaction can succeed while producing an incorrect result.

**Q10. Give a real-world example of Consistency.**

In a banking application, a transfer must follow rules such as valid accounts, positive transfer amounts, and permitted account balances.
