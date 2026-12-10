# Cursors in MySQL Stored Procedures

## 1. What Is a Cursor?

A **Cursor** is a mechanism used inside a stored program to process the rows returned by a query one row at a time.

Normally, a SELECT statement returns a result set containing multiple rows. A cursor allows a stored procedure to retrieve and process those rows individually.

For example, suppose we want to process employee records from the existing `EMP` table one by one.

A cursor allows us to:
1. Execute a query that retrieves multiple rows.
2. Open the cursor for that query.
3. Fetch one row at a time.
4. Process the fetched values.
5. Continue until no more rows are available.
6. Close the cursor.

## 2. Why Do We Need Cursors?

Cursors are useful when a task requires row-by-row processing rather than a single set-based SQL operation.

Examples include:
- Processing employee records individually.
- Performing calculations for each retrieved row.
- Applying conditional logic to individual records.
- Passing values from retrieved rows into other stored-program operations.

**Important:** Whenever a set-based SQL statement can solve the problem clearly and efficiently, it is generally preferable to using a cursor. Cursors introduce additional processing overhead.

## 3. Cursor Characteristics in MySQL

MySQL stored-program cursors have the following characteristics:

1. Cursors are used inside stored programs, such as stored procedures.
2. MySQL cursors are read-only.
3. MySQL cursors are non-scrollable.
4. Rows are fetched sequentially.
5. A cursor is associated with a SELECT statement.
6. A cursor must be declared before it is opened.
7. A cursor must be opened before fetching rows.
8. A cursor should be closed after processing.

## 4. Steps Involved in Using a Cursor

There are five main steps:

1. Declare the cursor.
2. Declare a NOT FOUND handler.
3. Open the cursor.
4. Fetch rows one by one and process them.
5. Close the cursor.

The order of declarations is important.

Inside a `BEGIN ... END` block:
- Variables and conditions are declared first.
- Cursors are declared after variables and conditions.
- Handlers are declared after cursors.
- Executable statements follow all declarations.

## 5. Cursor Syntax

```sql
DECLARE cursor_name CURSOR FOR
SELECT column1, column2
FROM table_name
WHERE condition;
```

### Opening a Cursor

```sql
OPEN cursor_name;
```

### Fetching a Row

```sql
FETCH cursor_name INTO variable1, variable2;
```

### Closing a Cursor

```sql
CLOSE cursor_name;
```

### Declaring a NOT FOUND Handler

```sql
DECLARE CONTINUE HANDLER FOR NOT FOUND
    SET done = TRUE;
```

The handler detects when a FETCH operation cannot retrieve another row.

## 6. Understanding the NOT FOUND Handler

### What Is a NOT FOUND Handler?

A `NOT FOUND` handler handles a condition in which no more rows are available for a cursor FETCH operation.

When the cursor reaches the end of its result set, another FETCH cannot retrieve a row.

We use a handler to detect this situation and control the loop.

Example:

```sql
DECLARE done BOOLEAN DEFAULT FALSE;

DECLARE CONTINUE HANDLER FOR NOT FOUND
    SET done = TRUE;
```

### Explanation

- `done` is a local variable used to track whether the cursor has finished fetching rows.
- `CONTINUE` tells MySQL to continue execution after the handler runs.
- `NOT FOUND` identifies the condition to handle.
- `SET done = TRUE` marks that no more rows are available.

**Important:** A cursor FETCH that reaches the end of its result set raises a NOT FOUND condition. The handler changes `done` to TRUE so that the procedure can exit its processing loop.

## 7. Complete Cursor Example Using the EMP Table

Let's create a stored procedure that retrieves employee IDs and names from the existing `EMP` table and processes them one row at a time.

### Step 1: Create the Stored Procedure

```sql
DELIMITER //

CREATE PROCEDURE display_employees_using_cursor()
BEGIN
    DECLARE v_emp_id INT;
    DECLARE v_emp_name VARCHAR(50);
    DECLARE done BOOLEAN DEFAULT FALSE;

    DECLARE emp_cursor CURSOR FOR
        SELECT EMP_ID, F_NAME
        FROM EMP
        ORDER BY EMP_ID;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = TRUE;

    OPEN emp_cursor;

    read_loop: LOOP

        FETCH emp_cursor INTO v_emp_id, v_emp_name;

        IF done = TRUE THEN
            LEAVE read_loop;
        END IF;

        SELECT
            v_emp_id AS employee_id,
            v_emp_name AS employee_name;

    END LOOP;

    CLOSE emp_cursor;

END //

DELIMITER ;
```

