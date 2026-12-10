# INSERT Statement in MySQL

## 1. Introduction to INSERT

`INSERT` is a DML statement in MySQL used to add new rows (records) to an existing table.

A table contains rows and columns. Each row represents a record, and each column stores a particular attribute.

The INSERT statement adds new records by supplying values for the columns.

For example, the established `EMP` table contains employee information such as:

- EMP_ID
- F_NAME
- L_NAME
- EMAIL
- PHONE_NUMBER
- HIRE_DATE
- JOB_ID
- SALARY
- COMMISSION_PCT
- MANAGER_ID
- DEPT_ID

INSERT can be used to add a new employee record to this table, provided all required values and constraints are satisfied.

**Important:** INSERT adds data to an existing table. It does not create the table itself.

## 2. Basic Syntax of INSERT

```sql
INSERT INTO table_name
(column1, column2, column3)
VALUES
(value1, value2, value3);
```

### Explanation

- `INSERT INTO` specifies that a new row must be inserted.
- `table_name` identifies the destination table.
- The column list specifies which columns receive values.
- `VALUES` introduces the values to insert.
- Each value corresponds to the column in the same position.

### Example Using the Established EMP Table

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, DEPT_ID, JOB_ID, SALARY)
VALUES
(value1, value2, value3, value4, value5, value6);
```

The values are placeholders, not actual EMP records. This example explains the syntax and must not be executed as written.

## 3. Why Should We Specify Column Names?

Specifying column names is generally the recommended way to write INSERT statements.

Consider:

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, SALARY)
VALUES
(value1, value2, value3, value4);
```

Here, MySQL inserts values into the specified columns.

The remaining columns are handled according to their default definitions, NULL allowance, generated-column rules, and other table restrictions.

### Advantages of Specifying Column Names

1. The statement is easier to understand.
2. The order of supplied values is clear.
3. Columns can be omitted when their definitions permit it.
4. The statement is less dependent on the table's physical column order.
5. It is easier to maintain when the table structure changes.

**Important:** The number of values must match the number of columns specified.

## 4. INSERT Without Specifying Column Names

MySQL also allows INSERT without an explicit column list.

### Syntax

```sql
INSERT INTO table_name
VALUES
(value1, value2, value3);
```

In this form, values must be supplied in the table's column order.

The number of values must match the number of columns that require values, subject to MySQL's rules for generated and defaulted columns.

### Important Points

1. The values follow the table's defined column order.
2. The supplied values must be compatible with the corresponding column definitions.
3. Omitting a required value causes an error.
4. This form is more sensitive to changes in the table structure.

**Recommendation:** Prefer specifying column names to make INSERT statements clearer and safer.

## 5. Inserting a Single Row

A single INSERT statement can insert one row into a table.

### Syntax

```sql
INSERT INTO table_name
(column1, column2, column3)
VALUES
(value1, value2, value3);
```

### Explanation

1. Identify the destination table.
2. Specify the columns that will receive values.
3. Supply the corresponding values.
4. Execute the statement.
5. MySQL checks data types, constraints, and other applicable rules.
6. If the operation succeeds, the row is inserted.

### Successful Execution

MySQL may display a message similar to:

```text
Query OK, 1 row affected
```

This indicates that one row was inserted successfully.

The exact message can vary depending on the statement and execution conditions.

## 6. Inserting Multiple Rows in One Statement

MySQL allows multiple rows to be inserted using one INSERT statement.

### Syntax

```sql
INSERT INTO table_name
(column1, column2, column3)
VALUES
(value1, value2, value3),
(value4, value5, value6),
(value7, value8, value9);
```

### Explanation

- The first group of values represents the first row.
- The second group represents the second row.
- The third group represents the third row.
- Commas separate the individual row-value groups.

### Important Points

1. Multiple rows can be inserted using one statement.
2. Every row must supply the appropriate number of values.
3. Corresponding values must be compatible with their column definitions.
4. Each row must satisfy the applicable constraints.
5. Multiple-row insertion can reduce the overhead of executing separate INSERT statements.

### Number of Rows Affected

If all three rows are inserted successfully, MySQL generally reports:

```text
Query OK, 3 rows affected
```

