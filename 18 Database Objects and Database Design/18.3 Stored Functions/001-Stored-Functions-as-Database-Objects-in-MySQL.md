# Stored Functions as Database Objects in MySQL

## 1. Introduction

A stored function is a named database object that contains SQL statements and returns a single value.

Unlike an ordinary SQL expression written directly in a query, a stored function is saved in the database and can be called whenever required.

Stored functions are part of MySQL's stored routine objects.

MySQL supports two major types of stored routines:

1. Stored Procedures
2. Stored Functions

A stored procedure is generally called using `CALL`, whereas a stored function is invoked as part of an expression.

This document focuses on stored functions from the database-object perspective.

Detailed programming concepts, function parameters, variables, conditional statements, loops, error handling, and function characteristics are covered separately in Folder 17.

## 2. Stored Functions as Database Objects

A stored function is created inside a database schema.

For example, a database can contain multiple stored functions, each with its own name and definition.

A stored function has:

- A function name.
- An associated database schema.
- Input parameters, if required.
- A return data type.
- A function body.
- Characteristics describing its behavior.
- A security context.

Once created, the function definition is stored in the database and can be reused.

### General syntax

```sql
CREATE FUNCTION function_name (parameter_list)
RETURNS return_data_type
[characteristics]
BEGIN
    -- SQL statements
    RETURN value;
END;
```

The function body contains the logic that produces the return value.

## 3. Stored Functions Belong to a Database Schema

Stored functions are associated with a database schema.

We can create a function after selecting the required database.

```sql
USE company_db;
```

A function can also be created by qualifying its name with the database name.

```sql
CREATE FUNCTION company_db.function_name()
RETURNS INT
DETERMINISTIC
RETURN 10;
```

Here:

- `company_db` is the database schema.
- `function_name` is the stored function name.
- `RETURNS INT` specifies the return data type.
- `RETURN 10` returns the value 10.

This is a simple illustrative function.

## 4. Calling a Stored Function

A stored function is called as part of an SQL expression.

For example:

```sql
SELECT company_db.function_name();
```

If the function belongs to the currently selected database, the schema name can generally be omitted:

```sql
SELECT function_name();
```

Stored functions can also be used in expressions where their return type is appropriate.

Example:

```sql
SELECT function_name() + 5;
```

The function is evaluated, and its returned value participates in the expression.

**Important:** A stored function is not called using the `CALL` statement. `CALL` is used for stored procedures.

## 5. Stored Functions and Stored Procedures as Database Objects

Both stored functions and stored procedures are stored routine objects, but they serve different purposes.

| Feature | Stored Function | Stored Procedure |
|---|---|---|
| Main purpose | Calculate and return a value | Perform a sequence of operations |
| Return requirement | Must declare a return type and return a value | Does not require a function-style return value |
| Invocation | Used in SQL expressions | Called using CALL |
| Parameters | Input parameters only | IN, OUT, and INOUT |
| Use in SELECT expressions | Yes, subject to restrictions | No, not as a scalar expression |
| Database object category | Stored routine | Stored routine |

## 6. Viewing Stored Functions

MySQL provides statements to inspect stored functions.

### 6.1 SHOW FUNCTION STATUS

This statement displays information about stored functions.

Syntax:

```sql
SHOW FUNCTION STATUS;
```

To display information for a particular database:

```sql
SHOW FUNCTION STATUS
WHERE Db = 'company_db';
```

The output can include:

- Database name.
- Function name.
- Type.
- Definer.
- Creation time.
- Modification time.
- SQL data access characteristics.
- Security type.
- Function comment.

### 6.2 SHOW CREATE FUNCTION

This statement displays the SQL definition used to create a stored function.

Syntax:

```sql
SHOW CREATE FUNCTION function_name;
```

Example:

```sql
SHOW CREATE FUNCTION function_name;
```

It helps us inspect the function body, parameters, return type, characteristics, and security information.

The user must have sufficient privileges to inspect the function definition.

