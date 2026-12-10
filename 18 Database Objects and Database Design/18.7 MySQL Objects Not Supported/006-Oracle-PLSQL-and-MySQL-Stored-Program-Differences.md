# Oracle PL/SQL and MySQL Stored Program Differences

## 1. Introduction

Oracle and MySQL both support procedural SQL programming inside the database.

However, they use different programming languages, syntax, declarations, and execution rules.

Oracle uses **PL/SQL (Procedural Language/SQL)**.

MySQL provides its own stored program language through:

- Stored Procedures.
- Stored Functions.
- Triggers.
- Events.

Although both databases support procedural programming, MySQL does not support Oracle's PL/SQL language and its complete programming environment.

When migrating from Oracle to MySQL, PL/SQL programs must be reviewed and rewritten using MySQL stored program syntax.

## 2. What Is PL/SQL in Oracle?

PL/SQL is Oracle's procedural extension to SQL.

It combines SQL statements with programming constructs.

It supports:

1. Variables.
2. Constants.
3. Conditional statements.
4. Loops.
5. Cursors.
6. Exception handling.
7. Procedures.
8. Functions.
9. Packages.
10. Triggers.

PL/SQL allows developers to write procedural logic that interacts with Oracle database objects.

### Example: Basic PL/SQL Block

```sql
SET SERVEROUTPUT ON;

DECLARE
    v_message VARCHAR2(100);
BEGIN
    v_message := 'Hello from Oracle PL/SQL';

    DBMS_OUTPUT.PUT_LINE(v_message);
END;
/
```

Explanation:

- `DECLARE` introduces the declaration section.
- `v_message` is a variable.
- `BEGIN` starts the executable section.
- `:=` assigns a value.
- `DBMS_OUTPUT.PUT_LINE` displays output.
- `END` terminates the block.
- `/` executes the completed block in clients such as SQL*Plus and compatible tools.

## 3. What Are Stored Programs in MySQL?

MySQL supports procedural programming through stored programs.

A stored program contains SQL statements and procedural logic that are stored in the database.

Important MySQL stored programs include:

| Stored Program | Purpose |
|---|---|
| Stored Procedure | Performs reusable database operations |
| Stored Function | Returns a value and can be used in expressions |
| Trigger | Executes automatically in response to supported table events |
| Event | Executes SQL statements according to a schedule |

MySQL supports variables, conditions, loops, cursors, and handlers inside applicable stored programs.

### Example: Basic MySQL Stored Procedure

```sql
DELIMITER //

CREATE PROCEDURE display_message()
BEGIN
    DECLARE v_message VARCHAR(100);

    SET v_message = 'Hello from MySQL';

    SELECT v_message AS MESSAGE;
END //

DELIMITER ;
```

Execute the procedure:

```sql
CALL display_message();
```

Output:

| MESSAGE |
|---|
| Hello from MySQL |

Explanation:

- `DELIMITER //` changes the client delimiter.
- `CREATE PROCEDURE` creates a stored procedure.
- `BEGIN` starts the procedure body.
- `DECLARE` declares a local variable.
- `SET` assigns a value.
- `SELECT` returns the result.
- `END` closes the procedure body.
- `DELIMITER ;` restores the delimiter.

**Important:** `DELIMITER` is a command understood by MySQL client tools. It is not a SQL statement executed by the MySQL server.

## 4. Oracle PL/SQL vs MySQL Stored Programs

| Feature | Oracle | MySQL |
|---|---|---|
| Procedural language | PL/SQL | MySQL stored program language |
| Anonymous blocks | Supported | No direct equivalent to Oracle's general anonymous PL/SQL blocks |
| Variables | Supported | Supported |
| Constants | Supported | Supported |
| Conditional statements | IF, CASE | IF, CASE |
| Loops | LOOP, WHILE, FOR | LOOP, WHILE, REPEAT |
| Stored procedures | Supported | Supported |
| Stored functions | Supported | Supported |
| Triggers | Supported | Supported |
| Scheduled execution | DBMS_SCHEDULER | Event Scheduler |
| Cursors | Supported | Supported, with limitations |
| Exception handling | EXCEPTION section | DECLARE HANDLER |
| Packages | Supported | No native equivalent |
| Object types | Supported | No equivalent to Oracle object-relational types |

