# EMP Table in MySQL

## 1. Introduction

The `EMP` table stores employee details and is used for practising SQL queries.

This table is adapted from the original `02-EMP.sql` file in the Crystal Clear Oracle SQL reference.

- Original table name: `EMP`
- Total columns: 11
- Total employee records: 19
- Primary key: `EMP_ID`
- Foreign key: `DEPT_ID`
- Referenced table: `DEPT`

## 2. EMP Table Structure

The original Oracle EMP table contains the following 11 columns. All columns are retained in this MySQL version.

| S.No. | Column Name | Oracle Data Type | MySQL Data Type | Description |
|---:|---|---|---|---|
| 1 | EMP_ID | NUMBER(6) | INT | Employee ID |
| 2 | F_NAME | VARCHAR2(50) | VARCHAR(50) | Employee first name |
| 3 | L_NAME | VARCHAR2(50) | VARCHAR(50) | Employee last name |
| 4 | EMAIL | VARCHAR2(100) | VARCHAR(100) | Employee email |
| 5 | PHONE_NUMBER | NUMBER(10) | VARCHAR(10) | Employee phone number |
| 6 | HIRE_DATE | DATE | DATE | Employee joining date |
| 7 | JOB_ID | VARCHAR2(10) | VARCHAR(10) | Employee job ID |
| 8 | SALARY | NUMBER(9,2) | DECIMAL(9,2) | Employee salary |
| 9 | COMMISSION_PCT | NUMBER(4,2) | DECIMAL(4,2) | Commission percentage |
| 10 | MANAGER_ID | NUMBER(6) | INT | Manager ID |
| 11 | DEPT_ID | NUMBER(4) | INT | Department ID |

### Important Notes

- `EMP_ID` uniquely identifies each employee.
- `F_NAME`, `L_NAME`, `HIRE_DATE`, and `JOB_ID` are defined as `NOT NULL`.
- `EMP_ID` is the primary key.
- `DEPT_ID` is a foreign key referencing `DEPT(DEPT_ID)`.
- `PHONE_NUMBER` is stored as `VARCHAR(10)` in MySQL because phone numbers are identifiers, not values used for arithmetic.
- `SALARY` and `COMMISSION_PCT` use `DECIMAL` to retain decimal values accurately.

## 3. Creating the EMP Table

**Important:** Create and insert records into the `DEPT` table before creating the `EMP` table because `EMP.DEPT_ID` references `DEPT.DEPT_ID`.

### SQL Query

```sql
CREATE TABLE EMP
(
    EMP_ID INT,
    F_NAME VARCHAR(50) NOT NULL,
    L_NAME VARCHAR(50) NOT NULL,
    EMAIL VARCHAR(100),
    PHONE_NUMBER VARCHAR(10),
    HIRE_DATE DATE NOT NULL,
    JOB_ID VARCHAR(10) NOT NULL,
    SALARY DECIMAL(9,2),
    COMMISSION_PCT DECIMAL(4,2),
    MANAGER_ID INT,
    DEPT_ID INT,
    CONSTRAINT EMPL_EMP_ID_PK PRIMARY KEY (EMP_ID),
    CONSTRAINT EMP_DEPAT_FK FOREIGN KEY (DEPT_ID)
        REFERENCES DEPT(DEPT_ID)
);
```

### Explanation

- `CREATE TABLE EMP` creates a table named EMP.
- `EMP_ID INT` stores employee identification numbers.
- `F_NAME VARCHAR(50) NOT NULL` stores the first name and does not allow NULL values.
- `L_NAME VARCHAR(50) NOT NULL` stores the last name and does not allow NULL values.
- `EMAIL VARCHAR(100)` stores email addresses.
- `PHONE_NUMBER VARCHAR(10)` stores phone numbers as characters.
- `HIRE_DATE DATE NOT NULL` stores the employee joining date.
- `JOB_ID VARCHAR(10) NOT NULL` stores the employee job identification.
- `SALARY DECIMAL(9,2)` stores salary values with two decimal places.
- `COMMISSION_PCT DECIMAL(4,2)` stores commission values.
- `MANAGER_ID INT` stores the manager's employee ID.
- `DEPT_ID INT` stores the department ID.
- `EMPL_EMP_ID_PK` is the primary key constraint.
- `EMP_DEPAT_FK` is the foreign key constraint referencing the DEPT table.

## 4. Inserting Data into EMP

The following are the original 19 employee records from the Oracle reference, adapted to MySQL date format.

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

## 5. Complete EMP Table After Inserting All Records

After executing all 19 INSERT statements, the EMP table contains the following records.

### EMP Table Output