## 7. Inserting Values into Selected Columns

We do not always need to supply values for every column.

We can specify only the columns that need values.

### Syntax

```sql
INSERT INTO table_name
(column1, column2)
VALUES
(value1, value2);
```

MySQL handles omitted columns according to their definitions.

### What Happens to Omitted Columns?

An omitted column may receive:

1. Its declared DEFAULT value.
2. NULL, if NULL is permitted and no applicable default overrides it.
3. An automatically generated value, where applicable.
4. An error if a required value is missing and no valid default or automatic value is available.

### Important Example

The established EMP table contains several columns, including `COMMISSION_PCT` and `MANAGER_ID`.

If an INSERT statement omits these columns, MySQL does not automatically assume a particular business value.

Their actual result depends on their column definitions and applicable default behavior.

**Important:** Always check the table definition before omitting columns.

## 8. Inserting NULL Values

NULL represents the absence of a value or an unknown value.

It is different from:

- Zero.
- An empty string.
- A blank space.
- The word `NULL` stored as ordinary text.

### Syntax

```sql
INSERT INTO table_name
(column1, column2)
VALUES
(value1, NULL);
```

This explicitly inserts NULL into the second column.

### Important Points

1. NULL can be inserted only when the column permits it.
2. A NOT NULL column rejects NULL.
3. NULL is written without quotation marks.
4. `'NULL'` is a character string, not the SQL NULL value.
5. NULL comparisons use `IS NULL` and `IS NOT NULL`, not ordinary equality comparisons.

### Difference Between NULL and Zero

| NULL | 0 |
|---|---|
| Represents an absent or unknown value | Represents a numeric value |
| Is not equal to zero | Is a valid numeric value |
| Uses IS NULL for checking | Can be compared using `=` |
| Does not represent an empty string | Does not represent an empty string |

## 9. Using DEFAULT in INSERT

The `DEFAULT` keyword tells MySQL to use the column's default value.

### Syntax

```sql
INSERT INTO table_name
(column1, column2)
VALUES
(value1, DEFAULT);
```

The second column receives its defined default value.

### Example of DEFAULT for a Specific Column

```sql
INSERT INTO table_name
(column1, column2)
VALUES
(value1, DEFAULT(column2));
```

`DEFAULT(column2)` retrieves the default value defined for that column.

### Important Points

1. DEFAULT can be used to request the declared default value.
2. If no explicit default is defined, MySQL applies the column's default behavior.
3. A column without a usable default may cause an error when a value is required.
4. DEFAULT is not the same as NULL.
5. The default behavior depends on the column definition and MySQL rules.

## 10. Inserting into an AUTO_INCREMENT Column

An AUTO_INCREMENT column generates numeric values automatically when a new row is inserted without an explicit value for that column, subject to its definition and MySQL rules.

### General Table Definition Syntax

```sql
CREATE TABLE table_name (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100)
);
```

This is a generic syntax illustration, not an additional practice table.

### INSERT Without Supplying the AUTO_INCREMENT Column

```sql
INSERT INTO table_name
(name)
VALUES
(value1);
```

MySQL generates the AUTO_INCREMENT value.

### INSERT Using DEFAULT

```sql
INSERT INTO table_name
(id, name)
VALUES
(DEFAULT, value1);
```

MySQL generates the appropriate AUTO_INCREMENT value.

### Important Points

1. AUTO_INCREMENT values are generated automatically when the column is omitted or supplied with DEFAULT.
2. An explicit nonzero value can be supplied when permitted.
3. Explicit values can affect the next AUTO_INCREMENT value.
4. Inserting NULL into an AUTO_INCREMENT column generally requests generation of a new value.
5. The generated value can be obtained using `LAST_INSERT_ID()` for the current connection.

### LAST_INSERT_ID()

MySQL provides the `LAST_INSERT_ID()` function to retrieve the automatically generated value from the most recent successful insert operation that generated an AUTO_INCREMENT value in the current connection.

```sql
SELECT LAST_INSERT_ID();
```

This function is useful when an application needs to retrieve the generated identifier after inserting a record.

**Important:** AUTO_INCREMENT behavior depends on the table definition and storage engine. Do not assume generated values will always be consecutive without gaps.

