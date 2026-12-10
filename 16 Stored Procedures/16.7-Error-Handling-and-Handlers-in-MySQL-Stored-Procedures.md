# Error Handling and Handlers in MySQL Stored Procedures

## 1. What Is Error Handling?

Error handling is the process of identifying and managing errors or exceptional conditions that occur while a stored procedure is executing.

A stored procedure may encounter different situations, such as:

- A query does not return any rows.
- A query returns more than one row when only one is expected.
- A duplicate value violates a unique constraint.
- A database operation violates a foreign key constraint.
- An SQL statement encounters an error.

Without appropriate error handling, an error can interrupt the normal execution of a stored procedure.

MySQL provides handlers and condition declarations to manage these situations.

## 2. What Is a Handler?

A **Handler** is a stored-program declaration that specifies what MySQL should do when a particular condition occurs.

A handler can respond to:

- SQL errors.
- SQL warnings.
- NOT FOUND conditions.
- Specific MySQL error numbers.
- Specific SQLSTATE values.

### Basic Syntax

```sql
DECLARE handler_action HANDLER
FOR condition_value
    statement;
```

### Explanation

| Component | Explanation |
|---|---|
| `DECLARE` | Declares a handler. |
| `handler_action` | Specifies how execution should continue. |
| `HANDLER` | Declares the condition-handling action. |
| `condition_value` | Specifies the condition to handle. |
| `statement` | Specifies the action to execute when the condition occurs. |

## 3. Types of Handler Actions

MySQL supports two main handler actions:

1. `CONTINUE`
2. `EXIT`

### 3.1 CONTINUE Handler

A `CONTINUE` handler executes its handler statement and then continues execution with the statement following the statement that raised the condition.

#### Syntax

```sql
DECLARE CONTINUE HANDLER
FOR condition_value
    statement;
```

#### Example: Handle a Division by Zero Error

```sql
DELIMITER //

CREATE PROCEDURE continue_handler_example()
BEGIN
    DECLARE v_result DECIMAL(10,2) DEFAULT 0;

    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
        SET v_result = -1;

    SET v_result = 10 / 0;

    SELECT v_result AS result;
END //

DELIMITER ;
```

#### Execute the Procedure

```sql
CALL continue_handler_example();
```

**Output:**

| result |
|---:|
| -1 |

#### Explanation

1. `v_result` is initialized to `0`.
2. The handler is declared to handle SQL exceptions.
3. The division operation raises an SQL exception.
4. The CONTINUE handler executes `SET v_result = -1`.
5. Execution continues with the next statement.
6. The final SELECT displays `-1`.

**Important:** The exact behavior of an SQL expression depends on the SQL mode and condition raised. The example demonstrates handler control flow for a division-by-zero error in strict error-producing circumstances. Division by zero can instead produce a warning and a NULL result under other settings.

### 3.2 EXIT Handler

An `EXIT` handler executes its handler statement and then exits the `BEGIN ... END` block in which the handler was declared.

#### Syntax

```sql
DECLARE EXIT HANDLER
FOR condition_value
    statement;
```

#### Example: Handle an SQL Exception

```sql
DELIMITER //

CREATE PROCEDURE exit_handler_example()
BEGIN
    DECLARE v_message VARCHAR(100) DEFAULT 'Procedure started';

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SET v_message = 'An SQL exception occurred';
        SELECT v_message AS message;
    END;

    SET v_message = 'Before error';

    SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Sample error';

    SELECT 'This statement will not execute' AS message;
END //

DELIMITER ;
```

#### Execute the Procedure

```sql
CALL exit_handler_example();
```

**Output:**

| message |
|---|
| An SQL exception occurred |

The statement after `SIGNAL` is not executed because the EXIT handler exits the procedure's block.

### Difference Between CONTINUE and EXIT

| CONTINUE Handler | EXIT Handler |
|---|---|
| Handles the condition and continues execution. | Handles the condition and exits its declaring block. |
| Useful when execution should continue after handling a condition. | Useful when the current block should stop after handling a condition. |
| Does not automatically terminate the procedure. | May terminate the procedure if declared in its outermost block. |

