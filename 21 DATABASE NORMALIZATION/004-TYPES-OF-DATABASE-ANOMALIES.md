
# Types of Database Anomalies

## 1. Introduction

Database Anomalies are problems that occur when database tables are not properly designed.

They commonly occur when multiple types of information are stored in one table and the same information is unnecessarily repeated.

There are three major types of database anomalies:

1. Insertion Anomaly
2. Update Anomaly
3. Deletion Anomaly

In this lesson, we will understand each type in detail using practical examples.

---

## 2. Common Example Table

Before studying the anomalies, consider the following table:

### STUDENT_COURSE_DETAILS

| Student_ID | Student_Name | Course_ID | Course_Name | Instructor |
|---|---|---|---|---|
| 101 | Rahul | C01 | Java | Kumar |
| 102 | Priya | C02 | Python | Suresh |
| 103 | Arjun | C01 | Java | Kumar |
| 104 | Sneha | C02 | Python | Suresh |

Assumptions:

- Each student is enrolled in one course.
- Each course has one instructor.
- Student_ID uniquely identifies a student.
- Course_ID identifies a course.

Observe that course and instructor information is repeated whenever multiple students enroll in the same course.

This table structure can cause all three types of anomalies.

---

## 3. Insertion Anomaly

### Definition

Insertion Anomaly occurs when we cannot insert certain information into a table without inserting additional or unrelated information.

In simple words:

Insertion Anomaly means difficulty in inserting data independently because the table requires other information that may not be available.

### Example

Suppose a new course named SQL is introduced.

Course details:

| Course_ID | Course_Name | Instructor |
|---|---|---|
| C03 | SQL | Ramesh |

However, no student has enrolled in SQL yet.

Our existing STUDENT_COURSE_DETAILS table requires student information for every record.

Therefore, we cannot insert the SQL course information independently without providing student details.

This is an Insertion Anomaly.

### Another Example

Suppose a new student, Kiran, registers with Student_ID 105 but has not selected any course.

If the table requires course information for every student, inserting Kiran's details becomes difficult.

### Why Does It Occur?

Because student information and course information are stored together in one table.

### How Can We Prevent It?

Separate student and course information into different tables.

Then:

- Student information can be inserted into the STUDENT table.
- Course information can be inserted into the COURSE table.
- Enrollment information can be maintained separately.

---

## 4. Update Anomaly

### Definition

Update Anomaly occurs when the same information is stored in multiple records and every occurrence must be updated consistently.

In simple words:

Update Anomaly means updating the same information in multiple places.

### Example

Consider the following table:

| Student_ID | Student_Name | Course_ID | Course_Name | Instructor |
|---|---|---|---|---|
| 101 | Rahul | C01 | Java | Kumar |
| 102 | Priya | C02 | Python | Suresh |
| 103 | Arjun | C01 | Java | Kumar |
| 104 | Sneha | C02 | Python | Suresh |

Suppose the Java instructor changes from Kumar to Raj.

We need to update both records containing Course_ID C01.

### Before Update

| Student_ID | Student_Name | Course_ID | Course_Name | Instructor |
|---|---|---|---|---|
| 101 | Rahul | C01 | Java | Kumar |
| 103 | Arjun | C01 | Java | Kumar |

### After Updating Only One Record

| Student_ID | Student_Name | Course_ID | Course_Name | Instructor |
|---|---|---|---|---|
| 101 | Rahul | C01 | Java | Raj |
| 103 | Arjun | C01 | Java | Kumar |

Now the same course has two different instructor names.

This creates data inconsistency.

This problem is called Update Anomaly.

### Why Does It Occur?

Because the same course information is repeated in multiple student records.

### How Can We Prevent It?

Maintain course information separately in the COURSE table.

Then we only need to update the instructor name in one record.

---

## 5. Deletion Anomaly

### Definition

Deletion Anomaly occurs when deleting one record unintentionally removes other important information.

In simple words:

Deletion Anomaly means losing useful information while deleting an unrelated record.

### Example

Consider the following table:

| Student_ID | Student_Name | Course_ID | Course_Name | Instructor |
|---|---|---|---|---|
| 101 | Rahul | C01 | Java | Kumar |
| 102 | Priya | C02 | Python | Suresh |
| 103 | Arjun | C01 | Java | Kumar |

Suppose Priya is the only student enrolled in Python.

Now we delete Priya's record because she leaves the course.

### Before Deletion

