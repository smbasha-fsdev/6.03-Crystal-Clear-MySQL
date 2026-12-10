# 15.1 Introduction to CRUD Operations in MySQL

## 1. What Are CRUD Operations?

CRUD represents the four basic operations performed on data in a database.

CRUD stands for:

1. **C – Create**
2. **R – Read**
3. **U – Update**
4. **D – Delete**

These operations allow applications to create, retrieve, modify, and remove data stored in a database.

In simple words:

- Create – Add new data.
- Read – Retrieve existing data.
- Update – Modify existing data.
- Delete – Remove existing data.

CRUD operations are fundamental to almost every application that stores and manages information.

## 2. Why Are CRUD Operations Required?

Consider an employee management application.

The application needs to perform different operations on employee information.

For example:

- Add a new employee.
- Display employee details.
- Change an employee's salary.
- Remove an employee record when required.

These activities are performed using CRUD operations.

Without CRUD operations, applications would not be able to manage stored information effectively.

## 3. Four CRUD Operations in MySQL

MySQL provides SQL statements to perform each CRUD operation.

| CRUD Operation | Meaning | MySQL Statement | SQL Category |
|---|---|---|---|
| Create | Insert new records | INSERT | DML |
| Read | Retrieve records | SELECT | DQL |
| Update | Modify existing records | UPDATE | DML |
| Delete | Remove records | DELETE | DML |

**Important:** CRUD is a general database concept, not an SQL command category.

CREATE in CRUD means adding a new record using INSERT. It does not mean creating a database or table using the CREATE statement.

## 4. Understanding Each CRUD Operation

### 4.1 Create – INSERT

Create means adding new records to a database table.

In MySQL, the `INSERT` statement is used to add records.

Example syntax:

```sql
INSERT INTO table_name
(column1, column2, column3)
VALUES
(value1, value2, value3);
```

For example, an application can use INSERT to add a new employee record to the `EMP` table.

The actual values must satisfy the table's column definitions and constraints.

### 4.2 Read – SELECT

Read means retrieving existing records from a database table.

In MySQL, the `SELECT` statement is used to retrieve data.

Example syntax:

```sql
SELECT column1, column2
FROM table_name;
```

To retrieve all columns:

```sql
SELECT *
FROM table_name;
```

For example, we can retrieve employee names and salaries from the existing `EMP` table:

```sql
SELECT F_NAME, L_NAME, SALARY
FROM EMP;
```

This query displays the first name, last name, and salary of employees.

### 4.3 Update – UPDATE

Update means modifying existing records in a database table.

In MySQL, the `UPDATE` statement is used to modify existing data.

Example syntax:

```sql
UPDATE table_name
SET column_name = new_value
WHERE condition;
```

For example, an application may update an employee's salary.

The WHERE condition identifies which record should be modified.

**Important:** Without a WHERE condition, an UPDATE statement can modify every row in the table.

### 4.4 Delete – DELETE

Delete means removing existing records from a database table.

In MySQL, the `DELETE` statement is used to remove records.

Example syntax:

```sql
DELETE FROM table_name
WHERE condition;
```

For example, an application may delete an employee record when removal is authorized.

The WHERE condition identifies which record should be deleted.

**Important:** Without a WHERE condition, DELETE can remove every row from the table.

## 5. CRUD Operations Using the EMP Table

We will use the established `EMP` table to understand CRUD operations.

The `EMP` table contains employee information such as:

- EMP_ID
- F_NAME
- L_NAME
- EMAIL
- PHONE_NUMBER
- HIRE_DATE
- JOB_ID
- SALARY
- COMMISSION_PCT
- MANAGER_ID
- DEPT_ID

### 5.1 Create – Add a Record

The INSERT statement adds a new employee record.

General syntax:

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, EMAIL, PHONE_NUMBER,
 HIRE_DATE, JOB_ID, SALARY, COMMISSION_PCT,
 MANAGER_ID, DEPT_ID)
VALUES
(<new_emp_id>, '<first_name>', '<last_name>',
 '<email>', '<phone_number>', '<hire_date>',
 '<job_id>', <salary>, <commission_pct>,
 <manager_id>, <dept_id>);
