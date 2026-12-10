# Complete Stored Procedure Example in MySQL

## 1. Introduction

In the previous topics, we learned the individual concepts used in MySQL stored procedures:

- Creating and calling stored procedures.
- IN, OUT, and INOUT parameters.
- Local variables.
- Conditional statements.
- Looping statements.
- Cursors.
- Error handling and handlers.
- Nested blocks and handler scope.
- Altering, replacing, and dropping procedures.

Now, we will understand how these concepts work together in a complete example.

This topic combines the important stored procedure concepts using the existing `EMP` table.

## 2. Requirements

We will create a stored procedure that:

1. Accepts a department ID as an IN parameter.
2. Retrieves the employees belonging to that department.
3. Uses a cursor to process employee records.
4. Uses local variables to store employee details.
5. Uses a CONTINUE handler to identify the end of cursor records.
6. Uses conditional statements to classify employee salaries.
7. Calculates the number of employees processed.
8. Returns the final employee count through an OUT parameter.

We will not insert, update, or delete any records.

## 3. Understanding the Logic Before Writing the Procedure

Before writing the complete procedure, understand the execution flow.

1. The procedure receives a department ID.
2. The cursor retrieves employee details from `EMP` for that department.
3. The cursor is opened.
4. The loop fetches one employee record at a time.
5. The NOT FOUND handler sets a flag when there are no more records.
6. The procedure checks the flag.
7. If the flag is TRUE, the loop ends.
8. Otherwise, the salary is checked using IF and ELSEIF.
9. The employee details and salary category are displayed.
10. The processed employee count is increased.
11. The cursor is closed.
12. The final count is returned through the OUT parameter.

## 4. Complete Stored Procedure

```sql
DELIMITER //

CREATE PROCEDURE process_department_employees(
    IN p_dept_id INT,
    OUT p_total_employees INT
)
BEGIN
    DECLARE v_done BOOLEAN DEFAULT FALSE;
    DECLARE v_emp_id INT;
    DECLARE v_fname VARCHAR(50);
    DECLARE v_lname VARCHAR(50);
    DECLARE v_salary DECIMAL(10,2);
    DECLARE v_salary_category VARCHAR(30);
    DECLARE v_count INT DEFAULT 0;

    DECLARE emp_cursor CURSOR FOR
        SELECT EMP_ID, F_NAME, L_NAME, SALARY
        FROM EMP
        WHERE DEPT_ID = p_dept_id
        ORDER BY EMP_ID;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_done = TRUE;

    SET p_total_employees = 0;

    OPEN emp_cursor;

    read_loop: LOOP

        FETCH emp_cursor
        INTO v_emp_id, v_fname, v_lname, v_salary;

        IF v_done THEN
            LEAVE read_loop;
        END IF;

        IF v_salary >= 50000 THEN
            SET v_salary_category = 'High Salary';

        ELSEIF v_salary >= 30000 THEN
            SET v_salary_category = 'Medium Salary';

        ELSE
            SET v_salary_category = 'Low Salary';
        END IF;

        SELECT
            v_emp_id AS EMP_ID,
            v_fname AS F_NAME,
            v_lname AS L_NAME,
            v_salary AS SALARY,
            v_salary_category AS SALARY_CATEGORY;

        SET v_count = v_count + 1;

    END LOOP;

    CLOSE emp_cursor;

    SET p_total_employees = v_count;

END //

DELIMITER ;
```

## 5. Understanding the Procedure Step by Step

### Step 1: Procedure Declaration

```sql
CREATE PROCEDURE process_department_employees(
    IN p_dept_id INT,
    OUT p_total_employees INT
)
```

We create a procedure named `process_department_employees`.

It accepts two parameters:

| Parameter | Mode | Purpose |
|---|---|---|
| `p_dept_id` | IN | Receives the department ID. |
| `p_total_employees` | OUT | Returns the number of employees processed. |

### Step 2: Declaring Local Variables

```sql
DECLARE v_done BOOLEAN DEFAULT FALSE;
DECLARE v_emp_id INT;
DECLARE v_fname VARCHAR(50);
DECLARE v_lname VARCHAR(50);
DECLARE v_salary DECIMAL(10,2);
DECLARE v_salary_category VARCHAR(30);
DECLARE v_count INT DEFAULT 0;
```

These variables store temporary values while the procedure executes.