## 11. INSERT Using Expressions and Functions

INSERT values are not limited to fixed literals.

MySQL permits expressions and supported functions in value positions.

### General Syntax

```sql
INSERT INTO table_name
(column1, column2)
VALUES
(expression1, expression2);
```

### Example Using a Function

```sql
INSERT INTO table_name
(date_column)
VALUES
(CURRENT_DATE());
```

This inserts the current date into the specified column, provided its data type and constraints permit the value.

### Examples of Expressions

Values may include:

- Numeric expressions.
- String expressions.
- Date and time functions.
- Mathematical functions.
- Other supported expressions.

**Important:** The expression result must be compatible with the destination column.

## 12. INSERT Using the SET Clause

MySQL supports an alternative INSERT syntax using SET.

### Syntax

```sql
INSERT INTO table_name
SET
column1 = value1,
column2 = value2,
column3 = value3;
```

### Explanation

- `INSERT INTO` identifies the destination table.
- `SET` introduces column assignments.
- Each column is assigned its corresponding value.
- Commas separate assignments.

### Example Using the Established EMP Table

```sql
INSERT INTO EMP
SET
EMP_ID = value1,
F_NAME = value2,
L_NAME = value3,
SALARY = value4;
```

The values are placeholders. This example is not an executable record insertion.

### Important Points

1. INSERT ... SET is a MySQL-supported syntax.
2. It assigns values by column name.
3. It inserts one row per statement.
4. It does not support the same multiple-row value-list format as INSERT ... VALUES.
5. It can use expressions as assigned values.

### INSERT ... VALUES vs INSERT ... SET

| INSERT ... VALUES | INSERT ... SET |
|---|---|
| Uses a column list followed by values | Uses column assignments |
| Supports inserting multiple rows in one statement | Inserts one row per statement |
| Values correspond to columns by position | Values are assigned by column name |
| Commonly used in SQL examples and applications | Provides an alternative MySQL-specific form |

## 13. INSERT ... SELECT

MySQL supports inserting rows retrieved by a SELECT query.

This is useful when data needs to be inserted into one table based on the result of a query.

### Basic Syntax

```sql
INSERT INTO destination_table
(column1, column2)
SELECT
source_column1,
source_column2
FROM source_table
WHERE condition;
```

### Explanation

- `INSERT INTO` identifies the destination table.
- The destination column list identifies where values will be inserted.
- SELECT retrieves the source data.
- FROM identifies the source table.
- WHERE optionally filters the source rows.

### Important Points

1. INSERT ... SELECT can insert multiple rows.
2. The number of selected expressions must match the number of destination columns.
3. Corresponding data types must be compatible.
4. Source rows must satisfy the destination table's constraints.
5. The SELECT query can use joins, conditions, expressions, and other supported query features.
6. The operation is subject to applicable privileges and transaction behavior.

### Example Using Established Tables

The established EMP table contains employee data, and DEPT contains department data.

A SELECT query can retrieve related information from these tables.

However, the destination must be an existing table with a compatible structure.

Do not assume that the source and destination tables have identical definitions.

**Important:** The full SELECT statement and its clauses are explained in the DQL section. This file focuses on how SELECT results can be used by INSERT.

## 14. INSERT with a SELECT Statement and Column Matching

When using INSERT ... SELECT, the destination column list and SELECT result must match correctly.

### Example Syntax

```sql
INSERT INTO destination_table
(column1, column2, column3)
SELECT
source_column1,
source_column2,
source_column3
FROM source_table;
```

### Matching Rules

| Destination | SELECT result |
|---|---|
| column1 | source_column1 |
| column2 | source_column2 |
| column3 | source_column3 |

The values are matched by position, not by the names of the source columns.

For example, the first SELECT expression supplies the first destination column.

### Common Error

If the destination list contains three columns but the SELECT query returns only two expressions, MySQL reports a column-count mismatch.

Always verify the number and order of selected expressions.

## 15. INSERT IGNORE

MySQL supports INSERT IGNORE, which attempts to insert rows while changing the handling of certain errors.

### Syntax

```sql
INSERT IGNORE INTO table_name
(column1, column2)
VALUES
(value1, value2);
```