```

The placeholders must be replaced with valid values that satisfy the actual table schema and constraints.

### 5.2 Read – Retrieve Records

Retrieve employee details:

```sql
SELECT *
FROM EMP;
```

Retrieve selected employee information:

```sql
SELECT EMP_ID, F_NAME, L_NAME, SALARY
FROM EMP;
```

Retrieve employees belonging to a particular department:

```sql
SELECT EMP_ID, F_NAME, L_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID = <department_id>;
```

### 5.3 Update – Modify a Record

General syntax:

```sql
UPDATE EMP
SET SALARY = <new_salary>
WHERE EMP_ID = <existing_emp_id>;
```

The condition identifies the employee whose salary must be updated.

### 5.4 Delete – Remove a Record

General syntax:

```sql
DELETE FROM EMP
WHERE EMP_ID = <existing_emp_id>;
```

The condition identifies the employee record to be removed.

**Safety:** The INSERT, UPDATE, and DELETE statements above are templates. Do not execute them with arbitrary values. Use valid records and approved changes when practising.

## 6. CRUD Operations in Real-World Applications

CRUD operations are used in many applications.

| Application | Create | Read | Update | Delete |
|---|---|---|---|---|
| Employee Management | Add employee | View employee | Change employee details | Remove employee |
| Banking | Create account | View account details | Update account details | Close or remove account records according to policy |
| Shopping | Add product | View product | Update product details | Remove product |
| Student Management | Register student | View student | Update student details | Remove student |
| Library Management | Add book | Search books | Update book information | Remove book |

## 7. CRUD Operations and SQL Command Categories

CRUD operations use statements from different SQL command categories.

| CRUD | SQL Statement | SQL Category |
|---|---|---|
| Create | INSERT | DML |
| Read | SELECT | DQL |
| Update | UPDATE | DML |
| Delete | DELETE | DML |

Remember:

- CRUD is a data-management concept.
- DML and DQL are SQL command categories.
- CRUD operations are performed using SQL statements.

## 8. CRUD vs CREATE TABLE

The word Create in CRUD and the SQL CREATE statement have different meanings.

| Create in CRUD | CREATE TABLE in SQL |
|---|---|
| Adds a new record to an existing table. | Creates a new table structure. |
| Uses INSERT. | Uses CREATE TABLE. |
| Works with table data. | Defines a database object. |

Example of creating a record:

```sql
INSERT INTO EMP
(EMP_ID, F_NAME)
VALUES
(<new_emp_id>, '<first_name>');
```

This is only a partial illustration; actual execution must satisfy the remaining required columns and constraints.

Example of creating a table:

```sql
CREATE TABLE table_name
(
    column1 INT,
    column2 VARCHAR(50)
);
```

The first example performs the Create operation in CRUD.

The second example creates a database table.

## 9. Important Points to Remember

1. CRUD stands for Create, Read, Update, and Delete.
2. CRUD operations are used to manage database records.
3. INSERT performs the Create operation.
4. SELECT performs the Read operation.
5. UPDATE performs the Update operation.
6. DELETE performs the Delete operation.
7. CRUD is a general database concept, not an SQL command category.
8. Create in CRUD does not mean CREATE TABLE.
9. SELECT belongs to DQL in the command classification used in this documentation.
10. INSERT, UPDATE, and DELETE belong to DML.
11. WHERE conditions are important when updating or deleting specific records.
12. Always verify the target records before executing UPDATE or DELETE.

## 10. Common Mistakes and Misunderstandings

### Mistake 1: Thinking CRUD is an SQL command category

CRUD is a general concept describing four basic data operations.

### Mistake 2: Thinking CREATE in CRUD means CREATE TABLE

Create in CRUD means adding a new record using INSERT.

### Mistake 3: Thinking SELECT belongs to DML in this documentation

SELECT is classified separately under DQL.

### Mistake 4: Forgetting the WHERE condition

An UPDATE or DELETE statement without a WHERE condition can affect every row in the table.

### Mistake 5: Thinking DELETE and DROP are the same

DELETE removes records from a table. DROP removes a database object such as a table.

## 11. Interview Questions and Answers

**Q1. What are CRUD operations?**

CRUD represents four basic database operations: Create, Read, Update, and Delete.

**Q2. What does CRUD stand for?**

- C – Create
- R – Read
- U – Update
- D – Delete

**Q3. Which SQL statement is used for Create in CRUD?**

INSERT.

**Q4. Which SQL statement is used for Read?**

SELECT.

**Q5. Which SQL statement is used for Update?**

UPDATE.

**Q6. Which SQL statement is used for Delete?**

DELETE.

**Q7. Is CRUD an SQL command category?**

No. CRUD is a general concept used to describe basic data-management operations.

**Q8. What is the difference between Create in CRUD and CREATE TABLE?**

Create in CRUD adds a record using INSERT, whereas CREATE TABLE creates a new table structure.

**Q9. What is the difference between DELETE and DROP?**

DELETE removes records from a table, whereas DROP removes a database object.

**Q10. Why is CRUD important in application development?**

CRUD allows applications to create, retrieve, modify, and remove the data they manage.
