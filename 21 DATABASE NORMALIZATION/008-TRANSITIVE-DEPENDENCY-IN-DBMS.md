
# Transitive Dependency in DBMS

## 1. What is Transitive Dependency?

Transitive Dependency occurs when a non-prime attribute depends on another non-prime attribute instead of depending directly on a candidate key.

In simple words:

An attribute depends on the primary key through another non-key attribute.

It is a type of Functional Dependency.

### General Representation

A → B

B → C

Therefore:

A → C

Here:

- A determines B.
- B determines C.
- A indirectly determines C.

This indirect dependency is called Transitive Dependency.

**Important:** In the common normalization example, A is a candidate key, while B and C are non-prime attributes.

---

## 2. Understanding Transitive Dependency with an Example

Consider the following EMPLOYEE table:

| Employee_ID | Employee_Name | Department_ID | Department_Name |
|---|---|---|---|
| 101 | Rahul | D01 | Development |
| 102 | Priya | D02 | Testing |
| 103 | Kiran | D01 | Development |
| 104 | Arun | D03 | HR |

Assume:

- Every employee has a unique Employee_ID.
- Every employee belongs to one department.
- Every Department_ID identifies exactly one Department_Name.

### Identify the Primary Key

Employee_ID is the primary key because it uniquely identifies each employee.

### Identify the Functional Dependencies

Employee_ID → Employee_Name

Employee_ID → Department_ID

Department_ID → Department_Name

Now observe:

Employee_ID determines Department_ID.

Department_ID determines Department_Name.

Therefore:

Employee_ID → Department_Name

Department_Name is indirectly determined through Department_ID.

This is called Transitive Dependency.

### Dependency Flow

Employee_ID → Department_ID → Department_Name

Here:

- Employee_ID is the determinant.
- Department_ID is the intermediate attribute.
- Department_Name is the indirectly dependent attribute.

---

## 3. Step-by-Step Explanation

Let's understand the example carefully.

### Step 1: Employee_ID determines Employee_Name

Employee_ID → Employee_Name

For example:

Employee_ID = 101

Employee_Name = Rahul

Each Employee_ID identifies one employee name.

### Step 2: Employee_ID determines Department_ID

Employee_ID → Department_ID

For example:

Employee_ID = 101

Department_ID = D01

Each employee belongs to a department.

### Step 3: Department_ID determines Department_Name

Department_ID → Department_Name

For example:

Department_ID = D01

Department_Name = Development

Each Department_ID identifies a department name.

### Step 4: Identify the Transitive Dependency

Combining the dependencies:

Employee_ID → Department_ID

Department_ID → Department_Name

Therefore:

Employee_ID → Department_Name

Employee_ID determines Department_Name through Department_ID.

This is Transitive Dependency.

---

## 4. Why is Transitive Dependency a Problem?

When multiple pieces of information are stored in one table, the same department information may be repeated for multiple employees.

For example:

| Employee_ID | Employee_Name | Department_ID | Department_Name |
|---|---|---|---|
| 101 | Rahul | D01 | Development |
| 103 | Kiran | D01 | Development |

The department name Development is repeated.

This can cause the following anomalies.

### 1. Update Anomaly

Suppose the department name Development changes to Software Development.

We must update every employee record belonging to D01.

If we update only one row, the table may contain inconsistent department names.

### 2. Insertion Anomaly

Suppose a new department D04, named Support, is created.

If no employee belongs to that department yet, we may not be able to store the department information independently in this employee table without inserting an artificial employee or changing the table design.

### 3. Deletion Anomaly

Suppose employee 104 is the only employee in department D03.

If we delete employee 104, we also lose the only stored information about department D03 and its name HR.

These problems occur because employee and department information are stored together.

---

## 5. How Can We Remove Transitive Dependency?

We can remove Transitive Dependency by decomposing the original table into separate related tables.

### Before Decomposition

EMPLOYEE:

