# Cardinality Ratios in ER Modeling

## 1. Introduction

In an Entity-Relationship (ER) model, **cardinality ratio** describes how many entities of one entity type can be associated with entities of another entity type through a relationship.

It helps database designers understand the number of possible associations between entities.

For example, consider employees and departments:

- One department can have multiple employees.
- Each employee may belong to one department.

This is a one-to-many relationship from `DEPARTMENT` to `EMPLOYEE`.

Cardinality ratios help define these relationship rules before converting an ER model into relational tables.

## 2. What Is Cardinality?

**Cardinality** describes the number of entity instances that can participate in a relationship.

In ER modeling, cardinality helps answer questions such as:

- Can one employee belong to multiple departments?
- Can one department have multiple employees?
- Can one customer place multiple orders?
- Can one order contain multiple products?

Cardinality is an important part of relationship design.

## 3. What Is a Cardinality Ratio?

A **cardinality ratio** specifies the maximum number of entities that can be associated with another entity through a relationship.

The main cardinality ratios in binary relationships are:

1. One-to-One (1:1)
2. One-to-Many (1:N)
3. Many-to-One (N:1)
4. Many-to-Many (M:N)

These ratios describe the maximum association allowed by the relationship.

**Important:** Cardinality ratio describes the maximum number of related entities. Whether participation is mandatory or optional is a separate concept covered under participation constraints.

## 4. One-to-One Relationship (1:1)

A **one-to-one relationship** exists when one entity from the first entity type can be associated with at most one entity from the second entity type, and vice versa.

### Example

Consider:

- PERSON
- PASSPORT

Assume the business rules require:

- Each person can have at most one passport in this model.
- Each passport belongs to at most one person.

This is a one-to-one relationship.

### ER Diagram

```text id="yd8u4w"
+--------+       HAS       +----------+
| PERSON |----------------| PASSPORT |
+--------+                +----------+
    1                         1
```

### Explanation

- One person is associated with at most one passport.
- One passport is associated with at most one person.

### Example Data

**PERSON**

| PERSON_ID | PERSON_NAME |
|---:|---|
| 1 | Person A |
| 2 | Person B |
| 3 | Person C |

**PASSPORT**

| PASSPORT_ID | PERSON_ID |
|---:|---:|
| 501 | 1 |
| 502 | 2 |
| 503 | 3 |

Each person is associated with one passport, and each passport is associated with one person in this example.

### Important Points

- One entity can be associated with at most one entity on the other side.
- The reverse direction also allows at most one.
- It is represented using `1:1`.

## 5. One-to-Many Relationship (1:N)

A **one-to-many relationship** exists when one entity from the first entity type can be associated with multiple entities from the second entity type, while each entity on the second side can be associated with at most one entity on the first side.

### Example: Department and Employee

Consider:

- DEPARTMENT
- EMPLOYEE

Business rule:

- One department can have many employees.
- Each employee belongs to at most one department.

This is a one-to-many relationship from `DEPARTMENT` to `EMPLOYEE`.

### ER Diagram

```text id="r8my4u"
+------------+      WORKS_IN      +------------+
| DEPARTMENT |-------------------|  EMPLOYEE  |
+------------+                   +------------+
       1                               N
```

### Explanation

Suppose department 22 has several employees:

| EMP_ID | F_NAME | DEPT_ID |
|---:|---|---:|
| 2 | Prabhakaran | 22 |
| 7 | Shashi | 22 |
| 8 | Andy | 22 |
| 13 | Braven | 22 |

Here:

- One department is associated with multiple employees.
- Each employee record refers to one department.

Therefore, the relationship is `1:N` from department to employee.

### Important Points

- One department can have multiple employees.
- Each employee can be associated with at most one department in this model.
- The foreign key is commonly placed on the many side when implementing a one-to-many relationship.

In the existing practice database, `EMP.DEPT_ID` references `DEPT.DEPT_ID`.

## 6. Many-to-One Relationship (N:1)

A **many-to-one relationship** is the same association as a one-to-many relationship, viewed from the opposite direction.

### Example: Employee and Department

Consider:

- EMPLOYEE
- DEPARTMENT

Business rule:

- Many employees can belong to one department.
- Each employee belongs to at most one department.

From the employee's perspective, this is a many-to-one relationship.

### ER Diagram

```text
+------------+      WORKS_IN      +------------+
|  EMPLOYEE  |-------------------| DEPARTMENT |
+------------+                   +------------+
       N                               1
```

