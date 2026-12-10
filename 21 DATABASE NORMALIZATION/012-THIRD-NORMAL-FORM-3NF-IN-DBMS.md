
# Third Normal Form (3NF) in DBMS

## 1. What is Third Normal Form (3NF)?

Third Normal Form (3NF) is the third level of Database Normalization.

A relation is said to be in Third Normal Form when:

1. It is already in Second Normal Form (2NF).
2. For every non-trivial functional dependency X → A, at least one of the following conditions must be satisfied:
   - X is a Super Key.
   - A is a Prime Attribute.

In simple words:

A table must first satisfy 2NF, and non-key attributes should not depend on other non-key attributes in a way that violates the 3NF condition.

**Important:**

3NF addresses Transitive Dependencies and other functional dependencies that violate its formal definition.

---

## 2. Prerequisites for Understanding 3NF

Before understanding 3NF, let's revise some important terms.

### 1. Candidate Key

A Candidate Key is a minimal set of attributes that uniquely identifies each row in a table.

### 2. Super Key

A Super Key is a set of one or more attributes that uniquely identifies each row.

Every Candidate Key is a Super Key, but every Super Key is not necessarily a Candidate Key.

### 3. Prime Attribute

A Prime Attribute is an attribute that belongs to at least one Candidate Key.

### 4. Non-Prime Attribute

A Non-Prime Attribute is an attribute that does not belong to any Candidate Key.

### 5. Functional Dependency

Functional Dependency describes a relationship in which one attribute or a set of attributes determines another attribute or set of attributes.

Example:

Employee_ID → Employee_Name

### 6. Transitive Dependency

Transitive Dependency occurs when an attribute indirectly depends on a candidate key through another attribute.

Example:

Employee_ID → Department_ID

Department_ID → Department_Name

Therefore:

Employee_ID → Department_Name

---

## 3. Understanding 3NF with an Example

Consider the following EMPLOYEE table:

| Employee_ID | Employee_Name | Department_ID | Department_Name |
|---|---|---|---|
| 101 | Rahul | D01 | Development |
| 102 | Priya | D02 | Testing |
| 103 | Kiran | D01 | Development |
| 104 | Arun | D03 | HR |

Assume:

- Employee_ID uniquely identifies each employee.
- Every employee belongs to one department.
- Each Department_ID identifies exactly one Department_Name.
- A department can have multiple employees.

### Step 1: Identify the Candidate Key

Employee_ID uniquely identifies every row.

Therefore:

Employee_ID = Candidate Key

### Step 2: Identify Prime and Non-Prime Attributes

Prime Attribute:

- Employee_ID

Non-Prime Attributes:

- Employee_Name
- Department_ID
- Department_Name

### Step 3: Identify Functional Dependencies

Employee_ID → Employee_Name

Employee_ID → Department_ID

Department_ID → Department_Name

### Step 4: Identify Transitive Dependency

We know:

Employee_ID → Department_ID

Department_ID → Department_Name

Therefore:

Employee_ID → Department_Name

Department_Name is indirectly determined through Department_ID.

This is a Transitive Dependency.

### Step 5: Check 3NF

Consider the dependency:

Department_ID → Department_Name

Check the 3NF conditions:

1. Is Department_ID a Super Key?

   No. Department_ID identifies a department, not an individual employee row.

2. Is Department_Name a Prime Attribute?

   No. Department_Name does not belong to any candidate key in this relation.

Neither condition is satisfied.

Therefore, the relation violates 3NF.

---

## 4. How to Convert a Table into 3NF

To convert a relation into 3NF:

1. Ensure that the relation is already in 2NF.
2. Identify all candidate keys.
3. Identify all functional dependencies.
4. Identify dependencies that violate the 3NF condition.
5. Decompose the relation into smaller related tables.
6. Preserve the original information through a Lossless Decomposition.

### Before Decomposition

EMPLOYEE:

| Employee_ID | Employee_Name | Department_ID | Department_Name |
|---|---|---|---|
| 101 | Rahul | D01 | Development |
| 102 | Priya | D02 | Testing |
| 103 | Kiran | D01 | Development |
| 104 | Arun | D03 | HR |

Problem:

Department_ID determines Department_Name.

Department_ID → Department_Name

But Department_ID is not a Super Key, and Department_Name is not a Prime Attribute.

Therefore, this dependency violates 3NF.

### After Decomposition

We divide the original table into two related tables.

### 1. EMPLOYEE TABLE

| Employee_ID (PK) | Employee_Name | Department_ID (FK) |
|---|---|---|
| 101 | Rahul | D01 |
| 102 | Priya | D02 |
| 103 | Kiran | D01 |
| 104 | Arun | D03 |

Functional Dependencies:

Employee_ID → Employee_Name

Employee_ID → Department_ID

### 2. DEPARTMENT TABLE

| Department_ID (PK) | Department_Name |
|---|---|
| D01 | Development |
| D02 | Testing |
| D03 | HR |

Functional Dependency:

Department_ID → Department_Name

Now:

- Employee information is stored in EMPLOYEE.
- Department information is stored in DEPARTMENT.
- Department_ID connects both tables.
- Department_ID is the primary key in DEPARTMENT.
- Department_ID is a foreign key in EMPLOYEE.

Under the stated assumptions, both relations satisfy 3NF.

---

## 5. SQL Implementation in MySQL

Let's implement the 3NF design.

### Step 1: Create DEPARTMENT Table

```sql
CREATE TABLE DEPARTMENT (
    DEPARTMENT_ID VARCHAR(10) PRIMARY KEY,
    DEPARTMENT_NAME VARCHAR(50)
);
```

Explanation:

- DEPARTMENT_ID uniquely identifies each department.
- DEPARTMENT_NAME stores the department name.
- DEPARTMENT_ID is the primary key.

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

Explanation:

- EMPLOYEE_ID uniquely identifies each employee.
- EMPLOYEE_NAME stores the employee name.
- DEPARTMENT_ID stores the employee's department.
- DEPARTMENT_ID is a foreign key referencing DEPARTMENT.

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

### Step 5: Retrieve Department Records

```sql
SELECT * FROM DEPARTMENT;
```

Expected Output:

| DEPARTMENT_ID | DEPARTMENT_NAME |
|---|---|
| D01 | Development |
| D02 | Testing |
| D03 | HR |

### Step 6: Retrieve Employee Records

```sql
SELECT * FROM EMPLOYEE;
```

Expected Output:

| EMPLOYEE_ID | EMPLOYEE_NAME | DEPARTMENT_ID |
|---|---|---|
| 101 | Rahul | D01 |
| 102 | Priya | D02 |
| 103 | Kiran | D01 |
| 104 | Arun | D03 |

### Step 7: Retrieve Complete Employee and Department Information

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

The original information can be retrieved using JOIN operations.

---

## 6. Formal 3NF Condition

The formal definition of 3NF is important for interviews.

A relation is in 3NF if, for every non-trivial functional dependency:

X → A

At least one of these conditions must be true:

1. X is a Super Key.
2. A is a Prime Attribute.

### Understanding the Conditions

#### Condition 1: X is a Super Key

If the determinant is a Super Key, the dependency satisfies 3NF.

Example:

Employee_ID → Employee_Name

Employee_ID is a Super Key.

Therefore, this dependency satisfies 3NF.

#### Condition 2: A is a Prime Attribute

Even if X is not a Super Key, the dependency can satisfy 3NF when A is a Prime Attribute.

A Prime Attribute belongs to at least one Candidate Key.

This condition is important because some relations can satisfy 3NF even when a determinant is not a Super Key.

**Important:**

The simplified statement that 3NF removes every dependency between non-key attributes is useful for introductory examples, but the formal definition is more accurate and should be used when checking complex relations.

---

## 7. Difference Between 1NF, 2NF, and 3NF

| First Normal Form (1NF) | Second Normal Form (2NF) | Third Normal Form (3NF) |
|---|---|---|
| Requires atomic values and no repeating groups. | Requires 1NF and full functional dependency of every non-prime attribute on every candidate key. | Requires 2NF and satisfies the formal 3NF condition for every non-trivial functional dependency. |
| Addresses multivalued attributes and repeating groups. | Addresses Partial Dependencies. | Addresses Transitive Dependencies and other violations of the 3NF condition. |
| Does not necessarily remove Partial Dependency. | Removes Partial Dependency. | Removes dependencies that violate 3NF. |

