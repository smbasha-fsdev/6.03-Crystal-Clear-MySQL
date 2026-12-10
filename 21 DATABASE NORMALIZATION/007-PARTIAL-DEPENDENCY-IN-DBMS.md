
# Partial Dependency in DBMS

## 1. What is Partial Dependency?

Partial Dependency occurs when a non-prime attribute depends on only a part of a composite candidate key instead of depending on the complete candidate key.

In simple words:

When a table has a composite key containing two or more attributes, and a non-key attribute depends on only one part of that key, it is called Partial Dependency.

**Important terms:**

- Composite Key: A key containing two or more attributes.
- Non-Prime Attribute: An attribute that is not part of any candidate key.
- Partial Dependency: A dependency on only a proper subset of a candidate key.

Partial Dependency is represented using Functional Dependency.

### Example

Consider the following ENROLLMENT table:

| Student_ID | Course_ID | Student_Name | Course_Name | Grade |
|---|---|---|---|---|
| 101 | C01 | Rahul | Java | A |
| 101 | C02 | Rahul | Python | B |
| 102 | C01 | Priya | Java | A |
| 102 | C02 | Priya | Python | C |

Assume:

- A student can enroll in multiple courses.
- A course can have multiple students.
- Each student receives one grade for each course.
- Student_ID and Course_ID together uniquely identify an enrollment.

Therefore, the composite candidate key is:

(Student_ID, Course_ID)

Now observe the functional dependencies.

Student_ID → Student_Name

Course_ID → Course_Name

(Student_ID, Course_ID) → Grade

Here:

- Student_Name depends only on Student_ID.
- Course_Name depends only on Course_ID.
- Grade depends on both Student_ID and Course_ID.

Student_Name and Course_Name depend on only a part of the composite key.

Therefore, these are Partial Dependencies.

---

## 2. Understanding Partial Dependency Step by Step

Our composite candidate key is:

(Student_ID, Course_ID)

It contains two attributes:

1. Student_ID
2. Course_ID

Let's examine each non-prime attribute.

### Case 1: Student_Name

Functional Dependency:

Student_ID → Student_Name

Student_Name depends only on Student_ID.

It does not require Course_ID to determine the student's name.

Therefore, Student_Name has a Partial Dependency on the composite candidate key.

### Case 2: Course_Name

Functional Dependency:

Course_ID → Course_Name

Course_Name depends only on Course_ID.

It does not require Student_ID to determine the course name.

Therefore, Course_Name also has a Partial Dependency on the composite candidate key.

### Case 3: Grade

Functional Dependency:

(Student_ID, Course_ID) → Grade

A student's grade depends on both the student and the course.

Student_ID alone cannot determine the grade.

Course_ID alone cannot determine the grade.

Therefore, Grade depends on the complete composite key.

This is called Full Functional Dependency, not Partial Dependency.

---

## 3. Partial Dependency Representation

Our composite key is:

(Student_ID, Course_ID)

The dependencies are:

### Partial Dependencies

Student_ID → Student_Name

Course_ID → Course_Name

### Full Functional Dependency

(Student_ID, Course_ID) → Grade

The following table summarizes the dependencies:

| Attribute | Dependency | Type |
|---|---|---|
| Student_Name | Student_ID → Student_Name | Partial |
| Course_Name | Course_ID → Course_Name | Partial |
| Grade | (Student_ID, Course_ID) → Grade | Full |

**Important:**

Partial Dependency occurs when a non-prime attribute depends on a proper subset of a candidate key.

---

## 4. What is Full Functional Dependency?

Full Functional Dependency occurs when a non-prime attribute depends on the complete candidate key and not on any proper subset of that key.

In simple words:

An attribute has Full Functional Dependency when all attributes in the composite key are required to determine its value.

### Example

(Student_ID, Course_ID) → Grade

Here:

- Student_ID alone cannot determine Grade.
- Course_ID alone cannot determine Grade.
- Both attributes together determine Grade.

Therefore, Grade is fully functionally dependent on the composite key.

### Difference Between Partial and Full Functional Dependency

| Partial Dependency | Full Functional Dependency |
|---|---|
| Depends on only a proper subset of a composite candidate key. | Depends on the complete candidate key. |
| Requires only part of the key to determine the attribute. | Requires the entire key to determine the attribute. |
| Violates 2NF when the dependent attribute is non-prime. | Does not violate 2NF by itself. |
| Example: Student_ID → Student_Name. | Example: (Student_ID, Course_ID) → Grade. |

---

## 5. How Can We Remove Partial Dependency?

Partial Dependency can be removed by decomposing the original table into smaller related tables.

Let's use our ENROLLMENT example.

### Before Decomposition

ENROLLMENT:

| Student_ID | Course_ID | Student_Name | Course_Name | Grade |
|---|---|---|---|---|
| 101 | C01 | Rahul | Java | A |
| 101 | C02 | Rahul | Python | B |
| 102 | C01 | Priya | Java | A |
| 102 | C02 | Priya | Python | C |

Problems:

1. Student_Name is repeated.
2. Course_Name is repeated.
3. Student details depend only on Student_ID.
4. Course details depend only on Course_ID.

We can separate the information into three tables.

### After Decomposition

#### STUDENT TABLE

| Student_ID (PK) | Student_Name |
|---|---|
| 101 | Rahul |
| 102 | Priya |

#### COURSE TABLE

| Course_ID (PK) | Course_Name |
|---|---|
| C01 | Java |
| C02 | Python |

#### ENROLLMENT TABLE

| Student_ID (PK, FK) | Course_ID (PK, FK) | Grade |
|---|---|---|
| 101 | C01 | A |
| 101 | C02 | B |
| 102 | C01 | A |
| 102 | C02 | C |

Now:

- Student information is stored in STUDENT.
- Course information is stored in COURSE.
- Enrollment information is stored in ENROLLMENT.
- Student_ID and Course_ID together form the composite primary key of ENROLLMENT.
- Student_ID references the STUDENT table.
- Course_ID references the COURSE table.

The partial dependencies have been removed from the ENROLLMENT table.

---

## 6. SQL Implementation

Let's create the decomposed tables using MySQL.

### Step 1: Create STUDENT Table

```sql
CREATE TABLE STUDENT (
    STUDENT_ID INT PRIMARY KEY,
    STUDENT_NAME VARCHAR(50)
);
```

### Step 2: Create COURSE Table

```sql
CREATE TABLE COURSE (
    COURSE_ID VARCHAR(10) PRIMARY KEY,
    COURSE_NAME VARCHAR(50)
);
```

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

The original information can be retrieved using JOIN operations even though it is stored in separate tables.

---

## 7. Relationship Between Partial Dependency and 2NF

Partial Dependency is directly related to Second Normal Form.

A relation is in Second Normal Form (2NF) when:

1. It is already in First Normal Form (1NF).
2. Every non-prime attribute is fully functionally dependent on every candidate key.

In simple words:

A table must be in 1NF, and no non-prime attribute should depend on only a part of any candidate key.

### Important Points

- Partial Dependency violates 2NF.
- Partial Dependency is relevant when a candidate key contains multiple attributes.
- A table with only single-attribute candidate keys cannot have Partial Dependency.
- Removing Partial Dependencies helps achieve 2NF, provided the relation is already in 1NF.

We will study Second Normal Form in detail in a separate lesson.

---

## 8. Important Interview Questions and Answers

### Q1. What is Partial Dependency?

**Answer:**

Partial Dependency occurs when a non-prime attribute depends on only a proper subset of a composite candidate key instead of depending on the complete candidate key.

### Q2. What is the main requirement for Partial Dependency?

**Answer:**

Partial Dependency requires a composite candidate key, and a non-prime attribute must depend on only a proper subset of that key.

### Q3. Can Partial Dependency occur with a single-column candidate key?

**Answer:**

No. Partial Dependency cannot occur when all candidate keys contain only one attribute because there is no proper subset of a single-attribute key that can determine another attribute.

### Q4. Which Normal Form removes Partial Dependency?

**Answer:**

Second Normal Form (2NF) removes Partial Dependency by ensuring that every non-prime attribute is fully functionally dependent on every candidate key.

### Q5. What is Full Functional Dependency?

**Answer:**

Full Functional Dependency occurs when an attribute depends on the complete candidate key and not on any proper subset of that key.

### Q6. What is the difference between Partial and Full Functional Dependency?

**Answer:**

Partial Dependency occurs when a non-prime attribute depends on only a part of a composite candidate key.

Full Functional Dependency occurs when a non-prime attribute depends on the entire candidate key.

### Q7. Consider the following dependencies:

(Student_ID, Course_ID) → Grade

Student_ID → Student_Name

Which dependency is Partial?

**Answer:**

Student_ID → Student_Name is a Partial Dependency because Student_Name depends on only a part of the composite candidate key.

(Student_ID, Course_ID) → Grade is a Full Functional Dependency.

### Q8. Does every composite key create Partial Dependency?

**Answer:**

No. A composite key does not automatically create Partial Dependency. Partial Dependency exists only when a non-prime attribute depends on a proper subset of a candidate key.

### Q9. What is the difference between a Partial Dependency and a Transitive Dependency?

**Answer:**

- Partial Dependency occurs when a non-prime attribute depends on only a part of a composite candidate key.
- Transitive Dependency occurs when a non-prime attribute depends on another non-prime attribute through a functional dependency.

---

## 9. Lesson Summary

- Partial Dependency occurs when a non-prime attribute depends on only a proper subset of a composite candidate key.
- It is associated with composite candidate keys.
- Student_ID → Student_Name is an example of Partial Dependency in our enrollment example.
- Course_ID → Course_Name is another example.
- (Student_ID, Course_ID) → Grade is Full Functional Dependency.
- Full Functional Dependency requires the complete candidate key.
- Partial Dependency violates Second Normal Form.
- Removing Partial Dependencies helps achieve 2NF when the relation is already in 1NF.

**Next Topic:** Transitive Dependency in DBMS
