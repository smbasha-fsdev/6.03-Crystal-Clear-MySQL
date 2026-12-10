
# Second Normal Form (2NF) in DBMS

## 1. What is Second Normal Form (2NF)?

Second Normal Form (2NF) is the second level of Database Normalization.

A relation is said to be in Second Normal Form when:

1. It is already in First Normal Form (1NF).
2. Every non-prime attribute is fully functionally dependent on every candidate key.

In simple words:

A table must first satisfy 1NF, and no non-prime attribute should depend on only a part of any candidate key.

**Important:**

2NF eliminates Partial Dependencies.

---

## 2. Prerequisites for Understanding 2NF

Before understanding 2NF, let's revise a few important terms.

### 1. Candidate Key

A Candidate Key is a minimal set of attributes that can uniquely identify each row in a table.

### 2. Composite Key

A Composite Key is a key containing two or more attributes.

Example:

(Student_ID, Course_ID)

### 3. Prime Attribute

A Prime Attribute is an attribute that belongs to at least one candidate key.

### 4. Non-Prime Attribute

A Non-Prime Attribute is an attribute that does not belong to any candidate key.

### 5. Partial Dependency

Partial Dependency occurs when a non-prime attribute depends on only a proper subset of a candidate key.

### 6. Full Functional Dependency

Full Functional Dependency occurs when an attribute depends on the complete candidate key and not on any proper subset of that key.

---

## 3. Understanding 2NF with an Example

Consider the following STUDENT_COURSE table:

| Student_ID | Course_ID | Student_Name | Course_Name | Grade |
|---|---|---|---|---|
| 101 | C01 | Rahul | Java | A |
| 101 | C02 | Rahul | Python | B |
| 102 | C01 | Priya | Java | A |
| 102 | C02 | Priya | Python | C |

Assume:

- A student can enroll in multiple courses.
- A course can have multiple students.
- A student can enroll in a particular course only once.
- Each enrollment has one grade.

### Step 1: Identify the Candidate Key

Student_ID alone cannot uniquely identify a row because one student can enroll in multiple courses.

Course_ID alone cannot uniquely identify a row because multiple students can enroll in the same course.

Therefore, the combination:

(Student_ID, Course_ID)

uniquely identifies each row.

It is the composite candidate key.

### Step 2: Identify Prime and Non-Prime Attributes

Prime Attributes:

- Student_ID
- Course_ID

Non-Prime Attributes:

- Student_Name
- Course_Name
- Grade

### Step 3: Identify Functional Dependencies

Student_ID → Student_Name

Course_ID → Course_Name

(Student_ID, Course_ID) → Grade

### Step 4: Identify Partial Dependencies

Student_ID → Student_Name

Student_Name depends only on Student_ID, which is part of the composite candidate key.

Therefore, this is a Partial Dependency.

Course_ID → Course_Name

Course_Name depends only on Course_ID, which is another part of the composite candidate key.

Therefore, this is also a Partial Dependency.

### Step 5: Identify Full Functional Dependency

(Student_ID, Course_ID) → Grade

Grade depends on the complete combination of Student_ID and Course_ID.

Therefore, Grade is fully functionally dependent on the composite candidate key.

### Conclusion

The table contains Partial Dependencies.

Therefore, it is not in 2NF.

---

## 4. How to Convert a Table into 2NF

To convert a relation into 2NF:

1. Ensure that the relation is already in 1NF.
2. Identify all candidate keys.
3. Identify prime and non-prime attributes.
4. Identify Partial Dependencies.
5. Decompose the relation to remove Partial Dependencies.
6. Preserve the relationships between the decomposed tables.

Let's apply these steps to our example.

### Before Decomposition

STUDENT_COURSE:

| Student_ID | Course_ID | Student_Name | Course_Name | Grade |
|---|---|---|---|---|
| 101 | C01 | Rahul | Java | A |
| 101 | C02 | Rahul | Python | B |
| 102 | C01 | Priya | Java | A |
| 102 | C02 | Priya | Python | C |

We identified two Partial Dependencies:

Student_ID → Student_Name

Course_ID → Course_Name

We need to separate student and course information.

### After Decomposition

We create three tables.

### 1. STUDENT TABLE

| Student_ID (PK) | Student_Name |
|---|---|
| 101 | Rahul |
| 102 | Priya |

Functional Dependency:

Student_ID → Student_Name

### 2. COURSE TABLE

| Course_ID (PK) | Course_Name |
|---|---|
| C01 | Java |
| C02 | Python |

