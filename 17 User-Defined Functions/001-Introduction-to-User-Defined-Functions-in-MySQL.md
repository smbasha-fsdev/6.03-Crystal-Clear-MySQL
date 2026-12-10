# Introduction to User-Defined Functions in MySQL

## 1. What Is a User-Defined Function?

A **User-Defined Function (UDF)** is a function created by a programmer to perform a specific operation and return a value.

In MySQL, we can create stored functions using the `CREATE FUNCTION` statement.

A stored function can:

- Accept input parameters.
- Perform calculations.
- Execute SQL statements permitted inside stored functions.
- Use local variables.
- Apply conditional statements and loops.
- Return a single value using the `RETURN` statement.
- Be reused in SQL statements and expressions.

### Simple Example

Suppose we want to calculate the annual salary from a monthly salary.

Instead of writing the same calculation repeatedly, we can create a function once and call it whenever required.

```sql
CREATE FUNCTION calculate_annual_salary(
    p_monthly_salary DECIMAL(10,2)
)
RETURNS DECIMAL(12,2)
DETERMINISTIC
RETURN p_monthly_salary * 12;
```

Calling the function:

```sql
SELECT calculate_annual_salary(30000);
```

**Output:**

| calculate_annual_salary(30000) |
|---:|
| 360000.00 |

The function receives `30000`, multiplies it by `12`, and returns `360000.00`.

## 2. Why Do We Need User-Defined Functions?

Functions are useful when the same calculation or logic is required in multiple places.

For example:

- Calculating annual salary.
- Calculating commission.
- Calculating discounts.
- Converting values.
- Performing reusable database calculations.
- Applying reusable logic inside SELECT statements.

Without a function, we may need to repeat the same calculation in multiple SQL statements.

With a function, we define the logic once and reuse it.

## 3. Syntax of a Stored Function

### Basic Syntax

```sql
CREATE FUNCTION function_name(
    parameter_name datatype
)
RETURNS return_datatype
[characteristics]
BEGIN
    -- Local variable declarations
    -- SQL statements
    RETURN value;
END;
```

### Explanation

| Component | Explanation |
|---|---|
| `CREATE FUNCTION` | Creates a stored function. |
| `function_name` | Name of the function. |
| Parameters | Values received by the function. |
| `RETURNS` | Specifies the data type of the returned value. |
| Characteristics | Optional function characteristics. |
| `BEGIN ... END` | Defines the function body when a compound block is used. |
| `RETURN` | Returns a value to the caller. |

**Important:** Every stored function must declare a return data type using `RETURNS` and return a value using `RETURN`.

## 4. Creating a Stored Function

Let's create a simple function that calculates the annual salary.

### Example

```sql
DELIMITER //

CREATE FUNCTION calculate_annual_salary(
    p_monthly_salary DECIMAL(10,2)
)
RETURNS DECIMAL(12,2)
DETERMINISTIC
BEGIN
    DECLARE v_annual_salary DECIMAL(12,2);

    SET v_annual_salary = p_monthly_salary * 12;

    RETURN v_annual_salary;
END //

DELIMITER ;
```

### Explanation

**Step 1: Function declaration**

```sql
CREATE FUNCTION calculate_annual_salary(
    p_monthly_salary DECIMAL(10,2)
)
```

Creates a function named `calculate_annual_salary`.

It accepts one parameter named `p_monthly_salary`.

**Step 2: Return data type**

```sql
RETURNS DECIMAL(12,2)
```

Specifies that the function returns a decimal value with up to 12 digits and 2 decimal places.

**Step 3: Function characteristic**

```sql
DETERMINISTIC
```

Declares that the function returns the same result for the same input values.

This is appropriate because the function performs only a calculation using its input parameter.

**Step 4: Local variable declaration**

```sql
DECLARE v_annual_salary DECIMAL(12,2);
```

Creates a local variable to store the calculated annual salary.

**Step 5: Calculation**

```sql
SET v_annual_salary = p_monthly_salary * 12;
```

Multiplies the monthly salary by 12.

**Step 6: Return the result**

