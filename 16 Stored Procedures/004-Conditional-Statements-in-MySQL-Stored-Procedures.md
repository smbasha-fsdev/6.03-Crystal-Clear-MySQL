# Conditional Statements in MySQL Stored Procedures

## 1. What Are Conditional Statements?

Conditional statements are used to execute different SQL statements depending on whether a specified condition is true or false.

They help a stored procedure make decisions while executing.

For example:
- Check whether an employee's salary is greater than a specified amount.
- Check whether an employee belongs to a particular department.
- Display different messages based on a condition.
- Perform different operations depending on the result of a condition.

MySQL stored procedures support conditional constructs such as:

1. `IF`
2. `IF ... ELSE`
3. `IF ... ELSEIF ... ELSE`
4. `CASE`

## 2. IF Statement

### What Is an IF Statement?

The `IF` statement executes a block of statements only when the specified condition is true.

If the condition is false or `NULL`, the statements inside the `IF` block are skipped.

### Syntax

```sql
IF condition THEN
    statements;
END IF;
```

### Example: Check an Employee's Salary

We will use the existing `EMP` table and check whether employee 10 earns more than 40000.

```sql
DELIMITER //

CREATE PROCEDURE check_employee_salary()
BEGIN
    DECLARE v_salary DECIMAL(10,2);

    SELECT SALARY
    INTO v_salary
    FROM EMP
    WHERE EMP_ID = 10;

    IF v_salary > 40000 THEN
        SELECT 'Salary is greater than 40000' AS message;
    END IF;
END //

DELIMITER ;
```

### Execute the Procedure

```sql
CALL check_employee_salary();
```

**Output:**

| message |
|---|
| Salary is greater than 40000 |

### Explanation

1. `DECLARE` creates the local variable `v_salary`.
2. `SELECT ... INTO` retrieves employee 10's salary.
3. `IF v_salary > 40000` checks the condition.
4. Because the salary is 53000, the condition is true.
5. The `SELECT` statement inside the IF block executes.

## 3. IF ... ELSE Statement

### What Is an IF ... ELSE Statement?

The `IF ... ELSE` statement provides two possible execution paths.

- If the condition is true, the `IF` block executes.
- If the condition is false or `NULL`, the `ELSE` block executes.

### Syntax

```sql
IF condition THEN
    statements;
ELSE
    statements;
END IF;
```

### Example: Check Whether an Employee's Salary Is at Least 30000

```sql
DELIMITER //

CREATE PROCEDURE check_salary_status()
BEGIN
    DECLARE v_salary DECIMAL(10,2);

    SELECT SALARY
    INTO v_salary
    FROM EMP
    WHERE EMP_ID = 10;

    IF v_salary >= 30000 THEN
        SELECT 'Salary is at least 30000' AS message;
    ELSE
        SELECT 'Salary is below 30000' AS message;
    END IF;
END //

DELIMITER ;
```

### Execute the Procedure

```sql
CALL check_salary_status();
```

**Output:**

| message |
|---|
| Salary is at least 30000 |

### Explanation

Employee 10 earns 53000.

The condition `v_salary >= 30000` is true, so the IF block executes.

If the condition were false or `NULL`, the ELSE block would execute.

## 4. IF ... ELSEIF ... ELSE Statement

### What Is an IF ... ELSEIF ... ELSE Statement?

When we need to check multiple conditions, we can use `ELSEIF`.

MySQL evaluates the conditions from top to bottom.

- If the first condition is true, its block executes.
- Otherwise, MySQL checks the next condition.
- If none of the conditions is true, the ELSE block executes, if present.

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

### Example: Classify an Employee Based on Salary

We will classify employee 10 based on the salary stored in the existing `EMP` table.

