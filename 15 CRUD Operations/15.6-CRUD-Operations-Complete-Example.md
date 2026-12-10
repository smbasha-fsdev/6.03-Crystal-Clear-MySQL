# CRUD Operations – Complete Example in MySQL

## 1. Introduction

CRUD represents the four fundamental operations performed on database records.

CRUD stands for:

| Letter | Operation | MySQL Statement | Purpose |
|---|---|---|---|
| C | Create | INSERT | Adds new records. |
| R | Read | SELECT | Retrieves existing records. |
| U | Update | UPDATE | Modifies existing records. |
| D | Delete | DELETE | Removes existing records. |

These four operations are used in almost every database-driven application.

For example, an employee management application may allow users to:

- Add a new employee.
- View employee details.
- Change an employee's information.
- Remove an employee record.

All these activities are performed using CRUD operations.

## 2. Understanding CRUD Using the EMP Table

Throughout this document, we use the established `EMP` table from our MySQL practice database.

The EMP table contains the following columns:

| Column | Purpose |
|---|---|
| `EMP_ID` | Employee identification number. |
| `F_NAME` | Employee's first name. |
| `L_NAME` | Employee's last name. |
| `EMAIL` | Employee's email address. |
| `PHONE_NUMBER` | Employee's phone number. |
| `HIRE_DATE` | Employee's joining date. |
| `JOB_ID` | Employee's job identification. |
| `SALARY` | Employee's salary. |
| `COMMISSION_PCT` | Employee's commission percentage. |
| `MANAGER_ID` | Employee's manager identification number. |
| `DEPT_ID` | Employee's department identification number. |

We will understand how the four CRUD operations work with this table.

**Important:** The examples involving data modification use placeholders. Replace them with valid values only when performing an actual operation. The examples do not invent additional employee records or alter the established practice data.

## 3. CREATE Operation – INSERT

The Create operation adds new records to an existing table.

MySQL uses the INSERT statement for this operation.

### 3.1 Syntax

```sql
INSERT INTO table_name
(column1, column2, column3)
VALUES
(value1, value2, value3);
```

### 3.2 Example Using EMP

The EMP table has 11 columns. The following template includes all of them:

```sql
INSERT INTO EMP
(
    EMP_ID,
    F_NAME,
    L_NAME,
    EMAIL,
    PHONE_NUMBER,
    HIRE_DATE,
    JOB_ID,
    SALARY,
    COMMISSION_PCT,
    MANAGER_ID,
    DEPT_ID
)
VALUES
(
    ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?
);
```

The question marks represent parameters that must be supplied when executing a prepared statement.

For a direct SQL statement, replace the placeholders with valid values that satisfy the table's data types, constraints, and relationships.

### 3.3 Explanation

1. `INSERT INTO EMP` identifies the target table.
2. The column list specifies where the values should be stored.
3. `VALUES` introduces the data to insert.
4. Each supplied value corresponds to its respective column.
5. MySQL checks the applicable constraints.
6. If the insertion succeeds, a new row is added.

### 3.4 Important Points

- INSERT adds new records.
- It does not normally modify existing records.
- The target table must already exist.
- Values must satisfy the table's constraints.
- Multiple rows can also be inserted using one INSERT statement.

## 4. READ Operation – SELECT

The Read operation retrieves existing records from a table.

MySQL uses the SELECT statement for this operation.

### 4.1 Retrieve All Employee Records

```sql
SELECT *
FROM EMP;
```

### Explanation

- `SELECT` requests data retrieval.
- `*` represents all columns.
- `FROM EMP` specifies the source table.

This query retrieves all rows and columns from EMP.

### 4.2 Retrieve Specific Columns

```sql
SELECT F_NAME, L_NAME, SALARY
FROM EMP;
```

This query retrieves only the first name, last name, and salary of employees.

### 4.3 Retrieve a Specific Employee

```sql
SELECT *
FROM EMP
WHERE EMP_ID = 10;
```

This retrieves the employee record whose employee ID is 10.

### 4.4 Retrieve Employees Based on a Condition

```sql
SELECT F_NAME, L_NAME, SALARY
FROM EMP
WHERE SALARY > 30000;
```

This retrieves employees whose salary is greater than 30000.

### 4.5 Sort Employee Records

```sql
SELECT F_NAME, L_NAME, SALARY
FROM EMP
ORDER BY SALARY DESC;
```

This displays employee information sorted by salary in descending order.

### 4.6 Important Points

- SELECT retrieves existing data.
- WHERE filters rows.
- ORDER BY sorts the result.
- JOIN can retrieve related information from multiple tables.
- A normal SELECT statement does not modify the original table records.

## 5. UPDATE Operation – UPDATE

The Update operation modifies existing records.