```sql
RETURN v_annual_salary;
```

Returns the calculated value to the caller.

## 5. Calling a Stored Function

Unlike stored procedures, stored functions are generally called as part of an SQL expression.

We commonly use the `SELECT` statement to call a function.

### Syntax

```sql
SELECT function_name(argument);
```

### Example

```sql
SELECT calculate_annual_salary(30000) AS annual_salary;
```

**Output:**

| annual_salary |
|---:|
| 360000.00 |

The function executes and returns the calculated value.

## 6. Using a Function With the Existing EMP Table

We can also call a stored function using values from an existing table.

The following query calculates annual salary for every employee using the existing `EMP` table.

```sql
SELECT
    EMP_ID,
    F_NAME,
    SALARY,
    calculate_annual_salary(SALARY) AS ANNUAL_SALARY
FROM EMP;
```

### Explanation

1. MySQL reads the employee records from `EMP`.
2. It passes each employee's `SALARY` value to the function.
3. The function multiplies the salary by 12.
4. The function returns the annual salary.
5. The SELECT statement displays the returned value.

**Important:** The function does not modify the `EMP` table. It only calculates and returns values.

## 7. Parameters in Stored Functions

Stored functions accept input parameters.

A stored function parameter is an input parameter. MySQL stored functions do not support procedure-style `OUT` and `INOUT` parameters.

### Example

```sql
CREATE FUNCTION calculate_bonus(
    p_salary DECIMAL(10,2),
    p_bonus_percentage DECIMAL(5,2)
)
RETURNS DECIMAL(12,2)
DETERMINISTIC
RETURN p_salary * p_bonus_percentage / 100;
```

Calling the function:

```sql
SELECT calculate_bonus(30000, 10) AS bonus_amount;
```

**Output:**

| bonus_amount |
|---:|
| 3000.00 |

### Explanation

- `p_salary` receives the salary.
- `p_bonus_percentage` receives the bonus percentage.
- The function calculates the bonus.
- `RETURN` sends the result to the caller.

## 8. Important Characteristics of Stored Functions

MySQL supports characteristics that describe how a stored function behaves.

Common characteristics include:

| Characteristic | Purpose |
|---|---|
| `DETERMINISTIC` | Declares that the function returns the same result for the same input values. |
| `NOT DETERMINISTIC` | Declares that the function may return different results for the same input values. |
| `CONTAINS SQL` | Declares that the function contains SQL statements but does not read or modify SQL data. |
| `NO SQL` | Declares that the function contains no SQL statements. |
| `READS SQL DATA` | Declares that the function reads data but does not modify it. |
| `MODIFIES SQL DATA` | Declares that the function may modify SQL data. |

These characteristics describe the function's behavior. They are not substitutes for actually checking what the function does.

## 9. Difference Between Stored Procedures and Stored Functions

Both stored procedures and stored functions are stored database programs, but they are used differently.

| Stored Procedure | Stored Function |
|---|---|
| Created using `CREATE PROCEDURE`. | Created using `CREATE FUNCTION`. |
| Executed using `CALL`. | Used in SQL expressions, commonly with `SELECT`. |
| Can have IN, OUT, and INOUT parameters. | Parameters are input-only. |
| Does not require a RETURN value. | Must declare a return type and return a value. |
| Can return result sets to the caller. | Returns a single value. |
| Suitable for performing database operations and workflows. | Suitable for reusable calculations and value-returning logic. |

### Procedure Example

```sql
CALL get_employee_by_id(10);
```

### Function Example

```sql
SELECT calculate_annual_salary(30000);
```

## 10. Stored Functions and Loadable UDFs

The term UDF can also refer to a different MySQL feature.

MySQL supports two different approaches to user-defined functions:

### 10.1 Stored Functions

Stored functions are created using SQL statements inside MySQL.

Example:

```sql
CREATE FUNCTION calculate_annual_salary(
    p_monthly_salary DECIMAL(10,2)
)
RETURNS DECIMAL(12,2)
DETERMINISTIC
RETURN p_monthly_salary * 12;
```

