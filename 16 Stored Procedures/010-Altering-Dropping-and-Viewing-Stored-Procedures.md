# Altering, Dropping, and Viewing Stored Procedures in MySQL

## 1. Introduction

After creating stored procedures, we may need to:

- View the procedures available in a database.
- Check the definition of an existing procedure.
- Change procedure characteristics.
- Modify a procedure's SQL logic.
- Delete a procedure that is no longer required.

MySQL provides different statements for managing stored procedures.

The important statements are:

| Statement | Purpose |
|---|---|
| `SHOW PROCEDURE STATUS` | Displays information about stored procedures. |
| `SHOW CREATE PROCEDURE` | Displays the CREATE statement of a procedure. |
| `ALTER PROCEDURE` | Changes supported procedure characteristics. |
| `DROP PROCEDURE` | Deletes a stored procedure. |

## 2. Viewing Stored Procedures

### 2.1 SHOW PROCEDURE STATUS

The `SHOW PROCEDURE STATUS` statement displays information about stored procedures.

#### Syntax

```sql
SHOW PROCEDURE STATUS;
```

This displays procedure information across databases that the current account is permitted to see.

To filter procedures by database:

```sql
SHOW PROCEDURE STATUS
WHERE Db = 'database_name';
```

#### Example

```sql
SHOW PROCEDURE STATUS
WHERE Db = 'company_db';
```

Replace `company_db` with the actual database name.

The result can contain information such as:

| Column | Description |
|---|---|
| `Db` | Database containing the procedure. |
| `Name` | Procedure name. |
| `Type` | Object type, such as PROCEDURE. |
| `Definer` | Account that defined the procedure. |
| `Modified` | Date and time the procedure was last modified. |
| `Created` | Date and time the procedure was created. |
| `Security_type` | Procedure security mode. |
| `Comment` | Procedure comment. |

The exact information visible depends on the user's privileges and MySQL version.

### 2.2 SHOW CREATE PROCEDURE

The `SHOW CREATE PROCEDURE` statement displays the CREATE statement used to define a stored procedure.

It is useful when we want to inspect the procedure's SQL definition.

#### Syntax

```sql
SHOW CREATE PROCEDURE procedure_name;
```

#### Example

```sql
SHOW CREATE PROCEDURE get_employee_by_id;
```

The result includes information such as:

- Procedure name.
- Database name.
- Procedure definition.
- SQL mode associated with its creation.
- Character set and collation information.

The `Create Procedure` column contains the stored procedure definition.

**Important:** The account needs sufficient privileges to view the procedure definition. The `SHOW CREATE PROCEDURE` output can also contain creation characteristics and other metadata.

## 3. Changing Stored Procedure Characteristics

### What Is ALTER PROCEDURE?

The `ALTER PROCEDURE` statement changes supported characteristics of an existing stored procedure.

It does not replace the SQL statements inside the procedure body.

#### Syntax

```sql
ALTER PROCEDURE procedure_name
    [characteristic ...];
```

Supported characteristics include:

- `COMMENT`
- `LANGUAGE SQL`
- `CONTAINS SQL`
- `NO SQL`
- `READS SQL DATA`
- `MODIFIES SQL DATA`
- `SQL SECURITY DEFINER`
- `SQL SECURITY INVOKER`

#### Example: Change the Procedure Comment

```sql
ALTER PROCEDURE get_employee_by_id
COMMENT 'Retrieves employee details using employee ID';
```

This changes the procedure's comment.

It does not change the SELECT statement or other SQL logic inside the procedure.

### Important Difference

| ALTER PROCEDURE | Recreating a Procedure |
|---|---|
| Changes supported characteristics. | Replaces the procedure definition. |
| Does not change the SQL body. | Allows changes to parameters and SQL statements. |
| Uses `ALTER PROCEDURE`. | Uses `DROP PROCEDURE` and `CREATE PROCEDURE`, or `CREATE OR REPLACE` where supported by the MySQL version. |