```sql
DELIMITER //

CREATE PROCEDURE classify_employee_salary()
BEGIN
    DECLARE v_salary DECIMAL(10,2);

    SELECT SALARY
    INTO v_salary
    FROM EMP
    WHERE EMP_ID = 10;

    IF v_salary >= 50000 THEN
        SELECT 'High Salary' AS salary_category;

    ELSEIF v_salary >= 30000 THEN
        SELECT 'Medium Salary' AS salary_category;

    ELSEIF v_salary >= 15000 THEN
        SELECT 'Low Salary' AS salary_category;

    ELSE
        SELECT 'Very Low Salary' AS salary_category;

    END IF;
END //

DELIMITER ;
```

### Execute the Procedure

```sql
CALL classify_employee_salary();
```

**Output:**

| salary_category |
|---|
| High Salary |

### Explanation

Employee 10 earns 53000.

MySQL evaluates the conditions:

| Condition | Result |
|---|---|
| `v_salary >= 50000` | TRUE |
| `v_salary >= 30000` | Not evaluated |
| `v_salary >= 15000` | Not evaluated |

Since the first condition is true, MySQL executes its block and skips the remaining branches.

**Important:** The order of conditions matters. Place more specific or higher-threshold conditions appropriately to avoid an earlier condition matching values intended for a later branch.

## 5. CASE Statement in Stored Procedures

### What Is a CASE Statement?

The `CASE` statement is a conditional construct used to select one block of statements from multiple alternatives.

It is useful when we need to compare a value against multiple possibilities or evaluate different conditions.

MySQL supports two forms of CASE statements in stored programs:

1. Simple CASE
2. Searched CASE

### 5.1 Simple CASE Statement

A simple CASE statement compares one expression against multiple values.

#### Syntax

```sql
CASE expression
    WHEN value1 THEN
        statements;

    WHEN value2 THEN
        statements;

    ELSE
        statements;
END CASE;
```

#### Example: Display Department Name Based on Department ID

```sql
DELIMITER //

CREATE PROCEDURE display_department_name(
    IN p_dept_id INT
)
BEGIN
    CASE p_dept_id
        WHEN 21 THEN
            SELECT 'Marketing' AS department_name;

        WHEN 22 THEN
            SELECT 'Shipping' AS department_name;

        WHEN 23 THEN
            SELECT 'IT' AS department_name;

        WHEN 24 THEN
            SELECT 'Sales' AS department_name;

        ELSE
            SELECT 'Department not listed in this example' AS department_name;
    END CASE;
END //

DELIMITER ;
```

#### Execute the Procedure

```sql
CALL display_department_name(23);
```

**Output:**

| department_name |
|---|
| IT |

The procedure compares `p_dept_id` with each WHEN value and executes the matching block.

### 5.2 Searched CASE Statement

A searched CASE statement evaluates multiple Boolean conditions.

#### Syntax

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

#### Example: Classify an Employee Based on Salary

```sql
DELIMITER //

CREATE PROCEDURE classify_salary_using_case()
BEGIN
    DECLARE v_salary DECIMAL(10,2);

    SELECT SALARY
    INTO v_salary
    FROM EMP
    WHERE EMP_ID = 10;

    CASE
        WHEN v_salary >= 50000 THEN
            SELECT 'High Salary' AS salary_category;

        WHEN v_salary >= 30000 THEN
            SELECT 'Medium Salary' AS salary_category;

        WHEN v_salary >= 15000 THEN
            SELECT 'Low Salary' AS salary_category;

        ELSE
            SELECT 'Very Low Salary' AS salary_category;
    END CASE;
END //

DELIMITER ;
```

#### Execute the Procedure

```sql
CALL classify_salary_using_case();
```

**Output:**

| salary_category |
|---|
| High Salary |

### Important Difference Between CASE Statement and CASE Operator

MySQL has both a CASE statement and a CASE operator.

| CASE Statement | CASE Operator |
|---|---|
| Used in stored programs to control execution. | Used as an expression in SQL statements. |
| Uses `END CASE`. | Uses `END`. |
| Can execute a block of statements. | Returns a value. |
| Can be used in stored procedures. | Can be used in SELECT and other SQL expressions. |

Example of a CASE operator:

