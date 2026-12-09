# EMP Table in MySQL

## 1. Introduction

The `EMP` table stores employee-related information used throughout this MySQL repository for practising SQL queries.

It contains details such as employee ID, first name, last name, email, phone number, hire date, job ID, salary, commission percentage, manager ID, and department ID.

This table is adapted from the original `EMP` table in the Crystal Clear Oracle SQL reference.

## 2. EMP Table Structure

The `EMP` table contains the following 11 columns:

| S. No. | Column Name | MySQL Data Type | Constraint / Description |
|---|---|---|---|
| 1 | EMP_ID | INT | PRIMARY KEY |
| 2 | F_NAME | VARCHAR(50) | NOT NULL |
| 3 | L_NAME | VARCHAR(50) | NOT NULL |
| 4 | EMAIL | VARCHAR(100) | Employee email address |
| 5 | PHONE_NUMBER | VARCHAR(20) | Employee phone number |
| 6 | HIRE_DATE | DATE | NOT NULL |
| 7 | JOB_ID | VARCHAR(10) | NOT NULL |
| 8 | SALARY | DECIMAL(9,2) | Employee salary |
| 9 | COMMISSION_PCT | DECIMAL(4,2) | Commission percentage |
| 10 | MANAGER_ID | INT | Manager's employee ID |
| 11 | DEPT_ID | INT | FOREIGN KEY referencing DEPT(DEPT_ID) |

## 3. Creating the EMP Table

### Important Prerequisite

Before creating the `EMP` table, create the `DEPT` table because `EMP.DEPT_ID` references `DEPT.DEPT_ID` through a foreign key.

### CREATE TABLE Syntax

```sql
CREATE TABLE EMP
(
    EMP_ID INT,
    F_NAME VARCHAR(50) NOT NULL,
    L_NAME VARCHAR(50) NOT NULL,
    EMAIL VARCHAR(100),
    PHONE_NUMBER VARCHAR(20),
    HIRE_DATE DATE NOT NULL,
    JOB_ID VARCHAR(10) NOT NULL,
    SALARY DECIMAL(9,2),
    COMMISSION_PCT DECIMAL(4,2),
    MANAGER_ID INT,
    DEPT_ID INT,

    CONSTRAINT EMP_EMP_ID_PK PRIMARY KEY (EMP_ID),

    CONSTRAINT EMP_DEPT_FK FOREIGN KEY (DEPT_ID)
        REFERENCES DEPT(DEPT_ID)
) ENGINE = InnoDB;
```

### Explanation

- `EMP_ID`: Uniquely identifies each employee.
- `F_NAME`: Stores the employee's first name.
- `L_NAME`: Stores the employee's last name.
- `EMAIL`: Stores the employee's email address.
- `PHONE_NUMBER`: Stores the employee's phone number as text.
- `HIRE_DATE`: Stores the employee's joining date.
- `JOB_ID`: Identifies the employee's job.
- `SALARY`: Stores the employee's salary with decimal precision.
- `COMMISSION_PCT`: Stores the employee's commission value.
- `MANAGER_ID`: Stores the ID of the employee's manager.
- `DEPT_ID`: Identifies the department in which the employee works.

### Why Is PHONE_NUMBER VARCHAR(20)?

The original Oracle reference uses `NUMBER(10)` for the phone number.

In MySQL, `VARCHAR(20)` is used instead because phone numbers are identifiers, not values used for mathematical calculations. This also allows leading zeros and other phone-number formatting characters to be preserved.

### Why Is HIRE_DATE DATE?

The original Oracle table uses the `DATE` data type.

MySQL also supports `DATE`, so we retain the same logical data type.

MySQL date values are inserted in `YYYY-MM-DD` format.

### Why Is ENGINE = InnoDB Used?

InnoDB supports foreign key constraints and referential integrity in MySQL.

Therefore, it is used for this table.

## 4. Inserting Data into EMP

The original Oracle reference contains 19 employee records.

The following INSERT statements preserve those employee records while using MySQL-compatible date formats.

### Record 1

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, EMAIL, PHONE_NUMBER, DEPT_ID, JOB_ID, SALARY, HIRE_DATE)
VALUES
(1, 'Akash', 'Pandey', 'akash@gmail.com', '9997766', 21, 'AD_PRES', 34000.00, '2012-03-29');
```

### Record 2

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, EMAIL, PHONE_NUMBER, DEPT_ID, MANAGER_ID, JOB_ID, SALARY, HIRE_DATE)
VALUES
(2, 'Prabhakaran', 'Ganeshan', 'pk@gmail.com', '77665522', 22, 100, 'AD_VP', 45000.00, '2012-05-25');
```

