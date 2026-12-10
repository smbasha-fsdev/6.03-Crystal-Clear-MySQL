# Complete ER-to-Relational Schema Conversion Using EMP and DEPT

## 1. Introduction

In database design, an Entity-Relationship (ER) model is used to describe the entities, attributes, relationships, and business rules of a database.

However, relational database management systems such as MySQL store data using relational tables.

Therefore, an ER schema must be converted into a relational schema before it can be implemented using relational database objects.

This process is called **ER-to-relational schema conversion** or **ER-to-relational mapping**.

In this document, we will understand the complete conversion process using the existing `EMP` and `DEPT` practice tables from our repository.

We will cover:

1. Identifying entities.
2. Mapping entities to relational tables.
3. Mapping attributes to columns.
4. Mapping primary keys.
5. Mapping relationships using foreign keys.
6. Understanding cardinality and participation.
7. Representing the final relational schema.
8. Implementing the design using MySQL.

## 2. Understanding the Existing Practice Entities

Our practice database contains two important entity types:

- EMP
- DEPT

These represent two different real-world concepts.

### EMP Entity

The EMP entity represents employees.

Its attributes are:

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

### DEPT Entity

The DEPT entity represents departments.

Its attributes are:

- DEPT_ID
- DEPT_NAME
- MANAGER_ID
- LOC_ID

These two entities are represented as separate tables in our existing practice database.

## 3. Step 1: Identify the Entities

The first step is to identify the entity types in the ER model.

For our example:

```text
ER MODEL

+------------------+
|       EMP        |
+------------------+

+------------------+
|       DEPT       |
+------------------+
```

We identify two entities:

1. EMP
2. DEPT

Because they represent different concepts, they are mapped to separate relational tables.

Mapping:

```text
EMP Entity  →  EMP Table

DEPT Entity →  DEPT Table
```

## 4. Step 2: Identify the Attributes

Next, identify the attributes belonging to each entity.

### EMP Attributes

| Attribute | Description |
|---|---|
| EMP_ID | Employee identifier |
| F_NAME | Employee first name |
| L_NAME | Employee last name |
| EMAIL | Employee email |
| PHONE_NUMBER | Employee phone number |
| HIRE_DATE | Employee hiring date |
| JOB_ID | Employee job identifier |
| SALARY | Employee salary |
| COMMISSION_PCT | Employee commission percentage |
| MANAGER_ID | Manager identifier |
| DEPT_ID | Department identifier |

### DEPT Attributes

| Attribute | Description |
|---|---|
| DEPT_ID | Department identifier |
| DEPT_NAME | Department name |
| MANAGER_ID | Department manager identifier |
| LOC_ID | Location identifier |

Each attribute will be represented by a corresponding column in its relational table.

## 5. Step 3: Identify the Primary Keys

A primary key uniquely identifies each row in a relational table.

For our entities:

- EMP_ID identifies an employee.
- DEPT_ID identifies a department.

Therefore:

```text
EMP
-------------------------
EMP_ID (Primary Key)
```

```text
DEPT
-------------------------
DEPT_ID (Primary Key)
```

Mapping:

| ER Entity | Key Attribute | Relational Table | Primary Key |
|---|---|---|---|
| EMP | EMP_ID | EMP | EMP_ID |
| DEPT | DEPT_ID | DEPT | DEPT_ID |

## 6. Step 4: Identify the Relationship

Now we identify how EMP and DEPT are related.

The business rule represented by our practice schema is:

- One department can have multiple employees.
- Each employee can reference at most one department.

Therefore, the relationship is one-to-many.

Conceptually:

```text
DEPT  1 -------- M  EMP
```

Here:

- DEPT is the one side.
- EMP is the many side.

The relationship is represented using a foreign key.

## 7. Step 5: Map the Relationship Using a Foreign Key

For a one-to-many relationship, the primary key of the one-side table is placed in the many-side table as a foreign key.

Therefore:

- `DEPT.DEPT_ID` is the primary key.
- `EMP.DEPT_ID` is the foreign key.

Relational representation:

```text
DEPT
-------------------------
DEPT_ID (Primary Key)
DEPT_NAME
MANAGER_ID
LOC_ID
          |
          | One-to-Many
          |
          v
EMP
-------------------------
EMP_ID (Primary Key)
F_NAME
L_NAME
EMAIL
PHONE_NUMBER
HIRE_DATE
JOB_ID
SALARY
COMMISSION_PCT
MANAGER_ID
DEPT_ID (Foreign Key)
```

The `EMP.DEPT_ID` column references `DEPT.DEPT_ID`.

This allows multiple employees to reference the same department.

## 8. Step 6: Understand the Relationship Using Existing Records

Consider the following existing DEPT records:

| DEPT_ID | DEPT_NAME |
|---:|---|
| 20 | Admin |
| 21 | Marketing |
| 22 | Shipping |
| 23 | IT |
| 24 | Sales |
| 25 | Executive |
| 110 | Acc |
| 190 | Contracting |
| 26 | Admin |