| Variable | Purpose |
|---|---|
| `v_done` | Identifies whether the cursor has reached the end. |
| `v_emp_id` | Stores the employee ID. |
| `v_fname` | Stores the employee's first name. |
| `v_lname` | Stores the employee's last name. |
| `v_salary` | Stores the employee's salary. |
| `v_salary_category` | Stores the salary classification. |
| `v_count` | Counts the processed employees. |

### Step 3: Declaring the Cursor

```sql
DECLARE emp_cursor CURSOR FOR
    SELECT EMP_ID, F_NAME, L_NAME, SALARY
    FROM EMP
    WHERE DEPT_ID = p_dept_id
    ORDER BY EMP_ID;
```

The cursor retrieves employee records belonging to the department passed through `p_dept_id`.

It retrieves four columns:

- EMP_ID
- F_NAME
- L_NAME
- SALARY

The records are ordered by employee ID.

### Step 4: Declaring the NOT FOUND Handler

```sql
DECLARE CONTINUE HANDLER FOR NOT FOUND
    SET v_done = TRUE;
```

This handler manages the NOT FOUND condition raised when the cursor has no more records to fetch.

When that condition occurs:

```sql
SET v_done = TRUE;
```

The flag becomes TRUE.

The loop checks this flag and exits when all records have been processed.

### Step 5: Initializing the OUT Parameter

```sql
SET p_total_employees = 0;
```

The OUT parameter is initialized to zero before processing begins.

### Step 6: Opening the Cursor

```sql
OPEN emp_cursor;
```

The cursor is opened so that records can be fetched.

### Step 7: Starting the Loop

```sql
read_loop: LOOP
```

The labeled LOOP starts.

It repeatedly fetches employee records until the loop is exited using `LEAVE`.

### Step 8: Fetching Employee Records

```sql
FETCH emp_cursor
INTO v_emp_id, v_fname, v_lname, v_salary;
```

The FETCH statement retrieves one row from the cursor.

The retrieved values are stored in the corresponding variables.

### Step 9: Checking the End-of-Data Flag

```sql
IF v_done THEN
    LEAVE read_loop;
END IF;
```

If the cursor has no more records, the handler sets `v_done` to TRUE.

The IF condition checks the flag.

If it is TRUE, `LEAVE` exits the loop.

Otherwise, processing continues.

### Step 10: Classifying Employee Salaries

```sql
IF v_salary >= 50000 THEN
    SET v_salary_category = 'High Salary';

ELSEIF v_salary >= 30000 THEN
    SET v_salary_category = 'Medium Salary';

ELSE
    SET v_salary_category = 'Low Salary';
END IF;
```

The salary is classified into three categories.

| Salary Condition | Category |
|---|---|
| Salary greater than or equal to 50000 | High Salary |
| Salary greater than or equal to 30000 but less than 50000 | Medium Salary |
| Salary less than 30000 | Low Salary |

### Step 11: Displaying Employee Details

```sql
SELECT
    v_emp_id AS EMP_ID,
    v_fname AS F_NAME,
    v_lname AS L_NAME,
    v_salary AS SALARY,
    v_salary_category AS SALARY_CATEGORY;
```

This SELECT statement displays the currently processed employee's details and salary category.

Each execution produces a result set.

### Step 12: Increasing the Employee Count

```sql
SET v_count = v_count + 1;
```

After processing an employee, the count increases by one.

For example:

| Processed Employee | v_count |
|---|---:|
| First | 1 |
| Second | 2 |
| Third | 3 |
| Fourth | 4 |

### Step 13: Closing the Cursor

```sql
CLOSE emp_cursor;
```

After all records are processed, the cursor is closed.

### Step 14: Returning the Final Count

```sql
SET p_total_employees = v_count;
```

The final count is assigned to the OUT parameter.

The caller can retrieve this value after the procedure finishes.

## 6. Calling the Procedure

We will process employees belonging to department 22.

```sql
CALL process_department_employees(22, @total);
```

The procedure processes the matching records from the existing `EMP` table.

After execution, retrieve the OUT parameter:

```sql
SELECT @total AS TOTAL_EMPLOYEES;
```

**Output:**

| TOTAL_EMPLOYEES |
|---:|
| 6 |

The six employees in department 22 are:

| EMP_ID | F_NAME | L_NAME | SALARY |
|---:|---|---|---:|
| 2 | Prabhakaran | Ganeshan | 45000 |
| 7 | Shashi | Raj | 85000 |
| 8 | Andy | J | 28500 |
| 13 | Braven | Bhupathi | 45500 |
| 17 | Pankaj | patel | 39500 |
| 18 | Janardhan | Tohn | 29500 |