## 4. Modifying the SQL Logic of a Stored Procedure

If we want to change the SQL statements inside a stored procedure, `ALTER PROCEDURE` is not sufficient.

We need to replace the procedure definition.

One common approach is:

1. Save or inspect the existing procedure definition.
2. Drop the existing procedure.
3. Create the procedure again with the updated definition.

### Step 1: View the Existing Definition

```sql
SHOW CREATE PROCEDURE get_employee_by_id;
```

### Step 2: Drop the Existing Procedure

```sql
DROP PROCEDURE get_employee_by_id;
```

### Step 3: Create the Updated Procedure

```sql
DELIMITER //

CREATE PROCEDURE get_employee_by_id(
    IN p_emp_id INT
)
BEGIN
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        DEPT_ID,
        SALARY
    FROM EMP
    WHERE EMP_ID = p_emp_id;
END //

DELIMITER ;
```

### Step 4: Execute the Updated Procedure

```sql
CALL get_employee_by_id(10);
```

**Output:**

| EMP_ID | F_NAME | L_NAME | DEPT_ID | SALARY |
|---:|---|---|---:|---:|
| 10 | Adam | Sam | 110 | 53000 |

### Important Consideration

Dropping and recreating a procedure can affect its existing privileges and dependencies.

Before replacing a procedure in a real application:

- Keep a copy of the existing definition.
- Check whether other procedures or applications depend on it.
- Check the privileges granted on the procedure.
- Reapply required privileges after recreation.
- Test the updated procedure before using it in production.

## 5. CREATE OR REPLACE PROCEDURE

MySQL versions that support `CREATE OR REPLACE PROCEDURE` allow an existing procedure definition to be replaced using this statement.

For MySQL 8.4, the syntax is available.

### Syntax

```sql
CREATE OR REPLACE PROCEDURE procedure_name()
BEGIN
    -- Procedure statements
END;
```

### Example

```sql
DELIMITER //

CREATE OR REPLACE PROCEDURE display_employee_details()
BEGIN
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY
    FROM EMP;
END //

DELIMITER ;
```

If the procedure does not exist, it is created.

If it already exists, its definition is replaced.

**Important:** Replacing a procedure can affect its existing routine privileges. Verify and reapply required privileges when necessary.

## 6. Dropping a Stored Procedure

### What Is DROP PROCEDURE?

The `DROP PROCEDURE` statement permanently removes a stored procedure from the database.

After dropping a procedure, it cannot be called unless it is created again.

### Syntax

```sql
DROP PROCEDURE procedure_name;
```

### Example

```sql
DROP PROCEDURE get_employee_by_id;
```

This removes the procedure named `get_employee_by_id`.

It does not delete records from the `EMP` table.

### 6.1 DROP PROCEDURE IF EXISTS

If a procedure may not exist, we can use `IF EXISTS` to avoid an error caused by trying to drop a nonexistent procedure.

#### Syntax

```sql
DROP PROCEDURE IF EXISTS procedure_name;
```

#### Example

```sql
DROP PROCEDURE IF EXISTS get_employee_by_id;
```

If the procedure exists, MySQL drops it.

If it does not exist, MySQL produces a warning instead of an error.

## 7. Checking Whether a Procedure Exists

We can use `SHOW PROCEDURE STATUS` to inspect procedures available in a database.

### Example

```sql
SHOW PROCEDURE STATUS
WHERE Db = 'company_db'
  AND Name = 'get_employee_by_id';
```

If the procedure is visible to the current account, its information is displayed.

If no matching row appears, the procedure may not exist in that database or may not be visible to the current account.

## 8. Important Differences Between Procedure Management Statements

