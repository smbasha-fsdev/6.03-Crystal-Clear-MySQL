
# Practical Normalization Examples in DBMS

## 1. Introduction

So far, we have studied the important concepts of Database Normalization:

1. First Normal Form (1NF)
2. Second Normal Form (2NF)
3. Third Normal Form (3NF)
4. Boyce-Codd Normal Form (BCNF)

Now let's understand how to apply normalization to database tables using practical examples.

The main purpose of normalization is to organize data properly and reduce unnecessary redundancy.

In this lesson, we will take an unnormalized table and gradually improve its structure.

---

## 2. Practical Example – Student and Course Database

Consider a college database that stores student information and the courses they enroll in.

Initially, the college maintains the following table:

### STUDENT_COURSE Table

| Student_ID | Student_Name | Courses | Instructor |
|---|---|---|---|
| 101 | Rahul | Java, Python | Ravi, Kumar |
| 102 | Priya | Java, MySQL | Ravi, Arun |
| 103 | Kiran | Python | Kumar |

Observe the table carefully.

Problems:

1. A single column contains multiple course values.
2. A single column contains multiple instructor values.
3. Searching for an individual course becomes difficult.
4. Updating course information can become complicated.
5. The table does not satisfy 1NF.

We will normalize this table step by step.

---

## 3. Step 1 – Convert the Table into First Normal Form (1NF)

### What is 1NF?

A table is in First Normal Form when every attribute contains a single atomic value for each row and there are no repeating groups.

### Problem in the Original Table

| Student_ID | Student_Name | Courses | Instructor |
|---|---|---|---|
| 101 | Rahul | Java, Python | Ravi, Kumar |
| 102 | Priya | Java, MySQL | Ravi, Arun |
| 103 | Kiran | Python | Kumar |

The Courses and Instructor columns contain multiple values.

Therefore, the table violates 1NF.

### Solution – Convert Multiple Values into Separate Rows

We can represent each student-course enrollment as a separate row.

### STUDENT_COURSE_1NF Table

| Student_ID | Student_Name | Course | Instructor |
|---|---|---|---|
| 101 | Rahul | Java | Ravi |
| 101 | Rahul | Python | Kumar |
| 102 | Priya | Java | Ravi |
| 102 | Priya | MySQL | Arun |
| 103 | Kiran | Python | Kumar |

Now each column contains a single value in each row.

Therefore, the table satisfies 1NF.

### Important Observation

The primary key is a combination of:

(Student_ID, Course)

Because one student can enroll in multiple courses.

However, a particular student cannot enroll in the same course more than once under our current business rule.

---

## 4. Step 2 – Convert 1NF into Second Normal Form (2NF)

### What is 2NF?

A table is in Second Normal Form when:

1. It is already in 1NF.
2. Every non-prime attribute is fully functionally dependent on every candidate key.

In simple words:

There should be no Partial Dependency.

### Current Table

| Student_ID | Student_Name | Course | Instructor |
|---|---|---|---|
| 101 | Rahul | Java | Ravi |
| 101 | Rahul | Python | Kumar |
| 102 | Priya | Java | Ravi |
| 102 | Priya | MySQL | Arun |
| 103 | Kiran | Python | Kumar |

Candidate Key:

(Student_ID, Course)

Functional Dependencies:

Student_ID → Student_Name

Course → Instructor

(Student_ID, Course) → Student_Name, Course, Instructor

### Identify the Partial Dependencies

Consider:

Student_ID → Student_Name

Student_ID is only a part of the composite candidate key.

Therefore, Student_Name is partially dependent on the candidate key.

Similarly:

Course → Instructor

Course is also only a part of the composite candidate key.

Therefore, Instructor is partially dependent on the candidate key.

The table violates 2NF.

### Solution – Decompose the Table

We divide the original table into three tables.

#### 1. STUDENT Table

| Student_ID | Student_Name |
|---|---|
| 101 | Rahul |
| 102 | Priya |
| 103 | Kiran |

Primary Key: Student_ID

#### 2. COURSE Table

| Course | Instructor |
|---|---|
| Java | Ravi |
| Python | Kumar |
| MySQL | Arun |

