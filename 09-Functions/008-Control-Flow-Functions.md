# Control Flow Functions in MySQL

## 1. Introduction

Control flow functions in MySQL are used to make decisions inside SQL expressions.

They evaluate conditions and return values depending on whether those conditions are true, false, or `NULL`.

They are useful for:
- Checking conditions.
- Returning different values based on conditions.
- Handling `NULL` values.
- Choosing a value from multiple alternatives.
- Implementing conditional logic inside SQL queries.

MySQL provides several control flow functions, including:

1. `IF()`
2. `IFNULL()`
3. `NULLIF()`
4. `CASE`
5. `COALESCE()`

**Important:** `CASE` is a conditional SQL expression, not a built-in function. It is included here because it performs control flow operations.

## 2. IF() Function

### Definition

The `IF()` function checks a condition and returns one value if the condition is true and another value if it is false or `NULL`.

### Syntax

```sql
IF(condition, value_if_true, value_if_false)
```

### Example 1: Checking a Condition

```sql
SELECT IF(10 > 5, 'Greater', 'Smaller') AS Result;
```

**Output:**

| Result |
|---|
| Greater |

**Explanation:**
- `10 > 5` is the condition.
- The condition is true.
- Therefore, MySQL returns `'Greater'`.
- If the condition were false, it would return `'Smaller'`.

### Example 2: Checking Employee Salary

```sql
SELECT
    IF(50000 >= 30000, 'Eligible', 'Not Eligible') AS Result;
```

**Output:**

| Result |
|---|
| Eligible |

**Explanation:**
- MySQL checks whether `50000` is greater than or equal to `30000`.
- The condition is true.
- Therefore, the result is `'Eligible'`.

### Example 3: IF() with a Table

```sql
CREATE TABLE Employee_Status (
    emp_id INT,
    emp_name VARCHAR(30),
    salary DECIMAL(10,2)
);
```

Insert records:

```sql
INSERT INTO Employee_Status VALUES
(1, 'Arun', 45000),
(2, 'Bala', 25000),
(3, 'Charan', 60000);
```

Query:

```sql
SELECT
    emp_id,
    emp_name,
    salary,
    IF(salary >= 30000, 'Eligible', 'Not Eligible') AS Status
FROM Employee_Status;
```

**Output:**

| emp_id | emp_name | salary | Status |
|---:|---|---:|---|
| 1 | Arun | 45000.00 | Eligible |
| 2 | Bala | 25000.00 | Not Eligible |
| 3 | Charan | 60000.00 | Eligible |

**Explanation:**
- MySQL evaluates the salary condition for each row.
- Arun's salary satisfies the condition.
- Bala's salary does not satisfy the condition.
- Charan's salary satisfies the condition.
- The `IF()` function returns the appropriate status for each row.

## 3. IFNULL() Function

### Definition

The `IFNULL()` function checks whether an expression is `NULL`.

- If the expression is not `NULL`, it returns the original expression.
- If the expression is `NULL`, it returns the alternative value.

### Syntax

```sql
IFNULL(expression, alternative_value)
```

### Example 1: Expression is NOT NULL

```sql
SELECT IFNULL(100, 0) AS Result;
```

**Output:**

| Result |
|---:|
| 100 |

**Explanation:**
- The first argument contains `100`.
- It is not `NULL`.
- Therefore, the function returns `100`.

### Example 2: Expression is NULL

```sql
SELECT IFNULL(NULL, 0) AS Result;
```

**Output:**

| Result |
|---:|
| 0 |

**Explanation:**
- The first argument is `NULL`.
- Therefore, the function returns the second argument, `0`.

### Example 3: IFNULL() with a Table

```sql
CREATE TABLE Employee_Bonus (
    emp_id INT,
    emp_name VARCHAR(30),
    bonus DECIMAL(10,2)
);
```

Insert records:

```sql
INSERT INTO Employee_Bonus VALUES
(1, 'Arun', 5000),
(2, 'Bala', NULL),
(3, 'Charan', 3000);
```

Query:

```sql
SELECT
    emp_id,
    emp_name,
    bonus,
    IFNULL(bonus, 0) AS Final_Bonus
FROM Employee_Bonus;
```

**Output:**