## 5. Variables and Assignment

Both Oracle and MySQL support variables, but their declaration and assignment syntax differ.

### 5.1 Oracle Variables

Oracle declares local variables in the `DECLARE` section.

Example:

```sql
DECLARE
    v_salary NUMBER(10,2);
BEGIN
    v_salary := 35000;

    DBMS_OUTPUT.PUT_LINE(v_salary);
END;
/
```

Important points:

- `NUMBER` is an Oracle numeric data type.
- `:=` assigns a value.
- Local variables are declared before `BEGIN`.

### 5.2 MySQL Variables

MySQL stored programs declare local variables using `DECLARE`.

Example:

```sql
DELIMITER //

CREATE PROCEDURE display_salary()
BEGIN
    DECLARE v_salary DECIMAL(10,2);

    SET v_salary = 35000;

    SELECT v_salary AS SALARY;
END //

DELIMITER ;
```

Important points:

- `DECIMAL` is a MySQL numeric data type.
- `DECLARE` declares the local variable.
- `SET` assigns a value.
- Local variables must be declared at the beginning of their block, before executable statements.

### Main Difference

| Oracle | MySQL |
|---|---|
| `NUMBER(10,2)` | `DECIMAL(10,2)` |
| `v_salary := 35000;` | `SET v_salary = 35000;` |

## 6. Conditional Statements

Both databases support conditional execution.

### 6.1 Oracle IF Statement

```sql
DECLARE
    v_salary NUMBER := 35000;
BEGIN
    IF v_salary >= 30000 THEN
        DBMS_OUTPUT.PUT_LINE('High Salary');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Low Salary');
    END IF;
END;
/
```

### 6.2 MySQL IF Statement

```sql
DELIMITER //

CREATE PROCEDURE check_salary()
BEGIN
    DECLARE v_salary DECIMAL(10,2) DEFAULT 35000;

    IF v_salary >= 30000 THEN
        SELECT 'High Salary' AS RESULT;
    ELSE
        SELECT 'Low Salary' AS RESULT;
    END IF;
END //

DELIMITER ;
```

Execute:

```sql
CALL check_salary();
```

Both databases support IF and ELSE logic, but the output mechanisms and surrounding syntax differ.

## 7. Looping Statements

Both databases support loops to execute statements repeatedly.

However, the available syntax and behavior differ.

### 7.1 Oracle Loop

Oracle supports:

- Basic LOOP.
- WHILE LOOP.
- FOR LOOP.

Example:

```sql
DECLARE
    v_count NUMBER := 1;
BEGIN
    WHILE v_count <= 3 LOOP
        DBMS_OUTPUT.PUT_LINE(v_count);

        v_count := v_count + 1;
    END LOOP;
END;
/
```

### 7.2 MySQL Loop

MySQL supports:

- LOOP.
- WHILE.
- REPEAT.

Example:

```sql
DELIMITER //

CREATE PROCEDURE display_numbers()
BEGIN
    DECLARE v_count INT DEFAULT 1;

    WHILE v_count <= 3 DO
        SELECT v_count AS NUMBER;

        SET v_count = v_count + 1;
    END WHILE;
END //

DELIMITER ;
```

Execute:

```sql
CALL display_numbers();
```

**Important Difference:** Oracle supports numeric FOR loops directly. MySQL does not provide the same PL/SQL numeric FOR-loop syntax. A MySQL WHILE, LOOP, or REPEAT construct can be used instead.

## 8. Exception Handling and Error Handling

Both databases provide mechanisms to handle errors during procedural execution.

