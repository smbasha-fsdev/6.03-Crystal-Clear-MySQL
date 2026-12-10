# Looping Statements in MySQL Functions

## 1. Introduction

Looping statements allow a MySQL stored function to execute a set of statements repeatedly.

A loop is useful when the same operation needs to be performed multiple times.

For example:

- Calculating the sum of a sequence of numbers.
- Repeating a calculation until a condition is satisfied.
- Processing values one at a time.
- Performing repeated operations using local variables.

MySQL stored programs support three main looping statements:

1. `LOOP`
2. `WHILE`
3. `REPEAT`

We can use these statements inside stored functions.

## 2. LOOP Statement

The `LOOP` statement repeatedly executes the statements inside its block.

It does not have an automatic stopping condition. We must explicitly terminate it using `LEAVE`.

### Syntax

```sql
label_name: LOOP
    statements;

    IF condition THEN
        LEAVE label_name;
    END IF;
END LOOP label_name;
```

### Explanation

| Component | Explanation |
|---|---|
| `label_name` | Identifies the loop. |
| `LOOP` | Starts the loop. |
| Statements | Instructions executed repeatedly. |
| `IF` | Checks whether the loop should stop. |
| `LEAVE` | Exits the specified loop. |
| `END LOOP` | Closes the loop. |

### Example: Sum of Numbers From 1 to 5

```sql
DELIMITER //

CREATE FUNCTION calculate_sum_loop()
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE v_number INT DEFAULT 1;
    DECLARE v_sum INT DEFAULT 0;

    calculation_loop: LOOP

        SET v_sum = v_sum + v_number;

        SET v_number = v_number + 1;

        IF v_number > 5 THEN
            LEAVE calculation_loop;
        END IF;

    END LOOP calculation_loop;

    RETURN v_sum;
END //

DELIMITER ;
```

Calling the function:

```sql
SELECT calculate_sum_loop();
```

**Output:**

| calculate_sum_loop() |
|---:|
| 15 |

### Step-by-Step Execution

| Iteration | v_number before addition | v_sum after addition |
|---:|---:|---:|
| 1 | 1 | 1 |
| 2 | 2 | 3 |
| 3 | 3 | 6 |
| 4 | 4 | 10 |
| 5 | 5 | 15 |

After the fifth iteration:

- `v_number` becomes 6.
- MySQL checks whether `v_number > 5`.
- The condition becomes true.
- `LEAVE calculation_loop` terminates the loop.
- The function returns `15`.

## 3. WHILE Loop

The `WHILE` loop executes statements repeatedly as long as its condition is true.

The condition is checked before each iteration.

### Syntax

```sql
WHILE condition DO
    statements;
END WHILE;
```

### Explanation

1. MySQL checks the condition.
2. If the condition is true, the loop body executes.
3. After the body finishes, MySQL checks the condition again.
4. If the condition is false, the loop terminates.

### Example: Sum of Numbers From 1 to 5

```sql
DELIMITER //

CREATE FUNCTION calculate_sum_while()
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE v_number INT DEFAULT 1;
    DECLARE v_sum INT DEFAULT 0;

    WHILE v_number <= 5 DO

        SET v_sum = v_sum + v_number;

        SET v_number = v_number + 1;

    END WHILE;

    RETURN v_sum;
END //

DELIMITER ;
```

Calling the function:

```sql
SELECT calculate_sum_while();
```

**Output:**

| calculate_sum_while() |
|---:|
| 15 |

### Step-by-Step Execution

Initially:

- `v_number = 1`
- `v_sum = 0`

| Iteration | Condition | Addition | New v_sum |
|---:|---|---|---:|
| 1 | 1 <= 5 | 0 + 1 | 1 |
| 2 | 2 <= 5 | 1 + 2 | 3 |
| 3 | 3 <= 5 | 3 + 3 | 6 |
| 4 | 4 <= 5 | 6 + 4 | 10 |
| 5 | 5 <= 5 | 10 + 5 | 15 |

After the fifth iteration, `v_number` becomes 6.

The condition `6 <= 5` is false, so the loop terminates.

The function returns `15`.

## 4. REPEAT Loop

The `REPEAT` loop executes its statements first and checks the stopping condition afterward.

Therefore, its body executes at least once.

### Syntax

```sql
REPEAT
    statements;
UNTIL condition
END REPEAT;
```

### Explanation

1. The loop body executes.
2. MySQL checks the UNTIL condition.
3. If the condition is true, the loop terminates.
4. If the condition is false, the loop executes again.

### Example: Sum of Numbers From 1 to 5

