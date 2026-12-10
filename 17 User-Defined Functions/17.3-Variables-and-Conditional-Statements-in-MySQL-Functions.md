# Variables and Conditional Statements in MySQL Functions

## 1. Introduction

MySQL stored functions can use local variables and conditional statements to perform calculations and make decisions.

- **Variables** temporarily store values during function execution.
- **Conditional statements** execute different instructions depending on a condition.

For example, we can create a function that accepts an employee's salary and returns a category based on the salary amount.

This file covers local variables and conditional statements inside stored functions.

## 2. Local Variables in MySQL Functions

A local variable is a variable declared inside a stored function to temporarily store a value.

Local variables are available only within the block in which they are declared.

### Syntax

```sql
DECLARE variable_name datatype [DEFAULT value];
```

### Explanation

| Component | Explanation |
|---|---|
| `DECLARE` | Declares a local variable. |
| `variable_name` | Name assigned to the variable. |
| `datatype` | Data type of the variable. |
| `DEFAULT` | Optionally assigns an initial value. |

### Example

```sql
DELIMITER //

CREATE FUNCTION calculate_double(
    p_number INT
)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE v_result INT;

    SET v_result = p_number * 2;

    RETURN v_result;
END //

DELIMITER ;
```

Calling the function:

```sql
SELECT calculate_double(25);
```

Output:

| calculate_double(25) |
|---:|
| 50 |

### Explanation

1. `p_number` receives the input value.
2. `v_result` is declared as a local variable.
3. The multiplication result is assigned to `v_result`.
4. `RETURN` sends the stored result back to the caller.

## 3. Initializing Local Variables

A local variable can be initialized using the `DEFAULT` clause.

### Example

```sql
DELIMITER //

CREATE FUNCTION get_initial_value()
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE v_number INT DEFAULT 100;

    RETURN v_number;
END //

DELIMITER ;
```

Calling the function:

```sql
SELECT get_initial_value();
```

Output:

| get_initial_value() |
|---:|
| 100 |

The variable receives `100` when it is declared.

A local variable that has no explicit default value is initially `NULL`.

## 4. Assigning Values to Local Variables

The `SET` statement is used to assign a value to a local variable.

### Syntax

```sql
SET variable_name = expression;
```

### Example

```sql
DELIMITER //

CREATE FUNCTION calculate_total(
    p_first_number INT,
    p_second_number INT
)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE v_total INT;

    SET v_total = p_first_number + p_second_number;

    RETURN v_total;
END //

DELIMITER ;
```

Calling the function:

```sql
SELECT calculate_total(100, 200);
```

Output:

| calculate_total(100, 200) |
|---:|
| 300 |

The `SET` statement calculates the sum and stores it in the local variable.

## 5. SELECT ... INTO for Assigning Values

Inside a stored function, `SELECT ... INTO` can retrieve a value from a table and assign it to a local variable.

### Syntax

```sql
SELECT column_name
INTO variable_name
FROM table_name
WHERE condition;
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
2. A local variable named `v_salary` is declared.
3. The SELECT statement searches the existing `EMP` table.
4. The matching employee's salary is assigned to `v_salary`.
5. The function returns the salary.

### Important SELECT ... INTO Rules

- The query should return exactly one row for an ordinary scalar assignment.
- If no row is returned, MySQL raises a `NOT FOUND` condition.
- If multiple rows are returned, MySQL raises an error.
- A suitable handler can be used when the function needs to handle the no-row condition.

The example uses `EMP_ID`, which identifies a single employee in the established practice table.

## 6. IF Conditional Statement

The `IF` statement executes instructions based on a condition.

### Syntax

```sql
IF condition THEN
    statements;
END IF;
```

If the condition is true, the statements inside the IF block execute.

### Example

```sql
DELIMITER //

CREATE FUNCTION check_positive(
    p_number INT
)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    IF p_number > 0 THEN
        RETURN 'Positive';
    END IF;

    RETURN 'Not Positive';
END //

DELIMITER ;
```

Calling the function:

```sql
SELECT check_positive(25);
```

Output:

| check_positive(25) |
|---|
| Positive |

Calling it with a negative number:

```sql
SELECT check_positive(-10);
```

Output:

| check_positive(-10) |
|---|
| Not Positive |

### Explanation

1. The function receives a number.
2. MySQL checks whether the number is greater than zero.
3. If the condition is true, the function returns `Positive`.
4. Otherwise, execution continues after `END IF`.
5. The function returns `Not Positive`.

## 7. IF ... ELSE Statement

The `IF ... ELSE` statement provides two execution paths.

### Syntax

```sql
IF condition THEN
    statements;
ELSE
    statements;
END IF;
```

### Example

```sql
DELIMITER //