### Explanation

Multiple employees can be associated with the same department.

For example:

- Employee 2 belongs to department 22.
- Employee 7 belongs to department 22.
- Employee 8 belongs to department 22.

Therefore:

- From `DEPARTMENT` to `EMPLOYEE`: 1:N.
- From `EMPLOYEE` to `DEPARTMENT`: N:1.

### Important Points

- Many-to-one is the reverse perspective of one-to-many.
- The relationship itself is the same.
- The direction from which we describe the relationship determines whether we call it 1:N or N:1.

## 7. Many-to-Many Relationship (M:N)

A **many-to-many relationship** exists when multiple entities from the first entity type can be associated with multiple entities from the second entity type.

### Example: Employee and Project

Consider:

- EMPLOYEE
- PROJECT

Business rules:

- One employee can work on multiple projects.
- One project can have multiple employees.

This is a many-to-many relationship.

### ER Diagram

```text
+------------+      WORKS_ON      +---------+
|  EMPLOYEE  |-------------------| PROJECT |
+------------+                   +---------+
       M                               N
```

### Example Data

**EMPLOYEE**

| EMP_ID | F_NAME |
|---:|---|
| 1 | Akash |
| 2 | Prabhakaran |

**PROJECT**

| PROJECT_ID | PROJECT_NAME |
|---:|---|
| 101 | Project A |
| 102 | Project B |

The associations may look like this:

| EMP_ID | PROJECT_ID |
|---:|---:|
| 1 | 101 |
| 1 | 102 |
| 2 | 101 |
| 2 | 102 |

Explanation:

- Employee 1 works on projects 101 and 102.
- Employee 2 works on projects 101 and 102.
- Project 101 has employees 1 and 2.
- Project 102 has employees 1 and 2.

Therefore, the relationship is many-to-many.

### Important Points

- Multiple entities on one side can be associated with multiple entities on the other side.
- It is represented using `M:N` or `M:M`.
- In relational database implementation, it is commonly converted into an associative or junction table.

## 8. Comparison of Cardinality Ratios

| Cardinality Ratio | Meaning | Example |
|---|---|---|
| 1:1 | One entity relates to at most one entity on the other side, in both directions. | PERSON and PASSPORT |
| 1:N | One entity relates to multiple entities on the other side. | DEPARTMENT to EMPLOYEE |
| N:1 | Multiple entities relate to one entity on the other side. | EMPLOYEE to DEPARTMENT |
| M:N | Multiple entities on both sides can be associated. | EMPLOYEE and PROJECT |

## 9. Cardinality Ratio vs Cardinality Constraints

These terms are related but are not always used identically in every textbook or ER notation.

In the traditional ER model:

- Cardinality ratio commonly refers to the maximum relationship count, such as 1:1, 1:N, and M:N.
- Minimum participation is described separately through participation constraints.

Some modern notations express both minimum and maximum values together.

For example:

- `(0,1)` means zero or one.
- `(1,1)` means exactly one.
- `(0,N)` means zero or many.
- `(1,N)` means one or many.

These are minimum-maximum participation specifications, not just simple cardinality ratios.

## 10. Cardinality in the Existing EMP and DEPT Tables

The existing practice database demonstrates a one-to-many relationship between `DEPT` and `EMP`.

### DEPT Table

The `DEPT` table contains department information.

Its identifying attribute is:

`DEPT_ID`

### EMP Table

The `EMP` table contains employee information.

Its identifying attribute is:

`EMP_ID`

It also contains:

`DEPT_ID`

This attribute references `DEPT.DEPT_ID`.

### Relationship

```text
+------------+       WORKS_IN       +------------+
|    DEPT    |---------------------|    EMP     |
+------------+                     +------------+
| PK DEPT_ID |                     | PK EMP_ID  |
| DEPT_NAME  |                     | FK DEPT_ID |
+------------+                     +------------+
       1                                 N
```

### Explanation

- One department can be associated with multiple employees.
- Each employee can reference one department through `DEPT_ID`.
- The relationship is one-to-many from department to employee.

**Important:** This describes the relationship structure. Whether every department must have an employee, or whether every employee must have a department, depends on participation constraints and the actual column definition.

## 11. How Cardinality Affects Relational Database Design

Cardinality ratios help determine how relationships should be implemented in relational tables.

### 11.1 One-to-One (1:1)