Primary Key: Course

#### 3. ENROLLMENT Table

| Student_ID | Course |
|---|---|
| 101 | Java |
| 101 | Python |
| 102 | Java |
| 102 | MySQL |
| 103 | Python |

Composite Primary Key:

(Student_ID, Course)

Foreign Keys:

- Student_ID references STUDENT.
- Course references COURSE.

Now:

- Student_Name depends on Student_ID.
- Instructor depends on Course.
- The enrollment relationship depends on the combination of Student_ID and Course.

There are no partial dependencies in these decomposed tables.

Therefore, the decomposition satisfies 2NF.

---

## 5. Step 3 – Check Third Normal Form (3NF)

### What is 3NF?

A relation is in Third Normal Form when, for every non-trivial functional dependency X → A:

1. X is a Super Key, OR
2. A is a Prime Attribute.

A common practical way to understand 3NF is to identify and remove problematic transitive dependencies.

### Current Tables

STUDENT:

| Student_ID | Student_Name |
|---|---|
| 101 | Rahul |
| 102 | Priya |
| 103 | Kiran |

COURSE:

| Course | Instructor |
|---|---|
| Java | Ravi |
| Python | Kumar |
| MySQL | Arun |

ENROLLMENT:

| Student_ID | Course |
|---|---|
| 101 | Java |
| 101 | Python |
| 102 | Java |
| 102 | MySQL |
| 103 | Python |

Assume that each course is taught by exactly one instructor.

The functional dependency is:

Course → Instructor

The Course attribute is the primary key of the COURSE table.

Therefore, the determinant is a Super Key.

The COURSE table satisfies 3NF.

The STUDENT table also satisfies 3NF because Student_ID is its primary key.

The ENROLLMENT table has a composite primary key and contains no non-key attributes.

Therefore, all three tables satisfy 3NF.

### Important Observation

Our original table had the following dependencies:

Student_ID → Student_Name

Course → Instructor

(Student_ID, Course) → Enrollment information

By separating student information, course information, and enrollment information, we removed the partial dependencies.

In this example, there is no additional transitive dependency to remove after decomposition.

---

## 6. Step 4 – Check Boyce-Codd Normal Form (BCNF)

### What is BCNF?

A relation is in BCNF when, for every non-trivial functional dependency X → Y, X must be a Super Key.

Let's check our three tables.

### STUDENT Table

Student_ID → Student_Name

Student_ID is the primary key.

Therefore, it satisfies BCNF.

### COURSE Table

Course → Instructor

Course is the primary key.

Therefore, it satisfies BCNF.

### ENROLLMENT Table

(Student_ID, Course) is the composite primary key.

There are no additional non-trivial functional dependencies under our assumptions.

Therefore, it satisfies BCNF.

**Final Result:**

All three tables satisfy BCNF under the stated business rules.

---

## 7. Complete Normalized Database Structure

After normalization, our database contains three tables.

### 1. STUDENT

| Student_ID | Student_Name |
|---|---|
| 101 | Rahul |
| 102 | Priya |
| 103 | Kiran |

### 2. COURSE

| Course | Instructor |
|---|---|
| Java | Ravi |
| Python | Kumar |
| MySQL | Arun |

### 3. ENROLLMENT

| Student_ID | Course |
|---|---|
| 101 | Java |
| 101 | Python |
| 102 | Java |
| 102 | MySQL |
| 103 | Python |

Relationship:

STUDENT → ENROLLMENT ← COURSE

The STUDENT and COURSE tables are connected through the ENROLLMENT table.

---

## 8. MySQL Practical Implementation

Now let's create these tables using MySQL.

### Step 1 – Create the STUDENT Table

```sql
CREATE TABLE STUDENT (
    STUDENT_ID INT PRIMARY KEY,
    STUDENT_NAME VARCHAR(50) NOT NULL
);
```

Explanation:

- STUDENT_ID uniquely identifies each student.
- STUDENT_NAME stores the student's name.
- STUDENT_ID is the Primary Key.

### Step 2 – Create the COURSE Table