### Important Behavior

1. Certain errors are converted into warnings.
2. Duplicate-key rows may be skipped.
3. Invalid values may be adjusted according to MySQL's rules.
4. Other errors can still cause the statement to fail.
5. The exact behavior depends on the error type and SQL mode.

### Important Warning

INSERT IGNORE does not mean that every invalid record will be inserted successfully.

It can suppress or change the handling of certain errors, so it should be used carefully.

The complete INSERT IGNORE behavior is documented separately.

## 16. INSERT ... ON DUPLICATE KEY UPDATE

MySQL provides `INSERT ... ON DUPLICATE KEY UPDATE`.

It attempts to insert a row and updates an existing row when an applicable PRIMARY KEY or UNIQUE index conflict occurs.

### Syntax

```sql
INSERT INTO table_name
(column1, column2)
VALUES
(value1, value2)
ON DUPLICATE KEY UPDATE
column2 = new_value;
```

### How It Works

1. MySQL attempts to insert the new row.
2. If no applicable duplicate-key conflict occurs, the row is inserted.
3. If a PRIMARY KEY or UNIQUE index conflict occurs, the UPDATE clause is executed.
4. The specified columns of the existing row are updated.

This is useful when an application needs to insert new data or update existing data when a duplicate key is encountered.

**Important:** This statement is explained in detail in its own dedicated file.

## 17. INSERT with REPLACE

MySQL also provides the REPLACE statement.

REPLACE attempts to insert a new row. If an existing row conflicts with a PRIMARY KEY or UNIQUE index value, the conflicting row or rows are deleted and the new row is inserted.

### Syntax

```sql
REPLACE INTO table_name
(column1, column2)
VALUES
(value1, value2);
```

### Important Difference

| INSERT | REPLACE |
|---|---|
| Attempts to insert a new row | Attempts to insert a new row |
| Duplicate-key conflict normally causes an error | Duplicate-key conflict can cause deletion of conflicting rows followed by insertion |
| Does not automatically replace conflicting rows | Replaces conflicting rows according to MySQL rules |

**Important:** REPLACE is not identical to UPDATE or INSERT ... ON DUPLICATE KEY UPDATE.

## 18. INSERT and PRIMARY KEY Constraints

A PRIMARY KEY uniquely identifies each row in a table.

It does not permit duplicate key values or NULL values.

### What Happens if a Duplicate PRIMARY KEY Is Inserted?

An ordinary INSERT that violates a PRIMARY KEY constraint fails with a duplicate-key error.

### Example Syntax

```sql
INSERT INTO table_name
(id, name)
VALUES
(existing_primary_key_value, value1);
```

If the supplied identifier already exists, the statement fails unless a supported variation handles the conflict.

### Important Points

1. PRIMARY KEY values must be unique.
2. A PRIMARY KEY cannot contain NULL.
3. Duplicate-key violations are rejected by ordinary INSERT.
4. INSERT IGNORE and INSERT ... ON DUPLICATE KEY UPDATE provide alternative duplicate-key handling.
5. REPLACE has different delete-and-insert behavior.

## 19. INSERT and UNIQUE Constraints

A UNIQUE constraint ensures that values in the constrained column or column combination remain unique according to MySQL's uniqueness rules.

If an INSERT statement attempts to create a duplicate value covered by a UNIQUE index, MySQL normally reports a duplicate-key error.

### Important Points

- UNIQUE constraints prevent duplicate key combinations.
- A table can have multiple UNIQUE indexes.
- NULL handling in UNIQUE indexes differs from PRIMARY KEY behavior.
- An INSERT statement must satisfy all applicable UNIQUE indexes.

**Important:** A duplicate conflict can occur on a UNIQUE index even when the PRIMARY KEY value itself is different.

## 20. INSERT and FOREIGN KEY Constraints

A FOREIGN KEY maintains a relationship between related tables.

The established practice tables contain this relationship:

`EMP.DEPT_ID` references `DEPT.DEPT_ID`.

When inserting a row into EMP, the supplied DEPT_ID must satisfy the foreign-key relationship.

### Example: Conceptual Rule

