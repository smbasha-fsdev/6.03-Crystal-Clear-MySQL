# Looping Statements in MySQL Stored Procedures

## 1. What Are Looping Statements?

Looping statements are used to execute a set of statements repeatedly until a specified condition is met.

They are useful when we need to perform the same operation multiple times without writing the same statements repeatedly.

For example:
- Print numbers from 1 to 10.
- Calculate the sum of a series of numbers.
- Repeat an operation until a condition becomes true.
- Process values one by one.

MySQL stored procedures support three main looping constructs:

1. `LOOP`
2. `WHILE`
3. `REPEAT`

MySQL also provides two flow-control statements used with loops:

- `LEAVE`
- `ITERATE`

## 2. LOOP Statement

### What Is a LOOP Statement?

The `LOOP` statement repeatedly executes the statements inside its block.

It does not have a built-in stopping condition. Therefore, we generally use `LEAVE` to exit the loop when a required condition is reached.

### Syntax

```sql
[label:] LOOP
    statements;

    IF condition THEN
        LEAVE label;
    END IF;

END LOOP [label];
```

### Explanation

| Syntax | Explanation |
|---|---|
| `label` | Identifies the loop. |
| `LOOP` | Starts the loop. |
| `statements` | Statements executed repeatedly. |
| `IF condition` | Checks whether the loop should stop. |
| `LEAVE label` | Exits the labelled loop. |
| `END LOOP` | Marks the end of the loop. |

### Example: Display Numbers from 1 to 5

```sql
DELIMITER //

CREATE PROCEDURE display_numbers()
BEGIN
    DECLARE v_num INT DEFAULT 1;

    number_loop: LOOP

        SELECT v_num AS number;

        SET v_num = v_num + 1;

        IF v_num > 5 THEN
            LEAVE number_loop;
        END IF;

    END LOOP number_loop;

END //

DELIMITER ;
```

### Execute the Procedure

```sql
CALL display_numbers();
```

**Output:**

The procedure produces five result sets:

```text
number
------
1

number
------
2

number
------
3

number
------
4

number
------
5
```

### Step-by-Step Execution

| Iteration | v_num before SELECT | Condition after increment | Action |
|---:|---:|---|---|
| 1 | 1 | 2 > 5 is FALSE | Continue |
| 2 | 2 | 3 > 5 is FALSE | Continue |
| 3 | 3 | 4 > 5 is FALSE | Continue |
| 4 | 4 | 5 > 5 is FALSE | Continue |
| 5 | 5 | 6 > 5 is TRUE | Exit using LEAVE |

**Important:** The procedure returns a separate result set for each `SELECT` statement executed inside the loop. This example is intended to demonstrate loop execution.

## 3. WHILE Statement

### What Is a WHILE Statement?

The `WHILE` statement repeatedly executes a block of statements as long as its condition is true.

The condition is checked before every iteration.

If the condition is false at the beginning, the loop body does not execute even once.

### Syntax

```sql
[label:] WHILE condition DO
    statements;
END WHILE [label];
```

### Explanation

| Syntax | Explanation |
|---|---|
| `label` | Optional label for the loop. |
| `WHILE` | Starts the WHILE loop. |
| `condition` | Condition checked before each iteration. |
| `DO` | Begins the loop body. |
| `statements` | Statements executed while the condition is true. |
| `END WHILE` | Marks the end of the loop. |

### Example: Display Numbers from 1 to 5

```sql
DELIMITER //

CREATE PROCEDURE display_numbers_while()
BEGIN
    DECLARE v_num INT DEFAULT 1;

    WHILE v_num <= 5 DO

        SELECT v_num AS number;

        SET v_num = v_num + 1;

    END WHILE;

END //

DELIMITER ;
```

### Execute the Procedure

```sql
CALL display_numbers_while();
```

**Output:**

The procedure produces five result sets containing the numbers 1 through 5.

### Step-by-Step Execution

| Iteration | Condition | Value displayed | Updated value |
|---:|---|---:|---:|
| 1 | 1 <= 5 | 1 | 2 |
| 2 | 2 <= 5 | 2 | 3 |
| 3 | 3 <= 5 | 3 | 4 |
| 4 | 4 <= 5 | 4 | 5 |
| 5 | 5 <= 5 | 5 | 6 |
| 6 | 6 <= 5 is FALSE | No execution | Loop ends |

The condition is checked before entering the loop body.

## 4. REPEAT Statement

### What Is a REPEAT Statement?

The `REPEAT` statement repeatedly executes a block of statements until a specified condition becomes true.

Unlike WHILE, the condition is checked after the loop body executes.

