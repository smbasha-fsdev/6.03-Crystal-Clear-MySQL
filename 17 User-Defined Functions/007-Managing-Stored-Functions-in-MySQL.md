# Managing Stored Functions in MySQL

## 1. Introduction

After creating stored functions in MySQL, we need to know how to view, inspect, modify, and remove them.

MySQL provides several statements for managing stored functions.

The important statements are:

1. `SHOW FUNCTION STATUS`
2. `SHOW CREATE FUNCTION`
3. `ALTER FUNCTION`
4. `DROP FUNCTION`
5. `CREATE FUNCTION IF NOT EXISTS`

These statements help database developers manage stored functions throughout their lifecycle.

## 2. SHOW FUNCTION STATUS

`SHOW FUNCTION STATUS` displays information about stored functions available on the MySQL server.

### Syntax

```sql
SHOW FUNCTION STATUS;
```

This displays information about stored functions across databases for which the current account has the required visibility.

### Example

```sql
SHOW FUNCTION STATUS;
```

The result contains information such as:

| Column | Description |
|---|---|
| Db | Database containing the function. |
| Name | Function name. |
| Type | Object type, such as FUNCTION. |
| Definer | Account that created the function. |
| Modified | Last modification time. |
| Created | Creation time. |
| Security_type | DEFINER or INVOKER. |
| Comment | Function description. |

### Filtering by Database

To display functions belonging to a particular database:

```sql
SHOW FUNCTION STATUS
WHERE Db = 'database_name';
```

Replace `database_name` with the actual database name.

### Filtering by Function Name

```sql
SHOW FUNCTION STATUS
WHERE Name = 'function_name';
```

Replace `function_name` with the actual function name.

### Important Points

- It displays stored function metadata.
- It does not execute the function.
- It is useful for checking whether a function exists and reviewing its properties.
- The displayed results depend on the account's privileges and visibility.

## 3. SHOW CREATE FUNCTION

`SHOW CREATE FUNCTION` displays the SQL statement used to create a particular stored function.

It is useful when we need to inspect the complete function definition.

### Syntax

```sql
SHOW CREATE FUNCTION function_name;
```

### Example

```sql
SHOW CREATE FUNCTION calculate_annual_salary;
```

The output includes information such as:

- Function name.
- Creation statement.
- SQL mode.
- Definer.
- Character set and collation information.
- Database collation information.

The exact output columns depend on the MySQL version.

### Why Is It Useful?

Suppose a stored function already exists, but we do not remember its original definition.

Instead of guessing its parameters, return type, or function body, we can inspect its definition using:

```sql
SHOW CREATE FUNCTION calculate_annual_salary;
```

### Important Points

- It displays the function definition.
- It does not execute the function.
- It helps developers understand an existing function.
- The current account must have sufficient privileges to inspect the function.

## 4. ALTER FUNCTION

`ALTER FUNCTION` changes certain characteristics of an existing stored function.

It does not replace the function body.

### Syntax

```sql
ALTER FUNCTION function_name
[characteristics];
```

Characteristics that can be changed include:

- `COMMENT`
- `LANGUAGE SQL`
- `SQL SECURITY DEFINER`
- `SQL SECURITY INVOKER`
- SQL data access characteristics such as `CONTAINS SQL`, `NO SQL`, `READS SQL DATA`, and `MODIFIES SQL DATA`.

### Example: Changing the Function Comment

```sql
ALTER FUNCTION calculate_annual_salary
COMMENT 'Calculates annual salary from monthly salary';
```

This changes the function's comment.

It does not change the calculation performed by the function.

### Example: Changing the Security Type

```sql
ALTER FUNCTION calculate_annual_salary
SQL SECURITY INVOKER;
```

This changes the function's security context to INVOKER.

### Important Points

- `ALTER FUNCTION` does not modify the function's parameters.
- It does not change the `RETURNS` data type.
- It does not replace the function body.
- To change the function logic or its parameter and return definitions, you generally need to drop and recreate it.
- Changing function characteristics should be done carefully, particularly when the function is used by applications or other database objects.

## 5. DROP FUNCTION

`DROP FUNCTION` removes an existing stored function from the database.

### Syntax

```sql
DROP FUNCTION function_name;
```

### Example

```sql
DROP FUNCTION calculate_annual_salary;
```

This removes the stored function named `calculate_annual_salary`.

### Important Points

1. The function definition is removed from the database.
2. The function can no longer be called.
3. Its removal does not delete the tables or records that it previously read.
4. Applications or queries depending on the function may stop working.
5. The account needs the appropriate privileges to drop the function.

**Warning:** Do not execute DROP FUNCTION against an important function without checking its dependencies and confirming that it is no longer required.

## 6. DROP FUNCTION IF EXISTS

`DROP FUNCTION IF EXISTS` removes a function only when it exists.

If the function does not exist, MySQL produces a warning instead of an error.

### Syntax

```sql
DROP FUNCTION IF EXISTS function_name;
```

### Example

```sql
DROP FUNCTION IF EXISTS calculate_annual_salary;
```

### Difference

| DROP FUNCTION | DROP FUNCTION IF EXISTS |
|---|---|
| Attempts to remove the specified function. | Removes the function if it exists. |
| Produces an error if the function does not exist. | Produces a warning if the function does not exist. |

This form is useful in deployment scripts where a function may or may not already exist.

## 7. CREATE FUNCTION IF NOT EXISTS

MySQL supports `IF NOT EXISTS` when creating stored functions.

