# Error Handling and Handlers in MySQL Functions

## 1. Introduction

Error handling is the process of identifying and responding to conditions that occur while a stored function is executing.

A MySQL stored function may encounter conditions such as:

- A query returning no rows.
- A query returning multiple rows when only one is expected.
- A division-by-zero condition.
- A duplicate-key error.
- Other SQL errors or warnings.

MySQL provides **DECLARE ... HANDLER** to handle specified conditions inside stored programs.

Handlers allow a function to respond to a condition instead of always terminating immediately.

## 2. What Is a Handler?

A handler is a declaration that specifies what MySQL should do when a particular condition occurs.

### Syntax

```sql
DECLARE handler_action HANDLER
FOR condition_value
    statement;
```

### Explanation

| Component | Explanation |
|---|---|
| `DECLARE` | Declares a handler. |
| `handler_action` | Specifies CONTINUE or EXIT. |
| `HANDLER` | Declares the handler. |
| `FOR` | Introduces the condition to handle. |
| `condition_value` | Specifies the condition that activates the handler. |
| `statement` | Specifies the action performed by the handler. |

A handler must be declared inside a compound block.

## 3. Types of Handlers

MySQL supports two main handler actions:

1. `CONTINUE`
2. `EXIT`

### 3.1 CONTINUE Handler

A CONTINUE handler handles the condition and continues execution after the statement that caused the condition.

### Syntax

```sql
DECLARE CONTINUE HANDLER
FOR condition_value
    statement;
```

### Example

```sql
DELIMITER //

CREATE FUNCTION get_employee_salary_safe(
    p_emp_id INT
)
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
    DECLARE v_salary DECIMAL(10,2) DEFAULT 0;

    DECLARE CONTINUE HANDLER
    FOR NOT FOUND
        SET v_salary = 0;

    SELECT SALARY
    INTO v_salary
    FROM EMP
    WHERE EMP_ID = p_emp_id;

    RETURN v_salary;
END //

DELIMITER ;
```

Calling the function for an existing employee:

```sql
SELECT get_employee_salary_safe(10);
```

Output:

| get_employee_salary_safe(10) |
|---:|
| 53000.00 |

Calling the function for an employee ID that does not exist:

```sql
SELECT get_employee_salary_safe(-1);
```

Output:

| get_employee_salary_safe(-1) |
|---:|
| 0.00 |

### Explanation

1. The function declares a local variable `v_salary`.
2. The variable is initially set to zero.
3. A CONTINUE handler is declared for the `NOT FOUND` condition.
4. The SELECT statement searches for the supplied employee ID.
5. If a matching record is found, its salary is assigned to `v_salary`.
6. If no matching record is found, the handler sets `v_salary` to zero.
7. Execution continues after the SELECT statement.
8. The function returns `v_salary`.

**Important:** The example deliberately uses zero as a fallback value. In a real application, zero may be confused with a genuine salary value. Choose a return design that clearly represents the absence of a matching record.

### 3.2 EXIT Handler

An EXIT handler handles the specified condition and terminates the compound block in which the handler was declared.

Execution continues after that block, if there is an enclosing block.

### Syntax

```sql
DECLARE EXIT HANDLER
FOR condition_value
    statement;
```

### Example

```sql
DELIMITER //

CREATE FUNCTION get_employee_salary_exit(
    p_emp_id INT
)
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
    DECLARE v_salary DECIMAL(10,2) DEFAULT NULL;

    DECLARE EXIT HANDLER
    FOR NOT FOUND
    BEGIN
        SET v_salary = NULL;
    END;

    SELECT SALARY
    INTO v_salary
    FROM EMP
    WHERE EMP_ID = p_emp_id;

    RETURN v_salary;
END //

DELIMITER ;
```

Calling the function:

```sql
SELECT get_employee_salary_exit(10);
```

Output:

| get_employee_salary_exit(10) |
|---:|
| 53000.00 |

For a non-existing employee ID:

```sql
SELECT get_employee_salary_exit(-1);
```

The function returns `NULL`.

### Explanation

When the SELECT statement finds no matching row:

1. MySQL activates the EXIT handler.
2. The handler assigns `NULL` to `v_salary`.
3. The handler terminates the function's compound block.
4. Execution continues after the block, if an enclosing block exists.
5. In this example, the function block is the outermost block, so the function terminates and returns its declared result using the handler's exit path.

## 4. Difference Between CONTINUE and EXIT Handlers

| CONTINUE Handler | EXIT Handler |
|---|---|
| Handles the condition and continues execution. | Handles the condition and exits the block where it was declared. |
| Execution resumes after the statement that raised the condition. | Execution does not resume at the statement following the condition inside that block. |
| Useful when execution can safely continue. | Useful when the current block should stop after the condition. |