MySQL uses the UPDATE statement for this operation.

### 5.1 Syntax

```sql
UPDATE table_name
SET column_name = new_value
WHERE condition;
```

### 5.2 Example Using EMP

Suppose we need to change the salary of a particular employee.

```sql
UPDATE EMP
SET SALARY = <new_salary>
WHERE EMP_ID = <existing_emp_id>;
```

Replace the placeholders with valid values for the intended employee.

### 5.3 Explanation

1. `UPDATE EMP` identifies the target table.
2. `SET` specifies the column to modify.
3. `SALARY = <new_salary>` assigns the new salary.
4. `WHERE` identifies the employee whose record should be updated.
5. MySQL modifies the matching record or records.

### 5.4 Updating Multiple Columns

```sql
UPDATE EMP
SET SALARY = <new_salary>,
    PHONE_NUMBER = '<new_phone_number>'
WHERE EMP_ID = <existing_emp_id>;
```

This modifies two columns in the matching employee record.

### 5.5 Updating Multiple Rows

```sql
UPDATE EMP
SET SALARY = <new_salary>
WHERE DEPT_ID = <department_id>;
```

This updates every employee whose department ID matches the specified value.

### 5.6 Important Points

- UPDATE modifies existing records.
- SET specifies the new values.
- WHERE identifies the rows to modify.
- One statement can update multiple columns.
- One statement can update multiple rows.
- Omitting WHERE updates all rows in the table.

## 6. DELETE Operation – DELETE

The Delete operation removes existing records from a table.

MySQL uses the DELETE statement for this operation.

### 6.1 Syntax

```sql
DELETE FROM table_name
WHERE condition;
```

### 6.2 Example Using EMP

Suppose we need to remove a particular employee record.

```sql
DELETE FROM EMP
WHERE EMP_ID = <existing_emp_id>;
```

Replace the placeholder with the ID of the intended employee.

### 6.3 Explanation

1. `DELETE FROM EMP` identifies the target table.
2. `WHERE` specifies the condition.
3. MySQL identifies the matching row or rows.
4. The matching records are removed from the table.

### 6.4 Delete Multiple Rows

```sql
DELETE FROM EMP
WHERE DEPT_ID = <department_id>;
```

This removes every employee record matching the specified department ID.

### 6.5 DELETE Without WHERE

```sql
DELETE FROM EMP;
```

This removes all rows from EMP while retaining the table structure.

**Warning:** Execute this statement only when deleting every record is genuinely intended.

### 6.6 Important Points

- DELETE removes existing records.
- WHERE identifies the rows to remove.
- One statement can delete multiple rows.
- Omitting WHERE deletes all rows.
- The table structure remains after DELETE.
- Foreign key constraints may prevent deletion of referenced records.

## 7. Complete CRUD Operation Flow

The following sequence shows how CRUD operations can be used in an employee management application.

<CodeBlock language="mermaid" editable>
flowchart TD
    A["Start"] --> B["CREATE - INSERT"]
    B --> C["Add a new employee record"]
    C --> D["READ - SELECT"]
    D --> E["Retrieve employee information"]
    E --> F["UPDATE - UPDATE"]
    F --> G["Modify employee information"]
    G --> H["READ - SELECT"]
    H --> I["Verify the updated information"]
    I --> J["DELETE - DELETE"]
    J --> K["Remove the selected employee record"]
    K --> L["End"]
</CodeBlock>

### Explanation of the Flow

1. **Create:** Add a new employee record using INSERT.
2. **Read:** Retrieve employee information using SELECT.
3. **Update:** Modify existing employee information using UPDATE.
4. **Read again:** Verify the updated information using SELECT.
5. **Delete:** Remove the intended record using DELETE.

This is a conceptual application workflow. The examples in this document are independent SQL templates, not a sequence that should be executed against the established practice records.

## 8. Difference Between All Four CRUD Operations

| Feature | CREATE | READ | UPDATE | DELETE |
|---|---|---|---|---|
| SQL statement | INSERT | SELECT | UPDATE | DELETE |
| Purpose | Add records | Retrieve records | Modify records | Remove records |
| Adds new rows | Yes | No | No | No |
| Reads existing rows | No, not as its main purpose | Yes | No, not as its main purpose | No, not as its main purpose |
| Changes stored rows | Adds rows | No | Changes existing rows | Removes rows |
| WHERE clause | Not used in basic INSERT syntax | Optional | Optional | Optional |
| Main keyword | VALUES | SELECT | SET | DELETE FROM |

## 9. CRUD and SQL Command Categories

CRUD describes four data operations, while SQL command categories classify statements based on their purpose.

| CRUD Operation | SQL Statement | SQL Category |
|---|---|---|
| Create | INSERT | DML |
| Read | SELECT | DQL |
| Update | UPDATE | DML |
| Delete | DELETE | DML |

