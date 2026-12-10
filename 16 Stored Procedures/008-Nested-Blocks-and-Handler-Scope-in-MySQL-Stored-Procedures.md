# Nested Blocks and Handler Scope in MySQL Stored Procedures

## 1. What Are Nested Blocks?

A nested block is a `BEGIN ... END` block placed inside another `BEGIN ... END` block.

MySQL stored procedures support nested blocks to organize program logic into smaller sections.

Each block can have its own:

- Local variables.
- Named conditions.
- Cursors.
- Handlers.
- Executable statements.

Nested blocks are useful when different sections of a stored procedure require separate variables or error-handling behavior.

## 2. Basic Syntax

```sql
DELIMITER //

CREATE PROCEDURE nested_block_example()
BEGIN
    -- Outer block declarations

    BEGIN
        -- Inner block declarations

        -- Inner block statements
    END;

    -- Outer block statements
END //

DELIMITER ;
```

### Explanation

1. The first `BEGIN` starts the outer block.
2. The inner `BEGIN` starts a nested block.
3. The inner block has its own declarations and statements.
4. The inner `END` closes the nested block.
5. The outer block continues executing.
6. The final `END` closes the procedure's main block.

## 3. Variables in Nested Blocks

A variable declared inside a block is local to that block and its nested blocks.

An inner block can access variables declared in an enclosing block.

However, a variable declared inside an inner block cannot be accessed outside that block.

### Example

```sql
DELIMITER //

CREATE PROCEDURE nested_variable_example()
BEGIN
    DECLARE v_outer INT DEFAULT 100;

    BEGIN
        DECLARE v_inner INT DEFAULT 200;

        SELECT
            v_outer AS outer_value,
            v_inner AS inner_value;
    END;

    SELECT v_outer AS outer_value;
END //

DELIMITER ;
```

### Execute

```sql
CALL nested_variable_example();
```

**First result set:**

| outer_value | inner_value |
|---:|---:|
| 100 | 200 |

**Second result set:**

| outer_value |
|---:|
| 100 |

### Explanation

- `v_outer` is declared in the outer block.
- The inner block can access `v_outer`.
- `v_inner` is declared inside the inner block.
- The inner block can access both variables.
- After the inner block ends, `v_inner` is no longer in scope.
- The outer block can still access `v_outer`.

## 4. Variable Scope and Shadowing

When an inner block declares a local variable with the same name as a variable in an enclosing block, the inner variable takes precedence within the inner block.

This is called **variable shadowing**.

### Example

```sql
DELIMITER //

CREATE PROCEDURE variable_shadowing_example()
BEGIN
    DECLARE v_value INT DEFAULT 100;

    BEGIN
        DECLARE v_value INT DEFAULT 200;

        SELECT v_value AS inner_value;
    END;

    SELECT v_value AS outer_value;
END //

DELIMITER ;
```

### Execute

```sql
CALL variable_shadowing_example();
```

**First result set:**

| inner_value |
|---:|
| 200 |

**Second result set:**

| outer_value |
|---:|
| 100 |

### Explanation

Both variables have the same name, but they belong to different blocks.

- Inside the inner block, `v_value` refers to the inner variable.
- Outside the inner block, `v_value` refers to the outer variable.
- The inner declaration does not change the outer variable.

**Important:** Avoid unnecessary variable shadowing in real procedures because it can make code difficult to understand.

## 5. Handler Scope in Nested Blocks

A handler is available within the block where it is declared and the blocks nested inside it, subject to handler precedence and scope rules.

A handler declared in an inner block is not available to statements outside that inner block.

Similarly, a handler declared in an outer block can handle applicable conditions raised in nested blocks when no more appropriate inner handler handles the condition.

### Example: Inner Block Handler

```sql
DELIMITER //

CREATE PROCEDURE inner_handler_example()
BEGIN
    BEGIN
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
            SELECT 'Inner handler executed' AS message;

        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Sample error';
    END;

    SELECT 'Outer block continued' AS message;
END //

DELIMITER ;
```

### Execute

```sql
CALL inner_handler_example();
```

**Result sets:**