## 4. Types of Conditions That Can Be Handled

MySQL provides several ways to specify the condition a handler should handle.

### 4.1 SQLEXCEPTION

`SQLEXCEPTION` matches SQL conditions with SQLSTATE values that begin with neither `00`, `01`, nor `02`.

It is commonly used to handle SQL errors.

#### Syntax

```sql
DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
    statement;
```

### 4.2 SQLWARNING

`SQLWARNING` matches SQL conditions whose SQLSTATE class begins with `01`.

It is used to handle SQL warnings.

#### Syntax

```sql
DECLARE CONTINUE HANDLER FOR SQLWARNING
    statement;
```

### 4.3 NOT FOUND

`NOT FOUND` matches SQL conditions whose SQLSTATE class begins with `02`.

It is commonly used with cursors when FETCH reaches the end of the result set.

#### Syntax

```sql
DECLARE CONTINUE HANDLER FOR NOT FOUND
    SET done = TRUE;
```

### Comparison

| Condition | Purpose | Common Use |
|---|---|---|
| `SQLEXCEPTION` | Handles SQL exception conditions. | General SQL error handling. |
| `SQLWARNING` | Handles SQL warning conditions. | Warning handling. |
| `NOT FOUND` | Handles no-data conditions. | Cursor end-of-data handling. |

## 5. Understanding SQLSTATE

### What Is SQLSTATE?

SQLSTATE is a five-character code that identifies the type of condition raised by an SQL statement.

It helps identify and handle specific categories of SQL conditions.

Examples:

| SQLSTATE | Meaning |
|---|---|
| `00000` | Successful completion. |
| `02000` | No data found. |
| `23000` | Integrity constraint violation. |
| `45000` | User-defined exception condition. |

### Example: Handle a Specific SQLSTATE

```sql
DELIMITER //

CREATE PROCEDURE sqlstate_handler_example()
BEGIN
    DECLARE CONTINUE HANDLER FOR SQLSTATE '45000'
        SELECT 'User-defined condition handled' AS message;

    SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Sample user-defined condition';

    SELECT 'Procedure continued' AS message;
END //

DELIMITER ;
```

### Execute the Procedure

```sql
CALL sqlstate_handler_example();
```

The handler processes the user-defined condition, and execution continues with the next statement.

The procedure produces two result sets:

1. `User-defined condition handled`
2. `Procedure continued`

## 6. Understanding MySQL Error Numbers

MySQL errors also have numeric error codes.

For example, error number `1062` represents a duplicate-entry error.

A handler can be declared for a specific MySQL error number.

### Syntax

```sql
DECLARE CONTINUE HANDLER FOR 1062
    statement;
```

### Example: Handle a Duplicate-Entry Error

The following example deliberately attempts to insert a duplicate primary key into a temporary table created inside the procedure.

```sql
DELIMITER //

CREATE PROCEDURE duplicate_error_example()
BEGIN
    DECLARE CONTINUE HANDLER FOR 1062
        SELECT 'Duplicate entry detected' AS message;

    CREATE TEMPORARY TABLE temp_emp_ids (
        emp_id INT PRIMARY KEY
    );

    INSERT INTO temp_emp_ids VALUES (1);

    INSERT INTO temp_emp_ids VALUES (1);

    SELECT * FROM temp_emp_ids;

    DROP TEMPORARY TABLE temp_emp_ids;
END //

DELIMITER ;
```

### Execute the Procedure

```sql
CALL duplicate_error_example();
```

The second INSERT raises error `1062`.

The handler displays:

| message |
|---|
| Duplicate entry detected |

Because the handler is a CONTINUE handler, execution continues. The final SELECT displays the row already inserted into the temporary table.

**Note:** The temporary table in this example is created only to demonstrate error handling. It is not an additional practice table for the repository's EMP, DEPT, and J_GRADE exercises.

## 7. DECLARE CONDITION

### What Is DECLARE CONDITION?

`DECLARE CONDITION` allows us to assign a meaningful name to a specific SQL condition.