```sql
SELECT
    EMP_ID,
    F_NAME,
    SALARY,
    CASE
        WHEN SALARY >= 50000 THEN 'High Salary'
        WHEN SALARY >= 30000 THEN 'Medium Salary'
        ELSE 'Low Salary'
    END AS salary_category
FROM EMP;
```

The CASE operator calculates a value for each returned row. It does not execute a stored-program statement block.

## 6. Difference Between IF and CASE

| IF Statement | CASE Statement |
|---|---|
| Commonly used for checking conditions. | Useful for selecting among multiple alternatives. |
| Supports IF, ELSEIF, and ELSE branches. | Supports WHEN and ELSE branches. |
| Uses `END IF`. | Uses `END CASE`. |
| Can evaluate complex conditions. | Simple CASE compares values; searched CASE evaluates conditions. |

Both constructs can be used to control the execution flow inside stored procedures.

## 7. Important Rules

1. Every IF statement must end with `END IF`.
2. Every stored-program CASE statement must end with `END CASE`.
3. Use `THEN` after an IF condition and after each CASE WHEN condition.
4. `ELSE` is optional.
5. `ELSEIF` is written as one word in MySQL.
6. Conditions are evaluated in order.
7. Only the first matching branch is executed.
8. If no CASE branch matches and no ELSE branch exists, MySQL raises a `CASE not found` error.
9. If an IF condition evaluates to `NULL`, its branch is not taken.
10. Use a CASE operator when you need to return a value inside a SELECT expression.

## 8. Common Mistakes

### Mistake 1: Forgetting END IF

Incorrect:

```sql
IF v_salary > 40000 THEN
    SELECT 'High Salary';
```

Correct:

```sql
IF v_salary > 40000 THEN
    SELECT 'High Salary';
END IF;
```

### Mistake 2: Writing ELSEIF Incorrectly

MySQL uses:

```sql
ELSEIF condition THEN
```

### Mistake 3: Confusing CASE Statement and CASE Operator

A CASE statement in a stored program ends with `END CASE`.

A CASE operator used as an expression ends with `END`.

### Mistake 4: Incorrect Condition Order

If we check `v_salary >= 30000` before `v_salary >= 50000`, a salary of 53000 will match the first condition.

Arrange conditions carefully when their ranges overlap.

## 9. Important Points to Remember

- Conditional statements help stored procedures make decisions.
- `IF` executes statements when a condition is true.
- `IF ... ELSE` provides two execution paths.
- `IF ... ELSEIF ... ELSE` checks multiple conditions.
- The CASE statement supports simple and searched forms.
- `END IF` closes an IF construct.
- `END CASE` closes a stored-program CASE construct.
- The CASE operator is different from the CASE statement.
- MySQL executes only the first matching branch.

## 10. Interview Questions and Answers

**Q1. What are conditional statements in MySQL stored procedures?**

Conditional statements control execution based on whether specified conditions are true or false.

**Q2. Which conditional statements are supported in MySQL stored procedures?**

MySQL supports IF constructs and CASE statements.

**Q3. What is the difference between IF and IF ... ELSE?**

IF executes a block when its condition is true. IF ... ELSE provides an alternative block when the condition is false or NULL.

**Q4. What is ELSEIF?**

ELSEIF allows us to check another condition when the preceding IF or ELSEIF condition is not true.

**Q5. What is a CASE statement?**

A CASE statement selects and executes a block based on matching values or conditions.

**Q6. What are the two forms of CASE statements?**

Simple CASE and searched CASE.

**Q7. What is the difference between a CASE statement and a CASE operator?**

A CASE statement controls execution inside a stored program. A CASE operator returns a value as part of an SQL expression.

**Q8. Can we use multiple ELSEIF conditions?**

Yes. We can use multiple ELSEIF branches in an IF construct.

**Q9. Is ELSE mandatory in IF and CASE statements?**

No. ELSE is optional. However, a CASE statement without a matching branch or ELSE raises a CASE-not-found error.

**Q10. What happens when an IF condition evaluates to NULL?**

The IF branch is not executed. MySQL proceeds to an ELSE branch if one is present.