| EMP_ID | F_NAME | L_NAME | EMAIL | PHONE_NUMBER | HIRE_DATE | JOB_ID | SALARY | COMMISSION_PCT | MANAGER_ID | DEPT_ID |
|---:|---|---|---|---|---|---|---:|---:|---:|---:|
| 1 | Akash | Pandey | akash@gmail.com | 9997766 | 2012-03-29 | AD_PRES | 34000.00 | NULL | NULL | 21 |
| 2 | Prabhakaran | Ganeshan | pk@gmail.com | 77665522 | 2012-05-25 | AD_VP | 45000.00 | NULL | 100 | 22 |
| 3 | DEEP | Nair | deep@gmail.com | 876297 | 2012-04-19 | AD_VP | 55000.00 | 0.50 | 101 | 24 |
| 4 | Ashwin | K | ash@gmail.com | 66554433 | 2011-02-27 | IT_PROG | 36000.00 | 0.75 | NULL | 110 |
| 5 | John | Williams | sfda@gmail.com | 7456465 | 2010-12-15 | IT_PROG | 18000.00 | 1.50 | 110 | 25 |
| 7 | Shashi | Raj | Sac@gmail.com | 9575673 | 2010-08-25 | ST_MAN | 85000.00 | 1.20 | NULL | 22 |
| 8 | Andy | J | And@gmail.com | 8579452 | 2012-08-28 | ST_CLERK | 28500.00 | 0.90 | NULL | 22 |
| 9 | Daniel | King | sas@gmail.com | 5423424 | 2010-06-24 | ST_CLERK | 12000.00 | 1.20 | 117 | 23 |
| 10 | Adam | Sam | adam@gmail.com | 325674 | 2007-04-16 | ST_CLERK | 53000.00 | 1.20 | 196 | 110 |
| 11 | Meghana | Devraj | Meg@gmail.com | 3453424 | 2008-10-25 | ST_CLERK | 53000.00 | 1.20 | 165 | 24 |
| 12 | Madavan | Manish | mad@gmail.com | 4353213 | 2008-12-30 | SA_MAN | 25000.00 | 0.30 | 198 | 23 |
| 13 | Braven | Bhupathi | Brav@gmail.com | 12342231 | 2008-09-27 | SA_REP | 45500.00 | 0.20 | 114 | 22 |
| 14 | Mamatha | T | Mam@gmail.com | 53434334 | 2010-07-25 | SA_REP | 46000.00 | 0.20 | NULL | 23 |
| 15 | Savitha | Singh | savi@gmail.com | 3443333 | 2010-02-23 | SA_REP | 12000.00 | 0.15 | NULL | 24 |
| 16 | Mrudul | Kumar | mru@gmail.com | 322378445 | 2010-04-30 | AD_ASST | 19500.00 | 1.20 | NULL | 23 |
| 17 | Pankaj | patel | pap@gmail.com | 322378445 | 2010-04-23 | MD_MAN | 39500.00 | 1.20 | NULL | 22 |
| 18 | Janardhan | Tohn | Tohn@gmail.com | 322378445 | 2011-05-28 | MD_REP | 29500.00 | 1.20 | NULL | 22 |
| 19 | Sardhar | L | Sar@gmail.com | 322378445 | 2010-04-29 | AC_MGR | 29500.00 | 1.20 | NULL | 110 |
| 20 | Jinnath | Whala | jinn@gmail.com | 322378445 | 2010-04-30 | AC_ACCOUNT | 9500.00 | 1.20 | NULL | 110 |

**Total records: 19**

**Important:** The original EMP data does not contain an employee with `EMP_ID = 6`. The employee IDs are 1–5 and 7–20.

`NULL` means that no value was supplied for that column in the original INSERT statement. It does not mean zero or an empty string.

## 6. Checking the EMP Table Structure

### Query 1: DESCRIBE

```sql
DESC EMP;
```

This displays the columns, data types, NULL settings, key information, and default values.

### Query 2: SHOW CREATE TABLE

```sql
SHOW CREATE TABLE EMP;
```

This displays the complete CREATE TABLE statement, including the constraints.

## 7. Retrieving All Records

### Query

```sql
SELECT * FROM EMP;
```

This retrieves all columns and all employee records from the EMP table.

### Retrieving Specific Columns

```sql
SELECT EMP_ID, F_NAME, L_NAME, SALARY
FROM EMP;
```

This retrieves only the employee ID, first name, last name, and salary.

## 8. Checking the Number of Records

### Query

```sql
SELECT COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP;
```

### Output

| TOTAL_EMPLOYEES |
|---:|
| 19 |

`COUNT(*)` returns the total number of records in the table.

## 9. Relationship Between EMP and DEPT

The EMP table contains the `DEPT_ID` column, which references the `DEPT_ID` column in the DEPT table.

**Relationship:**

`EMP.DEPT_ID` → `DEPT.DEPT_ID`

This relationship allows us to retrieve employee details along with their department details using SQL joins.

Example:

```sql
SELECT EMP.EMP_ID, EMP.F_NAME, EMP.DEPT_ID, DEPT.DEPT_NAME
FROM EMP
INNER JOIN DEPT
ON EMP.DEPT_ID = DEPT.DEPT_ID;
```

The detailed concepts and types of joins will be covered in the Joins folder.

## 10. Important Notes

1. The original Oracle EMP table has 11 columns, and all 11 are retained here.
2. The original data contains 19 employee records.
3. `EMP_ID` is the primary key.
4. `DEPT_ID` is the foreign key referencing `DEPT(DEPT_ID)`.
5. The DEPT table must be created and populated before inserting EMP records.
6. The original employee IDs are 1, 2, 3, 4, 5, and 7 through 20.
7. Some `MANAGER_ID` and `COMMISSION_PCT` values are NULL because they were not supplied in the original INSERT statements.
8. MySQL uses `VARCHAR` instead of Oracle's `VARCHAR2`.
9. MySQL date values are written in `YYYY-MM-DD` format.
10. The phone number is stored as `VARCHAR(10)` to treat it as an identifier rather than a numeric value.

## 11. Quick Revision

| Item | Details |
|---|---|
| Table Name | EMP |
| Total Columns | 11 |
| Total Records | 19 |
| Primary Key | EMP_ID |
| Foreign Key | DEPT_ID |
| Referenced Table | DEPT |
| Referenced Column | DEPT_ID |
| Storage Engine | InnoDB |
| Database | MySQL 8.4 |
