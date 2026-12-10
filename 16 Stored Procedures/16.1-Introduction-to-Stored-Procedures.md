# Introduction to Stored Procedures in MySQL

## 1. What Is a Stored Procedure?

A **Stored Procedure** is a collection of SQL statements stored inside a MySQL database under a specific name.

Instead of writing the same SQL statements repeatedly, we can store them together as a procedure and execute them whenever required.

A stored procedure can contain:
- SQL statements such as `SELECT`, `INSERT`, `UPDATE`, and `DELETE`.
- Variable declarations.
- Conditional statements such as `IF` and `CASE`.
- Looping statements.
- Error-handling logic.
- Calls to other stored procedures and functions.

A stored procedure is created once and can be executed multiple times.

## 2. Why Do We Need Stored Procedures?

Consider a situation where an application needs to perform the same set of SQL operations repeatedly.

Without a stored procedure, the application may need to send multiple SQL statements to the database every time.

By using a stored procedure:
1. We can group multiple SQL statements into one reusable database routine.
2. We can execute the entire routine by calling its name.
3. We can reduce repeated SQL code in applications.
4. We can keep certain database operations together.
5. We can control access by granting users permission to execute a procedure without necessarily granting direct access to every underlying table.

## 3. Where Are Stored Procedures Stored?

Stored procedures are stored inside a MySQL database.

They are created using the `CREATE PROCEDURE` statement.

A procedure belongs to the database in which it is created. We can also specify the database name explicitly while creating it.

## 4. Basic Syntax

```sql
DELIMITER //

CREATE PROCEDURE procedure_name()
BEGIN
    -- SQL statements
END //

DELIMITER ;
```

### Explanation

| Syntax | Explanation |
|---|---|
| `DELIMITER //` | Changes the statement delimiter in the MySQL client so semicolons inside the procedure body are not treated as the end of the complete CREATE statement. |
| `CREATE PROCEDURE` | Creates a stored procedure. |
| `procedure_name` | Specifies the name of the procedure. |
| `()` | Contains the procedure parameters, if any. |
| `BEGIN` | Marks the beginning of the procedure body. |
| SQL statements | Contains the operations that the procedure should perform. |
| `END` | Marks the end of the procedure body. |
| `//` | Marks the end of the complete CREATE PROCEDURE statement when the delimiter has been changed to `//`. |
| `DELIMITER ;` | Restores the delimiter to a semicolon in the MySQL client. |

**Important:** `DELIMITER` is a command understood by the MySQL command-line client and certain MySQL tools. It is not a SQL statement executed by the MySQL server. Use the delimiter controls supported by your SQL tool.

## 5. Simple Example of a Stored Procedure

Let's create a stored procedure that displays all records from the existing `EMP` table.

### Step 1: Create the Stored Procedure

```sql
DELIMITER //

CREATE PROCEDURE display_employees()
BEGIN
    SELECT * FROM EMP;
END //

DELIMITER ;
```

### Explanation

- `CREATE PROCEDURE display_employees()` creates a procedure named `display_employees`.
- `BEGIN` starts the procedure body.
- `SELECT * FROM EMP;` retrieves all records from the existing `EMP` table.
- `END` closes the procedure body.

### Step 2: Execute the Stored Procedure

To execute a stored procedure, we use the `CALL` statement.

```sql
CALL display_employees();
```

### Output

The query returns the records stored in the existing `EMP` table.

The procedure executes the `SELECT` statement whenever it is called.

## 6. How Does a Stored Procedure Work?

The general execution process is:

1. We write the SQL statements inside a procedure.
2. We create the procedure using `CREATE PROCEDURE`.
3. MySQL stores the procedure definition in the database.
4. We execute it using the `CALL` statement.
5. MySQL executes the statements inside the procedure body.
6. The results or effects depend on the SQL statements written inside the procedure.

## 7. Stored Procedure vs Normal SQL Statement

| Normal SQL Statement | Stored Procedure |
|---|---|
| Executes a SQL statement directly. | Executes a stored collection of SQL statements. |
| Must be submitted whenever required. | Can be created once and called repeatedly. |
| A single statement performs its defined operation. | Can combine multiple statements and control-flow logic. |
| Does not need to be stored as a database routine. | Its definition is stored in the database. |

## 8. Advantages of Stored Procedures

1. **Reusability:** A procedure can be called multiple times.
2. **Code organization:** Related SQL statements can be grouped together.
3. **Maintainability:** Database logic can be maintained in a centralized routine.
4. **Reduced application-side repetition:** Applications can call a procedure instead of sending the same collection of SQL statements separately.
5. **Access control:** Appropriate procedure privileges can allow users to execute routines without granting them all the underlying table privileges.
6. **Business logic:** Certain business operations can be implemented within the database.

## 9. Limitations and Considerations

1. Stored procedures require knowledge of MySQL stored-program syntax.
2. Complex procedures can become difficult to maintain if they are not organized properly.
3. Debugging stored procedures can require additional effort compared with simple SQL statements.
4. Database-specific procedure syntax may need changes when migrating to another database system.
5. Procedures should be designed carefully to avoid unnecessary database workload and complicated dependencies.

## 10. Important Points to Remember

- A stored procedure is a named collection of SQL statements stored in a database.
- `CREATE PROCEDURE` is used to create a stored procedure.
- `CALL` is used to execute a stored procedure.
- A procedure can contain one or more SQL statements.
- A procedure can accept parameters.
- A procedure can contain conditional and looping statements.
- A procedure can return result sets through `SELECT` statements.
- `DELIMITER` is a client-side command, not a server-side SQL statement.
- A stored procedure is different from a stored function.

## 11. Interview Questions and Answers

**Q1. What is a stored procedure in MySQL?**

A stored procedure is a named collection of SQL statements stored in a MySQL database and executed whenever it is called.

**Q2. Which statement is used to create a stored procedure?**

`CREATE PROCEDURE` is used to create a stored procedure.

**Q3. Which statement is used to execute a stored procedure?**

The `CALL` statement is used to execute a stored procedure.

**Q4. Can a stored procedure contain multiple SQL statements?**

Yes. A stored procedure can contain multiple SQL statements inside its `BEGIN` and `END` block.

**Q5. Can we execute a stored procedure multiple times?**

Yes. Once created, a stored procedure can be called multiple times.

**Q6. What is the purpose of DELIMITER?**

It changes the statement delimiter in a MySQL client so that semicolons inside a stored procedure body do not prematurely terminate the complete `CREATE PROCEDURE` statement.

**Q7. Is DELIMITER a MySQL server SQL statement?**

No. `DELIMITER` is a command supported by the MySQL command-line client and certain other MySQL tools.

**Q8. What is the difference between a stored procedure and a stored function?**

A stored procedure is executed using `CALL` and can perform a sequence of operations. A stored function is invoked as part of an expression and returns a value using `RETURN`.

**Q9. Can a stored procedure accept parameters?**

Yes. Stored procedures support `IN`, `OUT`, and `INOUT` parameters.

**Q10. Can a stored procedure contain conditional and looping statements?**

Yes. MySQL stored procedures support conditional statements and looping constructs.

