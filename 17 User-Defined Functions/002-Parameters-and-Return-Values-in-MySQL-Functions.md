# Parameters and Return Values in MySQL Functions

## 1. Introduction

A stored function can accept input values, process them, and return a result.

Two important parts of a stored function are:

1. **Parameters:** Values supplied to the function.
2. **Return value:** The result produced by the function.

For example, a function can accept a monthly salary and return the annual salary.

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

Output:

| calculate_annual_salary(30000) |
|---:|
| 360000.00 |

Here:

- `p_monthly_salary` is the input parameter.
- `DECIMAL(12,2)` is the return data type.
- `p_monthly_salary * 12` is the returned expression.

## 2. Parameters in MySQL Functions

Parameters allow a function to receive values from the statement that calls it.

### Syntax

```sql
CREATE FUNCTION function_name(
    parameter_name datatype
)
RETURNS return_datatype
DETERMINISTIC
RETURN expression;
```

A function can accept:

- No parameters.
- One parameter.
- Multiple parameters.

### 2.1 Function With No Parameters

A function does not always need input parameters.

Example:

```sql
CREATE FUNCTION get_fixed_value()
RETURNS INT
DETERMINISTIC
RETURN 100;
```

Calling the function:

```sql
SELECT get_fixed_value();
```

Output:

| get_fixed_value() |
|---:|
| 100 |

The function does not receive any input. It simply returns the value `100`.

### 2.2 Function With One Parameter

Example:

```sql
CREATE FUNCTION calculate_double(
    p_number INT
)
RETURNS INT
DETERMINISTIC
RETURN p_number * 2;
```

Calling the function:

```sql
SELECT calculate_double(25);
```

Output:

| calculate_double(25) |
|---:|
| 50 |

The function receives `25`, multiplies it by `2`, and returns `50`.

### 2.3 Function With Multiple Parameters

A function can receive more than one input parameter.

Example:

```sql
CREATE FUNCTION calculate_total(
    p_first_number INT,
    p_second_number INT
)
RETURNS INT
DETERMINISTIC
RETURN p_first_number + p_second_number;
```

Calling the function:

```sql
SELECT calculate_total(100, 200);
```

Output:

| calculate_total(100, 200) |
|---:|
| 300 |

The first argument is assigned to `p_first_number`, and the second argument is assigned to `p_second_number`.

The function adds both values and returns the result.

## 3. Important Rules for Function Parameters

1. Every parameter must have a name.
2. Every parameter must have a data type.
3. Parameters are declared inside the parentheses following the function name.
4. Function parameters are input-only.
5. A function can accept multiple parameters separated by commas.
6. Arguments supplied during the function call should match the declared parameter order.
7. The values supplied should be compatible with the declared data types.

### Important Difference From Stored Procedure Parameters

Stored procedures support three parameter modes:

- `IN`
- `OUT`
- `INOUT`

Stored functions do not support these procedure-style parameter modes.

Function parameters are input parameters.

Correct:

```sql
CREATE FUNCTION calculate_double(
    p_number INT
)
RETURNS INT
DETERMINISTIC
RETURN p_number * 2;
```

Do not declare the function parameter using procedure-style `OUT` or `INOUT` modes.

## 4. Return Value in MySQL Functions

The return value is the result produced by a function and sent back to the statement that called it.

The `RETURNS` clause specifies the data type of that result.

The `RETURN` statement supplies the actual value.

### Syntax

```sql
CREATE FUNCTION function_name(
    parameter_name datatype
)
RETURNS return_datatype
DETERMINISTIC
RETURN expression;
```

Understand the difference:

| Keyword | Purpose |
|---|---|
| `RETURNS` | Declares the data type of the function's result. |
| `RETURN` | Supplies the value returned by the function. |

### Example

```sql
CREATE FUNCTION calculate_square(
    p_number INT
)
RETURNS INT
DETERMINISTIC
RETURN p_number * p_number;
```

Calling the function:

```sql
SELECT calculate_square(5);
```

Output:

| calculate_square(5) |
|---:|
| 25 |

Here, `RETURNS INT` declares the return type, while `RETURN p_number * p_number` calculates and returns the result.

## 5. Common Return Data Types

The return data type should be selected according to the kind of value the function produces.

