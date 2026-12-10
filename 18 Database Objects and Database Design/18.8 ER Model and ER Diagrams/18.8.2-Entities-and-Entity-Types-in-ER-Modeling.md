# Entities and Entity Types in ER Modeling

## 1. Introduction

In an Entity-Relationship (ER) model, an **entity** represents a real-world object, person, place, concept, or thing about which data needs to be stored.

Entities are the basic building blocks of an ER model.

Examples of entities include:

- An employee
- A department
- A product
- A customer
- A location
- A bank account

An ER model identifies entities and describes their properties and relationships with other entities.

For example, in an organization's database, employees work in departments. Therefore, `EMPLOYEE` and `DEPARTMENT` can be represented as entity types.

## 2. What Is an Entity?

An **entity** is a uniquely identifiable real-world object or concept for which information is maintained in a database.

An entity may be:

- A person, such as an employee.
- A place, such as a department location.
- An object, such as a product.
- An event, such as a payment.
- A concept, such as a job grade.

### Example

Consider an organization with the following employees:

| EMP_ID | F_NAME | L_NAME | DEPT_ID |
|---:|---|---|---:|
| 1 | Akash | Pandey | 21 |
| 2 | Prabhakaran | Ganeshan | 22 |
| 3 | DEEP | Nair | 24 |

Each employee represents an individual entity.

For example:

- Employee with `EMP_ID = 1` is one entity.
- Employee with `EMP_ID = 2` is another entity.
- Employee with `EMP_ID = 3` is another entity.

Although all these entities represent employees, each one represents a different individual.

### Important Points

- An entity represents an individual object or concept.
- An entity must be distinguishable from other entities.
- An entity has properties that describe it.
- An entity can participate in relationships with other entities.
- Entities are represented in an ER diagram using rectangles in the traditional Chen notation.

## 3. What Is an Entity Type?

An **entity type** defines a category or structure of entities that share common properties.

It describes what kind of information should be maintained for entities belonging to that category.

### Example

Consider employees in an organization.

Every employee may have the following properties:

- Employee ID
- First Name
- Last Name
- Email
- Salary
- Department ID

The general definition of an employee is an entity type.

Individual employees are entities belonging to that entity type.

For example:

**Entity Type:** EMPLOYEE

**Entities:**

| EMP_ID | F_NAME | L_NAME |
|---:|---|---|
| 1 | Akash | Pandey |
| 2 | Prabhakaran | Ganeshan |
| 3 | DEEP | Nair |

Here:

- `EMPLOYEE` is the entity type.
- Akash Pandey is one entity.
- Prabhakaran Ganeshan is another entity.
- DEEP Nair is another entity.

All individual employee entities follow the structure defined by the `EMPLOYEE` entity type.

### Important Points

- An entity type defines a common category.
- It specifies the properties that entities of that type possess.
- Multiple entities can belong to the same entity type.
- An entity type is represented using a rectangle in traditional Chen ER notation.

## 4. Entity vs Entity Type

Entity and entity type are related concepts, but they are not the same.

| Entity | Entity Type |
|---|---|
| Represents an individual object or instance. | Represents a category or structure. |
| It is a specific occurrence. | It defines a general category. |
| Multiple entities can belong to one entity type. | One entity type can describe many entities. |
| Example: Employee with EMP_ID 1. | Example: EMPLOYEE. |
| Represents actual individual data. | Defines the common properties of those individuals. |

### Simple Real-World Example

Consider students in a college.

- `STUDENT` is the entity type.
- Student with ID 101 is one entity.
- Student with ID 102 is another entity.
- Student with ID 103 is another entity.

The entity type describes the common structure, while each entity represents an individual student.

## 5. What Is an Entity Set?

An **entity set** is a collection of entities of the same entity type at a particular point in time.

For example, consider all employees currently maintained in an organization's database.

The collection of all individual employee entities forms the `EMPLOYEE` entity set.

### Example

Suppose the organization currently has these employees:

| EMP_ID | F_NAME | L_NAME |
|---:|---|---|
| 1 | Akash | Pandey |
| 2 | Prabhakaran | Ganeshan |
| 3 | DEEP | Nair |
| 4 | Ashwin | K |

Here:

- `EMPLOYEE` is the entity type.
- Each employee record represents an entity.
- The collection of these employee entities forms the entity set.

### Entity Type vs Entity Set

| Entity Type | Entity Set |
|---|---|
| Defines the structure of a category. | Contains the entities belonging to that category. |
| Describes common properties. | Represents the collection of individual instances. |
| Generally remains defined in the database design. | Its membership changes as entities are added or removed. |
| Example: EMPLOYEE. | Example: All employee entities currently stored. |

**Remember:** An entity type describes what an entity should look like. An entity set contains the actual entities belonging to that type.

## 6. Examples Using Existing Database Tables

The existing practice database contains three tables:

- `EMP`
- `DEPT`
- `J_GRADE`

These tables can help us understand entity types and their individual entities.

### 6.1 EMP

The `EMP` table stores employee information.

Its entity type can be represented as:

**EMPLOYEE**

Some of its attributes are:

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

For example, the record with `EMP_ID = 10` represents one employee entity.

### 6.2 DEPT

The `DEPT` table stores department information.

Its entity type can be represented as:

**DEPARTMENT**

