# Complete ER Diagram Example Using EMP and DEPT

## 1. Introduction

In the previous topics, we learned the individual concepts used in Entity-Relationship (ER) modeling:

- Entities and entity types
- Attributes and attribute types
- Keys
- Relationships
- Cardinality ratios
- Participation constraints
- Strong and weak entities
- ER diagram symbols and notations
- Drawing and interpreting ER diagrams

Now, let's combine these concepts into one practical example.

We will use the existing `EMP` and `DEPT` practice tables to understand how to identify entities, attributes, keys, relationships, cardinality, and participation constraints.

The purpose is to understand how an ER model represents the structure of a database before implementing it using relational tables.

## 2. Understand the Existing Database Structure

Our practice database contains three tables:

1. EMP
2. DEPT
3. J_GRADE

For this example, we will focus on `EMP` and `DEPT` because they have an explicitly established foreign-key relationship.

### EMP Table

The `EMP` table stores employee information.

Its columns are:

| Column | Description |
|---|---|
| EMP_ID | Employee identifier |
| F_NAME | Employee first name |
| L_NAME | Employee last name |
| EMAIL | Employee email |
| PHONE_NUMBER | Employee phone number |
| HIRE_DATE | Employee joining date |
| JOB_ID | Employee job identifier |
| SALARY | Employee salary |
| COMMISSION_PCT | Employee commission percentage |
| MANAGER_ID | Manager identifier |
| DEPT_ID | Department identifier |

Primary key:

`EMP_ID`

Foreign key:

`DEPT_ID` references `DEPT.DEPT_ID`.

### DEPT Table

The `DEPT` table stores department information.

Its columns are:

| Column | Description |
|---|---|
| DEPT_ID | Department identifier |
| DEPT_NAME | Department name |
| MANAGER_ID | Department manager identifier |
| LOC_ID | Location identifier |

Primary key:

`DEPT_ID`

## 3. Step 1: Identify the Entities

An entity represents a real-world object or concept about which information is stored.

From the existing database structure, we identify two entities:

1. EMPLOYEE
2. DEPARTMENT

### EMPLOYEE Entity

Represents employees working in the organization.

### DEPARTMENT Entity

Represents departments maintained by the organization.

Both entities have their own identifying keys.

Therefore, both are strong entities.

## 4. Step 2: Identify the Attributes

Attributes describe the properties of an entity.

### EMPLOYEE Attributes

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

### DEPARTMENT Attributes

- DEPT_ID
- DEPT_NAME
- MANAGER_ID
- LOC_ID

Each attribute represents a piece of information maintained for the corresponding entity.

## 5. Step 3: Identify the Key Attributes

A key attribute uniquely identifies an entity.

### EMPLOYEE

`EMP_ID` is the primary key.

It uniquely identifies each employee.

### DEPARTMENT

`DEPT_ID` is the primary key.

It uniquely identifies each department.

### Key Representation in Chen Notation

In traditional Chen notation, key attributes are represented using underlined ovals.

Conceptually:

- EMPLOYEE → EMP_ID
- DEPARTMENT → DEPT_ID

## 6. Step 4: Identify the Relationship

The existing database structure establishes the following relationship:

An employee belongs to a department.

Relationship name:

`WORKS_IN`

Participating entities:

- EMPLOYEE
- DEPARTMENT

This is a binary relationship because two entity types participate in it.

The foreign-key constraint in the relational database is:

`EMP.DEPT_ID` references `DEPT.DEPT_ID`.

This provides the database-level implementation of the relationship.

## 7. Step 5: Determine Cardinality

Let's understand the relationship from both directions.

### Department to Employee

One department can have multiple employees.

Therefore:

`DEPARTMENT : EMPLOYEE = 1:M`

### Employee to Department

Each employee belongs to one department under the modeled business rule.

Therefore:

`EMPLOYEE : DEPARTMENT = M:1`

### Cardinality Summary

| Direction | Cardinality |
|---|---|
| DEPARTMENT to EMPLOYEE | One-to-Many (1:M) |
| EMPLOYEE to DEPARTMENT | Many-to-One (M:1) |

The relationship can be described as:

- One department can be associated with many employees.
- Each employee is associated with one department.

## 8. Step 6: Determine Participation Constraints

Participation determines whether an entity must participate in a relationship.

For this example, assume the business rule is:

- Every employee must belong to a department.
- A department may exist without employees.

### EMPLOYEE Participation

Total participation.

Every employee must participate in the `WORKS_IN` relationship.

In traditional Chen notation, this is represented using a double line.

### DEPARTMENT Participation

Partial participation.

A department may exist without employees.

In traditional Chen notation, this is represented using a single line.

### Important Clarification

The existing foreign-key relationship establishes the reference between `EMP.DEPT_ID` and `DEPT.DEPT_ID`.