However, their syntax is different.

### 8.1 Oracle Exception Handling

Oracle uses an `EXCEPTION` section.

Example:

```sql
DECLARE
    v_result NUMBER;
BEGIN
    v_result := 10 / 0;

EXCEPTION
    WHEN ZERO_DIVIDE THEN
        DBMS_OUTPUT.PUT_LINE('Division by zero is not allowed');
END;
/
```

Explanation:

- `EXCEPTION` begins the exception-handling section.
- `WHEN ZERO_DIVIDE` handles the division-by-zero exception.
- The exception handler executes when that error occurs.

### 8.2 MySQL Error Handling

MySQL uses condition handlers declared inside stored program blocks.

Example:

```sql
DELIMITER //

CREATE PROCEDURE handle_error()
BEGIN
    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
        SELECT 'An SQL error occurred' AS MESSAGE;

    SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Example error';
END //

DELIMITER ;
```

Execute:

```sql
CALL handle_error();
```

The handler catches the raised SQL exception and executes its handler statement.

### Main Difference

| Oracle | MySQL |
|---|---|
| `EXCEPTION` section | `DECLARE HANDLER` |
| `WHEN ZERO_DIVIDE` | Condition handlers |
| `RAISE` | `SIGNAL` |
| `RAISE_APPLICATION_ERROR` | `SIGNAL SQLSTATE` |

MySQL supports `DECLARE EXIT HANDLER` and `DECLARE CONTINUE HANDLER`, among other handler forms.

## 9. Cursors

A cursor processes query results row by row.

Both Oracle and MySQL support cursors in stored programs.

### 9.1 Oracle Cursor

Oracle supports implicit and explicit cursors.

Example:

```sql
DECLARE
    CURSOR emp_cursor IS
        SELECT EMP_ID, F_NAME
        FROM EMP;

    v_emp_id EMP.EMP_ID%TYPE;
    v_name EMP.F_NAME%TYPE;

BEGIN
    OPEN emp_cursor;

    LOOP
        FETCH emp_cursor
        INTO v_emp_id, v_name;

        EXIT WHEN emp_cursor%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(v_emp_id || ' ' || v_name);
    END LOOP;

    CLOSE emp_cursor;
END;
/
```

### 9.2 MySQL Cursor

MySQL stored programs support explicit cursors.

Example:

```sql
DELIMITER //

CREATE PROCEDURE display_employees()
BEGIN
    DECLARE v_emp_id INT;
    DECLARE v_name VARCHAR(50);
    DECLARE v_done INT DEFAULT 0;

    DECLARE emp_cursor CURSOR FOR
        SELECT EMP_ID, F_NAME
        FROM EMP;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_done = 1;

    OPEN emp_cursor;

    read_loop: LOOP
        FETCH emp_cursor
        INTO v_emp_id, v_name;

        IF v_done = 1 THEN
            LEAVE read_loop;
        END IF;

        SELECT v_emp_id AS EMP_ID, v_name AS F_NAME;
    END LOOP;

    CLOSE emp_cursor;
END //

DELIMITER ;
```

Execute:

```sql
CALL display_employees();
```

### Main Cursor Differences

| Oracle | MySQL |
|---|---|
| Implicit cursors | No direct equivalent to Oracle's implicit cursor attributes |
| Explicit cursors | Explicit cursors |
| `%NOTFOUND` | NOT FOUND handler |
| `%FOUND` | Handler or application logic |
| `%ROWCOUNT` | Requires separate counting logic |
| Cursor FOR loops | No equivalent direct cursor FOR-loop syntax |

MySQL cursors are read-only, non-scrollable, and asensitive.

MySQL cursor declarations must appear after local variable and condition declarations, and before handler declarations.

## 10. Procedures and Functions

Both Oracle and MySQL support stored procedures and stored functions.

However, their syntax and restrictions differ.

### 10.1 Oracle Procedure