It prevents an error when a function with the same name already exists in the target database.

### Syntax

```sql
CREATE FUNCTION IF NOT EXISTS function_name(
    parameter_name datatype
)
RETURNS return_datatype
characteristics
RETURN expression;
```

### Example

```sql
CREATE FUNCTION IF NOT EXISTS calculate_square(
    p_number INT
)
RETURNS INT
DETERMINISTIC
NO SQL
RETURN p_number * p_number;
```

### Explanation

- If the function does not exist, MySQL creates it.
- If the function already exists, MySQL does not replace its existing definition.
- MySQL produces a warning when the function already exists.

**Important:** `IF NOT EXISTS` does not update or overwrite an existing function.

If the function definition needs to change, use an appropriate alteration or drop-and-recreate process.

## 8. Difference Between Function Management Statements

| Statement | Purpose |
|---|---|
| `SHOW FUNCTION STATUS` | Displays stored function information. |
| `SHOW CREATE FUNCTION` | Displays the function's creation statement. |
| `ALTER FUNCTION` | Changes supported function characteristics. |
| `DROP FUNCTION` | Removes an existing function. |
| `DROP FUNCTION IF EXISTS` | Removes a function only if it exists. |
| `CREATE FUNCTION IF NOT EXISTS` | Creates a function only if it does not already exist. |

## 9. Practical Function Management Workflow

Consider a function named `calculate_annual_salary`.

A typical management workflow is:

### Step 1: Check Existing Functions

```sql
SHOW FUNCTION STATUS
WHERE Name = 'calculate_annual_salary';
```

This helps determine whether the function exists and displays its metadata.

### Step 2: Inspect the Definition

```sql
SHOW CREATE FUNCTION calculate_annual_salary;
```

This displays the complete creation statement.

### Step 3: Change a Supported Characteristic

```sql
ALTER FUNCTION calculate_annual_salary
COMMENT 'Calculates annual salary from monthly salary';
```

This updates the function comment.

### Step 4: Remove the Function When No Longer Needed

```sql
DROP FUNCTION IF EXISTS calculate_annual_salary;
```

This removes the function if it exists.

### Step 5: Create the Function Again if Required

```sql
DELIMITER //

CREATE FUNCTION calculate_annual_salary(
    p_monthly_salary DECIMAL(10,2)
)
RETURNS DECIMAL(12,2)
DETERMINISTIC
NO SQL
RETURN p_monthly_salary * 12 //

DELIMITER ;
```

This creates the function again with the specified definition.

**Note:** The examples above describe individual management operations. Do not run the removal and recreation steps against a function that is still required by an application.

## 10. Common Mistakes

### Mistake 1: Assuming ALTER FUNCTION Changes the Function Body

`ALTER FUNCTION` changes supported characteristics, not the function's executable body.

### Mistake 2: Using CREATE FUNCTION IF NOT EXISTS to Update a Function

This statement does not replace an existing function.

### Mistake 3: Dropping a Function Without Checking Dependencies

Removing a function can break queries, procedures, views, or applications that depend on it.

### Mistake 4: Confusing SHOW FUNCTION STATUS and SHOW CREATE FUNCTION

- `SHOW FUNCTION STATUS` displays metadata about functions.
- `SHOW CREATE FUNCTION` displays the creation definition of a particular function.

### Mistake 5: Assuming DROP FUNCTION IF EXISTS Deletes the Database

It removes only the specified stored function, not the database or its tables.

## 11. Important Rules to Remember

1. `SHOW FUNCTION STATUS` displays function metadata.
2. `SHOW CREATE FUNCTION` displays the creation statement.
3. `ALTER FUNCTION` changes supported characteristics.
4. `ALTER FUNCTION` does not change the function body.
5. `DROP FUNCTION` removes a stored function.
6. `DROP FUNCTION IF EXISTS` avoids an error when the function is absent.
7. `CREATE FUNCTION IF NOT EXISTS` does not overwrite an existing function.
8. Check dependencies before dropping a function.
9. Use `SHOW CREATE FUNCTION` when you need to inspect an existing definition.
10. Ensure that the account has the necessary privileges for management operations.

## 12. Interview Questions and Answers

**Q1. How do you display stored functions in MySQL?**

Using:

```sql
SHOW FUNCTION STATUS;
```

**Q2. How do you display the complete definition of a stored function?**

Using:

```sql
SHOW CREATE FUNCTION function_name;
```

**Q3. What is ALTER FUNCTION used for?**

It changes supported characteristics of an existing stored function.

**Q4. Can ALTER FUNCTION change the function body?**

No. It does not replace the executable body.

**Q5. How do you delete a stored function?**

Using:

```sql
DROP FUNCTION function_name;
```

**Q6. What is DROP FUNCTION IF EXISTS?**

It removes a function if it exists and produces a warning instead of an error if it does not exist.

**Q7. What is CREATE FUNCTION IF NOT EXISTS?**

It creates a function only when a function with that name does not already exist.

**Q8. Does CREATE FUNCTION IF NOT EXISTS replace an existing function?**

No. It leaves the existing function definition unchanged.

**Q9. What is the difference between SHOW FUNCTION STATUS and SHOW CREATE FUNCTION?**

`SHOW FUNCTION STATUS` displays function metadata, whereas `SHOW CREATE FUNCTION` displays the function's creation statement.

**Q10. What should be checked before dropping a stored function?**

Check whether applications, queries, procedures, or other database objects depend on it.