```sql
CREATE TABLE COURSE (
    COURSE VARCHAR(50) PRIMARY KEY,
    INSTRUCTOR VARCHAR(50) NOT NULL
);
```

Explanation:

- COURSE uniquely identifies each course.
- INSTRUCTOR stores the instructor's name.
- COURSE is the Primary Key.
- This design assumes each course has exactly one instructor.

### Step 3 – Create the ENROLLMENT Table

```sql
CREATE TABLE ENROLLMENT (
    STUDENT_ID INT,
    COURSE VARCHAR(50),
    PRIMARY KEY (STUDENT_ID, COURSE),
    FOREIGN KEY (STUDENT_ID)
        REFERENCES STUDENT(STUDENT_ID),
    FOREIGN KEY (COURSE)
        REFERENCES COURSE(COURSE)
);
```

Explanation:

- STUDENT_ID references the STUDENT table.
- COURSE references the COURSE table.
- The combination of STUDENT_ID and COURSE is the Composite Primary Key.
- Foreign Keys maintain referential integrity.

### Step 4 – Insert Student Records

```sql
INSERT INTO STUDENT
VALUES
(101, 'Rahul'),
(102, 'Priya'),
(103, 'Kiran');
```

### Step 5 – Insert Course Records

```sql
INSERT INTO COURSE
VALUES
('Java', 'Ravi'),
('Python', 'Kumar'),
('MySQL', 'Arun');
```

### Step 6 – Insert Enrollment Records

```sql
INSERT INTO ENROLLMENT
VALUES
(101, 'Java'),
(101, 'Python'),
(102, 'Java'),
(102, 'MySQL'),
(103, 'Python');
```

### Step 7 – Retrieve All Student Details

```sql
SELECT *
FROM STUDENT;
```

Expected Output:

| STUDENT_ID | STUDENT_NAME |
|---|---|
| 101 | Rahul |
| 102 | Priya |
| 103 | Kiran |

### Step 8 – Retrieve All Course Details

```sql
SELECT *
FROM COURSE;
```

Expected Output:

| COURSE | INSTRUCTOR |
|---|---|
| Java | Ravi |
| Python | Kumar |
| MySQL | Arun |

### Step 9 – Retrieve All Enrollment Details

```sql
SELECT *
FROM ENROLLMENT;
```

Expected Output:

| STUDENT_ID | COURSE |
|---|---|
| 101 | Java |
| 101 | Python |
| 102 | Java |
| 102 | MySQL |
| 103 | Python |

### Step 10 – Retrieve Complete Student, Course, and Instructor Details

```sql
SELECT
    S.STUDENT_ID,
    S.STUDENT_NAME,
    E.COURSE,
    C.INSTRUCTOR
FROM STUDENT S
INNER JOIN ENROLLMENT E
    ON S.STUDENT_ID = E.STUDENT_ID
INNER JOIN COURSE C
    ON E.COURSE = C.COURSE;
```

Expected Output:

| STUDENT_ID | STUDENT_NAME | COURSE | INSTRUCTOR |
|---|---|---|---|
| 101 | Rahul | Java | Ravi |
| 101 | Rahul | Python | Kumar |
| 102 | Priya | Java | Ravi |
| 102 | Priya | MySQL | Arun |
| 103 | Kiran | Python | Kumar |

The JOIN operation retrieves the related information from the three normalized tables.

---

## 9. Another Practical Example – Employee and Department Database

Consider an organization that stores employee and department information in a single table.

### EMPLOYEE_DEPARTMENT Table

| Employee_ID | Employee_Name | Department_ID | Department_Name |
|---|---|---|---|
| 1 | Rahul | D01 | HR |
| 2 | Priya | D02 | IT |
| 3 | Kiran | D01 | HR |
| 4 | Arun | D03 | Finance |

Functional Dependencies:

Employee_ID → Employee_Name, Department_ID

Department_ID → Department_Name

Therefore:

Employee_ID → Department_Name

This is a Transitive Dependency:

Employee_ID → Department_ID → Department_Name

### Problems