Now consider a few existing EMP records:

| EMP_ID | F_NAME | DEPT_ID |
|---:|---|---:|
| 7 | Shashi | 22 |
| 8 | Andy | 22 |
| 13 | Braven | 22 |
| 17 | Pankaj | 22 |
| 18 | Janardhan | 22 |

All five employees reference department 22.

The relationship can be visualized as:

```text
DEPT
-------------------------
DEPT_ID = 22
DEPT_NAME = Shipping
          |
          |
          +---------- EMP_ID = 7
          |
          +---------- EMP_ID = 8
          |
          +---------- EMP_ID = 13
          |
          +---------- EMP_ID = 17
          |
          +---------- EMP_ID = 18
```

This demonstrates how one department can be related to multiple employees.

These are existing practice records, not newly created example records.

## 9. Step 7: Understand Participation Constraints

Cardinality describes the maximum number of related entity instances.

Participation describes whether participation is mandatory or optional.

These are separate concepts.

For the EMP and DEPT relationship, consider the following questions:

### Question 1: Must Every Employee Belong to a Department?

If every employee must belong to a department, `EMP.DEPT_ID` must be NOT NULL.

If an employee can exist without a department assignment, the column may allow NULL.

The actual constraint must follow the business rule.

### Question 2: Must Every Department Have at Least One Employee?

The foreign key in EMP does not guarantee that every department has an employee.

A department may exist without any employee referencing it.

If the business rule requires every department to have at least one employee, additional enforcement is necessary.

**Important:** A foreign key validates references from EMP to DEPT. It does not enforce minimum participation on the DEPT side.

## 10. Step 8: Construct the Relational Schema

After identifying entities, attributes, keys, and relationships, we can construct the relational schema.

A relational schema describes the structure of relational tables.

### EMP Relational Schema

```text
EMP(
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
```

Constraints:

- EMP_ID: Primary Key
- DEPT_ID: Foreign Key referencing DEPT(DEPT_ID)

### DEPT Relational Schema

```text
DEPT(
    DEPT_ID,
    DEPT_NAME,
    MANAGER_ID,
    LOC_ID
)
```

Constraints:

- DEPT_ID: Primary Key

The foreign key in EMP represents the one-to-many relationship between DEPT and EMP.

## 11. Step 9: Implement the Relational Schema in MySQL

After completing the relational design, we can implement it using MySQL.

The following definitions illustrate the essential table structures and relationship.

**Important:** These are simplified schema examples to demonstrate the mapping rules. They are not replacement definitions for the repository's established practice tables. The actual practice tables contain their complete column definitions and constraints.

### Create DEPT Table

```sql
CREATE TABLE DEPT (
    DEPT_ID INT PRIMARY KEY,
    DEPT_NAME VARCHAR(50),
    MANAGER_ID INT,
    LOC_ID INT
);
```

Explanation:

- `DEPT_ID` uniquely identifies each department.
- `DEPT_NAME` stores the department name.
- `MANAGER_ID` stores the manager identifier.
- `LOC_ID` stores the location identifier.

### Create EMP Table

```sql
CREATE TABLE EMP (
    EMP_ID INT PRIMARY KEY,
    F_NAME VARCHAR(50),
    L_NAME VARCHAR(50),
    EMAIL VARCHAR(100),
    PHONE_NUMBER VARCHAR(20),
    HIRE_DATE DATE,
    JOB_ID VARCHAR(30),
    SALARY DECIMAL(10,2),
    COMMISSION_PCT DECIMAL(5,2),
    MANAGER_ID INT,
    DEPT_ID INT,

    FOREIGN KEY (DEPT_ID)
        REFERENCES DEPT(DEPT_ID)
);
```

Explanation:

- `EMP_ID` uniquely identifies each employee.
- The remaining columns store employee information.
- `DEPT_ID` references the DEPT table.
- Multiple EMP rows can contain the same DEPT_ID.

**Execution order:** Create the referenced DEPT table before creating EMP with its foreign key.

The example assumes compatible column definitions and a storage engine that supports foreign keys, such as InnoDB.

## 12. Step 10: Verify the Relationship Using a JOIN

After the relational schema is implemented and contains records, we can retrieve employee and department information together.

Example:

```sql
SELECT
    E.EMP_ID,
    E.F_NAME,
    E.DEPT_ID,
    D.DEPT_NAME
FROM EMP E
INNER JOIN DEPT D
    ON E.DEPT_ID = D.DEPT_ID;
```

Explanation:

- `EMP E` assigns the alias E to EMP.
- `DEPT D` assigns the alias D to DEPT.
- The JOIN condition matches the department identifiers.
- The result displays employee information along with the corresponding department name.

The JOIN uses the relationship represented by the foreign key.

The query returns rows for which the department identifiers match.

## 13. Complete ER-to-Relational Mapping Flow

The complete conversion process can be summarized as follows:

```text
             ER MODEL
                 |
                 v
        Identify Entity Types
                 |
                 v
        Map Entities to Tables
                 |
                 v
       Map Attributes to Columns
                 |
                 v
       Identify Primary Keys
                 |
                 v
       Identify Entity Relationships
                 |
                 v
       Map Relationships Using
          Foreign Keys or
        Associative Tables
                 |
                 v
       Map Participation Rules
                 |
                 v
        Define Constraints
                 |
                 v
       RELATIONAL SCHEMA
                 |
                 v
        Implement Using MySQL
```

This is a learning sequence for understanding the conversion process. In actual database design, some steps may be refined together as requirements become clearer.

## 14. Final Relational Schema Overview

Our example contains two relational tables.

### DEPT

| Column | Role |
|---|---|
| DEPT_ID | Primary Key |
| DEPT_NAME | Attribute |
| MANAGER_ID | Attribute |
| LOC_ID | Attribute |

### EMP

| Column | Role |
|---|---|
| EMP_ID | Primary Key |
| F_NAME | Attribute |
| L_NAME | Attribute |
| EMAIL | Attribute |
| PHONE_NUMBER | Attribute |
| HIRE_DATE | Attribute |
| JOB_ID | Attribute |
| SALARY | Attribute |
| COMMISSION_PCT | Attribute |
| MANAGER_ID | Attribute |
| DEPT_ID | Foreign Key |

### Relationship

```text
DEPT  1 -------- M  EMP

DEPT.DEPT_ID
       |
       | Referenced by
       |
EMP.DEPT_ID
```

This is the final relational representation of the department-employee relationship used in our example.

## 15. Common Mistakes

### Mistake 1: Confusing ER Schema with Relational Schema

An ER schema describes entities, attributes, relationships, and constraints conceptually.

A relational schema describes tables, columns, keys, and relational constraints.

### Mistake 2: Mapping the One-to-Many Relationship Incorrectly

For a one-to-many relationship, the primary key of the one side is placed as a foreign key on the many side.

For DEPT and EMP, the foreign key belongs in EMP.

### Mistake 3: Forgetting the Primary Key

Every relational table should have an appropriate key design.

In our example:

- EMP_ID identifies an employee.
- DEPT_ID identifies a department.

### Mistake 4: Confusing Cardinality and Participation

One-to-many describes the maximum number of related instances.

Mandatory or optional participation describes whether the relationship is required.

### Mistake 5: Assuming a Foreign Key Enforces Every Business Rule

A foreign key validates references but does not enforce all minimum-participation requirements.

Additional rules may require further enforcement.

### Mistake 6: Assuming the Relational Schema Is Already a MySQL Table

A relational schema describes the table structure.

The actual MySQL table must be created separately using SQL statements.

## 16. Interview Questions and Answers

**Q1. What is ER-to-relational mapping?**

It is the process of converting an ER model or ER schema into a relational schema consisting of tables, columns, keys, and constraints.

**Q2. What are the first steps in ER-to-relational conversion?**

Identify entity types, map them to relational tables, and map their attributes to columns.

**Q3. How are entity keys represented in relational tables?**

They are generally represented using primary key constraints.

**Q4. How is a one-to-many relationship mapped?**

The primary key of the one-side table is placed as a foreign key in the many-side table.

**Q5. What is the relationship between EMP and DEPT in our example?**

One department can be associated with multiple employees, while each employee can reference at most one department.

**Q6. Which column represents the relationship between EMP and DEPT?**

`EMP.DEPT_ID` references `DEPT.DEPT_ID`.

**Q7. Why is DEPT created before EMP in the example?**

Because EMP contains a foreign key referencing DEPT. The referenced table must exist when the foreign key is created.

**Q8. What is the purpose of a relational schema?**

It describes the structure of relational tables, including columns, keys, and constraints.

**Q9. Does ER-to-relational mapping automatically create MySQL tables?**

No. Mapping is a design process. SQL statements are used to implement the resulting relational schema.

**Q10. What is the difference between a foreign key and a JOIN?**

A foreign key is a database constraint that maintains referential integrity. A JOIN is a query operation used to retrieve related data from multiple tables.

## 17. Summary

ER-to-relational schema conversion transforms a conceptual database design into a relational structure that can be implemented in MySQL.

Using our existing EMP and DEPT entities, we followed these steps:

1. Identified EMP and DEPT as separate entity types.
2. Mapped each entity to a separate relational table.
3. Mapped attributes to columns.
4. Mapped EMP_ID and DEPT_ID as primary keys.
5. Identified the one-to-many relationship between DEPT and EMP.
6. Mapped DEPT.DEPT_ID as a foreign key in EMP.
7. Considered cardinality and participation constraints.
8. Constructed the final relational schema.
9. Illustrated how the design can be implemented using MySQL.
10. Used a JOIN to retrieve related information.

The most important distinction is:

- **ER Schema:** Conceptual structure of entities, attributes, relationships, and constraints.
- **Relational Schema:** Structure of tables, columns, keys, and relational constraints.
- **MySQL Implementation:** Actual database tables and constraints created using SQL.

Understanding this complete conversion process helps connect ER modeling with practical relational database design.