## 5. Types of Conditions That Can Be Handled

MySQL supports different ways to specify a handler condition.

Common condition values include:

- `NOT FOUND`
- `SQLEXCEPTION`
- `SQLWARNING`
- A MySQL error code.
- An SQLSTATE value.
- A condition name declared using `DECLARE ... CONDITION`.

### 5.1 NOT FOUND

`NOT FOUND` represents the condition class used when a statement produces no data.

It commonly occurs when:

- A SELECT ... INTO statement returns no rows.
- A cursor FETCH operation has no more rows.

Example:

```sql
DECLARE CONTINUE HANDLER
FOR NOT FOUND
    SET v_found = 0;
```

### 5.2 SQLEXCEPTION

`SQLEXCEPTION` handles SQL conditions in the exception class.

It covers SQL errors that are not in the SQLWARNING or NOT FOUND classes.

Example:

```sql
DECLARE EXIT HANDLER
FOR SQLEXCEPTION
    SET v_error = 1;
```

This is a broad handler. It should be used carefully because it may handle errors that the function should instead allow to propagate to its caller.

### 5.3 SQLWARNING

`SQLWARNING` handles SQL conditions in the warning class.

Example:

```sql
DECLARE CONTINUE HANDLER
FOR SQLWARNING
    SET v_warning = 1;
```

A warning handler should not be treated as a replacement for proper validation of input values.

## 6. Handling a Specific SQL Error

A handler can be declared for a specific MySQL error number.

For example, MySQL error `1062` represents a duplicate-entry error for a unique key.

### General Syntax

```sql
DECLARE CONTINUE HANDLER
FOR 1062
    statement;
```

A stored function is not a suitable place to demonstrate duplicate-key handling through table modifications, because stored functions have restrictions on data-changing statements.

The syntax is shown here to explain how MySQL identifies a specific error condition. Such table-modification examples are better demonstrated in stored procedures.

## 7. Declaring a Named Condition

MySQL allows us to give a name to a condition using `DECLARE ... CONDITION`.

This can make stored-program code easier to understand.

### Syntax

```sql
DECLARE condition_name CONDITION
FOR condition_value;
```

The named condition can then be used in a handler declaration.

### Example

```sql
DELIMITER //

CREATE FUNCTION get_salary_with_named_condition(
    p_emp_id INT
)
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
    DECLARE v_salary DECIMAL(10,2) DEFAULT NULL;

    DECLARE employee_not_found CONDITION
    FOR SQLSTATE '02000';

    DECLARE CONTINUE HANDLER
    FOR employee_not_found
        SET v_salary = NULL;

    SELECT SALARY
    INTO v_salary
    FROM EMP
    WHERE EMP_ID = p_emp_id;

    RETURN v_salary;
END //

DELIMITER ;
```

Calling the function:

```sql
SELECT get_salary_with_named_condition(10);
```

Output:

| get_salary_with_named_condition(10) |
|---:|
| 53000.00 |

### Explanation

1. `employee_not_found` is a named condition.
2. It represents SQLSTATE `02000`.
3. A CONTINUE handler is declared for that condition.
4. If the SELECT statement returns no row, the handler is activated.
5. The handler assigns `NULL` to the local variable.
6. Execution continues and the function returns the variable.

## 8. SQLSTATE in MySQL

SQLSTATE is a five-character code that identifies an SQL condition.

It is used to identify the type of condition raised by an SQL statement.

Example:

```sql
DECLARE CONTINUE HANDLER
FOR SQLSTATE '02000'
    SET v_salary = NULL;
```

Here, SQLSTATE `02000` identifies the `NOT FOUND` condition.

### Important Points

- SQLSTATE contains five characters.
- It is different from a MySQL numeric error code.
- The first two characters identify the condition class.
- SQLSTATE `02000` belongs to the NOT FOUND class.
- SQLSTATE `23000` represents an integrity constraint violation class.

## 9. RESIGNAL Statement

`RESIGNAL` is used inside a handler to pass a condition back to the calling context.

It is useful when a handler performs some processing but should not hide the original error.

### General Syntax

```sql
DECLARE EXIT HANDLER
FOR SQLEXCEPTION
BEGIN
    -- Additional handling statements

    RESIGNAL;
END;
```

### Explanation

1. MySQL encounters an SQL exception.
2. The handler is activated.
3. The handler can perform permitted handling operations.
4. `RESIGNAL` passes the condition onward.
5. The caller receives the condition instead of the handler silently suppressing it.

**Important:** `RESIGNAL` is useful when an error should be reported after handling. Do not use it when the intention is to suppress the condition.

## 10. DECLARE ... HANDLER Declaration Order

Inside a stored function's compound block, declarations must follow a specific order.