```sql
DELIMITER //

CREATE FUNCTION calculate_sum_repeat()
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE v_number INT DEFAULT 1;
    DECLARE v_sum INT DEFAULT 0;

    REPEAT

        SET v_sum = v_sum + v_number;

        SET v_number = v_number + 1;

    UNTIL v_number > 5
    END REPEAT;

    RETURN v_sum;
END //

DELIMITER ;
```

Calling the function:

```sql
SELECT calculate_sum_repeat();
```

**Output:**

| calculate_sum_repeat() |
|---:|
| 15 |

### Step-by-Step Execution

Initially:

- `v_number = 1`
- `v_sum = 0`

| Iteration | Addition | New v_sum | v_number after increment | UNTIL condition |
|---:|---|---:|---:|---|
| 1 | 0 + 1 | 1 | 2 | 2 > 5 is false |
| 2 | 1 + 2 | 3 | 3 | 3 > 5 is false |
| 3 | 3 + 3 | 6 | 4 | 4 > 5 is false |
| 4 | 6 + 4 | 10 | 5 | 5 > 5 is false |
| 5 | 10 + 5 | 15 | 6 | 6 > 5 is true |

When the UNTIL condition becomes true, the loop terminates.

The function returns `15`.

## 5. Difference Between LOOP, WHILE, and REPEAT

| Feature | LOOP | WHILE | REPEAT |
|---|---|---|---|
| Condition checking | Usually inside the loop body | Before the loop body | After the loop body |
| Minimum executions | Depends on explicit exit logic | Zero | One |
| Automatic stopping condition | No | Yes | Yes |
| How it terminates | `LEAVE` | Condition becomes false | UNTIL condition becomes true |
| Main use | Flexible repeated execution | Repeat while a condition is true | Repeat until a condition becomes true |

### Easy Way to Remember

- `LOOP`: Repeat until we explicitly leave.
- `WHILE`: Repeat while the condition is true.
- `REPEAT`: Repeat until the condition becomes true.

## 6. LEAVE Statement

The `LEAVE` statement terminates a labeled loop or exits a labeled compound block.

In looping examples, it is commonly used to stop a LOOP when a particular condition is satisfied.

### Syntax

```sql
LEAVE label_name;
```

### Example

```sql
DELIMITER //

CREATE FUNCTION find_sum_with_leave()
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE v_number INT DEFAULT 1;
    DECLARE v_sum INT DEFAULT 0;

    sum_loop: LOOP

        IF v_number > 5 THEN
            LEAVE sum_loop;
        END IF;

        SET v_sum = v_sum + v_number;

        SET v_number = v_number + 1;

    END LOOP sum_loop;

    RETURN v_sum;
END //

DELIMITER ;
```

Calling the function:

```sql
SELECT find_sum_with_leave();
```

**Output:**

| find_sum_with_leave() |
|---:|
| 15 |

The loop stops when `v_number` becomes greater than 5.

## 7. ITERATE Statement

The `ITERATE` statement skips the remaining statements in the current loop iteration and starts the next iteration of the specified labeled loop.

It is similar to the `continue` concept in some programming languages.

### Syntax

```sql
ITERATE label_name;
```

### Example: Sum of Odd Numbers From 1 to 5

```sql
DELIMITER //

CREATE FUNCTION calculate_odd_sum()
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE v_number INT DEFAULT 0;
    DECLARE v_sum INT DEFAULT 0;

    number_loop: LOOP

        SET v_number = v_number + 1;

        IF v_number > 5 THEN
            LEAVE number_loop;
        END IF;

        IF MOD(v_number, 2) = 0 THEN
            ITERATE number_loop;
        END IF;

        SET v_sum = v_sum + v_number;

    END LOOP number_loop;

    RETURN v_sum;
END //

DELIMITER ;
```

Calling the function:

```sql
SELECT calculate_odd_sum();
```

**Output:**

| calculate_odd_sum() |
|---:|
| 9 |

### Explanation

The function processes numbers from 1 to 5.

- If the number is even, `ITERATE` skips the addition statement.
- If the number is odd, it is added to `v_sum`.
- If the number becomes greater than 5, `LEAVE` terminates the loop.

The calculation is:

```text
1 + 3 + 5 = 9
```

## 8. Nested Loops in MySQL Functions

A nested loop means placing one loop inside another loop.

MySQL stored functions can use nested loops when multiple levels of repetition are required.

Each loop should have an appropriate label when using `LEAVE` or `ITERATE`.

### Example: Basic Nested LOOP Structure