Instead of repeatedly writing an SQLSTATE value or MySQL error number, we can refer to the condition using its declared name.

### Syntax

```sql
DECLARE condition_name CONDITION
FOR condition_value;
```

The condition value can be:
- An SQLSTATE value.
- A MySQL error number.

### Example: Declare and Handle a Named Condition

```sql
DELIMITER //

CREATE PROCEDURE named_condition_example()
BEGIN
    DECLARE duplicate_error CONDITION
        FOR 1062;

    DECLARE CONTINUE HANDLER FOR duplicate_error
        SELECT 'Duplicate entry handled' AS message;

    CREATE TEMPORARY TABLE temp_values (
        id INT PRIMARY KEY
    );

    INSERT INTO temp_values VALUES (1);

    INSERT INTO temp_values VALUES (1);

    SELECT * FROM temp_values;

    DROP TEMPORARY TABLE temp_values;
END //

DELIMITER ;
```

### Execute the Procedure

```sql
CALL named_condition_example();
```

The handler uses the condition name `duplicate_error` instead of directly specifying error number `1062`.

## 8. SIGNAL Statement

### What Is SIGNAL?

The `SIGNAL` statement is used to raise a condition explicitly from within a stored program.

It allows us to generate a user-defined error when a business rule or validation condition is not satisfied.

### Syntax

```sql
SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Your error message';
```

`45000` is commonly used for a user-defined exception.

### Example: Validate an Employee ID

We will create a procedure that checks whether an employee ID exists in the existing `EMP` table.

```sql
DELIMITER //

CREATE PROCEDURE validate_employee(
    IN p_emp_id INT
)
BEGIN
    DECLARE v_count INT DEFAULT 0;

    SELECT COUNT(*)
    INTO v_count
    FROM EMP
    WHERE EMP_ID = p_emp_id;

    IF v_count = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Employee ID does not exist';
    ELSE
        SELECT 'Employee ID exists' AS message;
    END IF;
END //

DELIMITER ;
```

### Execute with an Existing Employee ID

```sql
CALL validate_employee(10);
```

**Output:**

| message |
|---|
| Employee ID exists |

### Execute with a Non-Existing Employee ID

```sql
CALL validate_employee(999);
```

The procedure raises a user-defined error with the message:

```text
Employee ID does not exist
```

The value `999` is used only as a lookup value; no table records are inserted or modified.

## 9. RESIGNAL Statement

### What Is RESIGNAL?

The `RESIGNAL` statement is used inside a handler to raise the condition that the handler is currently handling.

It allows us to handle a condition temporarily and then pass it back to the caller or an enclosing handler.

### Syntax

```sql
RESIGNAL;
```

It can also be used with condition information:

```sql
RESIGNAL
    SET MESSAGE_TEXT = 'Updated error message';
```

### Example: Handle and Re-raise an Error

```sql
DELIMITER //

CREATE PROCEDURE resignal_example()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SELECT 'Error handled and re-raised' AS message;
        RESIGNAL;
    END;

    SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Original error message';
END //

DELIMITER ;
```

### Execute the Procedure

```sql
CALL resignal_example();
```

The handler displays its message and then `RESIGNAL` passes the handled condition back to the caller.

The CALL statement therefore ends with the raised SQL error.

**Important:** RESIGNAL is used inside a handler. It is not a replacement for SIGNAL.

## 10. Handler Declaration Order

Declarations inside a `BEGIN ... END` block must follow a specific order:

1. Local variables and named conditions.
2. Cursors.
3. Handlers.
4. Executable statements.

Example:

```sql
BEGIN
    DECLARE v_count INT DEFAULT 0;

    DECLARE no_data CONDITION
        FOR SQLSTATE '02000';

    DECLARE CONTINUE HANDLER FOR no_data
        SET v_count = 0;

    -- Executable statements
END;
```

Do not declare variables, conditions, cursors, or handlers after executable statements in the same block.

## 11. Difference Between SIGNAL and RESIGNAL