| Student_ID | Student_Name | Course_ID | Course_Name | Instructor |
|---|---|---|---|---|
| 101 | Rahul | C01 | Java | Kumar |
| 102 | Priya | C02 | Python | Suresh |
| 103 | Arjun | C01 | Java | Kumar |

### After Deletion

| Student_ID | Student_Name | Course_ID | Course_Name | Instructor |
|---|---|---|---|---|
| 101 | Rahul | C01 | Java | Kumar |
| 103 | Arjun | C01 | Java | Kumar |

Now we have also lost the only stored information about:

- Course_ID: C02
- Course_Name: Python
- Instructor: Suresh

This is a Deletion Anomaly.

### Why Does It Occur?

Because student information and course information are stored together in one table.

### How Can We Prevent It?

Store student and course information in separate tables.

Deleting a student record will not automatically delete the course information.

---

## 6. Comparison of All Three Anomalies

| Feature | Insertion Anomaly | Update Anomaly | Deletion Anomaly |
|---|---|---|---|
| Operation | INSERT | UPDATE | DELETE |
| Main problem | Difficulty adding independent information | Repeated updates | Unintended information loss |
| Common reason | Multiple entities stored together | Duplicate information | Multiple entities stored together |
| Example | Cannot add a course without student details | Must update instructor in several rows | Deleting the only student removes course information |

---

## 7. SQL Representation of Anomalies

The following SQL statements demonstrate the database operations involved in the examples.

### Create Table

```sql
CREATE TABLE STUDENT_COURSE_DETAILS (
    STUDENT_ID INT,
    STUDENT_NAME VARCHAR(50),
    COURSE_ID VARCHAR(10),
    COURSE_NAME VARCHAR(50),
    INSTRUCTOR VARCHAR(50)
);
```

### Insert Sample Records

```sql
INSERT INTO STUDENT_COURSE_DETAILS
VALUES
(101, 'Rahul', 'C01', 'Java', 'Kumar'),
(102, 'Priya', 'C02', 'Python', 'Suresh'),
(103, 'Arjun', 'C01', 'Java', 'Kumar'),
(104, 'Sneha', 'C02', 'Python', 'Suresh');
```

### Demonstrating Update Anomaly

Suppose we update only one record:

```sql
UPDATE STUDENT_COURSE_DETAILS
SET INSTRUCTOR = 'Raj'
WHERE STUDENT_ID = 101;
```

Now Rahul's record contains Raj, but Arjun's record still contains Kumar.

The same course has conflicting instructor information.

### Demonstrating Deletion Anomaly

```sql
DELETE FROM STUDENT_COURSE_DETAILS
WHERE STUDENT_ID = 102;
```

Since Priya is the only student associated with Python, deleting her record also removes the only stored Python course information.

### Demonstrating Insertion Anomaly

The existing table has no independent place to store a new course without student information.

A possible attempt is:

```sql
INSERT INTO STUDENT_COURSE_DETAILS
(COURSE_ID, COURSE_NAME, INSTRUCTOR)
VALUES
('C03', 'SQL', 'Ramesh');
```

This statement can execute because the other columns are nullable in this example. However, it creates a row with missing student information, demonstrating that the table mixes two independent entities rather than providing a proper course storage structure.

---

## 8. Important Interview Questions and Answers

### Q1. What are the three types of database anomalies?

Answer:

1. Insertion Anomaly
2. Update Anomaly
3. Deletion Anomaly

### Q2. Which anomaly occurs when we cannot insert course information without student information?

Answer:

Insertion Anomaly.

### Q3. Which anomaly occurs when the same instructor information must be updated in multiple rows?

Answer:

Update Anomaly.

### Q4. Which anomaly occurs when deleting a student also removes the only stored information about a course?

Answer:

Deletion Anomaly.

### Q5. What is the main reason for database anomalies?

Answer:

Poor database design and unnecessary data redundancy are common causes of database anomalies.

### Q6. How can database anomalies be reduced?

Answer:

Database anomalies can be reduced through proper normalization, decomposition, and suitable relationships between tables.

### Q7. Does normalization completely prevent every possible database problem?

Answer:

No. Normalization helps reduce redundancy-related anomalies, but database design must also consider constraints, keys, data integrity, and application requirements.

---

## 9. Lesson Summary

- Database anomalies occur because of poor table design.
- Insertion Anomaly affects inserting independent information.
- Update Anomaly affects updating repeated information consistently.
- Deletion Anomaly causes unintended loss of information.
- Data redundancy is a common contributor to these problems.
- Proper normalization and decomposition help reduce these anomalies.

**Next Topic:** Functional Dependency