### Step 2: Execute the Procedure

```sql
CALL display_employees_using_cursor();
```

The procedure retrieves the 19 existing employee records from `EMP` in ascending order of `EMP_ID`.

Each successful FETCH retrieves one employee ID and first name into the two local variables.

The SELECT statement inside the loop produces a separate result set for each employee.

### Step 3: Understand the Processing Flow

| Step | Operation | Explanation |
|---:|---|---|
| 1 | Declare variables | Creates variables to store the fetched employee ID and name. |
| 2 | Declare cursor | Defines the query that retrieves employee IDs and names. |
| 3 | Declare handler | Handles the NOT FOUND condition. |
| 4 | Open cursor | Makes the cursor result set available for fetching. |
| 5 | Fetch row | Retrieves one employee record. |
| 6 | Check done | Exits the loop if no more rows are available. |
| 7 | Process row | Displays the fetched employee details. |
| 8 | Repeat | Fetches the next employee record. |
| 9 | Close cursor | Releases the cursor. |

## 8. Understanding Cursor Execution Step by Step

Suppose the cursor query retrieves these first three employee IDs in ascending order:

| Fetch operation | EMP_ID | F_NAME |
|---:|---:|---|
| 1 | 1 | Akash |
| 2 | 2 | Prabhakaran |
| 3 | 3 | DEEP |

The cursor processes the records as follows:

### First FETCH

```sql
FETCH emp_cursor INTO v_emp_id, v_emp_name;
```

- `v_emp_id` receives `1`.
- `v_emp_name` receives `Akash`.
- `done` remains FALSE.
- The employee details are processed.

### Second FETCH

- `v_emp_id` receives `2`.
- `v_emp_name` receives `Prabhakaran`.
- The employee details are processed.

### Third FETCH

- `v_emp_id` receives `3`.
- `v_emp_name` receives `DEEP`.
- The employee details are processed.

### Final FETCH

After all 19 rows have been fetched, the next FETCH operation finds no additional row.

The NOT FOUND handler executes:

```sql
SET done = TRUE;
```

The following IF condition becomes true:

```sql
IF done = TRUE THEN
    LEAVE read_loop;
END IF;
```

The loop terminates, and the cursor is closed.

## 9. Cursor Declaration Order

MySQL requires declarations to follow a specific order inside a stored-program block.

The correct order is:

```sql
BEGIN

    -- 1. Declare variables and conditions
    DECLARE v_emp_id INT;
    DECLARE done BOOLEAN DEFAULT FALSE;

    -- 2. Declare cursors
    DECLARE emp_cursor CURSOR FOR
        SELECT EMP_ID
        FROM EMP;

    -- 3. Declare handlers
    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = TRUE;

    -- 4. Executable statements
    OPEN emp_cursor;

    -- Cursor processing statements

    CLOSE emp_cursor;

END;
```

**Important:** Do not place a cursor declaration or handler declaration after executable statements in the same block.

## 10. Cursor Properties in MySQL

### 10.1 Read-Only

MySQL stored-program cursors are read-only.

We can retrieve rows and process their values, but we cannot use the cursor itself to update or delete the current row.

### 10.2 Non-Scrollable

MySQL cursors are non-scrollable.

We cannot move backward, jump to a specific row, or revisit a previous row using cursor navigation.

Rows are fetched sequentially.

### 10.3 Asensitive

MySQL cursors are asensitive.

This means the server may or may not make a copy of the result set. Applications should not rely on a cursor being a snapshot or on seeing later changes to underlying rows.

## 11. Difference Between SELECT and Cursor

| SELECT Statement | Cursor |
|---|---|
| Retrieves a result set. | Processes a result set row by row. |
| Usually handles rows as a set. | Fetches rows individually. |
| Does not require OPEN, FETCH, and CLOSE operations. | Requires cursor lifecycle operations. |
| Suitable for ordinary data retrieval. | Useful when individual row processing is required. |

## 12. Difference Between Cursor and Loop

| Cursor | Loop |
|---|---|
| Provides a way to retrieve rows from a query one by one. | Repeats a block of statements. |
| Associated with a SELECT statement. | Can repeat statements based on conditions. |
| Uses OPEN, FETCH, and CLOSE. | Uses LOOP, WHILE, or REPEAT. |
| Requires a row-fetching mechanism. | Does not automatically retrieve database rows. |