| Data type | Typical use |
|---|---|
| `INT` | Whole numbers. |
| `BIGINT` | Large whole numbers. |
| `DECIMAL(p,s)` | Exact decimal values, such as monetary calculations. |
| `VARCHAR(n)` | Variable-length text. |
| `CHAR(n)` | Fixed-length text. |
| `DATE` | Date values. |
| `DATETIME` | Date and time values. |
| `TIME` | Time values. |
| `BOOLEAN` | Boolean-style values represented by MySQL as `TINYINT(1)`. |

The return type must be compatible with the value produced by the function.

## 6. Returning a String Value

A function can return text using a character data type such as `VARCHAR`.

Example:

```sql
CREATE FUNCTION get_employee_name(
    p_first_name VARCHAR(50),
    p_last_name VARCHAR(50)
)
RETURNS VARCHAR(101)
DETERMINISTIC
RETURN CONCAT(p_first_name, ' ', p_last_name);
```

Calling the function:

```sql
SELECT get_employee_name('Akash', 'Pandey');
```

Output:

| get_employee_name('Akash', 'Pandey') |
|---|
| Akash Pandey |

The function receives two text values, combines them using `CONCAT()`, and returns the resulting string.

## 7. Returning a Decimal Value

Use `DECIMAL` when a calculation requires an exact decimal result, such as a salary or bonus amount.

Example:

```sql
CREATE FUNCTION calculate_bonus(
    p_salary DECIMAL(10,2),
    p_percentage DECIMAL(5,2)
)
RETURNS DECIMAL(12,2)
DETERMINISTIC
RETURN p_salary * p_percentage / 100;
```

Calling the function:

```sql
SELECT calculate_bonus(30000, 10);
```

Output:

| calculate_bonus(30000, 10) |
|---:|
| 3000.00 |

The function calculates 10 percent of the supplied salary.

## 8. Returning a Date Value

A function can also return date-related values.

Example:

```sql
CREATE FUNCTION get_current_date()
RETURNS DATE
NOT DETERMINISTIC
NO SQL
RETURN CURDATE();
```

Calling the function:

```sql
SELECT get_current_date();
```

The function returns the current date according to the MySQL server's date and time context.

**Why `NOT DETERMINISTIC`?**

The result can change when the function is called on different dates. It is therefore not deterministic.

## 9. Returning NULL

A MySQL function can return `NULL`.

This is useful when the function has no meaningful result for a particular input.

Example:

```sql
CREATE FUNCTION calculate_double_or_null(
    p_number INT
)
RETURNS INT
DETERMINISTIC
RETURN
    CASE
        WHEN p_number IS NULL THEN NULL
        ELSE p_number * 2
    END;
```

Calling the function:

```sql
SELECT calculate_double_or_null(NULL);
```

Output:

| calculate_double_or_null(NULL) |
|---|
| NULL |

### Important Points About NULL

- `NULL` represents a missing or unknown value.
- `NULL` is not the same as zero.
- Arithmetic involving `NULL` generally produces `NULL`.
- Use `IS NULL` or `IS NOT NULL` to check for NULL values.
- A function's declared return type does not automatically prevent it from returning `NULL`.

## 10. Returning Values Using Local Variables

A function can use local variables to store intermediate calculation results before returning the final value.

For multiple statements, use a compound block with `BEGIN ... END`.

Example:

```sql
DELIMITER //

CREATE FUNCTION calculate_total_salary(
    p_monthly_salary DECIMAL(10,2),
    p_bonus DECIMAL(10,2)
)
RETURNS DECIMAL(12,2)
DETERMINISTIC
BEGIN
    DECLARE v_total_salary DECIMAL(12,2);

    SET v_total_salary = p_monthly_salary + p_bonus;

    RETURN v_total_salary;
END //

DELIMITER ;
```

Calling the function:

```sql
SELECT calculate_total_salary(30000, 5000);
```

Output:

| calculate_total_salary(30000, 5000) |
|---:|
| 35000.00 |

### Execution Flow

1. MySQL receives the two input arguments.
2. The first argument is assigned to `p_monthly_salary`.
3. The second argument is assigned to `p_bonus`.
4. The local variable `v_total_salary` is declared.
5. The two input values are added.
6. The result is stored in `v_total_salary`.
7. `RETURN` sends the final value to the caller.