### Important Difference

- CRUD describes what we do with database records.
- SQL command categories classify the SQL statements used to perform database operations.

Therefore, CRUD and SQL command categories are related, but they are not the same classification system.

## 10. CRUD Operations in Real-Time Applications

CRUD operations are used in many real-world applications.

### 10.1 Employee Management System

| Requirement | CRUD Operation | SQL Statement |
|---|---|---|
| Add a new employee | Create | INSERT |
| View employee details | Read | SELECT |
| Change employee salary | Update | UPDATE |
| Remove an employee | Delete | DELETE |

### 10.2 Student Management System

| Requirement | CRUD Operation | SQL Statement |
|---|---|---|
| Register a student | Create | INSERT |
| View student details | Read | SELECT |
| Update student information | Update | UPDATE |
| Remove a student record | Delete | DELETE |

### 10.3 E-Commerce Application

| Requirement | CRUD Operation | SQL Statement |
|---|---|---|
| Add a product | Create | INSERT |
| View products | Read | SELECT |
| Update product details | Update | UPDATE |
| Remove a product | Delete | DELETE |

The same four operations are used across many application domains.

## 11. Important Safety Practices

CRUD operations can change important database information. Therefore, they should be performed carefully.

### 11.1 Verify Before UPDATE

Run SELECT using the intended WHERE condition before executing UPDATE.

### 11.2 Verify Before DELETE

Retrieve the matching records using SELECT before deleting them.

### 11.3 Use WHERE Carefully

An incorrect condition may update or delete unintended records.

### 11.4 Understand Transactions

InnoDB supports transactions. Use START TRANSACTION, COMMIT, and ROLLBACK appropriately when changes need transactional control.

### 11.5 Understand Foreign Key Relationships

Before deleting or changing referenced values, check the relationships between parent and child tables.

### 11.6 Do Not Assume Every Operation Can Be Undone

An operation that has already been committed cannot ordinarily be reversed using ROLLBACK. Use backups and appropriate recovery procedures when necessary.

## 12. Common Interview Questions and Answers

### Q1. What is CRUD?

**Answer:** CRUD stands for Create, Read, Update, and Delete. These are the four fundamental operations used to manage records in a database.

### Q2. Which SQL statements are used in CRUD?

**Answer:**

- Create – INSERT
- Read – SELECT
- Update – UPDATE
- Delete – DELETE

### Q3. Is CRUD a SQL command category?

**Answer:** No. CRUD is a set of fundamental data operations. SQL command categories such as DDL, DML, DQL, DCL, and TCL classify SQL statements according to their purpose.

### Q4. Which CRUD operation is used to add new records?

**Answer:** Create, using INSERT.

### Q5. Which CRUD operation is used to retrieve records?

**Answer:** Read, using SELECT.

### Q6. Which CRUD operation is used to modify existing records?

**Answer:** Update, using UPDATE.

### Q7. Which CRUD operation is used to remove existing records?

**Answer:** Delete, using DELETE.

### Q8. What is the difference between INSERT and UPDATE?

**Answer:** INSERT adds new rows, whereas UPDATE modifies values in existing rows.

### Q9. What is the difference between DELETE and TRUNCATE?

**Answer:** DELETE is a DML statement that can remove selected rows using WHERE. TRUNCATE is a DDL statement that removes all rows and causes an implicit commit in MySQL.

### Q10. What happens if we execute UPDATE without WHERE?

**Answer:** All rows in the specified table are updated.

### Q11. What happens if we execute DELETE without WHERE?

**Answer:** All rows in the specified table are deleted, but the table structure remains.

### Q12. Can SELECT modify database records?

**Answer:** A normal SELECT statement retrieves records without modifying the original table data.

### Q13. Can CRUD operations be performed through an application?

**Answer:** Yes. Applications use database queries or database APIs to perform CRUD operations.

### Q14. Why are CRUD operations important in application development?

**Answer:** CRUD operations allow applications to create, display, modify, and remove stored information. They form the foundation of database-driven application functionality.

### Q15. Which CRUD operations belong to DML?

**Answer:** INSERT, UPDATE, and DELETE are DML statements. SELECT is generally classified as DQL.

## 13. Conclusion

CRUD operations form the foundation of database record management.

MySQL provides four primary statements to perform these operations:

- **INSERT** adds new records.
- **SELECT** retrieves existing records.
- **UPDATE** modifies existing records.
- **DELETE** removes existing records.

Understanding these operations, their syntax, conditions, and practical usage is essential for working with MySQL databases and developing database-driven applications.

CRUD operations are fundamental concepts for every SQL learner and are frequently used in real-world software development.