Whether `EMP.DEPT_ID` is nullable depends on its actual column definition. The total-participation rule above assumes that every employee must have a department.

## 9. Step 7: Identify Strong and Weak Entities

Both entities have their own primary keys.

| Entity | Primary Key | Entity Type |
|---|---|---|
| EMPLOYEE | EMP_ID | Strong Entity |
| DEPARTMENT | DEPT_ID | Strong Entity |

Neither entity depends on the other for its own identification.

Therefore, both are strong entities.

The fact that `EMPLOYEE` contains a foreign key does not make it a weak entity.

## 10. Step 8: Draw the Conceptual ER Diagram

Using traditional Chen notation, the conceptual relationship is:

```text
+----------------+       /----------\       +----------------+
|  DEPARTMENT    |------<  WORKS_IN  >======|    EMPLOYEE     |
+----------------+       \----------/       +----------------+
```

This is a simplified text representation of the relationship.

A complete Chen diagram would show the attributes as ovals connected to their respective entity rectangles.

### Attribute Structure

**DEPARTMENT**

- DEPT_ID (Primary Key)
- DEPT_NAME
- MANAGER_ID
- LOC_ID

**EMPLOYEE**

- EMP_ID (Primary Key)
- F_NAME
- L_NAME
- EMAIL
- PHONE_NUMBER
- HIRE_DATE
- JOB_ID
- SALARY
- COMMISSION_PCT
- MANAGER_ID
- DEPT_ID (Foreign Key)

### Relationship Details

- Relationship: WORKS_IN
- Degree: Binary
- Cardinality: One-to-Many
- Department participation: Partial
- Employee participation: Total, under the stated business rule
- Entity types: Both strong entities

## 11. Step 9: Understand the Relationship Using Existing Records

Let's look at a few existing records.

### DEPT Records

| DEPT_ID | DEPT_NAME |
|---:|---|
| 21 | Marketing |
| 22 | Shipping |
| 23 | IT |
| 24 | Sales |
| 110 | Acc |
| 190 | Contracting |

### EMP Records

| EMP_ID | F_NAME | DEPT_ID |
|---:|---|---:|
| 1 | Akash | 21 |
| 2 | Prabhakaran | 22 |
| 3 | DEEP | 24 |
| 4 | Ashwin | 110 |
| 5 | John | 25 |
| 7 | Shashi | 22 |
| 8 | Andy | 22 |
| 9 | Daniel | 23 |
| 10 | Adam | 110 |

The records demonstrate that multiple employees can belong to the same department.

For example:

- Department 22 has employees 2, 7, and 8.
- Department 110 has employees 4 and 10.

This illustrates the one-to-many relationship.

The `DEPT` table also contains department 190, which has no employee in the supplied records.

This illustrates why department participation can be partial.

## 12. Step 10: Understand the Relationship Through SQL

The existing foreign-key relationship can be used to retrieve employee and department information together.

### Query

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

### Explanation

**FROM EMP E**

The `EMP` table is used as the first table.

`E` is its alias.

**INNER JOIN DEPT D**

The `DEPT` table is joined with the employee table.

`D` is its alias.

**ON E.DEPT_ID = D.DEPT_ID**

This condition matches an employee's department ID with the corresponding department ID.

**SELECT**

The query displays employee ID, employee first name, department ID, and department name.

### Sample Output

| EMP_ID | F_NAME | DEPT_ID | DEPT_NAME |
|---:|---|---:|---|
| 1 | Akash | 21 | Marketing |
| 2 | Prabhakaran | 22 | Shipping |
| 3 | DEEP | 24 | Sales |
| 4 | Ashwin | 110 | Acc |
| 5 | John | 25 | Executive |
| 7 | Shashi | 22 | Shipping |
| 8 | Andy | 22 | Shipping |
| 9 | Daniel | 23 | IT |
| 10 | Adam | 110 | Acc |

The query demonstrates how the relationship represented in the ER model can be used in relational SQL.

The ER diagram describes the conceptual association. The SQL join retrieves matching rows from the implemented tables.

## 13. Understanding J_GRADE Separately

The practice database also contains a `J_GRADE` table.

Its columns are:

| Column | Description |
|---|---|
| GRADE | Salary grade |
| LOW_SAL | Lower salary boundary |
| HIGH_SAL | Upper salary boundary |

This table is used to describe salary ranges.

However, we should not automatically draw a direct foreign-key relationship between `EMP` and `J_GRADE`.

The salary in `EMP` is matched against a range in `J_GRADE`, rather than through an established foreign-key reference.

Additionally, the supplied salary ranges overlap.

Therefore, we should not assume that each employee matches exactly one grade without first defining and correcting the business rules.

This demonstrates an important database-design principle:

**A relationship in an ER model must be based on actual business rules and identification rules, not merely on the fact that two tables can be used together in a query.**

## 14. Understanding MANAGER_ID Carefully