| emp_id | emp_name | bonus | Final_Bonus |
|---:|---|---:|---:|
| 1 | Arun | 5000.00 | 5000.00 |
| 2 | Bala | NULL | 0.00 |
| 3 | Charan | 3000.00 | 3000.00 |

**Explanation:**
- Arun's bonus is not `NULL`, so the original value is returned.
- Bala's bonus is `NULL`, so `0` is returned.
- Charan's bonus is not `NULL`, so the original value is returned.
- The original table values are not permanently changed.

## 4. NULLIF() Function

### Definition

The `NULLIF()` function compares two expressions.

- If both expressions are equal, it returns `NULL`.
- If both expressions are not equal, it returns the first expression.

### Syntax

```sql
NULLIF(expression1, expression2)
```

### Example 1: Both Expressions Are Equal

```sql
SELECT NULLIF(100, 100) AS Result;
```

**Output:**

| Result |
|---|
| NULL |

**Explanation:**
- The first expression is `100`.
- The second expression is also `100`.
- Both expressions are equal.
- Therefore, the function returns `NULL`.

### Example 2: Both Expressions Are Different

```sql
SELECT NULLIF(100, 50) AS Result;
```

**Output:**

| Result |
|---:|
| 100 |

**Explanation:**
- The first expression is `100`.
- The second expression is `50`.
- Both expressions are different.
- Therefore, the function returns the first expression, `100`.

### Example 3: Preventing Division by Zero

```sql
SELECT 100 / NULLIF(0, 0) AS Result;
```

**Output:**

| Result |
|---|
| NULL |

**Explanation:**
- `NULLIF(0, 0)` compares both values.
- Both values are equal, so it returns `NULL`.
- The expression becomes `100 / NULL`.
- The result is `NULL` instead of performing division by zero.

### Example 4: NULLIF() with a Table

```sql
CREATE TABLE Product_Sales (
    product_id INT,
    product_name VARCHAR(30),
    sales INT
);
```

Insert records:

```sql
INSERT INTO Product_Sales VALUES
(1, 'Laptop', 100),
(2, 'Mobile', 0),
(3, 'Tablet', 50);
```

Query:

```sql
SELECT
    product_id,
    product_name,
    sales,
    100 / NULLIF(sales, 0) AS Result
FROM Product_Sales;
```

**Output:**

| product_id | product_name | sales | Result |
|---:|---|---:|---:|
| 1 | Laptop | 100 | 1.0000 |
| 2 | Mobile | 0 | NULL |
| 3 | Tablet | 50 | 2.0000 |

**Explanation:**
- Laptop: `NULLIF(100, 0)` returns `100`; therefore, `100 / 100 = 1`.
- Mobile: `NULLIF(0, 0)` returns `NULL`; therefore, the result is `NULL`.
- Tablet: `NULLIF(50, 0)` returns `50`; therefore, `100 / 50 = 2`.

## 5. CASE Expression

### Definition

The `CASE` expression checks multiple conditions and returns a result based on the first matching condition.

It is similar to the IF-ELSE IF-ELSE decision-making structure in programming languages.

### Syntax

```sql
CASE
    WHEN condition1 THEN result1
    WHEN condition2 THEN result2
    WHEN condition3 THEN result3
    ELSE default_result
END
```

### Example 1: Simple CASE Expression

```sql
SELECT
    CASE
        WHEN 90 >= 90 THEN 'Excellent'
        WHEN 70 >= 70 THEN 'Good'
        WHEN 50 >= 50 THEN 'Average'
        ELSE 'Poor'
    END AS Result;
```

**Output:**

| Result |
|---|
| Excellent |

**Explanation:**
- MySQL checks the first condition.
- `90 >= 90` is true.
- Therefore, it returns `'Excellent'`.
- Once a matching condition is found, the remaining conditions are not evaluated.

### Example 2: CASE with Multiple Conditions

```sql
SELECT
    CASE
        WHEN 85 >= 90 THEN 'Excellent'
        WHEN 85 >= 70 THEN 'Good'
        WHEN 85 >= 50 THEN 'Average'
        ELSE 'Poor'
    END AS Result;
```

**Output:**

| Result |
|---|
| Good |

**Explanation:**
- The first condition is false.
- The second condition is true.
- Therefore, MySQL returns `'Good'`.