First result set:

| message |
|---|
| Inner handler executed |

Second result set:

| message |
|---|
| Outer block continued |

### Explanation

1. The outer block starts.
2. The inner block starts.
3. The inner block declares a CONTINUE handler.
4. SIGNAL raises a user-defined condition.
5. The inner handler handles the condition.
6. The inner block continues and finishes.
7. The outer block executes its next statement.

The handler is declared only in the inner block.

## 6. Outer Handler and Inner Block

An outer handler can handle an applicable condition raised inside a nested block when the nested block does not provide a handler with higher precedence.

### Example

```sql
DELIMITER //

CREATE PROCEDURE outer_handler_example()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SELECT 'Outer handler executed' AS message;
    END;

    BEGIN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Sample error';
    END;

    SELECT 'This statement will not execute' AS message;
END //

DELIMITER ;
```

### Execute

```sql
CALL outer_handler_example();
```

**Output:**

| message |
|---|
| Outer handler executed |

### Explanation

1. The outer block declares an EXIT handler.
2. The inner block raises an SQL exception.
3. There is no matching handler declared in the inner block.
4. MySQL uses the applicable outer handler.
5. The EXIT handler exits the outer block.
6. The statement after the inner block is not executed.

## 7. Handler Precedence in Nested Blocks

When multiple handlers can handle the same condition, MySQL applies handler selection rules.

The main precedence order is:

1. A handler for a specific MySQL error code has higher precedence.
2. A handler for a specific SQLSTATE value has lower precedence than a MySQL error-code handler.
3. A general condition handler such as `SQLEXCEPTION`, `SQLWARNING`, or `NOT FOUND` has lower precedence than a specific error-code or SQLSTATE handler.

For applicable handlers at the same precedence level, scope also matters. An inner block's handler can take precedence over an outer block's handler.

**Important:** Handler selection is not simply based on which handler was declared first. The condition and the applicable handler scopes both matter.

## 8. Nested Blocks with Cursors and NOT FOUND Handlers

Nested blocks are particularly useful when a stored procedure contains a cursor and other statements that may also raise a NOT FOUND condition.

A NOT FOUND handler declared in the same block as a cursor can also respond to other NOT FOUND conditions in that block, such as a `SELECT ... INTO` that returns no rows.

A nested block can limit the scope of the cursor's NOT FOUND handler.

### Example: Isolating a Cursor Handler

The following procedure uses the existing `EMP` table and reads employee IDs.

```sql
DELIMITER //

CREATE PROCEDURE cursor_nested_handler_example()
BEGIN
    DECLARE v_done BOOLEAN DEFAULT FALSE;
    DECLARE v_emp_id INT;

    DECLARE emp_cursor CURSOR FOR
        SELECT EMP_ID
        FROM EMP
        ORDER BY EMP_ID;

    OPEN emp_cursor;

    read_loop: LOOP

        BEGIN
            DECLARE CONTINUE HANDLER FOR NOT FOUND
                SET v_done = TRUE;

            FETCH emp_cursor INTO v_emp_id;
        END;

        IF v_done THEN
            LEAVE read_loop;
        END IF;

        SELECT v_emp_id AS employee_id;

    END LOOP;

    CLOSE emp_cursor;
END //

DELIMITER ;
```

### Execute

```sql
CALL cursor_nested_handler_example();
```

The procedure returns the employee IDs from the existing `EMP` table, one result set per fetched row.

### Explanation

1. `v_done` is declared in the outer block.
2. The cursor is declared in the outer block.
3. The cursor is opened.
4. The loop starts.
5. An inner block is entered for each FETCH operation.
6. The inner block declares a NOT FOUND handler.
7. FETCH retrieves an employee ID into `v_emp_id`.
8. If no row is available, the handler sets `v_done` to TRUE.
9. The inner block ends, so its handler is no longer in scope.
10. The outer block checks `v_done`.
11. If the cursor has reached the end, the loop exits.
12. Otherwise, the employee ID is displayed.
13. After the loop ends, the cursor is closed.

### Why Is the Handler Declared in the Inner Block?