Therefore, a REPEAT loop always executes its body at least once.

### Syntax

```sql
[label:] REPEAT
    statements;
UNTIL condition
END REPEAT [label];
```

### Explanation

| Syntax | Explanation |
|---|---|
| `label` | Optional label for the loop. |
| `REPEAT` | Starts the loop. |
| `statements` | Statements executed repeatedly. |
| `UNTIL` | Introduces the stopping condition. |
| `condition` | When this condition becomes true, the loop stops. |
| `END REPEAT` | Marks the end of the loop. |

### Example: Display Numbers from 1 to 5

```sql
DELIMITER //

CREATE PROCEDURE display_numbers_repeat()
BEGIN
    DECLARE v_num INT DEFAULT 1;

    REPEAT

        SELECT v_num AS number;

        SET v_num = v_num + 1;

    UNTIL v_num > 5
    END REPEAT;

END //

DELIMITER ;
```

### Execute the Procedure

```sql
CALL display_numbers_repeat();
```

**Output:**

The procedure produces five result sets containing the numbers 1 through 5.

### Step-by-Step Execution

| Iteration | Value displayed | Updated value | UNTIL condition |
|---:|---:|---:|---|
| 1 | 1 | 2 | 2 > 5 is FALSE |
| 2 | 2 | 3 | 3 > 5 is FALSE |
| 3 | 3 | 4 | 4 > 5 is FALSE |
| 4 | 4 | 5 | 5 > 5 is FALSE |
| 5 | 5 | 6 | 6 > 5 is TRUE |

When the UNTIL condition becomes true, the loop terminates.

**Important:** REPEAT uses an UNTIL condition, not a WHILE condition. It stops when the UNTIL condition becomes true.

## 5. LEAVE Statement

### What Is a LEAVE Statement?

The `LEAVE` statement is used to exit a labelled loop or a labelled block.

It is commonly used with `LOOP`, `WHILE`, and `REPEAT` statements when we need to stop execution before the loop would otherwise finish.

### Syntax

```sql
LEAVE label_name;
```

### Example: Stop a LOOP at 3

```sql
DELIMITER //

CREATE PROCEDURE stop_loop_example()
BEGIN
    DECLARE v_num INT DEFAULT 1;

    number_loop: LOOP

        SELECT v_num AS number;

        IF v_num = 3 THEN
            LEAVE number_loop;
        END IF;

        SET v_num = v_num + 1;

    END LOOP number_loop;

END //

DELIMITER ;
```

### Execute the Procedure

```sql
CALL stop_loop_example();
```

**Output:**

The procedure produces three result sets containing:

```text
1
2
3
```

When `v_num` becomes 3, `LEAVE number_loop` exits the loop immediately.

### Important Points

- `LEAVE` requires a label.
- It exits the specified labelled loop or block.
- Statements after the LEAVE statement in that execution path are skipped.
- It is useful for stopping a loop when a particular condition is met.

## 6. ITERATE Statement

### What Is an ITERATE Statement?

The `ITERATE` statement skips the remaining statements in the current loop iteration and starts the next iteration.

It is similar to the `continue` concept in programming languages such as Java.

### Syntax

```sql
ITERATE label_name;
```

### Example: Display Numbers from 1 to 5, Skipping 3

```sql
DELIMITER //

CREATE PROCEDURE iterate_example()
BEGIN
    DECLARE v_num INT DEFAULT 0;

    number_loop: LOOP

        SET v_num = v_num + 1;

        IF v_num > 5 THEN
            LEAVE number_loop;
        END IF;

        IF v_num = 3 THEN
            ITERATE number_loop;
        END IF;

        SELECT v_num AS number;

    END LOOP number_loop;

END //

DELIMITER ;
```

### Execute the Procedure

```sql
CALL iterate_example();
```

**Output:**

The procedure produces four result sets:

```text
1
2
4
5
```

### Explanation

1. The variable is incremented.
2. If the value becomes greater than 5, the loop exits.
3. If the value equals 3, `ITERATE` skips the remaining statements in that iteration.
4. Otherwise, the number is displayed.
5. The next iteration begins.

The value 3 is skipped because the SELECT statement is not executed during that iteration.

### Important Points

- `ITERATE` requires a label.
- It does not terminate the entire loop.
- It skips the remaining statements in the current iteration.
- Execution continues with the next iteration of the specified loop.

## 7. Difference Between LOOP, WHILE, and REPEAT