### Example 3: CASE with a Table

Use the `Employee_Status` table created earlier.

```sql
SELECT
    emp_id,
    emp_name,
    salary,
    CASE
        WHEN salary >= 50000 THEN 'High Salary'
        WHEN salary >= 30000 THEN 'Medium Salary'
        ELSE 'Low Salary'
    END AS Salary_Category
FROM Employee_Status;
```

**Output:**

| emp_id | emp_name | salary | Salary_Category |
|---:|---|---:|---|
| 1 | Arun | 45000.00 | Medium Salary |
| 2 | Bala | 25000.00 | Low Salary |
| 3 | Charan | 60000.00 | High Salary |

**Explanation:**
- Charan's salary is greater than or equal to `50000`, so the result is `'High Salary'`.
- Arun's salary is greater than or equal to `30000` but less than `50000`, so the result is `'Medium Salary'`.
- Bala's salary does not satisfy either condition, so the `ELSE` result is `'Low Salary'`.

### Example 4: CASE Without ELSE

```sql
SELECT
    CASE
        WHEN 10 > 20 THEN 'True'
    END AS Result;
```

**Output:**

| Result |
|---|
| NULL |

**Explanation:**
- The condition is false.
- No `ELSE` clause is provided.
- When no condition matches and `ELSE` is absent, the result is `NULL`.

### Example 5: Simple CASE with a Comparison Value

MySQL also supports a simple `CASE` expression that compares one expression against multiple values.

**Syntax:**

```sql
CASE expression
    WHEN value1 THEN result1
    WHEN value2 THEN result2
    ELSE default_result
END
```

**Example:**

```sql
SELECT
    CASE 2
        WHEN 1 THEN 'One'
        WHEN 2 THEN 'Two'
        WHEN 3 THEN 'Three'
        ELSE 'Unknown'
    END AS Result;
```

**Output:**

| Result |
|---|
| Two |

**Explanation:**
- MySQL evaluates the expression `2`.
- It compares that value with each `WHEN` value.
- It matches `WHEN 2`.
- Therefore, the result is `'Two'`.

## 6. COALESCE() Function

### Definition

The `COALESCE()` function returns the first non-`NULL` value from a list of expressions.

### Syntax

```sql
COALESCE(value1, value2, value3, ...)
```

### Example 1: First Value Is Not NULL

```sql
SELECT COALESCE(100, 200, 300) AS Result;
```

**Output:**

| Result |
|---:|
| 100 |

**Explanation:**
- The first value is `100`.
- It is not `NULL`.
- Therefore, MySQL returns `100`.

### Example 2: First Value Is NULL

```sql
SELECT COALESCE(NULL, 200, 300) AS Result;
```

**Output:**

| Result |
|---:|
| 200 |

**Explanation:**
- The first value is `NULL`.
- MySQL checks the second value.
- The second value is `200`, which is not `NULL`.
- Therefore, the result is `200`.

### Example 3: All Values Are NULL

```sql
SELECT COALESCE(NULL, NULL, NULL) AS Result;
```

**Output:**

| Result |
|---|
| NULL |

**Explanation:**
- All supplied expressions are `NULL`.
- No non-`NULL` value is found.
- Therefore, the result is `NULL`.

### Example 4: COALESCE() with a Table

```sql
CREATE TABLE Employee_Contact (
    emp_id INT,
    emp_name VARCHAR(30),
    phone VARCHAR(15),
    email VARCHAR(50),
    alternate_contact VARCHAR(15)
);
```

Insert records:

```sql
INSERT INTO Employee_Contact VALUES
(1, 'Arun', '9876543210', 'arun@example.com', NULL),
(2, 'Bala', NULL, 'bala@example.com', '9123456780'),
(3, 'Charan', NULL, NULL, '9988776655'),
(4, 'David', NULL, NULL, NULL);
```

Query:

```sql
SELECT
    emp_id,
    emp_name,
    COALESCE(phone, email, alternate_contact, 'No Contact') AS Contact
FROM Employee_Contact;
```

**Output:**

| emp_id | emp_name | Contact |
|---:|---|---|
| 1 | Arun | 9876543210 |
| 2 | Bala | bala@example.com |
| 3 | Charan | 9988776655 |
| 4 | David | No Contact |