Functional Dependency:

Course_ID → Course_Name

### 3. ENROLLMENT TABLE

| Student_ID (PK, FK) | Course_ID (PK, FK) | Grade |
|---|---|---|
| 101 | C01 | A |
| 101 | C02 | B |
| 102 | C01 | A |
| 102 | C02 | C |

Functional Dependency:

(Student_ID, Course_ID) → Grade

Now:

- Student information is stored separately.
- Course information is stored separately.
- Enrollment information is stored separately.
- Partial Dependencies have been removed from the ENROLLMENT relation.

Under the stated assumptions, all three relations satisfy 2NF.

---

## 5. SQL Implementation in MySQL

Let's implement the 2NF design.

### Step 1: Create STUDENT Table

```sql
CREATE TABLE STUDENT (
    STUDENT_ID INT PRIMARY KEY,
    STUDENT_NAME VARCHAR(50)
);
```

Explanation:

- STUDENT_ID uniquely identifies each student.
- STUDENT_NAME stores the student's name.
- STUDENT_ID is the primary key.

### Step 2: Create COURSE Table

```sql
CREATE TABLE COURSE (
    COURSE_ID VARCHAR(10) PRIMARY KEY,
    COURSE_NAME VARCHAR(50)
);
```

Explanation:

- COURSE_ID uniquely identifies each course.
- COURSE_NAME stores the course name.
- COURSE_ID is the primary key.

### Step 3: Create ENROLLMENT Table

```sql
CREATE TABLE ENROLLMENT (
    STUDENT_ID INT,
    COURSE_ID VARCHAR(10),
    GRADE CHAR(2),
    PRIMARY KEY (STUDENT_ID, COURSE_ID),
    FOREIGN KEY (STUDENT_ID) REFERENCES STUDENT(STUDENT_ID),
    FOREIGN KEY (COURSE_ID) REFERENCES COURSE(COURSE_ID)
);
```

Explanation:

- STUDENT_ID identifies the student.
- COURSE_ID identifies the course.
- GRADE stores the student's grade for that course.
- Both IDs together form the composite primary key.
- STUDENT_ID is a foreign key referencing STUDENT.
- COURSE_ID is a foreign key referencing COURSE.

### Step 4: Insert Student Records

```sql
INSERT INTO STUDENT
VALUES
(101, 'Rahul'),
(102, 'Priya');
```

### Step 5: Insert Course Records

```sql
INSERT INTO COURSE
VALUES
('C01', 'Java'),
('C02', 'Python');
```

### Step 6: Insert Enrollment Records

```sql
INSERT INTO ENROLLMENT
VALUES
(101, 'C01', 'A'),
(101, 'C02', 'B'),
(102, 'C01', 'A'),
(102, 'C02', 'C');
```

### Step 7: Retrieve the Complete Information

```sql
SELECT
    S.STUDENT_ID,
    S.STUDENT_NAME,
    C.COURSE_ID,
    C.COURSE_NAME,
    E.GRADE
FROM STUDENT S
INNER JOIN ENROLLMENT E
ON S.STUDENT_ID = E.STUDENT_ID
INNER JOIN COURSE C
ON E.COURSE_ID = C.COURSE_ID;
```

Expected Output:

| STUDENT_ID | STUDENT_NAME | COURSE_ID | COURSE_NAME | GRADE |
|---|---|---|---|---|
| 101 | Rahul | C01 | Java | A |
| 101 | Rahul | C02 | Python | B |
| 102 | Priya | C01 | Java | A |
| 102 | Priya | C02 | Python | C |

The original information can be reconstructed using JOIN operations.

---

## 6. Does Every Table Need a Composite Key to Achieve 2NF?

No.

A relation with only single-attribute candidate keys is automatically in 2NF if it is already in 1NF.

Why?

Partial Dependency requires a non-prime attribute to depend on a proper subset of a candidate key.

A single-attribute candidate key has no non-empty proper subset that can determine another attribute.

### Example

EMPLOYEE:

| Employee_ID | Employee_Name | Salary |
|---|---|---|
| 101 | Rahul | 30000 |
| 102 | Priya | 35000 |
| 103 | Kiran | 40000 |

Assume Employee_ID is the only candidate key.

Functional Dependencies:

Employee_ID → Employee_Name

Employee_ID → Salary

Here:

- Employee_ID is a single-attribute candidate key.
- Employee_Name is a non-prime attribute.
- Salary is a non-prime attribute.
- Both non-prime attributes depend on the complete candidate key.