| Feature | LOOP | WHILE | REPEAT |
|---|---|---|---|
| Condition handling | No built-in condition | Checks condition before execution | Checks condition after execution |
| Minimum executions | Depends on LEAVE logic | Zero | One |
| Stopping mechanism | Usually `LEAVE` | Condition becomes false | UNTIL condition becomes true |
| Condition position | Inside the loop, if required | Before loop body | After loop body |
| Main keywords | `LOOP`, `END LOOP` | `WHILE`, `DO`, `END WHILE` | `REPEAT`, `UNTIL`, `END REPEAT` |

### Easy Way to Remember

- **LOOP:** Repeats until we explicitly exit it.
- **WHILE:** Repeats while the condition is true.
- **REPEAT:** Repeats until the condition becomes true.

## 8. Difference Between LEAVE and ITERATE

| LEAVE | ITERATE |
|---|---|
| Exits the specified labelled loop or block. | Skips the remaining statements in the current iteration. |
| Does not continue the loop. | Starts the next iteration. |
| Similar to `break` in Java. | Similar to `continue` in Java. |
| Example: Stop when a number reaches 5. | Example: Skip the number 3. |

## 9. Common Mistakes

### Mistake 1: Forgetting to Update the Loop Variable

Incorrect:

```sql
WHILE v_num <= 5 DO
    SELECT v_num;
END WHILE;
```

If `v_num` never changes, the condition remains true and the loop continues indefinitely.

Correct:

```sql
WHILE v_num <= 5 DO
    SELECT v_num;
    SET v_num = v_num + 1;
END WHILE;
```

### Mistake 2: Using WHILE Syntax for REPEAT

Incorrect:

```sql
REPEAT
    SET v_num = v_num + 1;
WHILE v_num <= 5
END REPEAT;
```

Correct:

```sql
REPEAT
    SET v_num = v_num + 1;
UNTIL v_num > 5
END REPEAT;
```

### Mistake 3: Forgetting the Loop Label with LEAVE

Incorrect:

```sql
LEAVE;
```

Correct:

```sql
number_loop: LOOP
    LEAVE number_loop;
END LOOP number_loop;
```

### Mistake 4: Confusing LEAVE and ITERATE

- Use `LEAVE` to exit the loop.
- Use `ITERATE` to skip to the next iteration.

### Mistake 5: Creating an Infinite Loop

A loop may run indefinitely if its exit condition is never reached.

Always verify:
- The loop variable is updated correctly.
- The stopping condition can eventually become true.
- The correct label is used.

## 10. Important Points to Remember

1. MySQL supports `LOOP`, `WHILE`, and `REPEAT` looping constructs in stored programs.
2. `LOOP` has no built-in stopping condition.
3. `WHILE` checks its condition before each iteration.
4. `REPEAT` checks its UNTIL condition after each iteration.
5. `REPEAT` executes at least once.
6. `LEAVE` exits a labelled loop or block.
7. `ITERATE` skips the remaining statements in the current iteration.
8. Loop labels identify the loop that a LEAVE or ITERATE statement refers to.
9. Always make sure a loop has a valid termination condition.
10. A loop can be used to perform calculations and repeat database operations.

## 11. Interview Questions and Answers

**Q1. What are looping statements in MySQL stored procedures?**

Looping statements repeatedly execute a block of statements until a stopping condition is reached.

**Q2. How many main looping constructs are supported in MySQL stored programs?**

Three: `LOOP`, `WHILE`, and `REPEAT`.

**Q3. What is the difference between WHILE and REPEAT?**

WHILE checks its condition before executing the loop body. REPEAT checks its UNTIL condition after executing the body.

**Q4. Which loop executes at least once?**

The REPEAT loop executes at least once because its condition is checked after the loop body.

**Q5. Does LOOP have a built-in stopping condition?**

No. We generally use `LEAVE` to exit a LOOP.

**Q6. What is the purpose of LEAVE?**

LEAVE exits a specified labelled loop or block.

**Q7. What is the purpose of ITERATE?**

ITERATE skips the remaining statements in the current iteration and starts the next iteration.

**Q8. What is the difference between LEAVE and ITERATE?**

LEAVE exits the loop, whereas ITERATE skips the current iteration and continues with the next one.

**Q9. Why are labels used in MySQL loops?**

Labels identify loops and blocks so that LEAVE and ITERATE can refer to the intended labelled construct.

**Q10. What happens if a loop variable is not updated?**

The loop may continue indefinitely if its stopping condition never becomes true.

**Q11. Can we use IF statements inside loops?**

Yes. Conditional statements can be used inside loops to control their execution.

**Q12. Can loops be nested in MySQL stored procedures?**

Yes. One loop can be placed inside another loop. Labels help identify the correct loop when using LEAVE or ITERATE.

