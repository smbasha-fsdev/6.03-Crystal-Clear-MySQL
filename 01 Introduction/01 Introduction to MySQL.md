# Introduction to MySQL

## 1. What is Data?

**Data** is a collection of raw facts and figures that can be processed to obtain meaningful information.

Examples:

- Student name
- Student ID
- Employee salary
- Product price
- Customer address
- Date of birth

## 2. What is a Database?

A **Database** is an organized collection of related data that can be stored, accessed, managed, and updated efficiently.

**Example:**

A college database may contain information about:

- Students
- Faculty members
- Courses
- Departments
- Examination results

## 3. What is DBMS?

**DBMS (Database Management System)** is software used to create, store, retrieve, update, and manage data in a database.

**Examples:**
- MySQL
- Oracle Database
- Microsoft SQL Server
- PostgreSQL
- SQLite

## 4. What is RDBMS?

**RDBMS (Relational Database Management System)** is a type of DBMS that stores data in the form of tables consisting of rows and columns.

In an RDBMS:

- Data is stored in tables.
- Each table contains rows and columns.
- Rows represent records.
- Columns represent attributes.
- Relationships can be established between tables using keys.

**Examples:**
- MySQL
- Oracle Database
- Microsoft SQL Server
- PostgreSQL

## 5. What is MySQL?

**MySQL** is an open-source Relational Database Management System (RDBMS) that uses SQL (Structured Query Language) to store, retrieve, manipulate, and manage data.

MySQL organizes data into tables and allows users to establish relationships between tables.

**Example:**

A company database may contain the following tables:

1. EMP — stores employee information.
2. DEPT — stores department information.
3. J_GRADE — stores job grade information.

These tables can be related to retrieve meaningful information using SQL queries.

## 6. What is SQL?

**SQL (Structured Query Language)** is a standard language used to communicate with relational database management systems.

SQL is used to:

- Create databases and tables.
- Insert records into tables.
- Retrieve records from tables.
- Update existing records.
- Delete records.
- Control access to database objects.
- Manage database transactions.

## 7. Difference Between DBMS and RDBMS

| DBMS | RDBMS |
|---|---|
| DBMS stands for Database Management System. | RDBMS stands for Relational Database Management System. |
| It is software used to manage databases. | It is a type of DBMS based on the relational model. |
| It may store data in different formats. | It stores data in tables consisting of rows and columns. |
| Relationships between tables are not a defining requirement. | Relationships between tables can be established using keys. |
| Examples include file-based database systems. | Examples include MySQL, Oracle Database, and PostgreSQL. |

## 8. What is a Table?

A **Table** is a database object used to store related data in rows and columns.

**Example: EMP Table**

| EMPNO | ENAME | JOB | SAL |
|---:|---|---|---:|
| 101 | ALLEN | SALESMAN | 1600 |
| 102 | SMITH | CLERK | 800 |
| 103 | KING | PRESIDENT | 5000 |

## 9. What is a Row?

A **Row** is a horizontal collection of related values representing a single record in a table.

For example, in the EMP table:

| EMPNO | ENAME | JOB | SAL |
|---:|---|---|---:|
| 101 | ALLEN | SALESMAN | 1600 |

The above record represents one employee.

A row is also called a **Record** or **Tuple**.

## 10. What is a Column?

A **Column** is a vertical collection of values representing a particular attribute of a table.

For example, in the EMP table:

| ENAME |
|---|
| ALLEN |
| SMITH |
| KING |

The ENAME column stores employee names.

A column is also called an **Attribute** or **Field**.

## 11. What is a Primary Key?

A **Primary Key** is a column or combination of columns that uniquely identifies each record in a table.

Characteristics:

- A primary key must contain unique values.
- A primary key cannot contain NULL values.
- A table can have only one primary key constraint.
- A primary key can consist of one or multiple columns.

**Example:** In the EMP table, EMPNO can be used as the primary key because each employee has a unique employee number.

## 12. What is a Foreign Key?

A **Foreign Key** is a column or combination of columns in one table that references a primary key or a suitable unique key in another table.

It is used to establish relationships between tables and maintain referential integrity.

**Example:**

- DEPTNO is the primary key in the DEPT table.
- DEPTNO can be a foreign key in the EMP table.

This relationship connects employees with their departments.

## 13. What is the Difference Between MySQL and SQL?

| MySQL | SQL |
|---|---|
| MySQL is an RDBMS. | SQL is a query language. |
| It is used to store and manage relational data. | It is used to communicate with relational databases. |
| It provides an environment for managing databases. | It provides commands to create, retrieve, modify, and manage data. |
