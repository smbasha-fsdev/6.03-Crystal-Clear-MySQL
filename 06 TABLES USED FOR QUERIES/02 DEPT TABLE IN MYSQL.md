# DEPT Table in MySQL

## 1. Introduction

The `DEPT` table stores department information. It is used along with the EMP table to practise SQL queries, especially filtering, sorting, subqueries, and joins.

This table is adapted from the original `01-DEPT.sql` file in the Crystal Clear Oracle SQL reference.

- Original table name: `DEPT`
- Total columns: 4
- Total records: 9
- Primary key: `DEPT_ID`

## 2. DEPT Table Structure

The original Oracle DEPT table contains the following four columns. All four columns are retained in this MySQL version.

| S.No. | Column Name | Oracle Data Type | MySQL Data Type | Description |
|---:|---|---|---|---|
| 1 | DEPT_ID | NUMBER(4) | INT | Department ID |
| 2 | DEPT_NAME | VARCHAR2(100) | VARCHAR(100) | Department name |
| 3 | MANAGER_ID | NUMBER(5) | INT | Department manager ID |
| 4 | LOC_ID | NUMBER(5) | INT | Location ID |

### Important Notes

- `DEPT_ID` uniquely identifies each department.
- `DEPT_NAME` is mandatory and does not allow NULL values.
- `MANAGER_ID` stores the ID of the department manager.
- `LOC_ID` stores the location ID associated with the department.
- `DEPT_ID` is the primary key.
- The original DEPT table does not define a foreign key for `MANAGER_ID` or `LOC_ID`.

## 3. Creating the DEPT Table

### SQL Query

```sql
CREATE TABLE DEPT
(
    DEPT_ID INT,
    DEPT_NAME VARCHAR(100) NOT NULL,
    MANAGER_ID INT,
    LOC_ID INT,
    CONSTRAINT DEPRT_ID_PK PRIMARY KEY (DEPT_ID)
);
```

### Explanation

- `CREATE TABLE DEPT` creates a table named DEPT.
- `DEPT_ID INT` stores the department identification number.
- `DEPT_NAME VARCHAR(100) NOT NULL` stores the department name and does not allow NULL values.
- `MANAGER_ID INT` stores the department manager's ID.
- `LOC_ID INT` stores the location ID.
- `DEPRT_ID_PK` is the name of the primary key constraint.
- `PRIMARY KEY (DEPT_ID)` ensures that every department has a unique, non-NULL department ID.

## 4. Inserting Data into DEPT

The original Oracle reference contains nine department records. The following INSERT statements preserve those records and values.

### Record 1

```sql
INSERT INTO DEPT (DEPT_ID, DEPT_NAME, MANAGER_ID, LOC_ID)
VALUES (20, 'Admin', 300, 2100);
```

### Record 2

```sql
INSERT INTO DEPT (DEPT_ID, DEPT_NAME, MANAGER_ID, LOC_ID)
VALUES (21, 'Marketing', 301, 2200);
```

### Record 3

```sql
INSERT INTO DEPT (DEPT_ID, DEPT_NAME, MANAGER_ID, LOC_ID)
VALUES (22, 'Shipping', 302, 2300);
```

### Record 4

```sql
INSERT INTO DEPT (DEPT_ID, DEPT_NAME, MANAGER_ID, LOC_ID)
VALUES (23, 'IT', 303, 2400);
```

### Record 5

```sql
INSERT INTO DEPT (DEPT_ID, DEPT_NAME, MANAGER_ID, LOC_ID)
VALUES (24, 'Sales', 304, 2500);
```

### Record 6

```sql
INSERT INTO DEPT (DEPT_ID, DEPT_NAME, MANAGER_ID, LOC_ID)
VALUES (25, 'Executive', 305, 2600);
```

### Record 7

```sql
INSERT INTO DEPT (DEPT_ID, DEPT_NAME, MANAGER_ID, LOC_ID)
VALUES (110, 'Acc', 306, 2700);
```

### Record 8

