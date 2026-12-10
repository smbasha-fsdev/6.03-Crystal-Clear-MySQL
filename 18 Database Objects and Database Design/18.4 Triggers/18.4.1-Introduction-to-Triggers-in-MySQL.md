# Introduction to Triggers in MySQL

## 1. What Is a Trigger?

A **trigger** is a database object that automatically executes a predefined block of SQL statements when a specified event occurs on a table.

Unlike a stored procedure, which is explicitly executed using `CALL`, a trigger runs automatically when its associated table event takes place.

Triggers are commonly used to:

- Validate data before it is inserted or updated.
- Enforce certain business rules.
- Maintain related information automatically.
- Record changes for auditing purposes.
- Perform additional actions when table data changes.

A trigger is associated with a particular table and responds to a particular data modification event.

## 2. Why Are Triggers Used?

Consider a situation where a database must prevent an employee record from being inserted with a negative salary.

Without a trigger, the validation must be performed by the application or another database mechanism.

A `BEFORE INSERT` trigger can automatically check the incoming value before MySQL inserts the row.

Other possible uses include:

- Preventing invalid data modifications.
- Recording changes made to important columns.
- Maintaining audit information.
- Automatically applying business rules.
- Performing additional validation at the database level.

Triggers should be used carefully. Too many triggers or complicated trigger logic can make database behavior difficult to understand and maintain.

## 3. How Does a Trigger Work?

A trigger is associated with:

1. A table.
2. A triggering event.
3. A timing.
4. A set of SQL statements to execute.

For example:

```sql
CREATE TRIGGER trigger_name
BEFORE INSERT
ON EMP
FOR EACH ROW
BEGIN
    -- Trigger statements
END;
```

Explanation:

| Part | Meaning |
|---|---|
| `CREATE TRIGGER` | Creates a trigger. |
| `trigger_name` | Name assigned to the trigger. |
| `BEFORE INSERT` | Executes before a row is inserted. |
| `ON EMP` | Associates the trigger with the EMP table. |
| `FOR EACH ROW` | Executes once for each affected row. |
| `BEGIN ... END` | Contains the trigger statements. |

The example shows the general structure. It does not create a trigger until the statement is executed.

## 4. Trigger Timings

MySQL supports two trigger timings:

### 4.1 BEFORE Trigger

A `BEFORE` trigger executes before the triggering row operation is performed.

It is useful for:

- Validating incoming values.
- Checking business rules.
- Modifying values in the row being inserted or updated.

For example, a `BEFORE INSERT` trigger runs before the new row is inserted.

### 4.2 AFTER Trigger

An `AFTER` trigger executes after the triggering row operation has been performed successfully.

It is useful for:

- Recording changes.
- Updating related information.
- Performing additional actions after a row operation.

For example, an `AFTER UPDATE` trigger runs after the affected row has been updated.

## 5. Trigger Events

MySQL supports three triggering events:

| Event | When it executes |
|---|---|
| `INSERT` | When a row is inserted. |
| `UPDATE` | When an existing row is updated. |
| `DELETE` | When a row is deleted. |

Each event can have either `BEFORE` or `AFTER` timing.

This gives six basic timing-and-event combinations:

| Timing | Event | Trigger |
|---|---|---|
| BEFORE | INSERT | BEFORE INSERT |
| AFTER | INSERT | AFTER INSERT |
| BEFORE | UPDATE | BEFORE UPDATE |
| AFTER | UPDATE | AFTER UPDATE |
| BEFORE | DELETE | BEFORE DELETE |
| AFTER | DELETE | AFTER DELETE |

MySQL triggers are row-level triggers. They execute once for each affected row, not once for the entire SQL statement.

## 6. Understanding FOR EACH ROW

Every MySQL trigger uses:

```sql
FOR EACH ROW
```

This means the trigger executes separately for each row affected by the triggering statement.

For example, suppose an `UPDATE` statement modifies five rows in a table.

If a trigger is associated with that update operation, MySQL executes the trigger five times, once for each affected row.

Similarly:

- If an `INSERT` statement inserts three rows, the trigger executes three times.
- If a `DELETE` statement deletes four rows, the trigger executes four times.
- If an operation affects no rows, the row-level trigger does not execute.

MySQL does not provide statement-level triggers.

## 7. Understanding NEW and OLD

MySQL provides two special references inside triggers:

- `NEW`
- `OLD`

They allow the trigger to access column values associated with the row being processed.

### 7.1 NEW

`NEW` refers to the new row values.

It is available in:

- `INSERT` triggers.
- `UPDATE` triggers.

Examples:

```sql
NEW.EMP_ID
NEW.F_NAME
NEW.SALARY
NEW.DEPT_ID
```

In a `BEFORE INSERT` trigger, `NEW` refers to the values of the row that is about to be inserted.

In a `BEFORE UPDATE` trigger, `NEW` refers to the values that the row will have after the update.

### 7.2 OLD

`OLD` refers to the existing row values before the operation.

It is available in:

- `UPDATE` triggers.
- `DELETE` triggers.

Examples:

```sql
OLD.EMP_ID
OLD.F_NAME
OLD.SALARY
OLD.DEPT_ID
```

In an `UPDATE` trigger, `OLD` provides the previous values.

In a `DELETE` trigger, `OLD` provides the values of the row being deleted.

### 7.3 Availability of NEW and OLD

| Trigger event | NEW available? | OLD available? |
|---|---|---|
| INSERT | Yes | No |
| UPDATE | Yes | Yes |
| DELETE | No | Yes |

Remember:

- `INSERT` introduces a new row, so only `NEW` is available.
- `UPDATE` changes an existing row, so both `OLD` and `NEW` are available.
- `DELETE` removes an existing row, so only `OLD` is available.

## 8. Example: BEFORE INSERT Trigger

The following trigger checks whether the incoming salary is negative before inserting a row into `EMP`.

```sql
DELIMITER //

CREATE TRIGGER trg_check_emp_salary
BEFORE INSERT
ON EMP
FOR EACH ROW
BEGIN
    IF NEW.SALARY < 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Salary cannot be negative';
    END IF;
END //

DELIMITER ;
```

### Explanation

1. `DELIMITER //` changes the delimiter used by the SQL client so that the semicolons inside the trigger body do not prematurely terminate the complete statement.
2. `CREATE TRIGGER` creates the trigger.
3. `BEFORE INSERT` specifies that it executes before an insert operation.
4. `ON EMP` associates the trigger with the `EMP` table.
5. `FOR EACH ROW` executes the trigger for each incoming row.
6. `NEW.SALARY` accesses the salary value of the incoming row.
7. The `IF` condition checks whether the salary is negative.
8. `SIGNAL SQLSTATE '45000'` raises a user-defined exception.
9. `MESSAGE_TEXT` provides the error message.
10. `END` closes the trigger body.
11. `DELIMITER ;` restores the usual client delimiter.

### Expected behavior

- If the incoming salary is zero or positive, this validation does not raise an error.
- If the incoming salary is negative, the trigger raises an error and the insert operation fails.

This example demonstrates trigger validation. It does not insert or modify any existing practice records.

## 9. Example: BEFORE UPDATE Trigger

A `BEFORE UPDATE` trigger can compare the old and new values of a column.

For example:

```sql
DELIMITER //

CREATE TRIGGER trg_check_emp_salary_update
BEFORE UPDATE
ON EMP
FOR EACH ROW
BEGIN
    IF NEW.SALARY < 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Salary cannot be negative';
    END IF;
END //

DELIMITER ;
```

Here:

- `OLD.SALARY` represents the existing salary.
- `NEW.SALARY` represents the proposed salary.
- The trigger checks the proposed value before the update takes place.

A trigger can also compare both values:

```sql
IF OLD.SALARY <> NEW.SALARY THEN
    -- Statements to execute when salary changes
END IF;
```

This comparison can be useful when tracking changes.

## 10. Example: AFTER DELETE Trigger Concept

An `AFTER DELETE` trigger can access the deleted row through `OLD`.

For example:

```sql
DELIMITER //

CREATE TRIGGER trg_after_emp_delete
AFTER DELETE
ON EMP
FOR EACH ROW
BEGIN
    -- OLD.EMP_ID identifies the deleted employee.
    -- Additional audit logic can be written here.
END //

DELIMITER ;
```

The trigger executes after each row is deleted.

Because this is an `AFTER DELETE` trigger:

- `OLD.EMP_ID` is available.
- `OLD.F_NAME` is available.
- `NEW` is not available.

The example illustrates the trigger structure without introducing an invented audit table.

## 11. Important Characteristics of MySQL Triggers

1. A trigger is a database object associated with a table.
2. A trigger executes automatically when its specified event occurs.
3. MySQL supports `BEFORE` and `AFTER` timings.
4. MySQL supports `INSERT`, `UPDATE`, and `DELETE` trigger events.
5. MySQL triggers are row-level triggers.
6. Every trigger uses `FOR EACH ROW`.
7. `NEW` and `OLD` provide access to row values, depending on the triggering event.
8. Triggers cannot be called directly using `CALL`.
9. A trigger cannot return a result set to the client.
10. Trigger execution is part of the triggering statement's execution.
11. For transactional tables such as InnoDB, trigger changes participate in the same transaction as the triggering statement.
12. A trigger cannot start or end a transaction using statements such as `START TRANSACTION`, `COMMIT`, or `ROLLBACK`.

## 12. Important Restrictions

MySQL triggers have certain restrictions:

- A trigger cannot directly return a result set.
- A trigger cannot use dynamic SQL through prepared statements.
- A trigger cannot explicitly start or end a transaction.
- A trigger cannot modify a table that is already being used by the statement that invoked the trigger.
- A trigger cannot be invoked directly like a stored procedure.
- Trigger logic must follow the restrictions applicable to stored programs.

These restrictions should be considered when designing database operations.