**Explanation:**
- Arun: `phone` is the first non-`NULL` value.
- Bala: `phone` is `NULL`, so `email` is returned.
- Charan: `phone` and `email` are `NULL`, so `alternate_contact` is returned.
- David: All three columns are `NULL`, so `'No Contact'` is returned.

## 7. Difference Between IF(), IFNULL(), NULLIF(), COALESCE(), and CASE

| Feature | IF() | IFNULL() | NULLIF() | COALESCE() | CASE |
|---|---|---|---|---|---|
| Purpose | Checks a condition | Checks for `NULL` | Compares two expressions | Finds the first non-`NULL` value | Checks multiple conditions |
| Arguments | 3 | 2 | 2 | 2 or more | One or more conditions |
| Main result | True or false result | Original or alternative value | `NULL` or first expression | First non-`NULL` expression | Matching condition result |
| Type | Function | Function | Function | Function | SQL expression |

## 8. Important Differences Between IFNULL() and COALESCE()

Both `IFNULL()` and `COALESCE()` are used to handle `NULL` values.

### IFNULL()

```sql
SELECT IFNULL(NULL, 100) AS Result;
```

**Output:**

| Result |
|---:|
| 100 |

- Accepts exactly two arguments.
- Returns the first argument when it is not `NULL`.
- Otherwise, returns the second argument.

### COALESCE()

```sql
SELECT COALESCE(NULL, NULL, 100, 200) AS Result;
```

**Output:**

| Result |
|---:|
| 100 |

- Accepts two or more arguments.
- Returns the first non-`NULL` expression.
- Useful when checking multiple possible values.

## 9. Important Points to Remember

1. `IF()` checks a condition and returns one of two values.
2. `IFNULL()` checks whether an expression is `NULL`.
3. `NULLIF()` returns `NULL` when two expressions are equal.
4. `COALESCE()` returns the first non-`NULL` value.
5. `CASE` evaluates conditions in order.
6. The first matching `WHEN` condition determines the `CASE` result.
7. If no `CASE` condition matches and `ELSE` is absent, the result is `NULL`.
8. `IF()` treats a nonzero numeric condition as true and zero or `NULL` as false.
9. `IFNULL()` and `COALESCE()` are useful for replacing or handling missing values in query results.
10. `NULLIF()` can help prevent division by zero.
11. These functions return expression values; they do not automatically modify the original table data.
12. The resulting data type can depend on the types of the supplied expressions.

## 10. Interview Questions

**1. What are control flow functions in MySQL?**

They are functions used to perform conditional operations and return values based on conditions.

**2. What is the purpose of IF()?**

It checks a condition and returns one value when true and another value when false or `NULL`.

**3. What is the syntax of IF()?**

```sql
IF(condition, value_if_true, value_if_false)
```

**4. What is the purpose of IFNULL()?**

It returns the first expression if it is not `NULL`; otherwise, it returns the alternative value.

**5. What is the purpose of NULLIF()?**

It returns `NULL` when two expressions are equal; otherwise, it returns the first expression.

**6. What is the purpose of COALESCE()?**

It returns the first non-`NULL` value from a list of expressions.

**7. What is the difference between IFNULL() and COALESCE()?**

`IFNULL()` accepts exactly two arguments, whereas `COALESCE()` accepts two or more arguments.

**8. What is a CASE expression?**

It evaluates multiple conditions and returns the result associated with the first matching condition.

**9. Is CASE a function in MySQL?**

No. `CASE` is a conditional SQL expression.

**10. What happens if no CASE condition matches and ELSE is not specified?**

The `CASE` expression returns `NULL`.

**11. Can CASE be used inside SELECT?**

Yes. It can be used inside `SELECT` to produce conditional output values.

**12. How can NULLIF() help prevent division by zero?**

It can convert a zero divisor into `NULL`, preventing the division operation from using zero as the divisor.

**13. What does COALESCE(NULL, NULL, 50, 100) return?**

It returns `50`, because `50` is the first non-`NULL` value.

**14. Do IFNULL() and COALESCE() modify the original table values?**

No. They return values in the query result and do not permanently update the original table.

**15. Can control flow functions be used with table columns?**

Yes. They can be used with table columns inside `SELECT` and other SQL expressions.