### Record 3

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, EMAIL, PHONE_NUMBER, DEPT_ID, MANAGER_ID, JOB_ID, SALARY, COMMISSION_PCT, HIRE_DATE)
VALUES
(3, 'DEEP', 'Nair', 'deep@gmail.com', '876297', 24, 101, 'AD_VP', 55000.00, 0.50, '2012-04-19');
```

### Record 4

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, EMAIL, PHONE_NUMBER, DEPT_ID, JOB_ID, SALARY, COMMISSION_PCT, HIRE_DATE)
VALUES
(4, 'Ashwin', 'K', 'ash@gmail.com', '66554433', 110, 'IT_PROG', 36000.00, 0.75, '2011-02-27');
```

### Record 5

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, EMAIL, PHONE_NUMBER, DEPT_ID, MANAGER_ID, JOB_ID, SALARY, COMMISSION_PCT, HIRE_DATE)
VALUES
(5, 'John', 'Williams', 'sfda@gmail.com', '7456465', 25, 110, 'IT_PROG', 18000.00, 1.50, '2010-12-15');
```

### Record 6

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, EMAIL, PHONE_NUMBER, DEPT_ID, JOB_ID, SALARY, COMMISSION_PCT, HIRE_DATE)
VALUES
(7, 'Shashi', 'Raj', 'Sac@gmail.com', '9575673', 22, 'ST_MAN', 85000.00, 1.20, '2010-08-25');
```

### Record 7

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, EMAIL, PHONE_NUMBER, DEPT_ID, JOB_ID, SALARY, COMMISSION_PCT, HIRE_DATE)
VALUES
(8, 'Andy', 'J', 'And@gmail.com', '8579452', 22, 'ST_CLERK', 28500.00, 0.90, '2012-08-28');
```

### Record 8

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, EMAIL, PHONE_NUMBER, DEPT_ID, MANAGER_ID, JOB_ID, SALARY, COMMISSION_PCT, HIRE_DATE)
VALUES
(9, 'Daniel', 'King', 'sas@gmail.com', '5423424', 23, 117, 'ST_CLERK', 12000.00, 1.20, '2010-06-24');
```

### Record 9

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, EMAIL, PHONE_NUMBER, DEPT_ID, MANAGER_ID, JOB_ID, SALARY, COMMISSION_PCT, HIRE_DATE)
VALUES
(10, 'Adam', 'Sam', 'adam@gmail.com', '325674', 110, 196, 'ST_CLERK', 53000.00, 1.20, '2007-04-16');
```

### Record 10

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, EMAIL, PHONE_NUMBER, DEPT_ID, MANAGER_ID, JOB_ID, SALARY, COMMISSION_PCT, HIRE_DATE)
VALUES
(11, 'Meghana', 'Devraj', 'Meg@gmail.com', '3453424', 24, 165, 'ST_CLERK', 53000.00, 1.20, '2008-10-25');
```

### Record 11

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, EMAIL, PHONE_NUMBER, DEPT_ID, MANAGER_ID, JOB_ID, SALARY, COMMISSION_PCT, HIRE_DATE)
VALUES
(12, 'Madavan', 'Manish', 'mad@gmail.com', '4353213', 23, 198, 'SA_MAN', 25000.00, 0.30, '2008-12-30');
```

### Record 12

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, EMAIL, PHONE_NUMBER, DEPT_ID, MANAGER_ID, JOB_ID, SALARY, COMMISSION_PCT, HIRE_DATE)
VALUES
(13, 'Braven', 'Bhupathi', 'Brav@gmail.com', '12342231', 22, 114, 'SA_REP', 45500.00, 0.20, '2008-09-27');
```

### Record 13

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, EMAIL, PHONE_NUMBER, DEPT_ID, JOB_ID, SALARY, COMMISSION_PCT, HIRE_DATE)
VALUES
(14, 'Mamatha', 'T', 'Mam@gmail.com', '53434334', 23, 'SA_REP', 46000.00, 0.20, '2010-07-25');
```

### Record 14

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, EMAIL, PHONE_NUMBER, DEPT_ID, JOB_ID, SALARY, COMMISSION_PCT, HIRE_DATE)
VALUES
(15, 'Savitha', 'Singh', 'savi@gmail.com', '3443333', 24, 'SA_REP', 12000.00, 0.15, '2010-02-23');
```