## 13. Triggers vs Stored Procedures vs Stored Functions

| Feature | Trigger | Stored Procedure | Stored Function |
|---|---|---|---|
| Execution | Automatically | Explicitly using `CALL` | Used in an expression |
| Associated with a table event | Yes | No | No |
| Requires parameters | No | Can have parameters | Input parameters |
| Return value | No direct return value | Can use OUT/INOUT parameters | Must return a value |
| Execution timing | BEFORE or AFTER an event | When called | When invoked |
| Main purpose | Automatic event-based actions | Reusable operations | Reusable calculations or values |

A trigger is event-driven, whereas procedures and functions are invoked explicitly by SQL statements or other stored programs.

## 14. Common Mistakes

### Mistake 1: Trying to Call a Trigger

Triggers are executed automatically. They cannot be called using:

```sql
CALL trigger_name();
```

Use the associated `INSERT`, `UPDATE`, or `DELETE` operation to activate the trigger.

### Mistake 2: Using NEW in a DELETE Trigger

`NEW` is unavailable in a `DELETE` trigger.

Use `OLD` to access the deleted row's values.

### Mistake 3: Using OLD in an INSERT Trigger

`OLD` is unavailable in an `INSERT` trigger.

Use `NEW` to access the incoming row's values.

### Mistake 4: Assuming Triggers Execute Once Per Statement

MySQL triggers execute once per affected row.

A statement affecting multiple rows can therefore execute the associated trigger multiple times.

### Mistake 5: Forgetting DELIMITER in the SQL Client

When creating a trigger with multiple statements, a client such as the MySQL command-line client commonly requires a temporary delimiter.

`DELIMITER` is a client command, not a SQL statement executed by the MySQL server.

### Mistake 6: Writing Too Much Logic Inside Triggers

Complicated trigger logic can make database operations difficult to troubleshoot.

Keep triggers focused on a clear database responsibility.

## 15. Interview Questions and Answers

**Q1. What is a trigger in MySQL?**

A trigger is a database object that automatically executes when a specified `INSERT`, `UPDATE`, or `DELETE` event occurs on an associated table.

**Q2. Why are triggers used?**

Triggers are used for automatic validation, enforcing business rules, maintaining related information, and recording data changes.

**Q3. How many trigger timings does MySQL support?**

MySQL supports two timings: `BEFORE` and `AFTER`.

**Q4. Which events can activate a MySQL trigger?**

`INSERT`, `UPDATE`, and `DELETE`.

**Q5. How many basic timing-and-event combinations are available?**

Six: BEFORE INSERT, AFTER INSERT, BEFORE UPDATE, AFTER UPDATE, BEFORE DELETE, and AFTER DELETE.

**Q6. What does FOR EACH ROW mean?**

It means the trigger executes separately for every row affected by the triggering statement.

**Q7. Does MySQL support statement-level triggers?**

No. MySQL supports row-level triggers.

**Q8. What is NEW in a trigger?**

`NEW` refers to the new row values associated with an INSERT or UPDATE operation.

**Q9. What is OLD in a trigger?**

`OLD` refers to the existing row values associated with an UPDATE or DELETE operation.

**Q10. Can we use NEW and OLD together?**

Yes. Both are available in UPDATE triggers.

**Q11. Can we execute a trigger using CALL?**

No. A trigger executes automatically when its associated table event occurs.

**Q12. Can a trigger return a result set?**

No. A trigger cannot directly return a result set to the client.

**Q13. Can a trigger contain multiple SQL statements?**

Yes. A trigger can contain multiple statements inside a compound `BEGIN ... END` block.

**Q14. What is the purpose of DELIMITER?**

It temporarily changes the SQL client's statement delimiter so that semicolons inside a stored program definition do not terminate the complete definition prematurely.

**Q15. Can a trigger start or commit a transaction?**

No. A trigger cannot explicitly start or end a transaction.

**Q16. Can a trigger execute another trigger?**

A trigger can cause other table operations through permitted statements, which may activate other triggers. However, MySQL prohibits certain recursive and indirect table-modification patterns. Trigger designs must respect these restrictions.

**Q17. Are trigger changes part of the triggering transaction?**

For transactional tables such as InnoDB, changes made by a trigger participate in the transaction of the statement that activated it.

**Q18. What is the difference between a BEFORE and an AFTER trigger?**

A BEFORE trigger executes before the row operation, while an AFTER trigger executes after the row operation succeeds.

## 16. Summary

- A trigger is an automatically executed database object.
- It is associated with a particular table.
- MySQL supports BEFORE and AFTER trigger timings.
- MySQL supports INSERT, UPDATE, and DELETE events.
- MySQL triggers execute once per affected row.
- `NEW` represents new row values.
- `OLD` represents existing row values.
- UPDATE triggers can access both `NEW` and `OLD`.
- Triggers cannot be directly called using `CALL`.
- Triggers are useful for validation, business rules, and automatic database actions.
- Trigger logic should be simple, accurate, and carefully maintained.

