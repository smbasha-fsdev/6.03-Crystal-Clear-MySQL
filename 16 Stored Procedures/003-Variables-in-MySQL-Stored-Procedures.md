# Variables in MySQL Stored Procedures

## 1. What Are Variables in Stored Procedures?

A variable is a named memory location used to temporarily store a value while a stored procedure is executing.

Variables help us store and process values obtained from calculations, queries, and other operations.

For example, inside a stored procedure, we may need to:
- Store an employee's salary.
- Store the total number of employees.
- Calculate an amount.
- Store a department ID.
- Use a value in conditional statements.

MySQL stored procedures support local variables and can also access user-defined session variables.

## 2. Types of Variables Used in Stored Procedures

The two commonly used variable categories are:

1. Local variables
2. User-defined session variables

| Local Variables | User-Defined Session Variables |
|---|---|
| Declared inside a stored program using `DECLARE`. | Created using the `@` prefix. |
| Exist within their declared scope. | Exist for the current database session. |
| Do not use the `@` prefix. | Use the `@` prefix. |
| Must be declared before other statements in the same block. | Do not require a separate declaration. |
| Example: `v_salary` | Example: `@salary` |

## 3. Local Variables

### What Is a Local Variable?

A local variable is a variable declared inside a stored procedure using the `DECLARE` statement.

It is available only within the block in which it is declared and its nested blocks.

### Syntax

```sql
DECLARE variable_name datatype [DEFAULT default_value];
```

### Explanation

| Syntax | Explanation |
|---|---|
| `DECLARE` | Declares a local variable. |
| `variable_name` | Specifies the variable name. |
| `datatype` | Specifies the data type. |
| `DEFAULT` | Optionally specifies an initial value. |

### Example: Declare a Variable

```sql
DELIMITER //

CREATE PROCEDURE variable_example()
BEGIN
    DECLARE v_salary DECIMAL(10,2) DEFAULT 0;

    SELECT v_salary AS salary;
END //

DELIMITER ;
```

### Execute the Procedure

```sql
CALL variable_example();
```

**Output:**

| salary |
|---:|
| 0.00 |

Here, `v_salary` is a local variable initialized with `0`.

## 4. DECLARE Statement

The `DECLARE` statement is used to declare local variables inside stored programs.

### Important Rules

1. Local variables must be declared inside a `BEGIN ... END` block.
2. Variable declarations must appear at the beginning of their block, before executable statements.
3. A variable must have a valid MySQL data type.
4. A variable can optionally have a default value.
5. A local variable without an explicit default value is initialized to `NULL`.
6. A local variable is available only within its scope.

### Declaring Multiple Variables

We can declare multiple local variables separately.

```sql
DELIMITER //

CREATE PROCEDURE multiple_variables()
BEGIN
    DECLARE v_emp_id INT DEFAULT 0;
    DECLARE v_salary DECIMAL(10,2) DEFAULT 0;
    DECLARE v_emp_name VARCHAR(50) DEFAULT '';

    SELECT
        v_emp_id AS employee_id,
        v_salary AS salary,
        v_emp_name AS employee_name;
END //

DELIMITER ;
```

### Execute the Procedure

```sql
CALL multiple_variables();
```

Each variable has its own data type and default value.

## 5. Assigning Values to Local Variables Using SET

The `SET` statement assigns a value to a local variable.

### Syntax

```sql
SET variable_name = value;
```

### Example

```sql
DELIMITER //

CREATE PROCEDURE set_variable_example()
BEGIN
    DECLARE v_salary DECIMAL(10,2);

    SET v_salary = 25000;

    SELECT v_salary AS salary;
END //

DELIMITER ;
```

### Execute the Procedure

```sql
CALL set_variable_example();
```

**Output:**

| salary |
|---:|
| 25000.00 |

### Explanation

- `DECLARE` creates the local variable.
- `SET` assigns `25000` to the variable.
- `SELECT` displays its value.

We can also assign expressions:

```sql
SET v_salary = v_salary + 500;
```

This adds `500` to the current value of `v_salary`.

## 6. Assigning Query Results Using SELECT ... INTO

Sometimes, we need to retrieve a value from a table and store it in a local variable.

MySQL provides `SELECT ... INTO` for this purpose.

### Syntax

```sql
SELECT column_name
INTO variable_name
FROM table_name
WHERE condition;
```

### Example: Store an Employee's Salary

We will retrieve the salary of the existing employee whose `EMP_ID` is `10`.

```sql
DELIMITER //

CREATE PROCEDURE get_employee_salary()
BEGIN
    DECLARE v_salary DECIMAL(10,2);

    SELECT SALARY
    INTO v_salary
    FROM EMP
    WHERE EMP_ID = 10;

    SELECT v_salary AS employee_salary;
END //

DELIMITER ;
```

### Execute the Procedure

```sql
CALL get_employee_salary();
```

**Output:**

| employee_salary |
|---:|
| 53000.00 |

### Explanation

1. `DECLARE` creates the local variable `v_salary`.
2. `SELECT SALARY` retrieves the salary from the `EMP` table.
3. `INTO v_salary` stores the retrieved value in the variable.
4. The final `SELECT` displays the stored value.

**Important rules for SELECT ... INTO:**

- The query should return a single row when assigning to scalar variables.
- If no rows are returned, MySQL raises a no-data condition and the target variables remain unchanged.
- If more than one row is returned, MySQL raises an error.
- Use a suitable `WHERE` condition to identify the required row.

## 7. Assigning Multiple Query Results to Multiple Variables

We can retrieve multiple column values into multiple local variables.

### Syntax

```sql
SELECT column1, column2
INTO variable1, variable2
FROM table_name
WHERE condition;
```