Both `EMP` and `DEPT` contain a column named `MANAGER_ID`.

It may be tempting to assume that these columns automatically represent relationships with `EMP.EMP_ID`.

However, a relationship should not be inferred without verifying the actual foreign-key constraints and business rules.

For example, a recursive employee-management relationship could be modeled if `EMP.MANAGER_ID` references `EMP.EMP_ID`.

Similarly, a department-manager relationship could be modeled if `DEPT.MANAGER_ID` references `EMP.EMP_ID`.

The supplied records do not establish these as foreign-key relationships.

Therefore, this example only models the confirmed `EMP.DEPT_ID` to `DEPT.DEPT_ID` relationship.

## 15. Complete ER Model Summary

| Component | EMPLOYEE | DEPARTMENT |
|---|---|---|
| Entity Type | Strong Entity | Strong Entity |
| Primary Key | EMP_ID | DEPT_ID |
| Attributes | 11 | 4 |
| Relationship | WORKS_IN | WORKS_IN |
| Cardinality | Many-to-One | One-to-Many |
| Participation | Total, under the stated rule | Partial |

### Overall Relationship

- One department can have multiple employees.
- Each employee belongs to one department under the modeled rule.
- Both entities have independent primary keys.
- `EMP.DEPT_ID` references `DEPT.DEPT_ID`.

## 16. Common Mistakes

### Mistake 1: Treating Every Foreign Key as a Weak Entity

A foreign key establishes a relationship between tables.

It does not automatically make the referencing entity a weak entity.

### Mistake 2: Confusing Cardinality and Participation

One-to-many describes the maximum number of related entities.

Total and partial participation describe whether participation is mandatory or optional.

### Mistake 3: Assuming Every Department Must Have Employees

A department may exist even if no employees are currently assigned to it.

This is why department participation can be partial.

### Mistake 4: Assuming Every Relationship Can Be Identified from Column Names

A column named `MANAGER_ID` does not by itself prove a foreign-key relationship.

Verify the schema and business rules.

### Mistake 5: Confusing an ER Diagram with an SQL JOIN

An ER diagram represents conceptual relationships.

An SQL JOIN retrieves related records from relational tables.

They are connected concepts, but they are not the same thing.

### Mistake 6: Assuming Tables That Can Be Joined Must Have a Foreign-Key Relationship

Tables can be joined using conditions that do not involve foreign keys.

A valid ER relationship must reflect the modeled business rules.

## 17. Interview Questions and Answers

**Q1. What are the entities in this example?**

EMPLOYEE and DEPARTMENT.

**Q2. What is the primary key of EMPLOYEE?**

EMP_ID.

**Q3. What is the primary key of DEPARTMENT?**

DEPT_ID.

**Q4. What is the relationship between EMPLOYEE and DEPARTMENT?**

WORKS_IN.

**Q5. What is the cardinality between DEPARTMENT and EMPLOYEE?**

One-to-Many (1:M).

**Q6. Why is EMPLOYEE a strong entity?**

Because it has its own primary key, EMP_ID, and can be identified independently.

**Q7. Why is DEPARTMENT a strong entity?**

Because it has its own primary key, DEPT_ID, and can be identified independently.

**Q8. Is EMPLOYEE a weak entity because it contains DEPT_ID as a foreign key?**

No. It has its own independent primary key.

**Q9. What is the participation of EMPLOYEE in WORKS_IN?**

Total participation under the assumption that every employee must belong to a department.

**Q10. What is the participation of DEPARTMENT in WORKS_IN?**

Partial participation because a department may exist without employees.

**Q11. How is the one-to-many relationship implemented in the relational database?**

The primary key of the one-side table, DEPARTMENT, is referenced as a foreign key in the many-side table, EMPLOYEE.

**Q12. Is J_GRADE automatically related to EMP through a foreign key?**

No. The supplied structure matches salary ranges rather than establishing a foreign-key relationship.

**Q13. What is the difference between an ER diagram and an SQL JOIN?**

An ER diagram visually describes the conceptual data relationships, whereas an SQL JOIN retrieves related records from tables.

## 18. Summary

In this practical example, we used the existing EMP and DEPT database structure to understand ER modeling.

We identified:

- EMPLOYEE and DEPARTMENT as strong entities.
- EMP_ID and DEPT_ID as primary keys.
- WORKS_IN as a binary relationship.
- One-to-many cardinality from DEPARTMENT to EMPLOYEE.
- Partial participation for DEPARTMENT.
- Total participation for EMPLOYEE under the stated business rule.
- EMP.DEPT_ID as a foreign key referencing DEPT.DEPT_ID.

We also examined why J_GRADE and MANAGER_ID should not be assigned relationships without verifying the corresponding business rules and constraints.

This example brings together the main concepts of ER modeling and provides a foundation for understanding how conceptual designs are translated into relational schemas.
