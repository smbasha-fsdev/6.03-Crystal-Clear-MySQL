# MySQL Database Objects

## 1. Introduction

Database objects are the logical structures created and stored inside a database to organize, manage, retrieve, and process data.

MySQL provides different database objects to perform specific tasks.

Common MySQL database objects include:

1. Tables
2. Views
3. Indexes
4. Stored Procedures
5. Stored Functions
6. Triggers
7. Events

Each database object has a specific purpose.

---

## 2. Table

A table is a database object used to store data in rows and columns.

- **Rows:** Represent individual records.
- **Columns:** Represent attributes or fields.
- **Data:** Stored in the form of records.

### Example

```sql
CREATE TABLE EMP (
    EMPNO INT PRIMARY KEY,
    ENAME VARCHAR(30),
    JOB VARCHAR(20),
    SALARY DECIMAL(10,2)
);
```

### Inserting records

```sql
INSERT INTO EMP VALUES
(101, 'RAJ', 'DEVELOPER', 35000),
(102, 'RAM', 'TESTER', 30000);
```

### Retrieving records

```sql
SELECT * FROM EMP;
```

### Output

| EMPNO | ENAME | JOB | SALARY |
|---|---|---|---:|
| 101 | RAJ | DEVELOPER | 35000.00 |
| 102 | RAM | TESTER | 30000.00 |

---

## 3. View

A view is a virtual table created using a SQL query.

It displays data from one or more underlying tables. A regular view stores the query definition rather than maintaining a separate copy of the result data.

### Syntax

```sql
CREATE VIEW view_name AS
SELECT column1, column2
FROM table_name
WHERE condition;
```

### Example

```sql
CREATE VIEW EMP_VIEW AS
SELECT EMPNO, ENAME, SALARY
FROM EMP;
```

### Retrieving data from a view

```sql
SELECT * FROM EMP_VIEW;
```

### Dropping a view

```sql
DROP VIEW EMP_VIEW;
```

**Important points:**

- A view is based on a `SELECT` query.
- It can simplify complex queries.
- It can restrict which columns or rows users see.
- Some views are updatable, but not every view supports `INSERT`, `UPDATE`, or `DELETE`.
- A regular view does not store its own copy of the result data.

---

## 4. Index

An index is a database object that helps MySQL find records more efficiently.

It works like an index in a book: instead of checking every record, MySQL can use an index to locate matching records more quickly.

### Syntax

```sql
CREATE INDEX index_name
ON table_name (column_name);
```

### Example

```sql
CREATE INDEX IDX_EMP_ENAME
ON EMP (ENAME);
```

### Query using the indexed column

```sql
SELECT * FROM EMP
WHERE ENAME = 'RAJ';
```

MySQL may use the index to locate the matching record efficiently.

### Displaying indexes

```sql
SHOW INDEX FROM EMP;
```

### Dropping an index

```sql
DROP INDEX IDX_EMP_ENAME ON EMP;
```

**Important points:**

- Indexes can improve data retrieval performance.
- Indexes require additional storage.
- Indexes can increase the cost of `INSERT`, `UPDATE`, and `DELETE` operations because the index entries may also need to be maintained.
- MySQL automatically creates indexes for primary keys and unique constraints.
- InnoDB also requires indexes for foreign-key columns and may create a suitable index automatically if one does not exist.

---

## 5. Stored Procedure

A stored procedure is a named collection of SQL statements stored in the database.

It can be executed whenever required.

### Syntax

```sql
DELIMITER //

CREATE PROCEDURE procedure_name()
BEGIN
    SQL statements;
END //

DELIMITER ;
```

### Example

```sql
DELIMITER //

CREATE PROCEDURE DISPLAY_EMP()
BEGIN
    SELECT * FROM EMP;
END //

DELIMITER ;
```

### Calling a stored procedure

```sql
CALL DISPLAY_EMP();
```

### Dropping a stored procedure

```sql
DROP PROCEDURE DISPLAY_EMP;
```

**Important points:**

- A procedure can contain multiple SQL statements.
- It can accept input and output parameters.
- It can contain conditional statements and loops.
- It is executed using the `CALL` statement.

---

## 6. Stored Function

A stored function is a named database object that performs an operation and returns a value.

Unlike a procedure, a stored function must return a value using the `RETURN` statement.

### Syntax

```sql
CREATE FUNCTION function_name()
RETURNS datatype
DETERMINISTIC
BEGIN
    RETURN value;
END;
```

### Example

```sql
DELIMITER //

CREATE FUNCTION ADD_NUMBERS(A INT, B INT)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN A + B;
END //

DELIMITER ;
```

### Calling a stored function

```sql
SELECT ADD_NUMBERS(10, 20);
```

### Output

| ADD_NUMBERS(10, 20) |
|---:|
| 30 |

### Dropping a function

```sql
DROP FUNCTION ADD_NUMBERS;
```

**Important points:**