The inner block limits the NOT FOUND handler to the FETCH operation.

Other statements outside the inner block are not affected by this particular handler.

This is useful when a stored procedure contains multiple statements that may raise NOT FOUND conditions.

## 9. Declaration Order in Nested Blocks

Every `BEGIN ... END` block follows the same declaration-order rules.

The order is:

1. Variables and named conditions.
2. Cursors.
3. Handlers.
4. Executable statements.

### Example

```sql
BEGIN
    DECLARE v_count INT DEFAULT 0;

    DECLARE no_data CONDITION
        FOR SQLSTATE '02000';

    DECLARE emp_cursor CURSOR FOR
        SELECT EMP_ID FROM EMP;

    DECLARE CONTINUE HANDLER FOR no_data
        SET v_count = 0;

    -- Executable statements

    BEGIN
        DECLARE v_message VARCHAR(100);

        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
            SET v_message = 'Error handled';

        -- Inner block executable statements
    END;
END;
```

The inner block follows its own declaration order independently of the outer block.

## 10. Common Mistakes

### Mistake 1: Accessing an Inner Variable Outside Its Block

A local variable declared inside an inner block cannot be accessed after that block ends.

### Mistake 2: Assuming an Inner Handler Applies to the Outer Block

An inner handler is limited to its declaring block and nested blocks.

It does not handle conditions raised later in the outer block.

### Mistake 3: Declaring Handlers After Executable Statements

Handlers must be declared before executable statements in their own block.

### Mistake 4: Declaring a Broad NOT FOUND Handler in the Wrong Scope

A NOT FOUND handler may handle more than cursor end-of-data conditions.

If a block contains other statements that can raise NOT FOUND, consider using a nested block to limit the handler's scope.

### Mistake 5: Assuming an EXIT Handler Always Exits the Entire Procedure

An EXIT handler exits the block in which it was declared.

If it is declared in an inner block, the outer block can continue after that inner block ends.

## 11. Important Points to Remember

1. Nested blocks are created using `BEGIN ... END` inside another block.
2. Each block has its own declaration section.
3. Inner blocks can access variables from enclosing blocks.
4. Variables declared in an inner block cannot be accessed outside it.
5. An inner variable can shadow an outer variable with the same name.
6. Handlers are scoped to their declaring blocks and nested blocks.
7. An outer handler can handle applicable conditions raised in an inner block.
8. An inner handler can take precedence over an outer handler.
9. Handler selection depends on condition specificity and scope.
10. Nested blocks help isolate cursor NOT FOUND handling.
11. Every nested block follows the declaration-order rules.
12. An EXIT handler exits only the block in which it was declared.

## 12. Interview Questions and Answers

**Q1. What is a nested block in MySQL?**

A nested block is a `BEGIN ... END` block placed inside another `BEGIN ... END` block.

**Q2. Why are nested blocks used?**

They help organize stored-program logic and provide separate scopes for variables, conditions, cursors, and handlers.

**Q3. Can an inner block access an outer variable?**

Yes. An inner block can access variables declared in its enclosing block.

**Q4. Can an outer block access an inner variable?**

No. A variable declared inside an inner block is local to that block and its nested blocks.

**Q5. What is variable shadowing?**

Variable shadowing occurs when an inner block declares a variable with the same name as a variable in an enclosing block. The inner variable takes precedence within the inner block.

**Q6. Can an outer handler handle an error raised inside an inner block?**

Yes. An applicable outer handler can handle a condition raised inside an inner block if no more appropriate inner handler handles it.

**Q7. Can an inner handler handle an error raised outside its block?**

No. An inner handler is not in scope for statements outside its declaring block.

**Q8. What does an EXIT handler exit in a nested block?**

It exits the block in which the handler was declared, not automatically the entire procedure.

**Q9. Why are nested blocks useful with cursors?**

They can limit the scope of a NOT FOUND handler to cursor FETCH operations, preventing unrelated no-data conditions from being handled by the same cursor handler.

**Q10. Does every nested block follow declaration-order rules?**

Yes. Each block must declare variables and conditions first, cursors next, handlers after cursors, and executable statements last.