If a new EMP record contains a non-NULL DEPT_ID, that department identifier must exist in the referenced DEPT table unless the foreign-key definition and applicable rules allow otherwise.

### Important Points

1. Foreign keys maintain referential integrity.
2. A child-table row cannot reference a nonexistent parent key.
3. A NULL foreign-key value may be permitted if the column definition allows it.
4. Foreign-key checks can cause an INSERT to fail.
5. Disabling foreign-key checks should not be used as a substitute for maintaining valid relationships.

## 21. INSERT and NOT NULL Constraints

A NOT NULL constraint prevents a column from storing NULL.

If a column is NOT NULL and does not have an applicable default value, an INSERT statement must supply a valid value.

### Example Syntax

```sql
INSERT INTO table_name
(column1)
VALUES
(NULL);
```

If `column1` is defined as NOT NULL, this insertion fails.

### Important Points

- NOT NULL columns require non-NULL values.
- A valid default may be used when a column is omitted.
- NULL and DEFAULT are different.
- SQL mode can affect how invalid or missing values are handled.

## 22. INSERT and CHECK Constraints

CHECK constraints enforce conditions on inserted or updated values.

For example, a CHECK constraint can require a numeric value to satisfy a specified condition.

When an INSERT violates an enforced CHECK constraint, MySQL rejects the row.

### Important Points

1. CHECK constraints validate inserted values.
2. The condition must evaluate to TRUE or UNKNOWN for the row to satisfy the constraint.
3. A FALSE result violates the constraint.
4. CHECK enforcement depends on the constraint definition and MySQL version.

## 23. INSERT and Generated Columns

MySQL supports generated columns.

Their values are calculated from expressions defined in the table structure.

A generated column is not normally supplied with an ordinary user-defined value.

### Important Points

1. Generated column values are calculated by MySQL.
2. A generated column may be VIRTUAL or STORED.
3. An INSERT statement generally omits generated columns.
4. If a generated column is explicitly mentioned in an INSERT statement, DEFAULT must be used rather than an arbitrary value.

Generated-column definitions and behavior are covered separately in the database-object and data-type documentation.

## 24. INSERT and Data Types

The values supplied through INSERT must be compatible with the destination column data types.

Examples of common MySQL data types include:

- INT
- DECIMAL
- VARCHAR
- CHAR
- DATE
- DATETIME
- TIME
- TEXT

### Important Points

1. Numeric columns should receive compatible numeric values.
2. Character columns accept character data within their defined limits.
3. Date and time values must follow acceptable formats.
4. NULL must be permitted by the column definition.
5. Invalid or out-of-range values can produce errors or warnings depending on SQL mode and statement form.

**Important:** Do not assume that MySQL always converts invalid values automatically. Strict SQL mode can cause invalid data to be rejected.

## 25. INSERT and AUTO_INCREMENT Gaps

AUTO_INCREMENT values are generated by MySQL.

However, generated identifiers are not guaranteed to be consecutive.

Gaps can occur for several reasons, including:

- Failed insert attempts.
- Transactions that are rolled back.
- Deleted records.
- Concurrent insert operations.
- Allocation behavior of the storage engine.

### Important Point

Never assume that the next generated AUTO_INCREMENT value will always be the previous value plus one.

AUTO_INCREMENT is intended to generate unique identifiers, not to guarantee a gap-free sequence.

## 26. INSERT and Triggers

INSERT statements can activate applicable INSERT triggers.

For example, a BEFORE INSERT trigger executes before a row is inserted, while an AFTER INSERT trigger executes after the row insertion succeeds.

### Important Points

1. BEFORE INSERT triggers can validate or modify values before insertion.
2. AFTER INSERT triggers execute after successful insertion.
3. Trigger behavior applies to relevant rows in multi-row insert operations.
4. Trigger errors can affect whether the insertion succeeds.
5. Trigger execution depends on the storage engine and statement behavior.

The complete trigger topic is documented separately.

## 27. INSERT and Transactions

INSERT can participate in transactions when the storage engine supports transactions.

InnoDB supports transactional INSERT operations.

### Example Using a Placeholder

```sql
START TRANSACTION;

INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, SALARY)
VALUES
(value1, value2, value3, value4);

ROLLBACK;
```

