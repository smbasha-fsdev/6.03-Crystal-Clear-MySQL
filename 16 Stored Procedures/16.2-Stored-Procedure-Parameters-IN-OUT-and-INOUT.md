# Stored Procedure Parameters in MySQL (IN, OUT, and INOUT)

## 1. What Are Parameters in a Stored Procedure?

Parameters are values passed between the calling statement and a stored procedure.

They allow a stored procedure to receive input values, return output values, or do both.

For example:
- We can pass an employee ID to a procedure and retrieve that employee's details.
- We can pass a department ID and retrieve the number of employees in that department.
- We can pass a value to a procedure, modify it, and return the updated value.

MySQL supports three parameter modes:

1. `IN`
2. `OUT`
3. `INOUT`

## 2. Types of Stored Procedure Parameters

| Parameter | Purpose | Data flow |
|---|---|---|
| `IN` | Passes a value into the procedure. | Calling statement → Procedure |
| `OUT` | Returns a value from the procedure. | Procedure → Calling statement |
| `INOUT` | Receives a value and returns its modified value. | Calling statement ↔ Procedure |

## 3. IN Parameter

### What Is an IN Parameter?

An `IN` parameter is used to pass a value from the calling statement into a stored procedure.

The procedure can use the received value in its SQL statements.

`IN` is the default parameter mode in MySQL. If no mode is specified, MySQL treats the parameter as `IN`.

### Syntax

```sql
CREATE PROCEDURE procedure_name(
    IN parameter_name datatype
)
BEGIN
    -- SQL statements
END;
```

### Example: Display Employee Details Using Employee ID

We will use the existing `EMP` table.

#### Step 1: Create the Procedure

```sql
DELIMITER //

CREATE PROCEDURE display_employee(
    IN p_emp_id INT
)
BEGIN
    SELECT *
    FROM EMP
    WHERE EMP_ID = p_emp_id;
END //

DELIMITER ;
```

#### Explanation

- `display_employee` is the procedure name.
- `IN` specifies that the parameter receives a value from the caller.
- `p_emp_id` is the parameter name.
- `INT` specifies the parameter's data type.
- `WHERE EMP_ID = p_emp_id` retrieves the employee whose ID matches the received value.

#### Step 2: Call the Procedure

```sql
CALL display_employee(10);
```

Here, `10` is passed to the `p_emp_id` parameter.

The procedure retrieves the record for `EMP_ID = 10` from the existing `EMP` table.

### Important Points About IN Parameters

- The calling statement supplies the input value.
- The procedure can use the parameter in SQL statements.
- An `IN` parameter cannot be used to return a modified value to the caller.
- If the parameter mode is omitted, it defaults to `IN`.

## 4. OUT Parameter

### What Is an OUT Parameter?

An `OUT` parameter is used to return a value from a stored procedure to the calling statement.

The caller supplies a variable to receive the result.

An `OUT` parameter is initialized to `NULL` when the procedure begins. Its value must be assigned inside the procedure if we want to return a meaningful result.

### Syntax

```sql
CREATE PROCEDURE procedure_name(
    OUT parameter_name datatype
)
BEGIN
    -- Assign a value to the OUT parameter
END;
```

### Example: Get the Total Number of Employees

We will retrieve the total number of records from the existing `EMP` table.

#### Step 1: Create the Procedure

```sql
DELIMITER //

CREATE PROCEDURE get_employee_count(
    OUT p_total INT
)
BEGIN
    SELECT COUNT(*)
    INTO p_total
    FROM EMP;
END //

DELIMITER ;
```

#### Explanation

- `OUT p_total INT` declares an output parameter.
- `COUNT(*)` calculates the number of records in `EMP`.
- `INTO p_total` assigns the calculated result to the output parameter.

#### Step 2: Declare a User Variable

```sql
SET @total = 0;
```

Here:
- `@total` is a MySQL user-defined session variable.
- It is used to receive the value returned by the procedure.
- The initial value is set to `0`.

#### Step 3: Call the Procedure

```sql
CALL get_employee_count(@total);
```

The procedure calculates the employee count and assigns the result to `@total`.

#### Step 4: Display the Output

```sql
SELECT @total;
```

**Output:**

| @total |
|---:|
| 19 |

The existing `EMP` table contains 19 records.

### Important Points About OUT Parameters

- The procedure assigns a value to the output parameter.
- The caller provides a variable to receive the value.
- The initial value of an `OUT` parameter inside the procedure is `NULL`.
- Use `SELECT ... INTO` or another assignment statement to assign its value.
- A procedure can have multiple `OUT` parameters.

## 5. INOUT Parameter

### What Is an INOUT Parameter?

An `INOUT` parameter is used to pass a value into a stored procedure and return the modified value to the caller.

It performs both input and output operations.

Unlike an `OUT` parameter, an `INOUT` parameter receives its initial value from the caller.

### Syntax

```sql
CREATE PROCEDURE procedure_name(
    INOUT parameter_name datatype
)
BEGIN
    -- Use and modify the received value
END;
```

### Example: Add a Value to the Received Number

We will create a procedure that receives a number, adds 500 to it, and returns the updated number.

#### Step 1: Create the Procedure

```sql
DELIMITER //

CREATE PROCEDURE add_amount(
    INOUT p_amount INT
)
BEGIN
    SET p_amount = p_amount + 500;
END //

DELIMITER ;
```