CREATE FUNCTION check_even_odd(
    p_number INT
)
RETURNS VARCHAR(10)
DETERMINISTIC
BEGIN
    IF MOD(p_number, 2) = 0 THEN
        RETURN 'Even';
    ELSE
        RETURN 'Odd';
    END IF;
END //

DELIMITER ;
```

Calling the function:

```sql
SELECT check_even_odd(10);
```

Output:

| check_even_odd(10) |
|---|
| Even |

Calling the function:

```sql
SELECT check_even_odd(7);
```

Output:

| check_even_odd(7) |
|---|
| Odd |

### Explanation

- `MOD(p_number, 2)` calculates the remainder after division by 2.
- If the remainder is zero, the number is even.
- Otherwise, the number is odd.
- The appropriate value is returned.

## 8. IF ... ELSEIF ... ELSE Statement

When multiple conditions need to be checked, we can use `ELSEIF`.

### Syntax

```sql
IF condition1 THEN
    statements;

ELSEIF condition2 THEN
    statements;

ELSEIF condition3 THEN
    statements;

ELSE
    statements;
END IF;
```

MySQL checks the conditions from top to bottom.

The statements belonging to the first true condition are executed.

### Example Using Salary

Let's create a function that classifies an employee's salary.

```sql
DELIMITER //

CREATE FUNCTION get_salary_category(
    p_salary DECIMAL(10,2)
)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    IF p_salary >= 50000 THEN
        RETURN 'High Salary';

    ELSEIF p_salary >= 30000 THEN
        RETURN 'Medium Salary';

    ELSEIF p_salary >= 15000 THEN
        RETURN 'Low Salary';

    ELSE
        RETURN 'Very Low Salary';
    END IF;
END //

DELIMITER ;
```

Calling the function:

```sql
SELECT get_salary_category(53000);
```

Output:

| get_salary_category(53000) |
|---|
| High Salary |

Additional examples:

```sql
SELECT
    get_salary_category(36000) AS CATEGORY_1,
    get_salary_category(18000) AS CATEGORY_2,
    get_salary_category(9500) AS CATEGORY_3;
```

Output:

| CATEGORY_1 | CATEGORY_2 | CATEGORY_3 |
|---|---|---|
| Medium Salary | Low Salary | Very Low Salary |

### Explanation

1. If the salary is at least 50000, return `High Salary`.
2. Otherwise, check whether it is at least 30000.
3. Otherwise, check whether it is at least 15000.
4. If none of the conditions is true, return `Very Low Salary`.

**Important:** The order of conditions matters. Checking the highest threshold first prevents a higher salary from being classified under a lower category.

## 9. CASE Statement in MySQL Functions

The `CASE` statement is another way to execute different instructions based on conditions.

It is useful when there are multiple possible conditions.

### Syntax

```sql
CASE
    WHEN condition1 THEN
        statements;

    WHEN condition2 THEN
        statements;

    ELSE
        statements;
END CASE;
```

### Example

```sql
DELIMITER //

CREATE FUNCTION get_number_category(
    p_number INT
)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    CASE
        WHEN p_number > 0 THEN
            RETURN 'Positive';

        WHEN p_number < 0 THEN
            RETURN 'Negative';

        ELSE
            RETURN 'Zero';
    END CASE;
END //

DELIMITER ;
```

Calling the function:

```sql
SELECT
    get_number_category(10) AS RESULT_1,
    get_number_category(-5) AS RESULT_2,
    get_number_category(0) AS RESULT_3;
```

Output:

| RESULT_1 | RESULT_2 | RESULT_3 |
|---|---|---|
| Positive | Negative | Zero |

### Explanation

- The first condition checks whether the number is positive.
- The second condition checks whether it is negative.
- If neither condition is true, the ELSE section returns `Zero`.

### Important Difference: CASE Statement and CASE Operator

MySQL has both a CASE statement and a CASE operator.

**CASE statement:**

- Used inside stored programs.
- Executes statements based on conditions.
- Ends with `END CASE`.

**CASE operator:**

- Produces a value as part of an expression.
- Can be used directly in SELECT statements.
- Ends with `END`.

Example of the CASE operator:

```sql
SELECT
    CASE
        WHEN SALARY >= 50000 THEN 'High Salary'
        WHEN SALARY >= 30000 THEN 'Medium Salary'
        ELSE 'Low Salary'
    END AS SALARY_CATEGORY
FROM EMP;
```

The CASE operator returns a value for each employee record.

## 10. Using Local Variables and IF Together

Local variables and conditional statements can be combined in a function.

### Example

```sql
DELIMITER //

CREATE FUNCTION calculate_bonus_amount(
    p_salary DECIMAL(10,2)
)
RETURNS DECIMAL(12,2)
DETERMINISTIC
BEGIN
    DECLARE v_bonus DECIMAL(12,2);

    IF p_salary >= 50000 THEN
        SET v_bonus = p_salary * 0.10;

    ELSEIF p_salary >= 30000 THEN
        SET v_bonus = p_salary * 0.05;

    ELSE
        SET v_bonus = 0;
    END IF;

    RETURN v_bonus;