If the INSERT succeeds and the transaction remains uncommitted, ROLLBACK can undo the insertion.

### Using COMMIT

```sql
START TRANSACTION;

INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, SALARY)
VALUES
(value1, value2, value3, value4);

COMMIT;
```

COMMIT makes the inserted row part of the committed transaction.

**Important:** These examples use placeholders and are not intended to modify the established EMP records.

## 28. INSERT and AUTOCOMMIT

MySQL normally has autocommit enabled.

When autocommit is enabled, a successful standalone INSERT statement is committed automatically.

### Example

```sql
INSERT INTO table_name
(column1)
VALUES
(value1);
```

When autocommit is enabled and the statement succeeds, the insertion is committed automatically.

When a transaction is explicitly started, the INSERT can remain uncommitted until COMMIT or ROLLBACK.

## 29. INSERT and Privileges

The INSERT statement requires the INSERT privilege on the target table or relevant columns.

For INSERT ... SELECT, the executing account also needs the appropriate SELECT privilege on the source tables or columns.

### Important Points

1. INSERT privilege allows rows to be inserted.
2. Column-level privileges can restrict which columns can be inserted.
3. INSERT ... SELECT also requires permission to read source data.
4. Other statement variations can require additional privileges depending on their behavior.

## 30. INSERT and Partitioned Tables

MySQL supports inserting rows into partitioned tables.

The partition is generally selected automatically based on the partitioning expression.

MySQL also supports an optional PARTITION clause in INSERT syntax.

### General Syntax

```sql
INSERT INTO table_name
PARTITION (partition_name)
(column1, column2)
VALUES
(value1, value2);
```

### Important Points

1. The PARTITION clause specifies the partitions into which the statement may insert rows.
2. The inserted row must satisfy the partitioning rules.
3. If the row does not belong to the specified partition, the insertion fails.
4. Partitioning rules are defined as part of the table structure.

The complete partitioning topic belongs in the separate table and database-object documentation.

## 31. INSERT Modifiers and Options

MySQL supports certain modifiers in INSERT syntax.

Important examples include:

### 31.1 LOW_PRIORITY

LOW_PRIORITY delays execution of the INSERT until other readers have finished accessing the table.

Its effect depends on the storage engine.

It is relevant mainly to storage engines that use table-level locking, such as MyISAM.

It does not provide the same behavior for InnoDB.

### 31.2 HIGH_PRIORITY

HIGH_PRIORITY gives the INSERT higher priority than statements that have lower priority, where supported.

It is not supported for every storage engine and should not be treated as a general performance improvement.

### 31.3 IGNORE

IGNORE changes the handling of certain errors, including applicable duplicate-key errors.

It can cause errors to become warnings and may allow the statement to continue.

### Important Note About Modifiers

These modifiers have storage-engine and statement-specific restrictions.

They should not be added without understanding their effects.

## 32. INSERT and Multiple-Row Error Handling

When inserting multiple rows, one row may violate a constraint while other rows are valid.

The final behavior depends on the storage engine and whether modifiers such as IGNORE are used.

### InnoDB

For transactional InnoDB tables, an error in a multi-row INSERT normally causes the statement to be rolled back as a whole.

### Nontransactional Storage Engines

For nontransactional storage engines, earlier successfully inserted rows may remain even if a later row causes an error.

### With INSERT IGNORE

Certain errors can be converted into warnings, allowing MySQL to continue processing other rows.

**Important:** Never assume all storage engines handle multi-row insertion errors identically.

## 33. INSERT and Common Error Messages

The following are common INSERT-related errors and their general meanings.

| Error situation | Explanation |
|---|---|
| Column count doesn't match value count | Number of supplied values does not match the specified columns |
| Duplicate entry | A PRIMARY KEY or UNIQUE index value conflicts with existing data |
| Column cannot be null | NULL was supplied to a NOT NULL column |
| Field doesn't have a default value | A required column was omitted without a usable default |
| Cannot add or update a child row | A foreign-key reference is invalid |
| Data too long for column | Supplied character data exceeds the column's permitted length |
| Out of range value | Supplied numeric value exceeds the permitted range |
| Check constraint is violated | Inserted data does not satisfy an enforced CHECK condition |
| Incorrect date value | Supplied date or time value is invalid for the destination column |