| SIGNAL | RESIGNAL |
|---|---|
| Raises a condition explicitly. | Re-raises a condition being handled. |
| Can be used to create a user-defined error. | Used inside a handler. |
| Can be used to raise a condition such as SQLSTATE `45000`. | Can pass the original condition or modify its information. |
| Does not require an existing handled condition. | Requires an active handler condition. |

## 12. Common Mistakes

### Mistake 1: Confusing CONTINUE and EXIT

- `CONTINUE` resumes execution after the statement that raised the condition.
- `EXIT` leaves the block where the handler was declared.

### Mistake 2: Declaring a Handler After Executable Statements

Incorrect:

```sql
BEGIN
    SELECT 1;

    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
        SELECT 'Error';
END;
```

Correct:

```sql
BEGIN
    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
        SELECT 'Error';

    SELECT 1;
END;
```

### Mistake 3: Using RESIGNAL Outside a Handler

`RESIGNAL` must be used within an active handler.

Use `SIGNAL` when you need to raise a new condition explicitly.

### Mistake 4: Assuming Every Missing Row Is an SQL Exception

A SELECT ... INTO statement that returns no rows raises a NOT FOUND condition, not a general SQLEXCEPTION condition.

Use an appropriate NOT FOUND handler when handling this situation.

### Mistake 5: Ignoring the Difference Between Errors and Warnings

`SQLEXCEPTION` and `SQLWARNING` represent different SQL condition classes.

Choose the appropriate handler according to the condition you want to manage.

## 13. Important Points to Remember

1. A handler manages conditions raised during stored-program execution.
2. MySQL supports CONTINUE and EXIT handlers.
3. CONTINUE resumes execution after the statement that raised the condition.
4. EXIT leaves the block in which the handler was declared.
5. SQLEXCEPTION handles SQL exception conditions.
6. SQLWARNING handles SQL warning conditions.
7. NOT FOUND handles no-data conditions.
8. DECLARE CONDITION creates a named condition.
9. SIGNAL raises a condition explicitly.
10. RESIGNAL re-raises a condition from within a handler.
11. Handler declarations must appear after variable, condition, and cursor declarations.
12. A handler can be declared for a specific MySQL error number or SQLSTATE.

## 14. Interview Questions and Answers

**Q1. What is error handling in MySQL stored procedures?**

Error handling is the process of identifying and managing SQL errors, warnings, and other conditions that occur during procedure execution.

**Q2. What is a handler?**

A handler specifies the action MySQL should take when a particular condition occurs.

**Q3. What are the two main types of handler actions?**

`CONTINUE` and `EXIT`.

**Q4. What is the difference between CONTINUE and EXIT handlers?**

CONTINUE handles the condition and resumes execution after the statement that raised it. EXIT handles the condition and leaves the block in which the handler was declared.

**Q5. What is SQLEXCEPTION?**

It is a condition class that matches SQL exceptions other than successful completion, warnings, and NOT FOUND conditions.

**Q6. What is SQLWARNING?**

It matches SQL conditions whose SQLSTATE class begins with `01`.

**Q7. What is NOT FOUND?**

It matches SQL conditions whose SQLSTATE class begins with `02`. It is commonly used to handle the end of cursor results.

**Q8. What is SQLSTATE?**

SQLSTATE is a five-character code used to identify the type of SQL condition.

**Q9. What is DECLARE CONDITION?**

It assigns a meaningful name to a specified SQLSTATE value or MySQL error number.

**Q10. What is SIGNAL?**

SIGNAL explicitly raises an SQL condition, commonly a user-defined error.

**Q11. What is RESIGNAL?**

RESIGNAL re-raises the condition currently being handled, optionally with modified condition information.

**Q12. Can a handler handle a specific MySQL error number?**

Yes. A handler can be declared for a specific MySQL error number, such as `1062`.

**Q13. What is the purpose of a CONTINUE handler in cursor processing?**

It can handle the NOT FOUND condition, set a flag, and allow the procedure to check that flag and exit its cursor loop.

**Q14. Where should handlers be declared inside a stored procedure?**

After local variable, condition, and cursor declarations, but before executable statements in the same block.