| Employee_ID | Employee_Name | Department_ID | Department_Name |
|---|---|---|---|
| 101 | Rahul | D01 | Development |
| 102 | Priya | D02 | Testing |
| 103 | Kiran | D01 | Development |
| 104 | Arun | D03 | HR |

### After Decomposition

We separate the employee details and department details.

### EMPLOYEE TABLE

| Employee_ID (PK) | Employee_Name | Department_ID (FK) |
|---|---|---|
| 101 | Rahul | D01 |
| 102 | Priya | D02 |
| 103 | Kiran | D01 |
| 104 | Arun | D03 |

### DEPARTMENT TABLE

| Department_ID (PK) | Department_Name |
|---|---|
| D01 | Development |
| D02 | Testing |
| D03 | HR |

Now:

- Employee information is stored in EMPLOYEE.
- Department information is stored in DEPARTMENT.
- Department_ID connects both tables.
- Department_ID is the primary key in DEPARTMENT.
- Department_ID is a foreign key in EMPLOYEE.

The department name is no longer repeated in the EMPLOYEE table.

The transitive dependency has been removed from the EMPLOYEE relation.

---

## 6. SQL Implementation in MySQL

Let's implement the decomposed tables.

### Step 1: Create DEPARTMENT Table

```sql
CREATE TABLE DEPARTMENT (
    DEPARTMENT_ID VARCHAR(10) PRIMARY KEY,
    DEPARTMENT_NAME VARCHAR(50)
);
```

### Step 2: Create EMPLOYEE Table

```sql
CREATE TABLE EMPLOYEE (
    EMPLOYEE_ID INT PRIMARY KEY,
    EMPLOYEE_NAME VARCHAR(50),
    DEPARTMENT_ID VARCHAR(10),
    FOREIGN KEY (DEPARTMENT_ID)
    REFERENCES DEPARTMENT(DEPARTMENT_ID)
);
```

### Step 3: Insert Department Records

```sql
INSERT INTO DEPARTMENT
VALUES
('D01', 'Development'),
('D02', 'Testing'),
('D03', 'HR');
```

### Step 4: Insert Employee Records

```sql
INSERT INTO EMPLOYEE
VALUES
(101, 'Rahul', 'D01'),
(102, 'Priya', 'D02'),
(103, 'Kiran', 'D01'),
(104, 'Arun', 'D03');
```

### Step 5: Retrieve Employee and Department Information

```sql
SELECT
    E.EMPLOYEE_ID,
    E.EMPLOYEE_NAME,
    D.DEPARTMENT_ID,
    D.DEPARTMENT_NAME
FROM EMPLOYEE E
INNER JOIN DEPARTMENT D
ON E.DEPARTMENT_ID = D.DEPARTMENT_ID;
```

Expected Output:

| EMPLOYEE_ID | EMPLOYEE_NAME | DEPARTMENT_ID | DEPARTMENT_NAME |
|---|---|---|---|
| 101 | Rahul | D01 | Development |
| 102 | Priya | D02 | Testing |
| 103 | Kiran | D01 | Development |
| 104 | Arun | D03 | HR |

We can retrieve the original information using an INNER JOIN.

---

## 7. Difference Between Partial and Transitive Dependency

Both are important concepts in Database Normalization, but they are different.

| Partial Dependency | Transitive Dependency |
|---|---|
| A non-prime attribute depends on a proper subset of a candidate key. | A non-prime attribute depends on another non-prime attribute through a functional dependency. |
| Associated with composite candidate keys. | Can occur even when the candidate key contains only one attribute. |
| Violates 2NF when the relation is otherwise in 1NF. | Violates 3NF when the relation is otherwise in 2NF and the relevant attributes are non-prime. |
| Example: Student_ID → Student_Name when the key is (Student_ID, Course_ID). | Example: Department_ID → Department_Name when Employee_ID is the candidate key. |

### Easy Way to Remember