1. Department names are repeated.
2. Updating a department name requires multiple row updates.
3. Inserting a department without an employee may be difficult in this table design.
4. Deleting the last employee in a department may remove the only stored department information.

### Solution – Decompose into Two Tables

#### EMPLOYEE Table

| Employee_ID | Employee_Name | Department_ID |
|---|---|---|
| 1 | Rahul | D01 |
| 2 | Priya | D02 |
| 3 | Kiran | D01 |
| 4 | Arun | D03 |

#### DEPARTMENT Table

| Department_ID | Department_Name |
|---|---|
| D01 | HR |
| D02 | IT |
| D03 | Finance |

Now:

- Employee_ID is the primary key of EMPLOYEE.
- Department_ID is the primary key of DEPARTMENT.
- Department_ID in EMPLOYEE is a foreign key referencing DEPARTMENT.

The department information is stored separately.

This decomposition removes the transitive dependency from the employee relation.

---

## 10. Important Points to Remember

1. Normalization organizes data into properly structured relations.
2. 1NF removes repeating groups and requires atomic values.
3. 2NF removes partial dependencies of non-prime attributes on candidate keys.
4. 3NF satisfies the formal condition involving superkeys and prime attributes.
5. BCNF requires every determinant in a non-trivial functional dependency to be a superkey.
6. Primary Keys and Foreign Keys help establish relationships between normalized tables.
7. JOIN operations retrieve related information from multiple tables.
8. Normalization reduces redundancy and helps prevent insertion, update, and deletion anomalies.
9. A decomposition should preserve the information in the original relation through a lossless join.
10. Functional dependencies must be derived from business rules, not merely from sample records.

---

## 11. Important Interview Questions and Answers

### Q1. What is Database Normalization?

**Answer:**

Database Normalization is the process of organizing data into multiple related tables to reduce redundancy and prevent insertion, update, and deletion anomalies.

### Q2. What are the different Normal Forms?

**Answer:**

The commonly discussed normal forms are:

- 1NF – First Normal Form
- 2NF – Second Normal Form
- 3NF – Third Normal Form
- BCNF – Boyce-Codd Normal Form
- 4NF – Fourth Normal Form
- 5NF – Fifth Normal Form

### Q3. What is the main purpose of 1NF?

**Answer:**

To ensure that each attribute contains a single atomic value and that there are no repeating groups.

### Q4. What does 2NF remove?

**Answer:**

2NF removes partial dependencies of non-prime attributes on candidate keys.

### Q5. What does 3NF address?

**Answer:**

3NF addresses functional dependencies that violate its formal condition. It commonly removes problematic transitive dependencies.

### Q6. What is the main condition of BCNF?

**Answer:**

For every non-trivial functional dependency X → Y, X must be a Super Key.

### Q7. Why do we create separate tables during normalization?

**Answer:**

We create separate tables to organize independent entities, reduce repeated information, and maintain relationships using primary keys and foreign keys.

### Q8. What is the purpose of a Foreign Key?

**Answer:**

A Foreign Key establishes a relationship between tables and helps maintain referential integrity.

### Q9. How do we retrieve data from normalized tables?

**Answer:**

We use JOIN operations to retrieve related information from multiple tables.

### Q10. Does normalization eliminate all data redundancy?

**Answer:**

Normalization reduces unnecessary redundancy, but it does not guarantee that every form of redundancy is eliminated.

---

## 12. Lesson Summary

In this lesson, we learned how to normalize a database using practical examples.

We started with a table containing multiple course and instructor values.

Then we:

1. Converted the table into 1NF.
2. Identified and removed partial dependencies to achieve 2NF.
3. Checked the formal 3NF condition.
4. Checked the BCNF condition.
5. Created separate STUDENT, COURSE, and ENROLLMENT tables.
6. Implemented the normalized structure using MySQL.
7. Retrieved related information using INNER JOIN.
8. Studied an additional Employee-Department example involving transitive dependency.

**Final Understanding:**

Normalization is not simply about splitting one table into many tables. It is about identifying functional dependencies, selecting appropriate keys, and decomposing relations without losing information.

**Next Topic:** Multivalued Dependency (MVD) in DBMS.
