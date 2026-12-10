# Function Characteristics in MySQL

## 1. Introduction

When creating a stored function in MySQL, we can specify characteristics that describe how the function behaves and how it accesses data.

These characteristics provide information about:

- Whether the function always returns the same result for the same inputs.
- Whether the function contains SQL statements.
- Whether the function reads database data.
- Whether the function modifies database data.
- Which security context is used when the function executes.
- Additional information about the function.

Understanding these characteristics is important when creating stored functions.

## 2. General Syntax

```sql
CREATE FUNCTION function_name(
    parameter_name datatype
)
RETURNS return_datatype
[characteristics]
function_body;
```

Common characteristics include:

```sql
DETERMINISTIC
NOT DETERMINISTIC

CONTAINS SQL
NO SQL
READS SQL DATA
MODIFIES SQL DATA

SQL SECURITY DEFINER
SQL SECURITY INVOKER

COMMENT 'description'
```

These characteristics describe the function's behavior and execution context.

## 3. DETERMINISTIC

`DETERMINISTIC` declares that a function always produces the same result when given the same input values, assuming the same relevant data and execution context.

### Syntax

```sql
DETERMINISTIC
```

### Example

```sql
DELIMITER //

CREATE FUNCTION calculate_square(
    p_number INT
)
RETURNS INT
DETERMINISTIC
RETURN p_number * p_number //

DELIMITER ;
```

Calling the function:

```sql
SELECT calculate_square(5);
```

Output:

| calculate_square(5) |
|---:|
| 25 |

Calling it again with the same input:

```sql
SELECT calculate_square(5);
```

Output:

| calculate_square(5) |
|---:|
| 25 |

### Explanation

The function performs a calculation using only its input parameter.

For the same input, it produces the same result.

Therefore, declaring it `DETERMINISTIC` is appropriate.

## 4. NOT DETERMINISTIC

`NOT DETERMINISTIC` declares that a function may return different results even when it receives the same input values.

### Syntax

```sql
NOT DETERMINISTIC
```

### Example

```sql
DELIMITER //

CREATE FUNCTION get_current_date()
RETURNS DATE
NOT DETERMINISTIC
NO SQL
RETURN CURDATE() //

DELIMITER ;
```

Calling the function:

```sql
SELECT get_current_date();
```

The function returns the current date.

### Explanation

The function does not accept any parameters.

Its result depends on the current date when it is evaluated.

The result can therefore change over time, so `NOT DETERMINISTIC` is appropriate.

### Important Difference

| DETERMINISTIC | NOT DETERMINISTIC |
|---|---|
| Declares that the function produces the same result for the same inputs. | Declares that the function may produce different results for the same inputs. |
| Suitable for calculations based only on stable inputs. | Suitable for functions depending on changing values or conditions. |
| Example: squaring a number. | Example: retrieving the current date. |

**Important:** MySQL does not automatically verify whether a function is actually deterministic. The creator is responsible for declaring the characteristic correctly.

## 5. CONTAINS SQL

`CONTAINS SQL` declares that the function contains SQL statements but does not read or modify SQL data.

### Syntax

```sql
CONTAINS SQL
```

### Example

```sql
DELIMITER //

CREATE FUNCTION calculate_double(
    p_number INT
)
RETURNS INT
DETERMINISTIC
CONTAINS SQL
RETURN p_number * 2 //

DELIMITER ;
```

The function performs a calculation and does not access table data.

`CONTAINS SQL` is the default SQL data access characteristic when none is specified.

## 6. NO SQL

`NO SQL` declares that the function contains no SQL statements.

### Syntax

```sql
NO SQL
```

### Example

```sql
DELIMITER //

CREATE FUNCTION calculate_triple(
    p_number INT
)
RETURNS INT
DETERMINISTIC
NO SQL
RETURN p_number * 3 //

DELIMITER ;
```

Calling the function:

```sql
SELECT calculate_triple(10);
```

Output:

| calculate_triple(10) |
|---:|
| 30 |

The function performs a calculation without executing SQL statements.

**Important:** `NO SQL` is a declaration about the function. MySQL does not inspect the function body to verify that the declaration is accurate.

## 7. READS SQL DATA

`READS SQL DATA` declares that the function reads data from database tables or views but does not modify SQL data.

### Syntax

```sql
READS SQL DATA
```

### Example Using the Existing EMP Table

```sql
DELIMITER //

CREATE FUNCTION get_employee_salary(
    p_emp_id INT
)
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
    DECLARE v_salary DECIMAL(10,2);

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
SELECT get_employee_salary(10);
```

Output:

| get_employee_salary(10) |
|---:|
| 53000.00 |

### Explanation

1. The function receives an employee ID.
2. It searches the existing `EMP` table.
3. It retrieves the employee's salary.
4. It assigns the salary to a local variable.
5. It returns the salary.

The function reads data but does not modify the table.