There is no Partial Dependency.

Therefore, assuming the table is in 1NF, it is also in 2NF.

---

## 7. Difference Between 1NF and 2NF

| First Normal Form (1NF) | Second Normal Form (2NF) |
|---|---|
| Requires atomic values. | Requires 1NF and full functional dependency of every non-prime attribute on every candidate key. |
| Removes repeating groups and multivalued attributes. | Removes Partial Dependencies. |
| Does not necessarily eliminate Partial Dependency. | Does not permit Partial Dependency. |
| A table can still contain redundancy. | Redundancy caused by Partial Dependency is reduced. |

---

## 8. Difference Between Partial Dependency and Full Functional Dependency

| Partial Dependency | Full Functional Dependency |
|---|---|
| A non-prime attribute depends on a proper subset of a candidate key. | An attribute depends on the complete candidate key. |
| Violates 2NF. | Satisfies the full-dependency requirement for that attribute. |
| Example: Student_ID → Student_Name when the candidate key is (Student_ID, Course_ID). | Example: (Student_ID, Course_ID) → Grade. |

---

## 9. Advantages of Second Normal Form

1. Removes Partial Dependencies.
2. Reduces unnecessary data redundancy caused by partial dependencies.
3. Helps reduce update anomalies.
4. Helps reduce insertion anomalies.
5. Helps reduce deletion anomalies.
6. Separates information into logically related tables.
7. Improves database organization.

---

## 10. Limitations of Second Normal Form

1. 2NF does not necessarily remove Transitive Dependencies.
2. Some redundancy may still exist.
3. Update, insertion, and deletion anomalies may still occur.
4. Further normalization may be required to achieve 3NF.

**Important:**

A table can be in 2NF and still violate 3NF because of Transitive Dependency.

---

## 11. Important Interview Questions and Answers

### Q1. What is Second Normal Form?

**Answer:**

Second Normal Form (2NF) is a level of Database Normalization in which a relation must first be in 1NF, and every non-prime attribute must be fully functionally dependent on every candidate key.

### Q2. Which dependency does 2NF remove?

**Answer:**

2NF removes Partial Dependencies.

### Q3. What are the conditions for 2NF?

**Answer:**

1. The relation must be in 1NF.
2. Every non-prime attribute must be fully functionally dependent on every candidate key.

### Q4. Can a table with a single-column candidate key be in 2NF?

**Answer:**

Yes. If the relation is already in 1NF and all its candidate keys contain only one attribute, it is automatically in 2NF.

### Q5. Can a table be in 1NF but not in 2NF?

**Answer:**

Yes. A relation can be in 1NF but not in 2NF if a non-prime attribute depends on only a proper subset of a candidate key.

### Q6. What is the difference between 1NF and 2NF?

**Answer:**

1NF requires atomic values and the removal of repeating groups.

2NF requires 1NF and ensures that every non-prime attribute is fully functionally dependent on every candidate key.

### Q7. What is a Prime Attribute?

**Answer:**

A Prime Attribute is an attribute that belongs to at least one candidate key.

### Q8. What is a Non-Prime Attribute?

**Answer:**

A Non-Prime Attribute is an attribute that does not belong to any candidate key.

### Q9. Does 2NF remove Transitive Dependency?

**Answer:**

No. 2NF removes Partial Dependency. Transitive Dependencies and other dependencies that violate the formal 3NF condition are addressed by 3NF.

### Q10. Can a relation have multiple candidate keys?

**Answer:**

Yes. A relation can have multiple candidate keys. The 2NF condition must be satisfied for every candidate key.

### Q11. Does every composite key create Partial Dependency?

**Answer:**

No. A composite key does not automatically create Partial Dependency. Partial Dependency exists only when a non-prime attribute depends on a proper subset of a candidate key.

---

## 12. Lesson Summary

- 2NF stands for Second Normal Form.
- A relation must first be in 1NF.
- Every non-prime attribute must be fully functionally dependent on every candidate key.
- 2NF removes Partial Dependencies.
- Partial Dependency occurs when a non-prime attribute depends on only a proper subset of a candidate key.
- Prime Attributes belong to at least one candidate key.
- Non-Prime Attributes do not belong to any candidate key.
- A relation with only single-attribute candidate keys is automatically in 2NF if it is already in 1NF.
- 2NF does not necessarily remove Transitive Dependencies.
- 3NF is the next level of normalization.

**Next Topic:** Third Normal Form (3NF) in DBMS