## 11. Using Function Parameters With the Existing EMP Table

We can pass values from existing `EMP` records to a stored function.

Assume the previously created `calculate_annual_salary()` function is available.

```sql
SELECT
    EMP_ID,
    F_NAME,
    SALARY,
    calculate_annual_salary(SALARY) AS ANNUAL_SALARY
FROM EMP
WHERE EMP_ID = 10;
```

Output:

| EMP_ID | F_NAME | SALARY | ANNUAL_SALARY |
|---:|---|---:|---:|
| 10 | Adam | 53000 | 636000.00 |

### Explanation

1. MySQL retrieves the employee record whose `EMP_ID` is `10`.
2. The employee's `SALARY` value is passed to the function.
3. The function multiplies the salary by `12`.
4. The function returns the calculated annual salary.
5. The SELECT statement displays the employee details and calculated value.

The function uses the value from the existing table. It does not insert or update any record.

## 12. Important Rules About RETURN

1. A stored function must declare its return data type using `RETURNS`.
2. The function must return a value using `RETURN`.
3. The returned value should be compatible with the declared return type.
4. A function can use a calculated expression directly in `RETURN`.
5. A function can return a local variable.
6. A function can return `NULL`.
7. A function returns a single value, not a result set.
8. In a compound function body, `RETURN` ends execution of that function invocation.

## 13. Common Mistakes

### Mistake 1: Confusing RETURNS and RETURN

Incorrect:

```sql
CREATE FUNCTION calculate_value(
    p_number INT
)
RETURN INT
DETERMINISTIC
RETURN p_number * 2;
```

Correct:

```sql
CREATE FUNCTION calculate_value(
    p_number INT
)
RETURNS INT
DETERMINISTIC
RETURN p_number * 2;
```

`RETURNS` declares the return data type. `RETURN` supplies the result.

### Mistake 2: Using OUT Parameters

Stored functions do not support procedure-style `OUT` parameters.

Use a function's return value to send the calculated result back to the caller.

### Mistake 3: Returning an Incompatible Value

Choose a return type that matches the kind of result produced by the function.

For example, a text result should use a suitable character data type rather than an integer return type.

### Mistake 4: Forgetting Parentheses When Calling a Function

Correct:

```sql
SELECT calculate_double(25);
```

A function call uses parentheses, even when the function has no parameters.

### Mistake 5: Assuming NULL and Zero Are the Same

`NULL` represents a missing or unknown value. Zero is a numeric value.

Do not treat them as interchangeable.

## 14. Important Points to Remember

1. Function parameters receive input values.
2. Stored function parameters are input-only.
3. A function can accept zero, one, or multiple parameters.
4. `RETURNS` specifies the return data type.
5. `RETURN` supplies the actual result.
6. A function can return numeric, text, date, and other supported data types.
7. A function can return `NULL`.
8. Local variables can store intermediate results.
9. A function can receive values from existing table columns.
10. A stored function returns a single value rather than a result set.

## 15. Interview Questions and Answers

**Q1. What is a parameter in a stored function?**

A parameter is an input variable that receives a value when the function is called.

**Q2. Can a stored function have multiple parameters?**

Yes. A stored function can accept multiple input parameters separated by commas.

**Q3. Can a stored function have zero parameters?**

Yes. A function can be created without input parameters. It is still called using parentheses.

**Q4. Which clause specifies the return data type?**

The `RETURNS` clause.

**Q5. Which statement sends the result back to the caller?**

The `RETURN` statement.

**Q6. What is the difference between RETURNS and RETURN?**

`RETURNS` declares the data type of the result, whereas `RETURN` supplies the actual value.

**Q7. Can a stored function return a string?**

Yes. It can return a string using a suitable character data type, such as `VARCHAR`.

**Q8. Can a stored function return NULL?**

Yes. A stored function can return `NULL`.

**Q9. Can a stored function use local variables?**

Yes. Local variables can be declared inside a compound function body using `DECLARE`.

**Q10. Can a stored function accept OUT parameters?**

No. Stored function parameters are input-only.

**Q11. Can a stored function return multiple rows?**

No. A stored function returns a single value, not a result set.

**Q12. Can a function use a table column as an argument?**

Yes. A function can receive values from table columns when used in SQL expressions.