The general order is:

1. Local variables and named conditions.
2. Cursors.
3. Handlers.
4. Executable statements.

Example:

```sql
BEGIN
    DECLARE v_salary DECIMAL(10,2);

    DECLARE employee_not_found CONDITION
    FOR SQLSTATE '02000';

    DECLARE CONTINUE HANDLER
    FOR employee_not_found
        SET v_salary = NULL;

    SELECT SALARY
    INTO v_salary
    FROM EMP
    WHERE EMP_ID = 10;

    RETURN v_salary;
END;
```

Do not place a local variable declaration after an executable SQL statement in the same block.

## 11. Important Limitations and Precautions

1. Handlers must be declared inside a compound block.
2. A handler only handles conditions within its applicable scope.
3. CONTINUE resumes execution after the statement that raised the condition.
4. EXIT terminates the block where the handler was declared.
5. A broad SQLEXCEPTION handler can hide useful error information if it suppresses errors.
6. NOT FOUND can arise from both SELECT ... INTO and cursor FETCH operations.
7. If a function contains multiple statements that can raise NOT FOUND, a handler may catch more than the intended condition. Use nested blocks when separate handler scopes are needed.
8. Handlers do not make unsupported SQL operations valid inside stored functions.
9. Use RESIGNAL when a handled condition should still be reported to the caller.

## 12. Common Mistakes

### Mistake 1: Declaring a Handler After Executable Statements

Incorrect:

```sql
BEGIN
    SELECT SALARY
    INTO v_salary
    FROM EMP
    WHERE EMP_ID = 10;

    DECLARE CONTINUE HANDLER
    FOR NOT FOUND
        SET v_salary = NULL;
END;
```

Correct:

```sql
BEGIN
    DECLARE v_salary DECIMAL(10,2);

    DECLARE CONTINUE HANDLER
    FOR NOT FOUND
        SET v_salary = NULL;

    SELECT SALARY
    INTO v_salary
    FROM EMP
    WHERE EMP_ID = 10;
END;
```

Handlers must be declared before executable statements in the same block.

### Mistake 2: Confusing CONTINUE and EXIT

CONTINUE resumes execution after the statement that raised the condition.

EXIT terminates the block where the handler was declared.

### Mistake 3: Using SQLEXCEPTION to Handle Every Possible Condition

SQLEXCEPTION is broad. Use a more specific condition when appropriate.

### Mistake 4: Assuming NOT FOUND Means Only Cursor End

NOT FOUND can also occur when SELECT ... INTO returns no rows.

### Mistake 5: Suppressing an Error Unintentionally

A handler that catches an error and does nothing may hide a problem.

Use RESIGNAL when the condition should be passed back to the caller.

## 13. Important Points to Remember

- A handler responds to a specified SQL condition.
- CONTINUE and EXIT are the two main handler actions.
- NOT FOUND handles no-data conditions.
- SQLEXCEPTION handles SQL exceptions.
- SQLWARNING handles warnings.
- A specific MySQL error code can be used in a handler.
- Named conditions can make code more readable.
- SQLSTATE identifies SQL conditions.
- RESIGNAL passes a condition onward.
- Handler declarations must appear before executable statements in their block.

## 14. Interview Questions and Answers

**Q1. What is a handler in MySQL?**

A handler specifies what MySQL should do when a particular SQL condition occurs inside a stored program.

**Q2. What are the two main handler types?**

CONTINUE and EXIT.

**Q3. What is a CONTINUE handler?**

It handles the condition and resumes execution after the statement that raised the condition.

**Q4. What is an EXIT handler?**

It handles the condition and terminates the compound block where the handler was declared.

**Q5. What is NOT FOUND?**

It is a condition class used when a statement produces no data, such as SELECT ... INTO returning no rows.

**Q6. What is SQLEXCEPTION?**

It is a condition class used to handle SQL exceptions.

**Q7. What is SQLWARNING?**

It is a condition class used to handle SQL warnings.

**Q8. What is SQLSTATE?**

SQLSTATE is a five-character code that identifies an SQL condition.

**Q9. What is the purpose of DECLARE ... CONDITION?**

It gives a name to a condition so that the name can be used in a handler declaration.

**Q10. What is RESIGNAL?**

RESIGNAL passes a condition from a handler back to the calling context.

**Q11. Where should handlers be declared?**

After local variable and condition declarations and after cursor declarations, but before executable statements in the same block.

**Q12. Can a NOT FOUND handler handle both SELECT ... INTO and cursor FETCH conditions?**

Yes. Both can raise NOT FOUND, so handler scope should be designed carefully.

**Q13. Can handlers make unsupported statements valid inside stored functions?**

No. Handlers manage conditions; they do not remove stored-function restrictions.