## 7. Understanding the Salary Classification Output

The procedure processes the six employees and classifies their salaries.

| EMP_ID | SALARY | SALARY_CATEGORY |
|---:|---:|---|
| 2 | 45000 | Medium Salary |
| 7 | 85000 | High Salary |
| 8 | 28500 | Low Salary |
| 13 | 45500 | Medium Salary |
| 17 | 39500 | Medium Salary |
| 18 | 29500 | Low Salary |

The procedure displays each employee's result as it is processed.

It also returns the final count separately through the OUT parameter.

## 8. What Happens When a Department Has No Employees?

Suppose we call the procedure using a department ID that has no matching employee records.

```sql
CALL process_department_employees(999, @total);
```

The cursor returns no records.

The first FETCH raises a NOT FOUND condition.

The handler sets:

```sql
SET v_done = TRUE;
```

The loop checks the flag and exits.

The cursor is closed, and the OUT parameter receives zero.

```sql
SELECT @total AS TOTAL_EMPLOYEES;
```

**Output:**

| TOTAL_EMPLOYEES |
|---:|
| 0 |

The procedure completes without attempting to display an employee record.

## 9. Complete Execution Flow

```text
CALL process_department_employees(22, @total)
                    |
                    v
             Initialize count
                    |
                    v
               Open cursor
                    |
                    v
               Fetch a row
                    |
                    v
          Is v_done TRUE?
             /          \
           Yes          No
            |            |
            v            v
        Exit loop    Classify salary
                         |
                         v
                   Display employee
                         |
                         v
                    Increase count
                         |
                         v
                    Fetch next row
                         |
                         v
                    Repeat loop
                         |
                         v
                    Close cursor
                         |
                         v
                 Assign OUT parameter
                         |
                         v
                  Return final count
```

## 10. Important Concepts Used in This Example

| Concept | How It Is Used |
|---|---|
| Stored procedure | Groups the complete processing logic. |
| IN parameter | Receives the department ID. |
| OUT parameter | Returns the processed employee count. |
| Local variables | Store employee details and processing values. |
| Cursor | Retrieves multiple employee records one at a time. |
| NOT FOUND handler | Identifies the end of cursor records. |
| LOOP | Repeats the processing logic. |
| LEAVE | Exits the loop. |
| IF / ELSEIF / ELSE | Classifies salaries. |
| SELECT | Displays employee details. |
| SET | Assigns values and updates the count. |
| OPEN | Opens the cursor. |
| FETCH | Retrieves the next cursor record. |
| CLOSE | Closes the cursor. |

## 11. Important Points to Remember

1. A stored procedure can combine multiple stored-program concepts.
2. IN parameters receive input values.
3. OUT parameters return values to the caller.
4. Local variables store temporary values.
5. A cursor processes a result set one row at a time.
6. A NOT FOUND handler can identify the end of cursor results.
7. A loop repeatedly executes statements.
8. LEAVE exits a labeled loop.
9. Conditional statements can perform different operations based on values.
10. Always close a cursor after processing it.
11. The final count can be returned through an OUT parameter.
12. The procedure can process different departments by changing the IN parameter.

## 12. Interview Questions and Answers

**Q1. Can we combine cursors, loops, conditions, and handlers in one stored procedure?**

Yes. MySQL stored procedures support combining these features to implement complex processing logic.

**Q2. Why is a cursor used in this example?**

The cursor retrieves multiple employee records one at a time for individual processing.

**Q3. Why is an OUT parameter used?**

It returns the final number of employees processed to the caller.

**Q4. What is the purpose of the v_done variable?**

It identifies when the cursor has no more records to fetch.

**Q5. What happens when FETCH reaches the end of the cursor?**

A NOT FOUND condition is raised, and the declared handler sets `v_done` to TRUE.

**Q6. Why do we use LEAVE?**

LEAVE exits the labeled loop when there are no more records.

**Q7. Why do we close the cursor?**

CLOSE releases the cursor after its processing is completed.

**Q8. What happens if the department has no matching employees?**

The cursor returns no rows, the NOT FOUND handler sets the flag, the loop exits, and the OUT parameter returns zero.

**Q9. Can the same procedure process different departments?**

Yes. We can pass different department IDs through the IN parameter.

**Q10. Does this procedure modify the EMP table?**

No. It only reads employee records and calculates values in local variables.