They are stored in the database and can be called from SQL expressions.

### 10.2 Loadable User-Defined Functions

Loadable UDFs are functions implemented using compiled code, typically C or C++.

They are installed into MySQL as shared libraries and allow MySQL to use functionality implemented outside SQL stored programs.

These are different from ordinary stored functions.

**For this documentation section, we will focus on SQL stored functions created using `CREATE FUNCTION`.**

## 11. Important Restrictions of Stored Functions

Stored functions have restrictions that distinguish them from stored procedures.

Important restrictions include:

1. A stored function must return a value.
2. Function parameters are input-only.
3. A stored function cannot return a result set directly to its caller.
4. Stored functions cannot use dynamic SQL through statements such as `PREPARE` and `EXECUTE`.
5. Stored functions cannot explicitly start or end transactions using statements such as `START TRANSACTION`, `COMMIT`, and `ROLLBACK`.
6. Stored functions cannot perform operations that cause an explicit or implicit commit.
7. Stored functions have restrictions on modifying tables that are already being used by the invoking statement.

These restrictions are important when deciding whether to implement logic as a stored procedure or a stored function.

## 12. Common Mistakes

### Mistake 1: Forgetting RETURNS

Incorrect:

```sql
CREATE FUNCTION calculate_value(
    p_value INT
)
RETURN p_value * 2;
```

Correct:

```sql
CREATE FUNCTION calculate_value(
    p_value INT
)
RETURNS INT
DETERMINISTIC
RETURN p_value * 2;
```

`RETURNS` declares the return data type.

### Mistake 2: Using CALL to Execute a Function

Incorrect:

```sql
CALL calculate_annual_salary(30000);
```

Correct:

```sql
SELECT calculate_annual_salary(30000);
```

Use `CALL` for stored procedures, not ordinary stored function invocation.

### Mistake 3: Forgetting RETURN

A stored function must return a value.

### Mistake 4: Using OUT or INOUT Parameters

Stored functions support input parameters, not procedure-style OUT and INOUT parameters.

### Mistake 5: Confusing Stored Functions With Loadable UDFs

SQL stored functions and compiled loadable UDFs are different MySQL features.

## 13. Important Points to Remember

1. Stored functions are created using `CREATE FUNCTION`.
2. The return data type is declared using `RETURNS`.
3. A function returns a value using `RETURN`.
4. Functions are commonly called using SELECT statements.
5. Function parameters are input-only.
6. Functions can accept one or multiple parameters.
7. Functions can use local variables and conditional statements.
8. Functions can be reused in SQL expressions.
9. Stored functions and stored procedures have different invocation methods and capabilities.
10. SQL stored functions are different from compiled loadable UDFs.

## 14. Interview Questions and Answers

**Q1. What is a user-defined function in MySQL?**

A user-defined function is a function created by a programmer to perform a specific operation and return a value.

**Q2. Which statement is used to create a stored function?**

`CREATE FUNCTION`.

**Q3. Which keyword specifies the return data type?**

`RETURNS`.

**Q4. Which statement returns a value from a function?**

`RETURN`.

**Q5. How do you call a stored function?**

Stored functions are commonly called using SELECT statements or within other SQL expressions.

**Q6. Can a stored function have multiple parameters?**

Yes. A stored function can accept multiple input parameters.

**Q7. Can a stored function have OUT or INOUT parameters?**

No. Stored function parameters are input-only.

**Q8. What is the difference between a stored procedure and a stored function?**

A procedure is invoked using CALL and can return result sets or output parameters. A function returns a value and can be used within SQL expressions.

**Q9. What is a deterministic function?**

A deterministic function is declared to return the same result for the same input values.

**Q10. Can a stored function return multiple rows directly as a result set?**

No. A stored function returns a single value, not a result set.

**Q11. What is a loadable UDF?**

A loadable UDF is a function implemented in compiled code, such as C or C++, and installed into MySQL through a shared library.

**Q12. What is the main purpose of a stored function?**

Its main purpose is to encapsulate reusable logic that calculates or returns a value.
