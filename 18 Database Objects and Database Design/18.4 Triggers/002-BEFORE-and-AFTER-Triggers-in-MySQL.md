# BEFORE and AFTER Triggers in MySQL

## 1. Introduction

MySQL supports two trigger timings:

1. **BEFORE:** Executes before the triggering row operation.
2. **AFTER:** Executes after the triggering row operation.

Both timings are available for INSERT, UPDATE, and DELETE events.

The trigger timing determines when the trigger body executes relative to the row operation.

| Timing | Purpose |
|---|---|
| BEFORE | Validate or modify permitted incoming row values before the operation |
| AFTER | Perform permitted additional operations after the row operation |

MySQL triggers are row-level triggers. Therefore, the trigger executes once for each affected row.

## 2. BEFORE INSERT Trigger

A BEFORE INSERT trigger executes before a new row is inserted into a table.

It is useful for:

- Validating incoming values.
- Rejecting invalid data.
- Assigning or adjusting permitted values in the new row.

### Syntax

```sql
CREATE TRIGGER trigger_name
BEFORE INSERT
ON table_name
FOR EACH ROW
BEGIN
    -- Validation or other permitted statements
END;
```

### Example: Rejecting a Negative Salary

Suppose a new EMP record must not have a negative salary.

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
END//

DELIMITER ;
```

**Explanation:**

- `CREATE TRIGGER` creates the trigger.
- `BEFORE INSERT` specifies that it executes before insertion.
- `ON EMP` associates it with the EMP table.
- `FOR EACH ROW` means it executes for every inserted row.
- `NEW.SALARY` refers to the salary value being inserted.
- `IF` checks whether the salary is negative.
- `SIGNAL SQLSTATE '45000'` raises a user-defined exception.
- `MESSAGE_TEXT` supplies the error message.

If the salary is negative, the trigger raises an error and the insertion is rejected.

If the condition is false, the trigger completes and the insertion can continue.

## 3. BEFORE UPDATE Trigger

A BEFORE UPDATE trigger executes before an existing row is updated.

It is useful for:

- Validating updated values.
- Preventing invalid changes.
- Comparing old and new values.
- Assigning permitted values to `NEW` columns.

### Syntax

```sql
CREATE TRIGGER trigger_name
BEFORE UPDATE
ON table_name
FOR EACH ROW
BEGIN
    -- Validation or other permitted statements
END;
```

### Example: Preventing a Negative Updated Salary

```sql
DELIMITER //

CREATE TRIGGER trg_check_emp_salary_update
BEFORE UPDATE
ON EMP
FOR EACH ROW
BEGIN
    IF NEW.SALARY < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Updated salary cannot be negative';
    END IF;
END//

DELIMITER ;
```

**Explanation:**

- `OLD.SALARY` represents the existing salary before the update.
- `NEW.SALARY` represents the proposed salary after the update.
- The trigger checks the proposed value before the row is updated.
- If the proposed salary is negative, the trigger raises an error.

For example, if an UPDATE statement attempts to assign a negative salary, the trigger prevents that row update.

## 4. BEFORE DELETE Trigger

A BEFORE DELETE trigger executes before an existing row is deleted.

It is useful for:

- Checking whether a row is allowed to be deleted.
- Preventing deletion under specified conditions.
- Performing permitted operations before deletion.

### Syntax

```sql
CREATE TRIGGER trigger_name
BEFORE DELETE
ON table_name
FOR EACH ROW
BEGIN
    -- Validation or other permitted statements
END;
```

### Important OLD Reference

During a DELETE operation:

- `OLD` contains the row values before deletion.
- `NEW` is not available.

For example:

```sql
OLD.EMP_ID
OLD.SALARY
OLD.DEPT_ID
```

A BEFORE DELETE trigger can inspect these values and raise an error if deletion is not allowed.

## 5. AFTER INSERT Trigger

An AFTER INSERT trigger executes after a new row has been inserted.

It is useful for:

- Recording information about an inserted row.
- Performing permitted operations on other tables.
- Maintaining related information after insertion.

### Syntax

```sql
CREATE TRIGGER trigger_name
AFTER INSERT
ON table_name
FOR EACH ROW
BEGIN
    -- Additional permitted statements
END;
```

### Understanding NEW

In an AFTER INSERT trigger, `NEW` contains the values of the inserted row.

For example:

```sql
NEW.EMP_ID
NEW.F_NAME
NEW.SALARY
```

These values can be used when performing permitted additional operations.

**Important:** In an AFTER trigger, the row operation has already taken place. You cannot assign values to `NEW` to change the inserted row.

## 6. AFTER UPDATE Trigger

An AFTER UPDATE trigger executes after an existing row has been updated.

It is useful for:

- Recording completed changes.
- Comparing previous and updated values.
- Performing permitted additional operations.

### Syntax

```sql
CREATE TRIGGER trigger_name
AFTER UPDATE
ON table_name
FOR EACH ROW
BEGIN
    -- Additional permitted statements
END;
```

### Understanding OLD and NEW

In an AFTER UPDATE trigger:

- `OLD` contains the values before the update.
- `NEW` contains the values after the update.

For example:

```sql
OLD.SALARY
NEW.SALARY
```

These references allow the trigger to compare the previous and updated salary values.

An AFTER UPDATE trigger cannot change the `NEW` row values directly.

## 7. AFTER DELETE Trigger

An AFTER DELETE trigger executes after an existing row has been deleted.

It is useful for:

- Recording information about deleted rows.
- Performing permitted additional operations.
- Maintaining related information after deletion.

### Syntax

```sql
CREATE TRIGGER trigger_name
AFTER DELETE
ON table_name
FOR EACH ROW
BEGIN
    -- Additional permitted statements