The exact error wording can vary by MySQL version and circumstances.

## 34. Common Mistakes

### Mistake 1: Forgetting the Column List

When the column list is omitted, values must follow the table's defined column order.

### Mistake 2: Supplying the Wrong Number of Values

The number of values must match the number of specified columns.

### Mistake 3: Supplying Values in the Wrong Order

Values are matched with columns by position in INSERT ... VALUES syntax.

### Mistake 4: Inserting NULL into a NOT NULL Column

A NOT NULL column cannot accept NULL.

### Mistake 5: Forgetting Required Columns

If a required column has no usable default or automatic value, omitting it causes an error.

### Mistake 6: Confusing NULL and DEFAULT

NULL represents an absent or unknown value. DEFAULT requests the column's declared default behavior.

### Mistake 7: Assuming AUTO_INCREMENT Values Are Consecutive

AUTO_INCREMENT values can contain gaps.

### Mistake 8: Ignoring PRIMARY KEY and UNIQUE Constraints

Duplicate key values can cause INSERT to fail.

### Mistake 9: Ignoring FOREIGN KEY Constraints

A foreign-key value must satisfy the relationship with the referenced table.

### Mistake 10: Assuming INSERT ... SELECT Matches Columns by Name

Values are matched by position, not by source column names.

### Mistake 11: Assuming INSERT IGNORE Ignores All Errors

It changes the handling of certain errors only.

### Mistake 12: Confusing REPLACE with UPDATE

REPLACE can delete conflicting rows and insert a new row. UPDATE modifies existing records.

### Mistake 13: Assuming INSERT Always Commits Immediately

When an explicit transaction is active, the INSERT can remain uncommitted until COMMIT or ROLLBACK.

### Mistake 14: Assuming All Storage Engines Behave the Same

Transactional and nontransactional storage engines can handle errors and rollback differently.

## 35. Interview Questions and Answers

**Q1. What is INSERT in MySQL?**

INSERT is a DML statement used to add new rows to an existing table.

**Q2. What is the basic syntax of INSERT?**

```sql
INSERT INTO table_name
(column1, column2)
VALUES
(value1, value2);
```

**Q3. Can INSERT add multiple rows in one statement?**

Yes. Multiple value groups can be separated by commas.

**Q4. Is specifying column names mandatory?**

No. However, specifying column names is recommended because it makes the statement clearer and less dependent on column order.

**Q5. What happens if column names are omitted?**

Values must be supplied in the table's defined column order, following MySQL's rules for required and generated columns.

**Q6. Can we insert values into selected columns only?**

Yes. Specify only the required columns. The remaining columns are handled according to their definitions.

**Q7. What happens when a column is omitted from INSERT?**

MySQL uses its default value, NULL where permitted, or an automatically generated value where applicable. Otherwise, insertion can fail.

**Q8. What is the difference between NULL and DEFAULT?**

NULL explicitly represents an absent or unknown value. DEFAULT requests the default value defined for a column.

**Q9. What is AUTO_INCREMENT?**

AUTO_INCREMENT automatically generates numeric values for a suitably defined column when a value is not explicitly supplied.

**Q10. How can we retrieve the last generated AUTO_INCREMENT value?**

Use:

```sql
SELECT LAST_INSERT_ID();
```

**Q11. Can INSERT use expressions?**

Yes. INSERT can use supported expressions and functions in value positions.

**Q12. What is INSERT ... SET?**

It is a MySQL-specific INSERT form that assigns values to columns using the SET clause.

**Q13. Can INSERT ... SET insert multiple rows in one statement?**

No. It inserts one row per statement.

**Q14. What is INSERT ... SELECT?**

It inserts rows retrieved by a SELECT query into a destination table.

**Q15. What must match in INSERT ... SELECT?**

The number and order of selected expressions must match the destination column list.

**Q16. What happens when a duplicate PRIMARY KEY value is inserted using ordinary INSERT?**

MySQL reports a duplicate-key error.

**Q17. What is INSERT IGNORE?**