- A function must return a value.
- It can accept input parameters.
- It can be used in SQL expressions, subject to MySQL's restrictions.
- A stored function is called as part of an expression, not using `CALL`.

---

## 7. Trigger

A trigger is a database object that automatically executes when a specified event occurs on a table.

MySQL supports triggers for:

- `INSERT`
- `UPDATE`
- `DELETE`

A trigger can execute before or after the triggering operation.

### Syntax

```sql
CREATE TRIGGER trigger_name
BEFORE INSERT ON table_name
FOR EACH ROW
BEGIN
    SQL statements;
END;
```

### Example

```sql
CREATE TABLE EMP_AUDIT (
    MESSAGE VARCHAR(100)
);
```

```sql
DELIMITER //

CREATE TRIGGER BEFORE_EMP_INSERT
BEFORE INSERT ON EMP
FOR EACH ROW
BEGIN
    INSERT INTO EMP_AUDIT
    VALUES ('New employee record is being inserted');
END //

DELIMITER ;
```

### Inserting a record

```sql
INSERT INTO EMP
VALUES (103, 'JOHN', 'ANALYST', 40000);
```

### Checking the audit table

```sql
SELECT * FROM EMP_AUDIT;
```

### Dropping a trigger

```sql
DROP TRIGGER BEFORE_EMP_INSERT;
```

**Important points:**

- A trigger executes automatically when its specified event occurs.
- It is associated with a table.
- MySQL supports `BEFORE` and `AFTER` triggers.
- MySQL triggers execute once for each affected row.
- MySQL does not support statement-level triggers.

---

## 8. Event

An event is a database object that executes SQL statements automatically according to a scheduled time or recurring schedule.

It is similar to a scheduled task.

### Enabling the Event Scheduler

```sql
SET GLOBAL event_scheduler = ON;
```

### Checking the Event Scheduler

```sql
SHOW VARIABLES LIKE 'event_scheduler';
```

### Syntax

```sql
CREATE EVENT event_name
ON SCHEDULE AT timestamp
DO
    SQL statement;
```

### Example

```sql
CREATE EVENT DELETE_OLD_RECORDS
ON SCHEDULE EVERY 1 DAY
DO
    DELETE FROM EMP_AUDIT;
```

This event is scheduled to delete all records from `EMP_AUDIT` every day.

### Dropping an event

```sql
DROP EVENT DELETE_OLD_RECORDS;
```

**Important points:**

- Events execute according to a defined schedule.
- The Event Scheduler must be enabled for scheduled events to execute.
- Events can run once or repeatedly.
- Events are useful for scheduled database maintenance tasks.

---

## 9. Difference Between Database Objects

| Database Object | Purpose |
|---|---|
| Table | Stores data in rows and columns |
| View | Displays data using a stored query definition |
| Index | Helps retrieve records efficiently |
| Stored Procedure | Stores SQL statements that can be executed using `CALL` |
| Stored Function | Performs an operation and returns a value |
| Trigger | Executes automatically when a specified table event occurs |
| Event | Executes SQL statements according to a schedule |

---

## 10. Interview Questions and Answers

**1. What are database objects?**

Database objects are logical structures created inside a database to store, organize, retrieve, and process data.

**2. What are the different database objects in MySQL?**

Tables, views, indexes, stored procedures, stored functions, triggers, and events.

**3. What is a table?**

A table is a database object that stores data in rows and columns.

**4. What is a view?**

A view is a virtual table created using a `SELECT` query.

**5. Does a regular view store data separately?**

No. A regular view stores its query definition. Its result is obtained from the underlying tables when queried.

**6. What is an index?**

An index is a database object that helps retrieve records efficiently.

**7. What is a stored procedure?**

A stored procedure is a named collection of SQL statements stored in the database and executed using the `CALL` statement.

**8. What is a stored function?**

A stored function is a named database object that performs an operation and returns a value.

**9. What is the difference between a procedure and a function?**

A stored function must return a value, whereas a stored procedure does not have to return a value.

**10. What is a trigger?**

A trigger is a database object that automatically executes when a specified event occurs on a table.

**11. What are the trigger events supported by MySQL?**

`INSERT`, `UPDATE`, and `DELETE`.

**12. What is an event in MySQL?**

An event is a database object that executes SQL statements automatically according to a scheduled time or recurring schedule.

**13. What is the difference between a trigger and an event?**

A trigger executes automatically in response to a table operation, whereas an event executes according to a schedule.

**14. What is the purpose of an index?**

An index helps MySQL locate records efficiently and can improve query performance.

**15. What is the Event Scheduler?**

The Event Scheduler is a MySQL component responsible for executing scheduled events.

---

## 11. Conclusion

MySQL provides different database objects to manage and work with data.

- Tables store data.
- Views provide virtual representations of data.
- Indexes improve data retrieval.
- Stored procedures execute reusable SQL statements.
- Stored functions return values.
- Triggers respond automatically to table operations.
- Events execute scheduled tasks.

Understanding these database objects is important for working with MySQL databases and preparing for SQL interviews.