Some of its attributes are:

- DEPT_ID
- DEPT_NAME
- MANAGER_ID
- LOC_ID

For example, the department with `DEPT_ID = 23` represents one department entity.

### 6.3 J_GRADE

The `J_GRADE` table stores salary grade ranges.

Its entity type can be represented as:

**JOB_GRADE**

Its attributes are:

- GRADE
- LOW_SAL
- HIGH_SAL

For example, the record with `GRADE = 'A'` represents one job-grade entity.

These examples demonstrate how different categories of information can be modeled as separate entity types.

## 7. Entity Type and Database Table

An entity type in conceptual database design is commonly implemented as a table in a relational database.

However, an entity type and a database table are not exactly the same concept.

| Entity Type | Database Table |
|---|---|
| Belongs to conceptual ER modeling. | Belongs to relational database implementation. |
| Describes a category of entities and its properties. | Stores data in rows and columns. |
| Represented as a rectangle in traditional Chen notation. | Created using `CREATE TABLE`. |
| Focuses on conceptual structure. | Defines physical database structure, columns, and constraints. |

### Example

In ER modeling:

`EMPLOYEE` is an entity type.

In MySQL:

`EMP` is the corresponding relational table in the practice database.

The entity type describes the employee concept, while the table stores employee records.

## 8. Characteristics of an Entity

An entity generally has the following characteristics:

### 8.1 Identifiable

An entity should be distinguishable from other entities.

For example, two employees may have the same first name, but their employee IDs can distinguish them.

### 8.2 Has Properties

An entity has attributes that describe it.

For example, an employee may have an employee ID, name, salary, and department ID.

### 8.3 Can Participate in Relationships

An entity can be associated with other entities.

For example, an employee works in a department.

### 8.4 Represents a Real-World Concept

An entity represents something meaningful in the system being designed.

For example, an employee, department, or job grade may be relevant to an organization's database.

## 9. Entity Representation in an ER Diagram

In traditional Chen ER notation, an entity type is represented using a rectangle.

Example:

```text
+-------------+
|  EMPLOYEE   |
+-------------+
```

Another entity type:

```text
+--------------+
|  DEPARTMENT  |
+--------------+
```

These rectangles represent entity types, not individual employee or department records.

Individual entities are represented conceptually as instances belonging to those entity types. They are not normally drawn as separate rectangles in a standard ER diagram.

## 10. Common Mistakes

### Mistake 1: Confusing an Entity with an Entity Type

Incorrect understanding:

- EMPLOYEE is one individual employee.

Correct understanding:

- EMPLOYEE is an entity type.
- A particular employee record represents an entity.

### Mistake 2: Treating an Entity Set as an Entity Type

An entity type defines a category, whereas an entity set contains the individual entities belonging to that category.

### Mistake 3: Assuming an Entity Must Be a Physical Object

An entity does not have to be a physical object.

Examples of conceptual entities include:

- A payment
- A booking
- A transaction
- A job grade

### Mistake 4: Assuming an Entity Type and a Table Are Identical

An entity type belongs to conceptual modeling, while a table belongs to relational implementation. They are related, but they represent different stages of database design.

### Mistake 5: Assuming Every Entity Must Have a Different Name

Different entities can have the same descriptive values, such as the same first name.

They must be distinguishable through an appropriate identification mechanism.

## 11. Interview Questions and Answers

**Q1. What is an entity?**

An entity is a uniquely identifiable real-world object or concept about which information is stored in a database.

**Q2. What is an entity type?**

An entity type defines a category of entities that share common properties.

**Q3. What is an entity set?**

An entity set is a collection of entities belonging to the same entity type at a particular point in time.

**Q4. What is the difference between an entity and an entity type?**

An entity represents an individual instance, whereas an entity type defines the common structure or category to which those instances belong.

**Q5. Can multiple entities belong to the same entity type?**

Yes. For example, multiple individual employees belong to the `EMPLOYEE` entity type.

**Q6. What is the difference between an entity type and an entity set?**

An entity type defines the category and its structure, whereas an entity set contains the individual entities belonging to that category.

**Q7. How is an entity type represented in a traditional ER diagram?**

An entity type is represented using a rectangle in traditional Chen notation.

**Q8. Is a database table the same as an entity type?**

No. An entity type is a conceptual modeling component, while a database table is a relational implementation structure.

**Q9. Can an entity represent an abstract concept?**

Yes. An entity can represent a physical object or an abstract concept, such as a payment, transaction, or job grade.

**Q10. Give an example of an entity, entity type, and entity set.**

- Entity type: EMPLOYEE.
- Entity: Employee with EMP_ID 10.
- Entity set: All employee entities currently maintained in the database.

## 12. Summary

- An entity represents an individual real-world object or concept.
- An entity type defines a category of entities with common properties.
- An entity set is a collection of entities belonging to the same entity type.
- Multiple entities can belong to one entity type.
- An entity should be distinguishable from other entities.
- Entity types are represented using rectangles in traditional Chen ER notation.
- Entity types belong to conceptual modeling, while database tables belong to relational implementation.
- `EMP`, `DEPT`, and `J_GRADE` provide practical examples for understanding entity types and their individual records.

Understanding entities, entity types, and entity sets is essential before learning how attributes describe entities and how relationships connect them.