## 7. Using INFORMATION_SCHEMA to Inspect Stored Functions

MySQL provides the `INFORMATION_SCHEMA.ROUTINES` system view for metadata about stored procedures and stored functions.

### Example

```sql
SELECT
    ROUTINE_SCHEMA,
    ROUTINE_NAME,
    ROUTINE_TYPE,
    DATA_TYPE,
    DEFINER,
    SECURITY_TYPE
FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = 'company_db'
AND ROUTINE_TYPE = 'FUNCTION';
```

### Explanation

| Column | Meaning |
|---|---|
| ROUTINE_SCHEMA | Database schema containing the routine |
| ROUTINE_NAME | Name of the routine |
| ROUTINE_TYPE | Whether it is a PROCEDURE or FUNCTION |
| DATA_TYPE | Return data type for a function |
| DEFINER | Account associated with the routine's definer |
| SECURITY_TYPE | Security mode, such as DEFINER or INVOKER |

The condition:

```sql
ROUTINE_TYPE = 'FUNCTION'
```

filters the metadata to stored functions.

### Important distinction

`INFORMATION_SCHEMA.ROUTINES` contains metadata about both procedures and functions.

It is not a separate system view exclusively for functions.

## 8. Creating a Stored Function

A stored function is created using `CREATE FUNCTION`.

General syntax:

```sql
CREATE FUNCTION function_name()
RETURNS INT
DETERMINISTIC
RETURN 100;
```

This creates a simple function that returns an integer value.

The function name must be unique within its database schema.

### Important points

- `CREATE FUNCTION` creates the function object.
- `RETURNS` specifies the return data type.
- `RETURN` supplies the value returned by the function.
- `DETERMINISTIC` declares that the function returns the same result for the same arguments and relevant database state.

Function characteristics must accurately describe the function's behavior. MySQL does not verify every characteristic declaration against the function body.

## 9. Altering a Stored Function

MySQL provides `ALTER FUNCTION` to modify supported function characteristics.

It does not provide a direct way to replace the complete function body, parameter list, or return type using ALTER FUNCTION.

### General syntax

```sql
ALTER FUNCTION function_name
[characteristics];
```

For example:

```sql
ALTER FUNCTION function_name
COMMENT 'Updated function description';
```

This changes the supported comment characteristic.

If the function logic, parameters, or return type need to change, the function generally must be dropped and recreated.

**Important:** Before dropping and recreating a function, check its dependencies and application usage.

## 10. Dropping a Stored Function

We can remove a stored function using `DROP FUNCTION`.

### Syntax

```sql
DROP FUNCTION function_name;
```

Example:

```sql
DROP FUNCTION function_name;
```

This removes the stored function definition from the database.

It does not delete the underlying tables or data that the function may have referenced.

### Dropping a Function Only If It Exists

MySQL supports `DROP FUNCTION IF EXISTS`.

Syntax:

```sql
DROP FUNCTION IF EXISTS function_name;
```

This avoids an error when the specified function does not exist. MySQL may produce a warning instead.

## 11. Stored Function Privileges

Creating, altering, inspecting, and calling stored functions involve different privileges.

Important privileges include:

- `CREATE ROUTINE`
- `ALTER ROUTINE`
- `EXECUTE`

### CREATE ROUTINE

This privilege allows a user to create stored routines in a database, subject to applicable MySQL rules.

### ALTER ROUTINE

This privilege is relevant when altering or dropping stored routines.

### EXECUTE

This privilege allows a user to execute a stored function or procedure.

### Important point

Creating a stored function does not automatically grant every other user permission to execute it.

Privileges should be granted according to the required access.

## 12. Stored Function Metadata and Security

Stored functions have a security context.

MySQL supports:

- `SQL SECURITY DEFINER`
- `SQL SECURITY INVOKER`

The default security mode is DEFINER.

### DEFINER

The function executes using the privileges associated with its definer security context.

### INVOKER

The function executes using the privileges of the account that invokes it.

The selected security mode affects how MySQL checks privileges when the function accesses database objects.