A cursor and a loop are commonly used together: the cursor fetches rows, while the loop repeats the processing logic.

## 13. Common Mistakes

### Mistake 1: Opening the Cursor Before Declaring It

Incorrect:

```sql
OPEN emp_cursor;

DECLARE emp_cursor CURSOR FOR
SELECT EMP_ID FROM EMP;
```

Correct: Declare the cursor before executable statements, then open it.

### Mistake 2: Forgetting the NOT FOUND Handler

Without suitable end-of-data handling, the procedure will not have a controlled way to stop fetching when the result set is exhausted.

### Mistake 3: Fetching Without Opening the Cursor

Incorrect:

```sql
FETCH emp_cursor INTO v_emp_id;
```

Correct order:

```sql
OPEN emp_cursor;

FETCH emp_cursor INTO v_emp_id;

CLOSE emp_cursor;
```

### Mistake 4: Forgetting to Close the Cursor

Close the cursor after processing:

```sql
CLOSE emp_cursor;
```

### Mistake 5: Incorrect Number of FETCH Variables

If the cursor query returns two columns, the FETCH statement must provide two corresponding target variables.

Example:

```sql
SELECT EMP_ID, F_NAME
FROM EMP;
```

Corresponding FETCH:

```sql
FETCH emp_cursor INTO v_emp_id, v_emp_name;
```

### Mistake 6: Checking the End Condition After Processing an Invalid Row

Always check the handler flag immediately after FETCH and before processing the fetched values.

Correct:

```sql
FETCH emp_cursor INTO v_emp_id, v_emp_name;

IF done = TRUE THEN
    LEAVE read_loop;
END IF;

SELECT v_emp_id, v_emp_name;
```

## 14. Important Points to Remember

1. A cursor processes query results one row at a time.
2. MySQL stored-program cursors are read-only.
3. MySQL stored-program cursors are non-scrollable.
4. MySQL cursors are asensitive.
5. Declare the cursor before opening it.
6. Use `OPEN` to open the cursor.
7. Use `FETCH` to retrieve rows.
8. Use `CLOSE` to close the cursor.
9. Use a NOT FOUND handler to detect the end of the result set.
10. A cursor is commonly used with a LOOP statement.
11. Declare variables first, cursors second, and handlers third.
12. Prefer set-based SQL operations when they can perform the required task more simply and efficiently.

## 15. Interview Questions and Answers

**Q1. What is a cursor in MySQL?**

A cursor is a mechanism used in stored programs to process the rows returned by a query one at a time.

**Q2. Why do we use cursors?**

Cursors are used when we need to perform row-by-row processing on the result of a query.

**Q3. What are the steps involved in using a cursor?**

Declare the cursor, declare a suitable handler, open the cursor, fetch and process rows, and close the cursor.

**Q4. Which statement is used to declare a cursor?**

The `DECLARE cursor_name CURSOR FOR SELECT ...` statement is used.

**Q5. What is the purpose of OPEN?**

`OPEN` makes the cursor ready for fetching rows.

**Q6. What is the purpose of FETCH?**

`FETCH` retrieves the next available row from the cursor result set and assigns its column values to variables.

**Q7. What is the purpose of CLOSE?**

`CLOSE` closes the cursor after processing is complete.

**Q8. What is a NOT FOUND handler?**

It handles a condition in which a FETCH operation cannot retrieve another row.

**Q9. Are MySQL cursors read-only?**

Yes. MySQL stored-program cursors are read-only.

**Q10. Are MySQL cursors scrollable?**

No. MySQL stored-program cursors are non-scrollable and fetch rows sequentially.

**Q11. What is an asensitive cursor?**

An asensitive cursor may or may not use a copy of the underlying result set. Its behavior should not be treated as a guaranteed snapshot.

**Q12. Can we use a cursor inside a loop?**

Yes. A cursor is commonly used inside a loop to fetch and process rows one at a time.

**Q13. Can we update a row directly through a MySQL cursor?**

No. MySQL stored-program cursors are read-only.

**Q14. What is the difference between a cursor and a loop?**

A cursor retrieves query rows one at a time, whereas a loop repeatedly executes statements. They are commonly used together.

**Q15. Should we always use cursors for processing multiple rows?**

No. Set-based SQL operations are generally preferable when they can perform the required operation efficiently. Cursors are useful when individual row processing is necessary.