END;
```

### Understanding OLD

In an AFTER DELETE trigger, `OLD` contains the values of the deleted row.

For example:

```sql
OLD.EMP_ID
OLD.F_NAME
OLD.SALARY
```

Although the row has already been deleted from the triggering table, its previous values remain available through `OLD` during trigger execution.

## 8. Comparison of All Six Trigger Types

| Trigger | Event | Available reference | Common purpose |
|---|---|---|---|
| BEFORE INSERT | INSERT | NEW | Validate incoming values |
| AFTER INSERT | INSERT | NEW | Perform actions after insertion |
| BEFORE UPDATE | UPDATE | OLD, NEW | Validate proposed changes |
| AFTER UPDATE | UPDATE | OLD, NEW | Record completed changes |
| BEFORE DELETE | DELETE | OLD | Prevent or control deletion |
| AFTER DELETE | DELETE | OLD | Record deleted-row information |

## 9. Important Difference Between BEFORE and AFTER

| BEFORE Trigger | AFTER Trigger |
|---|---|
| Executes before the row operation | Executes after the row operation |
| Can validate incoming values | Can inspect the completed row operation |
| Can assign permitted values to NEW columns in BEFORE INSERT and BEFORE UPDATE | Cannot assign values to NEW columns |
| Can reject an operation using SIGNAL | Can also raise an error using SIGNAL |
| Useful for validation | Useful for follow-up actions |

## 10. Important Rules and Limitations

1. MySQL supports BEFORE and AFTER triggers.
2. MySQL supports INSERT, UPDATE, and DELETE trigger events.
3. MySQL supports row-level triggers, not statement-level triggers.
4. A trigger is associated with one table and one event.
5. `NEW` is available for INSERT and UPDATE triggers.
6. `OLD` is available for UPDATE and DELETE triggers.
7. `OLD` values cannot be modified.
8. `NEW` values can be assigned in BEFORE INSERT and BEFORE UPDATE triggers, subject to MySQL restrictions.
9. `NEW` values cannot be assigned in AFTER triggers.
10. A trigger cannot directly modify the table that invoked it. For example, a trigger executing because of an UPDATE on EMP cannot issue another UPDATE against EMP.
11. Triggers cannot explicitly start or end transactions using statements such as START TRANSACTION, COMMIT, or ROLLBACK.
12. For transactional tables such as InnoDB, trigger operations participate in the transaction of the triggering statement.

## 11. Common Mistakes

### Mistake 1: Using NEW in a DELETE Trigger

Incorrect:

```sql
NEW.SALARY
```

A DELETE trigger does not have a NEW row.

Use:

```sql
OLD.SALARY
```

### Mistake 2: Using OLD in an INSERT Trigger

An INSERT operation creates a new row. There is no previous row available through OLD.

Use `NEW` to access inserted values.

### Mistake 3: Trying to Modify NEW in an AFTER Trigger

An AFTER trigger executes after the row operation. It cannot assign a new value to `NEW`.

If a value must be adjusted before insertion or update, consider a suitable BEFORE trigger.

### Mistake 4: Assuming a Trigger Executes Once Per Statement

MySQL triggers execute once for every affected row.

A single UPDATE statement affecting multiple rows can therefore invoke the trigger multiple times.

### Mistake 5: Trying to Update the Triggering Table From Its Own Trigger

A trigger cannot directly modify the table that caused the trigger to execute.

Design the trigger to perform permitted operations on other tables instead.

## 12. Interview Questions and Answers

**Q1. What is the difference between BEFORE and AFTER triggers?**

BEFORE triggers execute before the row operation, while AFTER triggers execute after the row operation.

**Q2. How many trigger types are supported by MySQL based on timing and event?**

Six: BEFORE INSERT, AFTER INSERT, BEFORE UPDATE, AFTER UPDATE, BEFORE DELETE, and AFTER DELETE.

**Q3. Can we modify NEW values in a BEFORE trigger?**

Yes. Permitted NEW column values can be assigned in BEFORE INSERT and BEFORE UPDATE triggers.

**Q4. Can we modify NEW values in an AFTER trigger?**

No.

**Q5. Which reference is available in a DELETE trigger?**

OLD.

**Q6. Which references are available in an UPDATE trigger?**

Both OLD and NEW.

**Q7. Does MySQL support statement-level triggers?**

No. MySQL supports row-level triggers.

**Q8. If an UPDATE statement modifies ten rows, how many times does the matching row-level trigger execute?**

Ten times.

**Q9. Can a trigger prevent an INSERT or UPDATE operation?**

Yes. It can raise an error using SIGNAL when a specified condition is violated.

**Q10. Can a trigger execute automatically without CALL?**

Yes. A trigger executes automatically when its associated table event occurs.

## 13. Summary

- BEFORE triggers execute before the row operation.
- AFTER triggers execute after the row operation.
- MySQL supports both timings for INSERT, UPDATE, and DELETE.
- NEW represents new row values.
- OLD represents previous row values.
- BEFORE INSERT and BEFORE UPDATE triggers can assign permitted NEW values.
- MySQL triggers execute once per affected row.
- Triggers are automatic database objects and do not require an explicit CALL statement.

These concepts establish how trigger timing affects validation and follow-up operations in MySQL.