```sql
CREATE OR REPLACE PROCEDURE display_message
AS
BEGIN
    DBMS_OUTPUT.PUT_LINE('Hello from Oracle');
END;
/
```

Execute:

```sql
EXEC display_message;
```

### 10.2 MySQL Procedure

```sql
DELIMITER //

CREATE PROCEDURE display_message()
BEGIN
    SELECT 'Hello from MySQL' AS MESSAGE;
END //

DELIMITER ;
```

Execute:

```sql
CALL display_message();
```

### 10.3 Oracle Function

```sql
CREATE OR REPLACE FUNCTION get_bonus
RETURN NUMBER
AS
BEGIN
    RETURN 5000;
END;
/
```

Call:

```sql
SELECT get_bonus()
FROM DUAL;
```

### 10.4 MySQL Function

```sql
DELIMITER //

CREATE FUNCTION get_bonus()
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN 5000;
END //

DELIMITER ;
```

Call:

```sql
SELECT get_bonus();
```

### Main Differences

| Feature | Oracle | MySQL |
|---|---|---|
| Procedure creation | `CREATE PROCEDURE` | `CREATE PROCEDURE` |
| Function creation | `CREATE FUNCTION` | `CREATE FUNCTION` |
| Procedure execution | `EXEC` or PL/SQL call | `CALL` |
| Function return declaration | `RETURN datatype` | `RETURNS datatype` |
| Function return statement | `RETURN value` | `RETURN value` |
| Function parameters | IN, OUT, IN OUT | Input parameters only |

MySQL stored functions do not support OUT and INOUT parameters.

MySQL also imposes restrictions on stored functions, including restrictions on returning result sets and transaction control.

## 11. Triggers

A trigger executes automatically when a supported database event occurs.

Both Oracle and MySQL support triggers, but their capabilities differ.

### 11.1 Oracle Trigger

```sql
CREATE OR REPLACE TRIGGER before_emp_insert
BEFORE INSERT ON EMP
FOR EACH ROW
BEGIN
    DBMS_OUTPUT.PUT_LINE('New employee record is being inserted');
END;
/
```

### 11.2 MySQL Trigger

```sql
DELIMITER //

CREATE TRIGGER before_emp_insert
BEFORE INSERT ON EMP
FOR EACH ROW
BEGIN
    SET @message = 'New employee record is being inserted';
END //

DELIMITER ;
```

### Main Differences

| Feature | Oracle | MySQL |
|---|---|---|
| BEFORE triggers | Supported | Supported |
| AFTER triggers | Supported | Supported |
| Row-level triggers | Supported | Supported |
| Statement-level triggers | Supported | Not supported |
| INSTEAD OF triggers | Supported for applicable views | Not supported |
| Compound triggers | Supported | No direct equivalent |

MySQL triggers are associated with a table and execute for each affected row.

They support `OLD` and `NEW` references according to the trigger event.

## 12. Scheduling and Events

Oracle and MySQL both provide mechanisms for scheduled database tasks.

However, they use different facilities.

### 12.1 Oracle DBMS_SCHEDULER

Oracle provides the `DBMS_SCHEDULER` package for creating and managing scheduled jobs.

It supports scheduling database operations according to configured schedules.

### 12.2 MySQL Event Scheduler

MySQL provides the Event Scheduler.

Example:

```sql
CREATE EVENT daily_event
ON SCHEDULE EVERY 1 DAY
DO
    INSERT INTO event_log(message)
    VALUES ('Daily event executed');
```

The example assumes that an `event_log` table with a compatible `message` column already exists.

### Main Difference

| Oracle | MySQL |
|---|---|
| `DBMS_SCHEDULER` | Event Scheduler |
| Scheduler jobs | Events |
| Scheduler package | CREATE EVENT, ALTER EVENT, DROP EVENT |
| Rich job scheduling facilities | SQL event scheduling facilities |

MySQL events and Oracle scheduler jobs are not identical. Their capabilities, scheduling options, and management facilities differ.

