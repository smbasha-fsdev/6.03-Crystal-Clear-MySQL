# Calling Stored Procedures and Procedure Reusability in MySQL

## 1. Introduction

After creating a stored procedure, we need to execute it whenever its functionality is required.

MySQL provides the `CALL` statement to execute a stored procedure.

Stored procedures can also be called from other stored procedures, allowing us to reuse existing logic instead of writing the same SQL statements repeatedly.

This topic explains how to call stored procedures, pass parameters, receive output values, and reuse procedures.

## 2. Calling a Stored Procedure

The `CALL` statement executes a stored procedure.

### Syntax

```sql
CALL procedure_name();
```

For a procedure with parameters:

```sql
CALL procedure_name(argument1, argument2);
```

### Example 1: Procedure Without Parameters

```sql
DELIMITER //

CREATE PROCEDURE display_employees()
BEGIN
    SELECT EMP_ID, F_NAME, L_NAME, SALARY
    FROM EMP;
END //

DELIMITER ;
```

**Calling the procedure:**

```sql
CALL display_employees();
```

The procedure returns the employee records from the existing `EMP` table.

### Example 2: Procedure With an IN Parameter

```sql
DELIMITER //

CREATE PROCEDURE get_employee_by_id(
    IN p_emp_id INT
)
BEGIN
    SELECT EMP_ID, F_NAME, L_NAME, SALARY
    FROM EMP
    WHERE EMP_ID = p_emp_id;
END //

DELIMITER ;
```

**Calling the procedure:**

```sql
CALL get_employee_by_id(10);
```

**Output:**

| EMP_ID | F_NAME | L_NAME | SALARY |
|---:|---|---|---:|
| 10 | Adam | Sam | 53000 |

### Explanation

1. `CALL` invokes the procedure.
2. The value `10` is passed to the IN parameter `p_emp_id`.
3. The procedure uses that parameter in its WHERE condition.
4. The matching employee record is returned.

## 3. Calling a Procedure With Multiple Parameters

A stored procedure can accept multiple parameters.

The arguments must be supplied in the same order as the parameters declared in the procedure.

### Example

```sql
DELIMITER //

CREATE PROCEDURE get_employees_by_department_and_salary(
    IN p_dept_id INT,
    IN p_min_salary DECIMAL(10,2)
)
BEGIN
    SELECT EMP_ID, F_NAME, L_NAME, DEPT_ID, SALARY
    FROM EMP
    WHERE DEPT_ID = p_dept_id
      AND SALARY >= p_min_salary;
END //

DELIMITER ;
```

**Calling the procedure:**

```sql
CALL get_employees_by_department_and_salary(22, 30000);
```

### Explanation

- `22` is passed to `p_dept_id`.
- `30000` is passed to `p_min_salary`.
- The procedure returns employees belonging to department 22 whose salary is at least 30000.

## 4. Calling Procedures With OUT Parameters

An OUT parameter returns a value from a stored procedure to the caller.

A user-defined session variable is commonly used to receive the returned value.

### Example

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

**Calling the procedure:**

```sql
CALL get_employee_count(@total);

SELECT @total AS total_employees;
```

**Output:**

| total_employees |
|---:|
| 19 |

### Explanation

1. `p_total` is declared as an OUT parameter.
2. The procedure calculates the number of records in EMP.
3. `SELECT COUNT(*) INTO p_total` stores the result in the OUT parameter.
4. `CALL get_employee_count(@total)` passes a session variable to receive the output.
5. The SELECT statement displays the returned value.

## 5. Calling Procedures With INOUT Parameters

An INOUT parameter receives an initial value from the caller and returns its modified value.

### Example

```sql
DELIMITER //

CREATE PROCEDURE increase_value(
    INOUT p_value INT
)
BEGIN
    SET p_value = p_value + 10;
END //

DELIMITER ;
```

**Calling the procedure:**

```sql
SET @value = 50;

CALL increase_value(@value);

SELECT @value AS updated_value;
```

**Output:**

| updated_value |
|---:|
| 60 |

### Explanation

1. The session variable `@value` is initialized to `50`.
2. The value is passed to the INOUT parameter.
3. The procedure adds `10`.
4. The modified value is returned to `@value`.
5. The final SELECT displays `60`.

## 6. Calling One Stored Procedure From Another

A stored procedure can call another stored procedure using the `CALL` statement.

This allows us to divide a larger task into smaller reusable procedures.

### Example 1: Create the First Procedure

```sql
DELIMITER //

CREATE PROCEDURE display_employee_details(
    IN p_emp_id INT
)
BEGIN
    SELECT EMP_ID, F_NAME, L_NAME, DEPT_ID, SALARY
    FROM EMP
    WHERE EMP_ID = p_emp_id;
END //

DELIMITER ;
```

### Example 2: Create the Second Procedure

```sql
DELIMITER //

CREATE PROCEDURE employee_details_by_id(
    IN p_emp_id INT
)
BEGIN
    CALL display_employee_details(p_emp_id);
END //

DELIMITER ;
```

### Execute the Second Procedure

```sql
CALL employee_details_by_id(10);
```

**Output:**

| EMP_ID | F_NAME | L_NAME | DEPT_ID | SALARY |
|---:|---|---|---:|---:|
| 10 | Adam | Sam | 110 | 53000 |

### Explanation