### Record 15

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, EMAIL, PHONE_NUMBER, DEPT_ID, JOB_ID, SALARY, COMMISSION_PCT, HIRE_DATE)
VALUES
(16, 'Mrudul', 'Kumar', 'mru@gmail.com', '322378445', 23, 'AD_ASST', 19500.00, 1.20, '2010-04-30');
```

### Record 16

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, EMAIL, PHONE_NUMBER, DEPT_ID, JOB_ID, SALARY, COMMISSION_PCT, HIRE_DATE)
VALUES
(17, 'Pankaj', 'patel', 'pap@gmail.com', '322378445', 22, 'MD_MAN', 39500.00, 1.20, '2010-04-23');
```

### Record 17

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, EMAIL, PHONE_NUMBER, DEPT_ID, JOB_ID, SALARY, COMMISSION_PCT, HIRE_DATE)
VALUES
(18, 'Janardhan', 'Tohn', 'Tohn@gmail.com', '322378445', 22, 'MD_REP', 29500.00, 1.20, '2011-05-28');
```

### Record 18

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, EMAIL, PHONE_NUMBER, DEPT_ID, JOB_ID, SALARY, COMMISSION_PCT, HIRE_DATE)
VALUES
(19, 'Sardhar', 'L', 'Sar@gmail.com', '322378445', 110, 'AC_MGR', 29500.00, 1.20, '2010-04-29');
```

### Record 19

```sql
INSERT INTO EMP
(EMP_ID, F_NAME, L_NAME, EMAIL, PHONE_NUMBER, DEPT_ID, JOB_ID, SALARY, COMMISSION_PCT, HIRE_DATE)
VALUES
(20, 'Jinnath', 'Whala', 'jinn@gmail.com', '322378445', 110, 'AC_ACCOUNT', 9500.00, 1.20, '2010-04-30');
```

## 5. Viewing the EMP Table

To retrieve all employee records:

```sql
SELECT * FROM EMP;
```

To retrieve selected columns:

```sql
SELECT EMP_ID, F_NAME, L_NAME, SALARY
FROM EMP;
```

## 6. Checking the Table Structure

To view the columns and their data types:

```sql
DESC EMP;
```

To view the complete table creation statement:

```sql
SHOW CREATE TABLE EMP;
```

## 7. Checking the Number of Records

```sql
SELECT COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP;
```

Expected output:

| TOTAL_EMPLOYEES |
|---:|
| 19 |

## 8. Understanding the Relationship with DEPT

The `EMP` table is related to the `DEPT` table through the `DEPT_ID` column.

```text
DEPT TABLE                         EMP TABLE

DEPT_ID (PRIMARY KEY)              DEPT_ID (FOREIGN KEY)
        |                                  |
        |                                  |
        └──────────────┬───────────────────┘
                       |
                Department Relationship
```

- `DEPT.DEPT_ID` is the primary key.
- `EMP.DEPT_ID` is the foreign key.
- One department can have multiple employees.
- An employee's department ID must exist in the parent `DEPT` table, unless the foreign key column is NULL.

## 9. Important Notes

1. The original Oracle reference contains 19 employee records.
2. Employee IDs are `1, 2, 3, 4, 5, 7, 8, ... 20`. Employee ID `6` is not present in the original sample data.
3. `EMP_ID` is the primary key and cannot contain duplicate or NULL values.
4. `F_NAME`, `L_NAME`, `HIRE_DATE`, and `JOB_ID` are defined as NOT NULL.
5. `MANAGER_ID`, `COMMISSION_PCT`, and other optional columns can contain NULL values.
6. The phone number is stored using `VARCHAR(20)` in this MySQL version.
7. The date values have been converted into MySQL's `YYYY-MM-DD` format.
8. The foreign key requires the referenced department records to exist before inserting employee records.

## 10. Quick Revision

| Property | Details |
|---|---|
| Table Name | EMP |
| Total Columns | 11 |
| Total Records | 19 |
| Primary Key | EMP_ID |
| Foreign Key | DEPT_ID |
| Referenced Table | DEPT |
| Storage Engine | InnoDB |

The `EMP` table is one of the three common practice tables used throughout this repository.

It will be used for practising SQL queries involving employee information, salary analysis, filtering, sorting, functions, grouping, subqueries, and joins.