Partial Dependency:

A part of the composite key determines a non-prime attribute.

Transitive Dependency:

A key determines one attribute, and that attribute determines another non-prime attribute.

---

## 8. Relationship Between Transitive Dependency and 3NF

Transitive Dependency is closely related to Third Normal Form (3NF).

A relation is in Third Normal Form when:

1. It is already in Second Normal Form (2NF).
2. For every non-trivial functional dependency X → A, at least one of the following conditions must hold:
   - X is a superkey.
   - A is a prime attribute.

A prime attribute is an attribute that belongs to at least one candidate key.

In our EMPLOYEE example:

Employee_ID → Department_ID

Department_ID → Department_Name

Assume Employee_ID is the only candidate key.

Then:

- Employee_ID is a candidate key.
- Department_ID is a non-prime attribute.
- Department_Name is a non-prime attribute.

The dependency Department_ID → Department_Name violates 3NF because:

- Department_ID is not a superkey.
- Department_Name is not a prime attribute.

Therefore, the original relation is not in 3NF.

After decomposition into EMPLOYEE and DEPARTMENT, both relations satisfy 3NF under the stated assumptions.

**Important:**

- 2NF removes Partial Dependency.
- 3NF addresses Transitive Dependency and other dependencies that violate its formal condition.
- A relation must be in 2NF before it can be in 3NF.

---

## 9. Important Interview Questions and Answers

### Q1. What is Transitive Dependency?

**Answer:**

Transitive Dependency occurs when a non-prime attribute depends on another non-prime attribute through a functional dependency, rather than depending directly on a candidate key.

### Q2. Give an example of Transitive Dependency.

**Answer:**

Consider the following dependencies:

Employee_ID → Department_ID

Department_ID → Department_Name

Therefore:

Employee_ID → Department_Name

Department_Name is transitively dependent on Employee_ID through Department_ID.

### Q3. Which Normal Form addresses Transitive Dependency?

**Answer:**

Third Normal Form (3NF) addresses Transitive Dependency and other dependencies that violate its formal conditions.

### Q4. Can Transitive Dependency occur with a single-column primary key?

**Answer:**

Yes. For example:

Employee_ID → Department_ID

Department_ID → Department_Name

Employee_ID is a single-column primary key, but Department_Name is transitively dependent on it.

### Q5. What is the difference between Partial and Transitive Dependency?

**Answer:**

Partial Dependency occurs when a non-prime attribute depends on only a part of a composite candidate key.

Transitive Dependency occurs when a non-prime attribute depends on another non-prime attribute through a functional dependency.

### Q6. How can we remove Transitive Dependency?

**Answer:**

We can remove Transitive Dependency by decomposing the original relation into smaller related relations while preserving the necessary relationships.

### Q7. Does every dependency involving three attributes represent Transitive Dependency?

**Answer:**

No. A Transitive Dependency requires a chain of functional dependencies. Merely having three attributes does not mean that a transitive dependency exists.

### Q8. What is the difference between 2NF and 3NF?

**Answer:**

- 2NF requires 1NF and full functional dependency of every non-prime attribute on every candidate key.
- 3NF requires 2NF and, for every non-trivial functional dependency X → A, either X must be a superkey or A must be a prime attribute.

---

## 10. Lesson Summary

- Transitive Dependency is an indirect functional dependency.
- It occurs when one attribute determines another attribute, which in turn determines a third attribute.
- General representation: A → B and B → C, therefore A → C.
- Employee_ID → Department_ID is one dependency.
- Department_ID → Department_Name is another dependency.
- Therefore, Employee_ID → Department_Name is a Transitive Dependency.
- Transitive Dependency can cause data redundancy and anomalies.
- Decomposition helps remove the problematic dependency.
- Third Normal Form (3NF) addresses Transitive Dependency and other dependencies that violate its formal conditions.

**Next Topic:** Spurious Tuples in DBMS