| Statement | Main Purpose |
|---|---|
| `SHOW PROCEDURE STATUS` | Lists procedure information. |
| `SHOW CREATE PROCEDURE` | Displays the procedure definition. |
| `ALTER PROCEDURE` | Changes supported procedure characteristics. |
| `CREATE OR REPLACE PROCEDURE` | Creates or replaces a procedure definition. |
| `DROP PROCEDURE` | Removes a procedure. |
| `DROP PROCEDURE IF EXISTS` | Removes a procedure if it exists. |

## 9. Common Mistakes

### Mistake 1: Expecting ALTER PROCEDURE to Change the SQL Body

`ALTER PROCEDURE` changes supported characteristics, not the procedure's SQL statements.

Use `CREATE OR REPLACE PROCEDURE` or replace the existing procedure definition when changing its body.

### Mistake 2: Dropping a Procedure Without Saving Its Definition

Once a procedure is dropped, its definition is no longer available through `SHOW CREATE PROCEDURE`.

Inspect or save the definition before dropping it if it may be needed again.

### Mistake 3: Confusing DROP PROCEDURE With DELETE

`DROP PROCEDURE` removes a stored procedure.

`DELETE` removes rows from a table.

They perform completely different operations.

### Mistake 4: Assuming DROP PROCEDURE Deletes Table Records

Dropping a procedure does not delete the records from tables used by that procedure.

### Mistake 5: Forgetting Procedure Privileges After Recreation

Dropping and recreating a procedure can affect its existing routine privileges.

Check the required permissions after replacing a procedure.

### Mistake 6: Assuming an Invisible Procedure Definitely Does Not Exist

The results of procedure-listing statements depend on database selection and the current account's privileges.

## 10. Important Points to Remember

1. `SHOW PROCEDURE STATUS` displays stored procedure information.
2. `SHOW CREATE PROCEDURE` displays a procedure's definition.
3. `ALTER PROCEDURE` changes supported characteristics.
4. `ALTER PROCEDURE` does not modify the SQL body.
5. To modify the SQL body, replace the procedure definition.
6. `CREATE OR REPLACE PROCEDURE` creates or replaces a procedure.
7. `DROP PROCEDURE` removes a stored procedure.
8. `DROP PROCEDURE IF EXISTS` avoids an error when the procedure does not exist.
9. Dropping a procedure does not delete table records.
10. Check and restore required procedure privileges after replacing a procedure.

## 11. Interview Questions and Answers

**Q1. How do you list stored procedures in MySQL?**

Use `SHOW PROCEDURE STATUS`.

**Q2. How do you list procedures belonging to a particular database?**

```sql
SHOW PROCEDURE STATUS
WHERE Db = 'database_name';
```

**Q3. How do you view the definition of a stored procedure?**

Use `SHOW CREATE PROCEDURE procedure_name`.

**Q4. What is ALTER PROCEDURE?**

It changes supported characteristics of an existing stored procedure.

**Q5. Can ALTER PROCEDURE change the SQL statements inside a procedure?**

No. It changes supported characteristics, not the procedure body.

**Q6. How do you modify the SQL body of an existing procedure?**

Use `CREATE OR REPLACE PROCEDURE` where supported, or drop and recreate the procedure with the updated definition.

**Q7. What is DROP PROCEDURE?**

It permanently removes a stored procedure from the database.

**Q8. What is the purpose of DROP PROCEDURE IF EXISTS?**

It avoids an error if the specified procedure does not exist.

**Q9. Does dropping a stored procedure delete its table records?**

No. It removes only the stored procedure.

**Q10. What is CREATE OR REPLACE PROCEDURE?**

It creates a procedure if it does not exist or replaces its existing definition if it does.

**Q11. What should we check after recreating a procedure?**

We should check its required privileges, dependencies, and execution behavior.

**Q12. What is the difference between SHOW CREATE PROCEDURE and SHOW PROCEDURE STATUS?**

`SHOW CREATE PROCEDURE` displays the definition of a particular procedure, whereas `SHOW PROCEDURE STATUS` displays information about available procedures.