## 13. Data Type Differences

Oracle and MySQL use different data types.

Some common comparisons are:

| Oracle Data Type | MySQL Alternative |
|---|---|
| `NUMBER` | `DECIMAL`, `NUMERIC`, or integer types |
| `VARCHAR2` | `VARCHAR` |
| `CHAR` | `CHAR` |
| `DATE` | `DATE` or `DATETIME`, depending on required semantics |
| `CLOB` | `LONGTEXT` or another suitable text type |
| `BLOB` | `BLOB` |
| `RAW` | `BINARY` or `VARBINARY` |

These are possible migration mappings, not universal one-to-one replacements.

For example, Oracle `DATE` stores both date and time information, while MySQL `DATE` stores only a date. MySQL `DATETIME` may be more appropriate when Oracle date-and-time behavior is required.

Data types, precision, character sets, and NULL behavior must be reviewed during migration.

## 14. Important Oracle Features Without Direct MySQL Equivalents

Some Oracle PL/SQL features do not have direct native MySQL equivalents.

| Oracle Feature | MySQL Situation |
|---|---|
| PL/SQL anonymous blocks | No direct equivalent for general anonymous procedural blocks |
| Packages | No native package object |
| Package variables | No direct package-level equivalent |
| Package initialization | No direct equivalent |
| `%TYPE` | No direct equivalent |
| `%ROWTYPE` | No direct equivalent |
| REF CURSOR | No direct equivalent |
| BULK COLLECT | No direct equivalent |
| FORALL | No direct equivalent |
| Autonomous transactions | No direct equivalent |
| DBMS_OUTPUT | No direct equivalent |
| DBMS_SCHEDULER | MySQL Event Scheduler provides different functionality |
| Oracle exception model | MySQL condition handlers and SIGNAL |

These features may require redesign, application-level logic, or alternative MySQL programming techniques.

## 15. Important MySQL Features and Syntax to Remember

When converting PL/SQL programs to MySQL, remember these syntax differences.

| Requirement | Oracle | MySQL |
|---|---|---|
| Assign a value | `:=` | `SET variable = value;` |
| Start a block | `BEGIN` | `BEGIN` |
| End a block | `END;` | `END` |
| Display output | `DBMS_OUTPUT.PUT_LINE` | `SELECT` for returning query results |
| Raise an error | `RAISE` | `SIGNAL` |
| Handle errors | `EXCEPTION` | `DECLARE HANDLER` |
| Leave a loop | `EXIT` | `LEAVE` |
| Skip loop iteration | `CONTINUE` | `ITERATE` |
| Call a procedure | `EXEC` or PL/SQL call | `CALL` |
| Function declaration | `RETURN datatype` | `RETURNS datatype` |
| Separate procedure statements in a client script | `/` in SQL*Plus workflows | Client delimiter such as `DELIMITER //` |
| Date retrieval | `SYSDATE` | `NOW()` or `CURRENT_TIMESTAMP()` depending on required behavior |

## 16. Oracle PL/SQL Migration to MySQL

PL/SQL code cannot usually be copied directly into MySQL.

It must be analyzed and rewritten.

Recommended migration steps:

### Step 1: Identify PL/SQL Objects

List:

- Procedures.
- Functions.
- Triggers.
- Packages.
- Scheduler jobs.
- Cursors.
- Exception handlers.

### Step 2: Review Variables and Data Types

Convert Oracle data types to suitable MySQL data types.

Review precision, scale, length, and date/time behavior.

### Step 3: Convert Conditional Statements

Rewrite Oracle IF and CASE logic using MySQL stored program syntax.

### Step 4: Convert Loops

Replace Oracle-specific FOR loops and other loop constructs with suitable MySQL LOOP, WHILE, or REPEAT logic.

### Step 5: Convert Exception Handling

Rewrite Oracle exception sections using MySQL handlers and, where required, SIGNAL or RESIGNAL.