#### Explanation

- `INOUT` allows the parameter to receive and return a value.
- `p_amount` receives the initial number.
- `SET` modifies the parameter.
- The updated value is available to the calling statement.

#### Step 2: Initialize a User Variable

```sql
SET @amount = 1000;
```

The initial value is `1000`.

#### Step 3: Call the Procedure

```sql
CALL add_amount(@amount);
```

The procedure receives `1000`, adds `500`, and updates the variable.

#### Step 4: Display the Updated Value

```sql
SELECT @amount;
```

**Output:**

| @amount |
|---:|
| 1500 |

### Important Points About INOUT Parameters

- The caller supplies an initial value.
- The procedure can read and modify that value.
- The modified value is returned to the caller.
- A variable must be supplied when calling the procedure.

## 6. Difference Between IN, OUT, and INOUT

| Feature | IN | OUT | INOUT |
|---|---|---|---|
| Receives input | Yes | No | Yes |
| Returns output | No | Yes | Yes |
| Initial value supplied by caller | Yes | Not used as the procedure's initial value | Yes |
| Can be modified inside procedure | Yes, locally | Yes | Yes |
| Returns the modified parameter value to caller | No | Yes | Yes |
| Typical use | Search using an ID | Return a count or total | Receive and update a value |

**Remember:** Modifying an `IN` parameter inside the procedure does not return the modified parameter value to the caller.

## 7. Using Multiple Parameters

A stored procedure can accept more than one parameter. The parameters can have different modes.

### Example: Retrieve Employees Using Department ID and Job ID

```sql
DELIMITER //

CREATE PROCEDURE display_employees_by_department(
    IN p_dept_id INT,
    IN p_job_id VARCHAR(20)
)
BEGIN
    SELECT *
    FROM EMP
    WHERE DEPT_ID = p_dept_id
      AND JOB_ID = p_job_id;
END //

DELIMITER ;
```

### Calling the Procedure

```sql
CALL display_employees_by_department(22, 'ST_CLERK');
```

The procedure receives:
- Department ID: `22`
- Job ID: `ST_CLERK`

It retrieves the records that match both conditions in the existing `EMP` table.

## 8. Important Rules for Stored Procedure Parameters

1. Parameters must be declared inside the parentheses following the procedure name.
2. Each parameter must have a name and a data type.
3. The supported parameter modes are `IN`, `OUT`, and `INOUT`.
4. If the mode is omitted, it defaults to `IN`.
5. Multiple parameters are separated by commas.
6. An `OUT` parameter should be assigned a value before its result is used.
7. `OUT` and `INOUT` parameters are commonly called using MySQL user-defined session variables such as `@total`.
8. Parameter names should be distinct from column names to avoid confusion.
9. Parameter data types should be selected according to the values they need to hold.

## 9. Common Mistakes

### Mistake 1: Using a Normal Value for an OUT Parameter

Incorrect:

```sql
CALL get_employee_count(0);
```

Correct:

```sql
CALL get_employee_count(@total);
```

An `OUT` parameter requires a variable to receive its returned value.

### Mistake 2: Forgetting to Initialize an INOUT Variable

Example:

```sql
SET @amount = 1000;
CALL add_amount(@amount);
```

An `INOUT` parameter needs an initial value from the caller.

### Mistake 3: Confusing IN and OUT

- `IN` passes data into the procedure.
- `OUT` returns data from the procedure.
- `INOUT` does both.

### Mistake 4: Forgetting to Read the Returned Value

After calling a procedure with an `OUT` or `INOUT` parameter, use `SELECT` to display the user variable when you want to inspect its value.

## 10. Interview Questions and Answers

**Q1. How many types of parameters are supported by MySQL stored procedures?**

MySQL supports three parameter modes: `IN`, `OUT`, and `INOUT`.

**Q2. What is an IN parameter?**

An `IN` parameter passes a value from the calling statement into a stored procedure.

**Q3. What is an OUT parameter?**

An `OUT` parameter returns a value from a stored procedure to the calling statement.

**Q4. What is an INOUT parameter?**

An `INOUT` parameter receives an initial value, allows the procedure to modify it, and returns the updated value.

**Q5. What is the default parameter mode in MySQL?**

`IN` is the default parameter mode.

**Q6. Can a stored procedure have multiple parameters?**

Yes. A stored procedure can have multiple parameters separated by commas.

**Q7. What is the difference between IN and INOUT?**

An `IN` parameter receives an input value but does not return its modified parameter value to the caller. An `INOUT` parameter receives an input value and returns its modified value.

**Q8. What happens if an OUT parameter is not assigned a value?**

An `OUT` parameter starts as `NULL` inside the procedure. If no value is assigned, it remains `NULL` when returned.

**Q9. Can we use user-defined variables with OUT parameters?**

Yes. MySQL user-defined session variables, such as `@total`, can receive values from `OUT` and `INOUT` parameters.

**Q10. Can we use SELECT INTO with an OUT parameter?**

Yes. `SELECT ... INTO` can assign a query result to an `OUT` parameter.

## 11. Quick Revision

| Parameter | Easy way to remember | Example |
|---|---|---|
| IN | Give a value to the procedure | Pass an employee ID |
| OUT | Get a value from the procedure | Get the employee count |
| INOUT | Give a value and get its updated value | Add 500 to a number |