A one-to-one relationship can commonly be implemented using a foreign key with a UNIQUE constraint on one side.

The appropriate side depends on the business rules and participation requirements.

### 11.2 One-to-Many (1:N)

A one-to-many relationship is commonly implemented by placing the foreign key on the many side.

Example:

`EMP.DEPT_ID` references `DEPT.DEPT_ID`.

### 11.3 Many-to-Many (M:N)

A many-to-many relationship is commonly implemented using an additional junction table.

The junction table contains foreign keys referencing both related tables.

For example, an employee-project relationship may use:

`EMP_PROJECT`

with:

- EMP_ID
- PROJECT_ID

The combination can be used as a composite primary key if each employee-project pair must be unique.

Detailed conversion rules are covered in the ER Schema and Relational Schema section.

## 12. Common Mistakes

### Mistake 1: Confusing 1:N and N:1

They describe the same relationship from opposite directions.

- Department to Employee: 1:N.
- Employee to Department: N:1.

### Mistake 2: Assuming 1:N Means Every Parent Must Have Children

A one-to-many cardinality ratio specifies the maximum number of related entities. It does not automatically require every parent entity to have one or more children.

Minimum participation is a separate constraint.

### Mistake 3: Confusing Cardinality Ratio with Number of Records

Cardinality ratio describes the relationship rules, not the current number of rows in a table.

A department may currently have five employees, but the relationship can still be one-to-many.

### Mistake 4: Assuming a Many-to-Many Relationship Can Be Directly Stored as One Foreign Key

A relational database commonly uses a junction table to implement a many-to-many relationship.

### Mistake 5: Assuming 1:1 Means Both Entities Must Always Exist

A one-to-one maximum cardinality does not automatically mean participation is mandatory on both sides.

Minimum participation must also be specified.

## 13. Interview Questions and Answers

**Q1. What is cardinality in ER modeling?**

Cardinality describes how many entity instances can participate in a relationship.

**Q2. What is a cardinality ratio?**

A cardinality ratio specifies the maximum number of entities that can be associated with another entity through a relationship.

**Q3. What are the four main cardinality ratios?**

One-to-one, one-to-many, many-to-one, and many-to-many.

**Q4. What is a one-to-one relationship?**

A relationship in which one entity can be associated with at most one entity on the other side, and vice versa.

**Q5. What is a one-to-many relationship?**

A relationship in which one entity can be associated with multiple entities on the other side.

**Q6. What is a many-to-one relationship?**

A relationship in which multiple entities can be associated with one entity on the other side.

**Q7. What is a many-to-many relationship?**

A relationship in which multiple entities from both entity types can be associated with one another.

**Q8. Give an example of a one-to-many relationship.**

One department having multiple employees is an example of a one-to-many relationship.

**Q9. Give an example of a many-to-many relationship.**

An employee working on multiple projects, while each project has multiple employees, is an example.

**Q10. What is the difference between 1:N and N:1?**

They describe the same relationship from opposite directions.

**Q11. How is a one-to-many relationship implemented in a relational database?**

A foreign key is commonly placed on the many side of the relationship.

**Q12. How is a many-to-many relationship implemented in a relational database?**

It is commonly implemented using a junction table containing foreign keys to both participating tables.

**Q13. Does a 1:N relationship mean every parent must have a child?**

No. The ratio specifies the maximum association. Minimum participation is a separate rule.

**Q14. What is the difference between cardinality ratio and participation constraint?**

Cardinality ratio describes the maximum number of related entities, while participation constraints describe whether participation is mandatory or optional.

**Q15. What cardinality relationship exists between the existing DEPT and EMP tables?**

There is a one-to-many relationship from `DEPT` to `EMP`, because one department can be associated with multiple employee records.

## 14. Summary

- Cardinality describes how many entities can participate in a relationship.
- A cardinality ratio specifies the maximum association between entity types.
- 1:1 represents one-to-one relationships.
- 1:N represents one-to-many relationships.
- N:1 represents many-to-one relationships.
- M:N represents many-to-many relationships.
- 1:N and N:1 describe the same relationship from opposite directions.
- Many-to-many relationships are commonly implemented using junction tables.
- One-to-many relationships are commonly implemented using a foreign key on the many side.
- Cardinality ratio and participation constraints describe different aspects of a relationship.

Understanding cardinality ratios helps define relationship rules correctly and prepares us for learning participation constraints in ER modeling.