### Step 6: Convert Procedures and Functions

Review parameters, return values, SQL restrictions, and calling conventions.

### Step 7: Convert Triggers

Review row-level behavior and replace unsupported statement-level or INSTEAD OF trigger logic using an appropriate design.

### Step 8: Convert Scheduler Jobs

Evaluate whether MySQL events or an external scheduling system is appropriate.

### Step 9: Test the Converted Programs

Test:

- Normal execution.
- Boundary conditions.
- NULL values.
- Invalid inputs.
- SQL errors.
- Transaction behavior.
- Performance.
- Concurrent execution.

## 17. Common Mistakes

### Mistake 1: Assuming MySQL Supports PL/SQL

MySQL has its own stored program language. Oracle PL/SQL syntax cannot be used directly.

### Mistake 2: Using Oracle Assignment Syntax Everywhere

Oracle commonly uses `:=`, whereas MySQL stored programs commonly use `SET variable = value`.

### Mistake 3: Assuming MySQL Supports Packages

MySQL does not provide Oracle-style package objects.

### Mistake 4: Assuming Both Databases Have the Same Exception Handling

Oracle uses an EXCEPTION section, whereas MySQL uses declared handlers.

### Mistake 5: Assuming MySQL Supports Statement-Level Triggers

MySQL triggers execute for each affected row, not once per SQL statement.

### Mistake 6: Assuming Every Oracle Data Type Has an Exact MySQL Equivalent

Some data types require careful mapping and application-level changes.

### Mistake 7: Copying PL/SQL Code Without Testing

Even when similar SQL syntax exists, execution behavior and restrictions may differ.

## 18. Interview Questions and Answers

### Q1. What is PL/SQL?

**Answer:**

PL/SQL is Oracle's procedural extension to SQL. It supports variables, conditions, loops, cursors, exception handling, procedures, and functions.

### Q2. Does MySQL support PL/SQL?

**Answer:**

No. MySQL has its own stored program language and does not execute Oracle PL/SQL directly.

### Q3. What are MySQL stored programs?

**Answer:**

MySQL stored programs include stored procedures, stored functions, triggers, and events.

### Q4. What is the difference between Oracle and MySQL variable assignment?

**Answer:**

Oracle commonly uses `:=`, whereas MySQL uses `SET variable = value` for local variable assignment.

### Q5. How does Oracle handle exceptions?

**Answer:**

Oracle uses an EXCEPTION section with WHEN clauses.

### Q6. How does MySQL handle errors in stored programs?

**Answer:**

MySQL uses condition handlers declared with `DECLARE HANDLER`.

### Q7. What is the difference between Oracle and MySQL triggers?

**Answer:**

Oracle supports row-level and statement-level triggers, while MySQL supports row-level triggers.

### Q8. Does MySQL support packages?

**Answer:**

No. MySQL does not provide Oracle-style package objects.

### Q9. What is the difference between Oracle DBMS_SCHEDULER and MySQL Event Scheduler?

**Answer:**

Both provide scheduled task execution, but their features, syntax, and management capabilities differ.

### Q10. Can Oracle PL/SQL programs be migrated directly to MySQL?

**Answer:**

No. They must be analyzed and rewritten using MySQL stored program syntax and supported functionality.

## 19. Summary

Oracle uses PL/SQL for procedural database programming.

MySQL provides its own stored program language through procedures, functions, triggers, and events.

Both databases support important programming concepts such as:

- Variables.
- Conditional statements.
- Loops.
- Cursors.
- Error handling.
- Procedures.
- Functions.
- Triggers.
- Scheduled execution.

However, their syntax, features, restrictions, and execution behavior are different.

**Final Understanding:**

PL/SQL is Oracle's procedural language, not a common language shared by Oracle and MySQL. MySQL supports procedural database programming, but Oracle PL/SQL programs must be rewritten and adapted when migrating to MySQL.