Therefore, `READS SQL DATA` describes its intended behavior.

**Note:** This example assumes that the supplied employee ID identifies exactly one record. If no row is found, SELECT ... INTO raises a NOT FOUND condition. If multiple rows are found, it raises an error.

## 8. MODIFIES SQL DATA

`MODIFIES SQL DATA` declares that the function may modify SQL data.

### Syntax

```sql
MODIFIES SQL DATA
```

This characteristic describes the declared data-access behavior.

However, MySQL stored functions have important restrictions on data modification.

For example, a stored function cannot modify a table that is already being used by the statement that invoked the function.

Stored functions also cannot perform certain operations that cause explicit or implicit commits.

Therefore, do not assume that declaring `MODIFIES SQL DATA` makes every data-changing statement permissible inside a stored function.

For ordinary insert, update, and delete workflows, stored procedures are generally more appropriate.

## 9. Difference Between SQL Data Access Characteristics

| Characteristic | Meaning |
|---|---|
| `CONTAINS SQL` | Contains SQL statements but does not read or modify SQL data. |
| `NO SQL` | Contains no SQL statements. |
| `READS SQL DATA` | Reads database data without modifying it. |
| `MODIFIES SQL DATA` | May modify database data. |

### Easy Way to Remember

- `CONTAINS SQL`: SQL statements are present.
- `NO SQL`: No SQL statements are present.
- `READS SQL DATA`: Reads data.
- `MODIFIES SQL DATA`: May modify data.

These are declarations made by the function creator. MySQL does not verify that the declarations accurately describe the function body.

## 10. SQL SECURITY DEFINER

`SQL SECURITY` specifies the security context used when a stored function executes.

The two options are:

1. `DEFINER`
2. `INVOKER`

`DEFINER` is the default.

### Syntax

```sql
SQL SECURITY DEFINER
```

### Explanation

When a function uses `SQL SECURITY DEFINER`, its execution uses the privileges of the account specified as the function's definer.

The definer is the account associated with the function when it is created.

### Example

```sql
DELIMITER //

CREATE FUNCTION get_employee_salary_definer(
    p_emp_id INT
)
RETURNS DECIMAL(10,2)
READS SQL DATA
SQL SECURITY DEFINER
BEGIN
    DECLARE v_salary DECIMAL(10,2);

    SELECT SALARY
    INTO v_salary
    FROM EMP
    WHERE EMP_ID = p_emp_id;

    RETURN v_salary;
END //

DELIMITER ;
```

The function executes using the definer's security context.

## 11. SQL SECURITY INVOKER

When a function uses `SQL SECURITY INVOKER`, it executes using the privileges of the account that invokes the function.

### Syntax

```sql
SQL SECURITY INVOKER
```

### Example

```sql
DELIMITER //

CREATE FUNCTION get_employee_salary_invoker(
    p_emp_id INT
)
RETURNS DECIMAL(10,2)
READS SQL DATA
SQL SECURITY INVOKER
BEGIN
    DECLARE v_salary DECIMAL(10,2);

    SELECT SALARY
    INTO v_salary
    FROM EMP
    WHERE EMP_ID = p_emp_id;

    RETURN v_salary;
END //

DELIMITER ;
```

The function executes using the invoking account's security context.

### Difference Between DEFINER and INVOKER

| DEFINER | INVOKER |
|---|---|
| Uses the definer's privileges. | Uses the caller's privileges. |
| Default security mode. | Must be specified when required. |
| Caller may use the function without having all the underlying table privileges, provided the function's definer has the necessary privileges and execution is permitted. | Caller must have the required privileges for operations performed by the function. |

### Important Security Consideration

Choose the security mode carefully.

A function using `DEFINER` can allow callers to access data through the function even when they do not have direct privileges on the underlying table.

Grant access only to trusted users and avoid exposing sensitive information unintentionally.

## 12. COMMENT Characteristic

The `COMMENT` characteristic allows us to attach a description to a stored function.

### Syntax

```sql
COMMENT 'description'
```

### Example

```sql
DELIMITER //

CREATE FUNCTION calculate_annual_salary(
    p_monthly_salary DECIMAL(10,2)
)
RETURNS DECIMAL(12,2)
DETERMINISTIC
NO SQL
COMMENT 'Calculates annual salary from monthly salary'
RETURN p_monthly_salary * 12 //

DELIMITER ;
```

The comment describes the purpose of the function.

It is useful when database developers need to understand what a stored function does.

## 13. Combining Multiple Characteristics

A stored function can specify multiple characteristics.

### Example

```sql
DELIMITER //

CREATE FUNCTION calculate_annual_salary(
    p_monthly_salary DECIMAL(10,2)
)
RETURNS DECIMAL(12,2)
DETERMINISTIC
NO SQL
SQL SECURITY INVOKER
COMMENT 'Calculates annual salary from monthly salary'
RETURN p_monthly_salary * 12 //

DELIMITER ;
```