### Easy Way to Remember

1NF:

One value in each cell.

2NF:

No Partial Dependency.

3NF:

Every non-trivial functional dependency must satisfy the Super Key or Prime Attribute condition.

---

## 8. Advantages of Third Normal Form

1. Reduces unnecessary data redundancy.
2. Helps prevent update anomalies.
3. Helps prevent insertion anomalies.
4. Helps prevent deletion anomalies.
5. Separates logically different information into related tables.
6. Improves database organization.
7. Makes data maintenance easier.

---

## 9. Limitations of Third Normal Form

1. A database may contain more tables after decomposition.
2. Retrieving complete information may require additional JOIN operations.
3. Some redundancy can still exist in relations that satisfy 3NF.
4. 3NF does not necessarily eliminate every type of dependency anomaly.
5. More advanced normalization, such as BCNF, may be required in some cases.

---

## 10. Difference Between 2NF and 3NF

| Second Normal Form (2NF) | Third Normal Form (3NF) |
|---|---|
| Requires 1NF. | Requires 2NF. |
| Removes Partial Dependencies. | Addresses dependencies that violate the 3NF condition. |
| Focuses on full functional dependency on candidate keys. | Uses the Super Key or Prime Attribute condition. |
| Example: Student_ID → Student_Name when the candidate key is (Student_ID, Course_ID). | Example: Department_ID → Department_Name when Employee_ID is the candidate key. |

---

## 11. Important Interview Questions and Answers

### Q1. What is Third Normal Form?

**Answer:**

Third Normal Form (3NF) is a level of Database Normalization in which a relation must be in 2NF, and for every non-trivial functional dependency X → A, either X must be a Super Key or A must be a Prime Attribute.

### Q2. Which dependency does 3NF address?

**Answer:**

3NF addresses Transitive Dependencies and other functional dependencies that violate its formal condition.

### Q3. What are the conditions for 3NF?

**Answer:**

1. The relation must be in 2NF.
2. For every non-trivial functional dependency X → A, either X must be a Super Key or A must be a Prime Attribute.

### Q4. What is a Super Key?

**Answer:**

A Super Key is a set of one or more attributes that uniquely identifies every row in a relation.

### Q5. What is a Prime Attribute?

**Answer:**

A Prime Attribute is an attribute that belongs to at least one Candidate Key.

### Q6. Can a table be in 2NF but not in 3NF?

**Answer:**

Yes. A relation can be in 2NF but not in 3NF when a functional dependency violates the formal 3NF condition.

### Q7. Does 3NF remove all data redundancy?

**Answer:**

No. 3NF reduces redundancy caused by certain functional dependencies, but it does not guarantee the complete elimination of all redundancy.

### Q8. What is the difference between 2NF and 3NF?

**Answer:**

2NF removes Partial Dependencies by requiring every non-prime attribute to be fully functionally dependent on every candidate key.

3NF requires that for every non-trivial functional dependency, the determinant is a Super Key or the dependent attribute is Prime.

### Q9. Can a relation be in 3NF without being in BCNF?

**Answer:**

Yes. Every relation in BCNF is in 3NF, but a relation can satisfy 3NF and still violate BCNF.

### Q10. What is the next normal form after 3NF?

**Answer:**

Boyce-Codd Normal Form (BCNF) is the next commonly studied normal form after 3NF.

---

## 12. Lesson Summary

- 3NF stands for Third Normal Form.
- A relation must first be in 2NF.
- For every non-trivial functional dependency X → A, either X must be a Super Key or A must be a Prime Attribute.
- 3NF addresses Transitive Dependencies and other dependencies that violate its formal condition.
- Prime Attributes belong to at least one Candidate Key.
- Super Keys uniquely identify rows.
- Decomposition can help remove problematic dependencies.
- Lossless Decomposition should be preserved.
- 3NF reduces certain types of redundancy and anomalies.
- BCNF is the next commonly studied normal form.

**Next Topic:** Boyce-Codd Normal Form (BCNF) in DBMS