END //

DELIMITER ;
```

Calling the function:

```sql
SELECT calculate_bonus_amount(53000);
```

Output:

| calculate_bonus_amount(53000) |
|---:|
| 5300.00 |

### Execution Flow

1. The function receives the salary.
2. The local variable `v_bonus` is declared.
3. MySQL checks the salary conditions.
4. The appropriate bonus is calculated.
5. The calculated amount is assigned to `v_bonus`.
6. The function returns the bonus amount.

This example demonstrates calculation logic only. It does not update any employee record.

## 11. Important Rules for Variables and Conditions

1. Local variables are declared using `DECLARE`.
2. Local variables must be declared at the beginning of their block, before executable statements.
3. A local variable can be initialized using `DEFAULT`.
4. The `SET` statement assigns values to local variables.
5. `SELECT ... INTO` can retrieve values from a query.
6. `IF` executes statements when a condition is true.
7. `IF ... ELSE` provides two execution paths.
8. `IF ... ELSEIF ... ELSE` handles multiple conditions.
9. The CASE statement supports multiple conditional branches.
10. `END IF` closes an IF statement.
11. `END CASE` closes a CASE statement.
12. `RETURN` sends the function result back to the caller.

## 12. Common Mistakes

### Mistake 1: Declaring Variables After Executable Statements

Incorrect:

```sql
BEGIN
    SET @value = 100;

    DECLARE v_number INT;
END
```

Correct:

```sql
BEGIN
    DECLARE v_number INT;

    SET v_number = 100;
END
```

Local variable declarations must appear before executable statements in the same block.

### Mistake 2: Forgetting END IF

Incorrect:

```sql
IF p_number > 0 THEN
    RETURN 'Positive';
```

Correct:

```sql
IF p_number > 0 THEN
    RETURN 'Positive';
END IF;
```

### Mistake 3: Using END IF to Close CASE

Incorrect:

```sql
CASE
    WHEN p_number > 0 THEN
        RETURN 'Positive';
END IF;
```

Correct:

```sql
CASE
    WHEN p_number > 0 THEN
        RETURN 'Positive';
    ELSE
        RETURN 'Not Positive';
END CASE;
```

### Mistake 4: Using SELECT ... INTO Without Considering Multiple Rows

A scalar `SELECT ... INTO` must return one row. If multiple rows are returned, MySQL raises an error.

Use a condition that identifies a single row when one value is required.

### Mistake 5: Forgetting That Comparisons With NULL Are Not Ordinary True/False Comparisons

A comparison such as:

```sql
p_number = 0
```

does not evaluate to true when `p_number` is `NULL`. It evaluates to unknown.

Use `IS NULL` to check for NULL explicitly.

## 13. Important Points to Remember

- Variables temporarily store values during function execution.
- `DECLARE` creates local variables.
- `SET` assigns values.
- `SELECT ... INTO` retrieves a value into a variable.
- IF statements control execution.
- ELSEIF checks additional conditions.
- CASE statements handle multiple alternatives.
- Local variables are different from session variables such as `@value`.
- Functions can combine variables, conditions, calculations, and RETURN statements.
- A stored function must ultimately return a value.

## 14. Interview Questions and Answers

**Q1. How do you declare a local variable in a MySQL function?**

Using the `DECLARE` statement.

**Q2. Where should local variables be declared?**

At the beginning of the compound block, before executable statements.

**Q3. How do you assign a value to a local variable?**

Using the `SET` statement or `SELECT ... INTO`.

**Q4. What is the purpose of the IF statement?**

It executes statements based on whether a condition is true.

**Q5. What is the difference between IF and IF ... ELSE?**

IF executes statements when a condition is true. IF ... ELSE provides an alternative execution path when the condition is false.

**Q6. What is ELSEIF used for?**

It checks additional conditions when previous conditions are false.

**Q7. What is the purpose of a CASE statement?**

It selects and executes statements based on matching conditions.

**Q8. What is the difference between END IF and END CASE?**

`END IF` closes an IF statement, while `END CASE` closes a CASE statement.

**Q9. What happens when SELECT ... INTO returns no rows?**

MySQL raises a `NOT FOUND` condition.

**Q10. What happens when SELECT ... INTO returns multiple rows?**

MySQL raises an error because a scalar assignment expects one row.

**Q11. Can a local variable be initialized during declaration?**

Yes. The `DEFAULT` clause can provide an initial value.

**Q12. Can a stored function combine variables and conditional statements?**

Yes. A function can declare local variables and use IF or CASE statements to perform conditional calculations.