```sql
DELIMITER //

CREATE FUNCTION nested_loop_count()
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE v_outer INT DEFAULT 1;
    DECLARE v_inner INT DEFAULT 1;
    DECLARE v_count INT DEFAULT 0;

    outer_loop: LOOP

        IF v_outer > 2 THEN
            LEAVE outer_loop;
        END IF;

        SET v_inner = 1;

        inner_loop: LOOP

            IF v_inner > 2 THEN
                LEAVE inner_loop;
            END IF;

            SET v_count = v_count + 1;
            SET v_inner = v_inner + 1;

        END LOOP inner_loop;

        SET v_outer = v_outer + 1;

    END LOOP outer_loop;

    RETURN v_count;
END //

DELIMITER ;
```

Calling the function:

```sql
SELECT nested_loop_count();
```

**Output:**

| nested_loop_count() |
|---:|
| 4 |

### Explanation

The outer loop executes twice.

For each outer iteration, the inner loop also executes twice.

Therefore:

```text
2 × 2 = 4 iterations
```

The local variable `v_count` stores the total number of inner-loop executions.

## 9. Important Rules for Looping Statements

1. MySQL stored functions support LOOP, WHILE, and REPEAT.
2. LOOP does not have an automatic stopping condition.
3. LEAVE is used to terminate a labeled loop.
4. WHILE checks its condition before executing the loop body.
5. REPEAT checks its UNTIL condition after executing the loop body.
6. REPEAT executes its body at least once.
7. ITERATE skips the remaining statements in the current iteration.
8. Loop labels are required when using LEAVE or ITERATE to identify the target loop.
9. Nested loops can contain other loops.
10. Always ensure that loop conditions eventually allow execution to terminate.

## 10. Common Mistakes

### Mistake 1: Forgetting to Increment the Counter

Incorrect:

```sql
WHILE v_number <= 5 DO
    SET v_sum = v_sum + v_number;
END WHILE;
```

If `v_number` never changes, the condition remains true and the loop may run indefinitely.

Correct:

```sql
WHILE v_number <= 5 DO
    SET v_sum = v_sum + v_number;
    SET v_number = v_number + 1;
END WHILE;
```

### Mistake 2: Confusing WHILE and REPEAT Conditions

- WHILE continues while its condition is true.
- REPEAT continues until its UNTIL condition becomes true.

### Mistake 3: Forgetting LEAVE in an Unconditional LOOP

A LOOP without a suitable exit condition can run indefinitely.

### Mistake 4: Using ITERATE Without a Loop Label

`ITERATE` requires the label of the loop to which execution should return.

### Mistake 5: Placing the REPEAT Condition Incorrectly

Correct structure:

```sql
REPEAT
    statements;
UNTIL condition
END REPEAT;
```

The UNTIL condition appears after the loop statements and before `END REPEAT`.

## 11. Important Points to Remember

- LOOP, WHILE, and REPEAT are the three main looping statements.
- LOOP requires explicit termination logic.
- WHILE checks the condition before executing its body.
- REPEAT checks the condition after executing its body.
- LEAVE terminates a labeled loop.
- ITERATE skips to the next iteration of a labeled loop.
- Nested loops are supported.
- Loop counters and stopping conditions must be designed carefully.
- A function must return its declared result after the required processing is complete.

## 12. Interview Questions and Answers

**Q1. What are the looping statements available in MySQL stored functions?**

LOOP, WHILE, and REPEAT.

**Q2. What is a LOOP statement?**

LOOP repeatedly executes statements until it is explicitly terminated, commonly using LEAVE.

**Q3. What is a WHILE loop?**

A WHILE loop executes its body repeatedly as long as its condition is true.

**Q4. What is a REPEAT loop?**

A REPEAT loop executes its body and continues until its UNTIL condition becomes true.

**Q5. Which loop executes at least once?**

The REPEAT loop.

**Q6. Which loop checks the condition before executing its body?**

The WHILE loop.

**Q7. Which loop checks the condition after executing its body?**

The REPEAT loop.

**Q8. What is the purpose of LEAVE?**

LEAVE terminates a specified labeled loop or exits a labeled compound block.

**Q9. What is the purpose of ITERATE?**

ITERATE skips the remaining statements in the current iteration and starts the next iteration of the specified loop.

**Q10. What is a nested loop?**

A nested loop is a loop placed inside another loop.

**Q11. Can MySQL stored functions use multiple loops?**

Yes. They can contain multiple loops and nested loops.

**Q12. What happens if a loop has no valid termination condition?**

It may continue indefinitely, consuming server resources.

**Q13. What is the difference between LEAVE and ITERATE?**

LEAVE terminates the specified loop, whereas ITERATE skips the current iteration's remaining statements and begins the next iteration.