### Explanation

| Characteristic | Purpose |
|---|---|
| `DETERMINISTIC` | Declares that the calculation produces the same result for the same input. |
| `NO SQL` | Declares that the function contains no SQL statements. |
| `SQL SECURITY INVOKER` | Uses the privileges of the calling account. |
| `COMMENT` | Describes the function. |

## 14. Stored Function Characteristics and Binary Logging

MySQL has special rules for creating stored functions when binary logging is enabled.

Binary logging records database changes and is commonly used for replication and point-in-time recovery.

When binary logging is enabled and `log_bin_trust_function_creators` is disabled, MySQL applies additional restrictions to stored function creation.

In this configuration, a function generally needs to be declared with at least one of these characteristics:

- `DETERMINISTIC`
- `NO SQL`
- `READS SQL DATA`

The creator may also need an elevated privilege depending on the MySQL version and configuration.

The system variable `log_bin_trust_function_creators` controls whether MySQL trusts function creators without applying those additional checks.

**Important:** Do not declare a function as deterministic or as having a particular data-access characteristic merely to bypass a server restriction. The declaration should accurately describe the function.

## 15. Important Rules to Remember

1. Function characteristics describe how a stored function behaves.
2. `DETERMINISTIC` declares repeatable results for the same inputs.
3. `NOT DETERMINISTIC` declares that results may vary for the same inputs.
4. `CONTAINS SQL` indicates that SQL statements are present without reading or modifying SQL data.
5. `NO SQL` declares that the function contains no SQL statements.
6. `READS SQL DATA` declares that the function reads data.
7. `MODIFIES SQL DATA` declares that the function may modify data.
8. MySQL does not verify these declarations against the function body.
9. `SQL SECURITY DEFINER` uses the definer's privileges.
10. `SQL SECURITY INVOKER` uses the caller's privileges.
11. `DEFINER` is the default security mode.
12. `COMMENT` provides a description of the function.
13. Binary logging configuration can affect stored function creation requirements.

## 16. Common Mistakes

### Mistake 1: Declaring a Changing Function as DETERMINISTIC

Incorrect:

```sql
CREATE FUNCTION get_current_date()
RETURNS DATE
DETERMINISTIC
NO SQL
RETURN CURDATE();
```

The current date can change, so `DETERMINISTIC` is not an appropriate declaration.

Better:

```sql
CREATE FUNCTION get_current_date()
RETURNS DATE
NOT DETERMINISTIC
NO SQL
RETURN CURDATE();
```

### Mistake 2: Confusing NO SQL and READS SQL DATA

- `NO SQL` declares that no SQL statements are present.
- `READS SQL DATA` declares that the function reads database data.

A function that retrieves salary from `EMP` should not be declared `NO SQL`.

### Mistake 3: Assuming MySQL Verifies Every Characteristic

MySQL does not automatically verify whether the declared determinism and data-access characteristics match the actual function behavior.

### Mistake 4: Confusing DEFINER and INVOKER

DEFINER uses the definer's privileges.

INVOKER uses the caller's privileges.

### Mistake 5: Assuming MODIFIES SQL DATA Removes Function Restrictions

Declaring `MODIFIES SQL DATA` does not make every data-changing statement valid inside a stored function.

## 17. Interview Questions and Answers

**Q1. What are function characteristics in MySQL?**

They are declarations that describe a stored function's behavior, data access, security context, and other properties.

**Q2. What is DETERMINISTIC?**

It declares that a function returns the same result for the same input values.

**Q3. What is NOT DETERMINISTIC?**

It declares that a function may return different results for the same input values.

**Q4. What is CONTAINS SQL?**

It declares that the function contains SQL statements but does not read or modify SQL data.

**Q5. What is NO SQL?**

It declares that the function contains no SQL statements.

**Q6. What is READS SQL DATA?**

It declares that the function reads database data without modifying it.

**Q7. What is MODIFIES SQL DATA?**

It declares that the function may modify database data.

**Q8. Does MySQL verify whether a function is really deterministic?**

No. The function creator is responsible for making an accurate declaration.

**Q9. What is SQL SECURITY DEFINER?**

It specifies that the function executes using the privileges of its definer.

**Q10. What is SQL SECURITY INVOKER?**

It specifies that the function executes using the privileges of the account that invokes it.

**Q11. What is the default SQL SECURITY mode?**

`DEFINER`.

**Q12. What is the purpose of COMMENT in a stored function?**

It provides a description of the function.

**Q13. Can a function declare multiple characteristics?**

Yes. A function can specify characteristics such as DETERMINISTIC, NO SQL, SQL SECURITY, and COMMENT together.

**Q14. What is the purpose of log_bin_trust_function_creators?**

It controls whether MySQL trusts stored function creators when binary logging is enabled, affecting certain function creation restrictions.