1. `display_employee_details` contains the employee retrieval logic.
2. `employee_details_by_id` calls the first procedure.
3. The employee ID is passed from the second procedure to the first.
4. The first procedure executes its SELECT statement.
5. The matching employee details are returned.

This demonstrates procedure reusability.

## 7. Passing OUT Parameters Between Procedures

A procedure can receive an output parameter from another procedure and use that value.

### Example 1: Create a Procedure That Returns a Count

```sql
DELIMITER //

CREATE PROCEDURE calculate_employee_count(
    OUT p_count INT
)
BEGIN
    SELECT COUNT(*)
    INTO p_count
    FROM EMP;
END //

DELIMITER ;
```

### Example 2: Create a Procedure That Calls It

```sql
DELIMITER //

CREATE PROCEDURE show_employee_count()
BEGIN
    DECLARE v_count INT DEFAULT 0;

    CALL calculate_employee_count(v_count);

    SELECT v_count AS total_employees;
END //

DELIMITER ;
```

### Execute

```sql
CALL show_employee_count();
```

**Output:**

| total_employees |
|---:|
| 19 |

### Explanation

1. `show_employee_count` declares a local variable named `v_count`.
2. It calls `calculate_employee_count`.
3. The first procedure calculates the employee count.
4. The result is returned through its OUT parameter.
5. The value is stored in `v_count`.
6. The second procedure displays the returned value.

**Important:** A local variable in the calling procedure can be used as the receiving argument for an OUT parameter.

## 8. Procedure Reusability

Procedure reusability means creating a procedure once and calling it whenever the same functionality is required.

### Benefits

1. Avoids repeating the same SQL logic.
2. Makes database operations easier to organize.
3. Improves maintainability.
4. Allows multiple procedures to share common functionality.
5. Makes complex operations easier to divide into smaller tasks.

### Example

Instead of writing the same employee retrieval query in several procedures, we can create one reusable procedure:

```sql
CALL display_employee_details(10);
```

Other procedures can call the same procedure whenever they need to retrieve employee details.

## 9. Important Rules While Calling Procedures

1. Use `CALL` to execute a stored procedure.
2. Supply arguments in the declared parameter order.
3. Pass values for IN parameters.
4. Use suitable variables to receive OUT parameters.
5. Use variables that support both input and output for INOUT parameters.
6. A procedure can call another procedure.
7. A called procedure can return result sets to the client.
8. A procedure can use local variables to receive OUT values from another procedure.
9. Procedures can be reused by multiple applications or other stored procedures, subject to permissions and connection context.
10. The procedure must exist and the caller must have the required privileges.

## 10. Common Mistakes

### Mistake 1: Forgetting Parentheses

Incorrect:

```sql
CALL display_employees;
```

Correct:

```sql
CALL display_employees();
```

### Mistake 2: Passing Arguments in the Wrong Order

If a procedure declares:

```sql
IN p_dept_id INT,
IN p_min_salary DECIMAL(10,2)
```

Call it in the same order:

```sql
CALL get_employees_by_department_and_salary(22, 30000);
```

### Mistake 3: Not Using a Receiving Variable for an OUT Parameter

Incorrect:

```sql
CALL get_employee_count();
```

Correct:

```sql
CALL get_employee_count(@total);
```

### Mistake 4: Expecting an IN Parameter to Return a Modified Value

An IN parameter is intended to pass data into a procedure.

Use OUT or INOUT when a value must be returned.

### Mistake 5: Confusing Procedures and Functions

Procedures are invoked using `CALL`.

Stored functions are generally used within expressions, such as SELECT statements.

## 11. Important Points to Remember

1. `CALL` executes a stored procedure.
2. Procedures can have zero or multiple parameters.
3. Parameters must be passed in the declared order.
4. OUT parameters return values to the caller.
5. INOUT parameters accept and return values.
6. Session variables such as `@total` can receive OUT values.
7. One procedure can call another procedure.
8. A local variable can receive an OUT parameter from a called procedure.
9. Procedure reusability reduces duplicated SQL logic.
10. Procedures can return result sets to the calling client.

## 12. Interview Questions and Answers

**Q1. How do you execute a stored procedure in MySQL?**

Using the `CALL` statement.

**Q2. What is the syntax for calling a procedure without parameters?**

`CALL procedure_name();`

**Q3. Can one stored procedure call another stored procedure?**

Yes. A stored procedure can call another procedure using the `CALL` statement.

**Q4. What is procedure reusability?**

It means creating a procedure once and calling it from multiple places whenever its functionality is required.

**Q5. How do you receive an OUT parameter from a procedure?**

Pass a suitable receiving variable, commonly a session variable such as `@total`.

**Q6. Can a local variable receive an OUT parameter from another procedure?**

Yes. A local variable can be passed as an OUT argument when calling another procedure.

**Q7. What is the difference between IN and OUT parameters?**

IN passes a value into a procedure. OUT returns a value from a procedure.

**Q8. What is the difference between OUT and INOUT parameters?**

OUT returns a value. INOUT receives an initial value and returns its modified value.

**Q9. Can a stored procedure return multiple result sets?**

Yes. A procedure can execute multiple SELECT statements, and the calling client can receive multiple result sets.

**Q10. What is the main benefit of calling one procedure from another?**

It promotes code reuse and avoids repeating the same SQL logic.