```sql
INSERT INTO DEPT (DEPT_ID, DEPT_NAME, LOC_ID)
VALUES (190, 'Contracting', 2800);
```

### Record 9

```sql
INSERT INTO DEPT (DEPT_ID, DEPT_NAME, MANAGER_ID, LOC_ID)
VALUES (26, 'Admin', 307, 2900);
```

**Important:** In Record 8, `MANAGER_ID` is not supplied. Therefore, MySQL stores `NULL` in that column.

## 5. Complete DEPT Table After Inserting All Records

After executing all nine INSERT statements, the DEPT table contains the following records.

### DEPT Table Output

| DEPT_ID | DEPT_NAME | MANAGER_ID | LOC_ID |
|---:|---|---:|---:|
| 20 | Admin | 300 | 2100 |
| 21 | Marketing | 301 | 2200 |
| 22 | Shipping | 302 | 2300 |
| 23 | IT | 303 | 2400 |
| 24 | Sales | 304 | 2500 |
| 25 | Executive | 305 | 2600 |
| 110 | Acc | 306 | 2700 |
| 190 | Contracting | NULL | 2800 |
| 26 | Admin | 307 | 2900 |

**Total records: 9**

**Note:** The two departments with IDs `20` and `26` both have the name `Admin`. This is allowed because the primary key is `DEPT_ID`, not `DEPT_NAME`.

## 6. Checking the DEPT Table Structure

### Query 1: DESCRIBE

```sql
DESC DEPT;
```

This displays the column names, data types, NULL settings, key information, and default values.

### Query 2: SHOW CREATE TABLE

```sql
SHOW CREATE TABLE DEPT;
```

This displays the complete CREATE TABLE statement, including the primary key constraint.

## 7. Retrieving All Records

### Query

```sql
SELECT * FROM DEPT;
```

This retrieves all columns and all department records from the DEPT table.

### Retrieving Specific Columns

```sql
SELECT DEPT_ID, DEPT_NAME
FROM DEPT;
```

This retrieves only the department ID and department name.

## 8. Checking the Number of Records

### Query

```sql
SELECT COUNT(*) AS TOTAL_DEPARTMENTS
FROM DEPT;
```

### Output

| TOTAL_DEPARTMENTS |
|---:|
| 9 |

`COUNT(*)` returns the total number of records in the table.

## 9. Relationship Between DEPT and EMP

The EMP table contains a `DEPT_ID` column that references `DEPT.DEPT_ID`.

**Relationship:**

`EMP.DEPT_ID` → `DEPT.DEPT_ID`

The DEPT table is the parent table, and the EMP table is the child table in this relationship.

The foreign key is defined in the EMP table, not in the original DEPT table.

Example:

```sql
SELECT EMP.EMP_ID, EMP.F_NAME, EMP.L_NAME,
       DEPT.DEPT_ID, DEPT.DEPT_NAME
FROM EMP
INNER JOIN DEPT
ON EMP.DEPT_ID = DEPT.DEPT_ID;
```

This query retrieves employee details along with their department information.

The detailed concepts and types of joins will be covered in the Joins folder.

## 10. Important Notes

1. The original Oracle DEPT table contains four columns, and all four are retained.
2. The original data contains nine department records.
3. `DEPT_ID` is the primary key.
4. `DEPT_NAME` is defined as `NOT NULL`.
5. `MANAGER_ID` and `LOC_ID` are not defined as foreign keys in the original table.
6. Department IDs `20` and `26` both have the department name `Admin`.
7. Department ID `190` has a NULL `MANAGER_ID`.
8. The EMP table references `DEPT.DEPT_ID` through its foreign key.
9. Create and populate DEPT before creating and inserting records into EMP.

## 11. Quick Revision

| Item | Details |
|---|---|
| Table Name | DEPT |
| Total Columns | 4 |
| Total Records | 9 |
| Primary Key | DEPT_ID |
| Mandatory Column | DEPT_NAME |
| Foreign Keys Defined in DEPT | None |
| Referenced by | EMP.DEPT_ID |
| Database | MySQL 8.4 |
