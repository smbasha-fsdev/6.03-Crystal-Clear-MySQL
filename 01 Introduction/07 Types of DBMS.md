# Types of DBMS

A **Database Management System (DBMS)** can be classified into different types based on how data is organized, stored, and accessed.

The major types of DBMS are:

1. Hierarchical DBMS
2. Network DBMS
3. Relational DBMS
4. Object-Oriented DBMS

## 1. Hierarchical DBMS

A **Hierarchical Database Management System** organizes data in a tree-like structure.

In this model:

- Data is organized into parent-child relationships.
- One parent can have multiple children.
- Each child generally has only one parent.

**Example:**

Consider a company with multiple departments, where each department has multiple employees.

```text
             COMPANY
                |
       +--------+--------+
       |                 |
    DEPT 10            DEPT 20
       |                 |
    +--+--+            +--+--+
    |     |            |     |
  EMP1  EMP2          EMP3  EMP4
```

**Advantages:**

- Simple tree-like structure.
- Suitable for data with hierarchical relationships.
- Efficient access when relationships follow the hierarchy.

**Disadvantages:**

- Difficult to represent many-to-many relationships.
- Changes to the hierarchy can be complicated.
- Data access is dependent on the tree structure.

## 2. Network DBMS

A **Network Database Management System** organizes data using a network of records connected through relationships.

In this model:

- A record can have multiple parent records.
- A record can have multiple child records.
- It supports more complex relationships than the hierarchical model.

**Example:**

A student can enroll in multiple courses, and each course can have multiple students.

```text
       STUDENT 1 -------- COURSE 1
           |                  |
           |                  |
           +-------------- COURSE 2
                              |
                              |
                         STUDENT 2
```

**Advantages:**

- Supports complex relationships.
- Can represent many-to-many relationships.
- Provides flexible data navigation.

**Disadvantages:**

- Database design can be complex.
- Navigation and maintenance require careful planning.
- Changes to relationships may be difficult to manage.

## 3. Relational DBMS (RDBMS)

A **Relational Database Management System (RDBMS)** stores data in the form of tables consisting of rows and columns.

In this model:

- Tables represent entities or related data.
- Rows represent records.
- Columns represent attributes.
- Relationships can be established using keys.

**Example:**

EMP Table

| EMPNO | ENAME | DEPTNO |
|---:|---|---:|
| 101 | ALLEN | 10 |
| 102 | SMITH | 20 |
| 103 | KING | 10 |

DEPT Table

| DEPTNO | DNAME |
|---:|---|
| 10 | ACCOUNTING |
| 20 | RESEARCH |

Here, `DEPTNO` connects the EMP table with the DEPT table.

**Examples of RDBMS:**

- MySQL
- Oracle Database
- Microsoft SQL Server
- PostgreSQL
- SQLite

**Advantages:**

- Stores data in an organized tabular format.
- Supports relationships between tables.
- Supports SQL for database operations.
- Provides constraints to maintain data integrity.
- Supports transaction management in suitable storage engines.

**Disadvantages:**

- Complex relationships may require multiple joins.
- Poor database design can cause data redundancy.
- Performance tuning may be required for large databases.

## 4. Object-Oriented DBMS

An **Object-Oriented Database Management System (OODBMS)** stores data in the form of objects, similar to the objects used in object-oriented programming.

An object can contain:

- Attributes (data)
- Methods (behavior)

**Example:**

Consider a Student object:

```text
Student
    |
    +-- studentId
    |
    +-- studentName
    |
    +-- course
    |
    +-- displayDetails()
```

**Advantages:**

- Suitable for complex data structures.
- Supports object-oriented concepts.
- Can represent objects directly.

**Disadvantages:**

- Less commonly used than relational databases.
- Requires knowledge of object-oriented database concepts.
- May have limited standardization compared with SQL-based relational systems.

## 5. Difference Between Different Types of DBMS

| Hierarchical DBMS | Network DBMS | RDBMS | Object-Oriented DBMS |
|---|---|---|---|
| Stores data in a tree structure. | Stores data in a network structure. | Stores data in tables. | Stores data as objects. |
| Uses parent-child relationships. | Supports multiple relationships between records. | Uses keys to establish relationships. | Uses object references and object relationships. |
| A child generally has one parent. | A record can have multiple parents. | Relationships are represented through tables. | Relationships are represented through objects. |
| Suitable for hierarchical data. | Suitable for complex interconnected data. | Suitable for structured relational data. | Suitable for complex object-based data. |

## 6. Which Type of DBMS Is MySQL?

MySQL is a **Relational Database Management System (RDBMS)**.

It stores data in tables consisting of rows and columns and uses SQL to manage and retrieve data.

Example:

```sql
CREATE TABLE EMP (
    EMPNO INT,
    ENAME VARCHAR(30),
    SAL DECIMAL(10,2)
);
```

The above statement creates a relational table named `EMP`.

## 7. Interview Questions

**Q1. What are the major types of DBMS?**

The major types are Hierarchical DBMS, Network DBMS, Relational DBMS, and Object-Oriented DBMS.

**Q2. What is Hierarchical DBMS?**

It is a DBMS that organizes data in a tree-like structure using parent-child relationships.

**Q3. What is Network DBMS?**

It is a DBMS that organizes records through interconnected relationships and supports multiple parent-child relationships.

**Q4. What is RDBMS?**

RDBMS is a type of DBMS that stores data in tables consisting of rows and columns.

**Q5. Which type of DBMS is MySQL?**

MySQL is a Relational Database Management System (RDBMS).

**Q6. What is Object-Oriented DBMS?**

It is a database management system that stores and manages data as objects.

**Q7. What is the difference between DBMS and RDBMS?**

RDBMS is a type of DBMS that follows the relational model and organizes data into tables. DBMS is the broader category of database management systems.
