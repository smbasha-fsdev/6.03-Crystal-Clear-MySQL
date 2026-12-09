# J_GRADE Table in MySQL

## 1. Introduction

The `J_GRADE` table stores salary grade information. Each grade represents a salary range.

This table is adapted from the original `03-J_GRADE.sql` file in the Crystal Clear Oracle SQL reference.

- Original table name: `J_GRADE`
- Total columns: 3
- Total records: 7
- Primary key: Not defined in the original table
- Foreign key: Not defined in the original table

## 2. J_GRADE Table Structure

The original Oracle J_GRADE table contains the following three columns. All three columns are retained in this MySQL version.

| S.No. | Column Name | Oracle Data Type | MySQL Data Type | Description |
|---:|---|---|---|---|
| 1 | GRADE | VARCHAR2(2) | VARCHAR(2) | Salary grade |
| 2 | LOW_SAL | NUMBER(10) | INT | Minimum salary for the grade |
| 3 | HIGH_SAL | NUMBER(10) | INT | Maximum salary for the grade |

### Important Notes

- `GRADE` stores the salary grade.
- `LOW_SAL` stores the lower salary limit.
- `HIGH_SAL` stores the upper salary limit.
- The original table does not define a primary key.
- The original table does not define any foreign key.
- No additional constraints are added in this MySQL version.

## 3. Creating the J_GRADE Table

### SQL Query

```sql
CREATE TABLE J_GRADE
(
    GRADE VARCHAR(2),
    LOW_SAL INT,
    HIGH_SAL INT
);
```

### Explanation

- `CREATE TABLE J_GRADE` creates a table named J_GRADE.
- `GRADE VARCHAR(2)` stores grade values such as A, B, D, F, H, I, and J.
- `LOW_SAL INT` stores the minimum salary for a grade.
- `HIGH_SAL INT` stores the maximum salary for a grade.

**Important:** The original Oracle table does not define a primary key or foreign key. Therefore, neither constraint is added here.

## 4. Inserting Data into J_GRADE

The original Oracle reference contains seven grade records. The following INSERT statements preserve the original records and values.

### Record 1

```sql
INSERT INTO J_GRADE
VALUES ('A', 2000, 60000);
```

### Record 2

```sql
INSERT INTO J_GRADE
VALUES ('B', 9001, 19000);
```

### Record 3

```sql
INSERT INTO J_GRADE
VALUES ('D', 1001, 25000);
```

### Record 4

```sql
INSERT INTO J_GRADE
VALUES ('F', 25001, 35000);
```

### Record 5

```sql
INSERT INTO J_GRADE
VALUES ('H', 35001, 89000);
```

### Record 6

```sql
INSERT INTO J_GRADE
VALUES ('I', 45001, 99000);
```

### Record 7

```sql
INSERT INTO J_GRADE
VALUES ('J', 55001, 199000);
```

## 5. Complete J_GRADE Table After Inserting All Records

After executing all seven INSERT statements, the J_GRADE table contains the following records.

### J_GRADE Table Output

| GRADE | LOW_SAL | HIGH_SAL |
|---|---:|---:|
| A | 2000 | 60000 |
| B | 9001 | 19000 |
| D | 1001 | 25000 |
| F | 25001 | 35000 |
| H | 35001 | 89000 |
| I | 45001 | 99000 |
| J | 55001 | 199000 |

**Total records: 7**

**Important:** The salary ranges and grade values are preserved exactly as they appear in the original Oracle SQL reference. Some ranges overlap. Do not change them while practising queries.

## 6. Checking the J_GRADE Table Structure

### Query 1: DESCRIBE

```sql
DESC J_GRADE;
```

This displays the column names, data types, NULL settings, key information, and default values.

### Query 2: SHOW CREATE TABLE

```sql
SHOW CREATE TABLE J_GRADE;
```

This displays the complete CREATE TABLE statement.

## 7. Retrieving All Records

### Query

```sql
SELECT * FROM J_GRADE;
```

This retrieves all columns and all salary grade records from the J_GRADE table.

### Retrieving Specific Columns

```sql
SELECT GRADE, LOW_SAL, HIGH_SAL
FROM J_GRADE;
```

This retrieves the grade and its minimum and maximum salary values.

## 8. Checking the Number of Records

### Query

```sql
SELECT COUNT(*) AS TOTAL_GRADES
FROM J_GRADE;
```

### Output

| TOTAL_GRADES |
|---:|
| 7 |

`COUNT(*)` returns the total number of records in the table.

## 9. Understanding Salary Grades

The J_GRADE table can be used to understand salary ranges and classify employees based on their salary.

For example, the following query retrieves grade records where the salary range includes 30,000.

```sql
SELECT *
FROM J_GRADE
WHERE 30000 BETWEEN LOW_SAL AND HIGH_SAL;
```

### Explanation

- `BETWEEN` checks whether a value falls within a specified range.
- `LOW_SAL` represents the lower limit.
- `HIGH_SAL` represents the upper limit.
- The query returns every grade whose range includes 30,000.

### Output

| GRADE | LOW_SAL | HIGH_SAL |
|---|---:|---:|
| A | 2000 | 60000 |
| F | 25001 | 35000 |

**Note:** More than one grade can be returned because the original salary ranges overlap.

## 10. Important Notes

1. The original Oracle J_GRADE table contains three columns, and all three are retained.
2. The original data contains seven records.
3. The table does not have a primary key in the original definition.
4. The table does not have a foreign key in the original definition.
5. The original grade values are A, B, D, F, H, I, and J.
6. The original salary ranges are preserved without modification.
7. Some salary ranges overlap.
8. `BETWEEN` can be used to check whether a salary falls within a grade range.

## 11. Quick Revision

| Item | Details |
|---|---|
| Table Name | J_GRADE |
| Total Columns | 3 |
| Total Records | 7 |
| Primary Key | Not defined |
| Foreign Key | Not defined |
| Grade Column | GRADE |
| Minimum Salary Column | LOW_SAL |
| Maximum Salary Column | HIGH_SAL |
| Database | MySQL 8.4 |