### Example: Retrieve Employee Name and Salary

```sql
DELIMITER //

CREATE PROCEDURE get_employee_details()
BEGIN
    DECLARE v_first_name VARCHAR(50);
    DECLARE v_salary DECIMAL(10,2);

    SELECT F_NAME, SALARY
    INTO v_first_name, v_salary
    FROM EMP
    WHERE EMP_ID = 10;

    SELECT
        v_first_name AS first_name,
        v_salary AS salary;
END //

DELIMITER ;
```

### Execute the Procedure

```sql
CALL get_employee_details();
```

**Output:**

| first_name | salary |
|---|---:|
| Adam | 53000.00 |

The first selected column is assigned to the first variable, and the second selected column is assigned to the second variable.

## 8. User-Defined Session Variables

### What Are User-Defined Session Variables?

User-defined session variables are variables created by a user during a database session.

They begin with the `@` symbol.

Unlike local variables, they do not need to be declared using `DECLARE`.

### Syntax

```sql
SET @variable_name = value;
```

### Example

```sql
SET @salary = 25000;

SELECT @salary;
```

**Output:**

| @salary |
|---:|
| 25000 |

### Using a Session Variable Inside a Stored Procedure

```sql
DELIMITER //

CREATE PROCEDURE session_variable_example()
BEGIN
    SET @employee_count = 0;

    SELECT COUNT(*)
    INTO @employee_count
    FROM EMP;

    SELECT @employee_count AS total_employees;
END //

DELIMITER ;
```

### Execute the Procedure

```sql
CALL session_variable_example();
```

**Output:**

| total_employees |
|---:|
| 19 |

The value assigned to `@employee_count` remains available in the current session after the procedure finishes.

## 9. Difference Between Local Variables and User-Defined Session Variables

| Feature | Local Variable | User-Defined Session Variable |
|---|---|---|
| Declaration | `DECLARE` | No separate declaration required |
| Prefix | No `@` | Uses `@` |
| Scope | Declared block | Current session |
| Lifetime | During its applicable stored-program scope | Until the session ends or the variable is reassigned |
| Default initialization | `NULL` if no default is specified | `NULL` when first referenced without assignment |
| Usage | Internal procedure calculations | Sharing values across statements within a session |
| Example | `v_salary` | `@salary` |

## 10. Scope of Local Variables

The scope of a local variable is the `BEGIN ... END` block in which it is declared, including its nested blocks.

A variable declared inside an inner block cannot be accessed outside that block.

A variable declared in an outer block can be accessed by its nested blocks, subject to normal name-resolution rules.

This helps organize procedure logic and prevents variables from being used outside their intended scope.

## 11. Common Mistakes

### Mistake 1: Declaring a Local Variable After an Executable Statement

Incorrect:

```sql
BEGIN
    SET v_salary = 25000;
    DECLARE v_salary DECIMAL(10,2);
END;
```

Correct:

```sql
BEGIN
    DECLARE v_salary DECIMAL(10,2);
    SET v_salary = 25000;
END;
```

Declare local variables at the beginning of their block.

### Mistake 2: Using @ for a Local Variable

Incorrect:

```sql
DECLARE @salary DECIMAL(10,2);
```

Correct:

```sql
DECLARE v_salary DECIMAL(10,2);
```

The `@` prefix is used for user-defined session variables, not local variable declarations.

### Mistake 3: Using DECLARE Outside a Stored Program

`DECLARE` for local variables must be used within a stored-program block, such as a procedure body.

### Mistake 4: SELECT ... INTO Returning Multiple Rows

A scalar local variable cannot hold multiple rows.

Use a condition that identifies one row when assigning a single value.

### Mistake 5: Confusing Local Variables and Procedure Parameters

Procedure parameters are declared in the procedure definition using `IN`, `OUT`, or `INOUT`.

Local variables are declared inside the procedure body using `DECLARE`.

## 12. Important Points to Remember

- `DECLARE` creates local variables.
- `SET` assigns values to variables.
- `SELECT ... INTO` stores query results in variables.
- Local variables do not use the `@` prefix.
- User-defined session variables use the `@` prefix.
- Local variables must be declared before executable statements in their block.
- Local variables without a default value start as `NULL`.
- User-defined session variables are available throughout their current session.
- A local variable is limited to its declared scope.
- A scalar `SELECT ... INTO` should return only one row.

## 13. Interview Questions and Answers

**Q1. What is a variable in a stored procedure?**

A variable is a named storage location used to temporarily hold a value during procedure execution.

**Q2. Which statement is used to declare local variables?**

The `DECLARE` statement is used to declare local variables.

**Q3. Which statement is used to assign values to local variables?**

The `SET` statement is commonly used to assign values to local variables.

**Q4. Can we assign a query result to a local variable?**

Yes. We can use `SELECT ... INTO` to assign a query result to a local variable.

**Q5. What is the difference between a local variable and a user-defined session variable?**

A local variable is declared using `DECLARE` and has block scope. A user-defined session variable uses the `@` prefix and remains available throughout the current session.

**Q6. What happens if a local variable is declared without a default value?**

It is initialized to `NULL`.

**Q7. Where should DECLARE statements appear inside a procedure?**

They should appear at the beginning of their `BEGIN ... END` block, before executable statements.

**Q8. Can SELECT ... INTO assign multiple columns to multiple variables?**

Yes. The selected columns and target variables must correspond in number and order.

**Q9. What happens if SELECT ... INTO returns more than one row?**

MySQL raises an error because a scalar assignment expects a single row.

**Q10. What is the purpose of the @ symbol in MySQL variables?**

It identifies a user-defined session variable.