Function security should be considered when creating reusable database logic.

## 13. Important Characteristics of Stored Functions

A stored function can declare characteristics such as:

- `DETERMINISTIC`
- `NOT DETERMINISTIC`
- `CONTAINS SQL`
- `NO SQL`
- `READS SQL DATA`
- `MODIFIES SQL DATA`
- `SQL SECURITY DEFINER`
- `SQL SECURITY INVOKER`

These characteristics describe the function's expected behavior and execution context.

They are not all interchangeable, and their declarations should reflect the actual function implementation.

Detailed explanations of these characteristics are covered in Folder 17.

## 14. Important Rules to Remember

1. Stored functions are database objects belonging to a database schema.
2. A stored function must declare a return data type using `RETURNS`.
3. A stored function must return a value using `RETURN`.
4. Stored functions are invoked in SQL expressions.
5. Stored functions are not called using `CALL`.
6. `SHOW FUNCTION STATUS` displays function information.
7. `SHOW CREATE FUNCTION` displays a function definition.
8. `INFORMATION_SCHEMA.ROUTINES` contains metadata about both procedures and functions.
9. `ALTER FUNCTION` modifies supported characteristics, not the complete function body.
10. `DROP FUNCTION` removes a function definition.
11. `EXECUTE` privilege is relevant to calling stored functions.
12. Stored function definitions can use DEFINER or INVOKER security.
13. Removing a function does not delete its underlying tables or records.

## 15. Common Mistakes

### Mistake 1: Confusing functions with procedures

Functions return a value and are used in expressions. Procedures are invoked using CALL.

### Mistake 2: Assuming functions belong to the entire MySQL server without a schema

Stored functions are associated with a database schema.

### Mistake 3: Using CALL to invoke a function

Use a function in an expression, such as:

```sql
SELECT function_name();
```

### Mistake 4: Assuming ALTER FUNCTION replaces the function body

ALTER FUNCTION changes supported characteristics. To change the body, parameters, or return type, the function generally needs to be recreated.

### Mistake 5: Assuming INFORMATION_SCHEMA.ROUTINES contains only functions

It contains metadata about stored procedures and stored functions.

### Mistake 6: Assuming CREATE FUNCTION automatically grants EXECUTE to every user

Access depends on privileges.

## 16. Interview Questions and Answers

### Q1. What is a stored function in MySQL?

A stored function is a named database routine that accepts input parameters if required and returns a single value.

### Q2. Where are stored functions created?

They are created inside a database schema.

### Q3. How do you call a stored function?

Use it in an SQL expression, commonly with SELECT.

### Q4. What is the difference between a stored function and a stored procedure?

A function returns a value and can be used in expressions. A procedure is called using CALL and does not require a function-style return value.

### Q5. How do you list stored functions?

Use:

```sql
SHOW FUNCTION STATUS;
```

### Q6. How do you view a function's definition?

Use:

```sql
SHOW CREATE FUNCTION function_name;
```

### Q7. Which INFORMATION_SCHEMA view contains stored function metadata?

`INFORMATION_SCHEMA.ROUTINES` contains metadata for both stored functions and stored procedures.

### Q8. Can ALTER FUNCTION change the function body?

No. It modifies supported characteristics. To change the body, parameters, or return type, the function generally needs to be recreated.

### Q9. How do you delete a stored function?

Use:

```sql
DROP FUNCTION function_name;
```

### Q10. What is the purpose of EXECUTE privilege?

It allows an account to execute a stored function or procedure when the required privilege is granted.

### Q11. What is the default security mode of a stored function?

DEFINER.

### Q12. Does dropping a stored function delete the tables used by it?

No. It removes only the function definition.

## Conclusion

Stored functions are reusable database objects that allow SQL logic to be defined once and invoked from SQL expressions.

Understanding their schema ownership, metadata, privileges, security context, and lifecycle operations helps us manage them as database objects.

For detailed programming concepts and complete function development examples, refer to the Stored Functions lessons in Folder 17.