It attempts insertion while changing the handling of certain errors, including applicable duplicate-key errors.

**Q18. What is INSERT ... ON DUPLICATE KEY UPDATE?**

It inserts a new row or updates an existing row when an applicable PRIMARY KEY or UNIQUE index conflict occurs.

**Q19. What is REPLACE?**

REPLACE attempts to insert a row and deletes conflicting existing rows before inserting the new row when applicable.

**Q20. What is the difference between REPLACE and INSERT ... ON DUPLICATE KEY UPDATE?**

REPLACE deletes conflicting rows and inserts a new row. INSERT ... ON DUPLICATE KEY UPDATE updates the existing conflicting row.

**Q21. Can INSERT violate a FOREIGN KEY constraint?**

Yes. An invalid foreign-key reference can cause the insertion to fail.

**Q22. Can INSERT activate triggers?**

Yes. Applicable BEFORE INSERT and AFTER INSERT triggers can execute.

**Q23. Can INSERT be rolled back?**

Yes, when it is an uncommitted transaction operation on a transactional storage engine such as InnoDB.

**Q24. What is the role of AUTOCOMMIT in INSERT?**

When autocommit is enabled, a successful standalone INSERT is committed automatically unless it is part of an explicitly managed transaction.

**Q25. Does INSERT require a specific privilege?**

Yes. It requires the INSERT privilege on the target table or relevant columns.

**Q26. What additional privilege is needed for INSERT ... SELECT?**

The appropriate SELECT privilege is also required on the source data.

**Q27. Can INSERT be used with partitioned tables?**

Yes. MySQL supports INSERT into partitioned tables and also provides an optional PARTITION clause.

**Q28. What happens if a multi-row INSERT encounters an error in InnoDB?**

Normally, the entire INSERT statement is rolled back because InnoDB is transactional.

**Q29. Are AUTO_INCREMENT values guaranteed to be consecutive?**

No. Gaps can occur due to failed inserts, rollbacks, deletions, and allocation behavior.

**Q30. Is INSERT a DDL or DML statement?**

INSERT is a DML statement.

## 36. Summary

INSERT is a DML statement used to add new rows to an existing MySQL table.

Remember these important points:

1. INSERT adds records to an existing table.
2. INSERT ... VALUES inserts one or multiple rows.
3. Specifying column names is recommended.
4. Values are matched with columns by position.
5. Selected columns can be supplied while other columns use their default behavior.
6. NULL and DEFAULT have different meanings.
7. AUTO_INCREMENT generates values automatically when applicable.
8. INSERT ... SET is an alternative MySQL-specific syntax for inserting one row.
9. INSERT ... SELECT inserts query results into another table.
10. PRIMARY KEY, UNIQUE, FOREIGN KEY, NOT NULL, and CHECK constraints apply to inserted data.
11. INSERT can activate applicable triggers.
12. INSERT can participate in transactions when supported by the storage engine.
13. INSERT IGNORE changes the handling of certain errors.
14. INSERT ... ON DUPLICATE KEY UPDATE handles applicable duplicate-key conflicts.
15. REPLACE uses delete-and-insert behavior when conflicting rows are found.
16. INSERT requires appropriate privileges.
17. AUTO_INCREMENT values are not guaranteed to be consecutive.

## 37. Official MySQL Documentation

Use the official MySQL 8.4 Reference Manual for complete syntax and behavior.

1. [INSERT Statement](https://dev.mysql.com/doc/refman/8.4/en/insert.html)
2. [INSERT ... SELECT Statement](https://dev.mysql.com/doc/refman/8.4/en/insert-select.html)
3. [AUTO_INCREMENT Handling](https://dev.mysql.com/doc/refman/8.4/en/example-auto-increment.html)
4. [InnoDB and Transactions](https://dev.mysql.com/doc/refman/8.4/en/innodb-transaction-model.html)
5. [Using Triggers](https://dev.mysql.com/doc/refman/8.4/en/triggers.html)
6. [Foreign Key Constraints](https://dev.mysql.com/doc/refman/8.4/en/create-table-foreign-keys.html)
7. [Privileges Provided by MySQL](https://dev.mysql.com/doc/refman/8.4/en/privileges-provided.html)
