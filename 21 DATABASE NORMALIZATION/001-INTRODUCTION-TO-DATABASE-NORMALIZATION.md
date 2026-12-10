
# Introduction to Database Normalization

## 1. What is Database Normalization?

Database Normalization is the process of organizing data in a relational database to reduce unnecessary data duplication and improve data consistency.

It involves dividing large tables into smaller, logically related tables and establishing relationships between them using keys.

**In simple words:**

Normalization means organizing database tables properly so that the same information does not need to be stored repeatedly.

### Example

Consider the following `STUDENT_DETAILS` table:

| Student_ID | Student_Name | Course_ID | Course_Name | Instructor |
|---|---|---|---|---|
| 101 | Rahul | C01 | Java | Kumar |
| 102 | Priya | C02 | Python | Suresh |
| 103 | Arjun | C01 | Java | Kumar |
| 104 | Sneha | C02 | Python | Suresh |

Observe the table:

- The course name Java is stored more than once.
- The instructor Kumar is stored more than once.
- The course name Python is also repeated.
- If course information changes, we may need to update multiple records.

This repeated storage of the same information is called **Data Redundancy**.

Normalization helps reduce such unnecessary repetition.

---

## 2. Why is Database Normalization Required?

Normalization is used to organize database information and avoid problems caused by poorly designed tables.

The main reasons are:

### 1. To Reduce Data Redundancy

Data redundancy means storing the same information unnecessarily in multiple records.

Normalization reduces this duplication by separating logically different information into related tables.

### 2. To Improve Data Consistency

Data consistency means keeping information accurate and uniform throughout the database.

For example, if the instructor name for course C01 changes, we should not have to manually update several repeated records.

### 3. To Avoid Database Anomalies

Poorly designed tables can cause three common problems:

- Insertion Anomaly
- Update Anomaly
- Deletion Anomaly

These problems are collectively called **Database Anomalies**.

We will study each anomaly separately in the upcoming lessons.

### 4. To Improve Database Structure

Normalization divides large tables into smaller tables based on their logical relationships.

This makes the database easier to understand and maintain.

### 5. To Maintain Data Integrity

Data integrity means maintaining the accuracy and reliability of stored information.

Proper table relationships and constraints help maintain data integrity.

---

## 3. Example: Before Normalization

Consider the following table:

### STUDENT_COURSE_DETAILS

| Student_ID | Student_Name | Course_ID | Course_Name | Instructor |
|---|---|---|---|---|
| 101 | Rahul | C01 | Java | Kumar |
| 102 | Priya | C02 | Python | Suresh |
| 103 | Arjun | C01 | Java | Kumar |
| 104 | Sneha | C02 | Python | Suresh |

Problems with this table:

1. Course information is repeated for multiple students.
2. Instructor information is also repeated.
3. Updating course details may require multiple updates.
4. Deleting a student record may accidentally remove the only stored information about a course.
5. Adding a new course may be difficult if no student has enrolled in it yet.

These are examples of problems that database normalization is designed to address.

---

## 4. Example: After Decomposition

We can separate student information and course information into different tables.

### STUDENT TABLE

| Student_ID | Student_Name | Course_ID |
|---|---|---|
| 101 | Rahul | C01 |
| 102 | Priya | C02 |
| 103 | Arjun | C01 |
| 104 | Sneha | C02 |

### COURSE TABLE

| Course_ID | Course_Name | Instructor |
|---|---|---|
| C01 | Java | Kumar |
| C02 | Python | Suresh |

Now:

- Student information is stored in the STUDENT table.
- Course information is stored in the COURSE table.
- Course details are stored only once.
- `Course_ID` connects the two tables.
- `Course_ID` acts as a primary key in COURSE and a foreign key in STUDENT.

This process of dividing a table into logically related tables is called **Decomposition**.

This example demonstrates the basic idea of normalization. A complete normalization assessment also requires checking keys and functional dependencies.

---

## 5. Important Terms

| Term | Meaning |
|---|---|
| Normalization | Organizing database tables to reduce redundancy and improve consistency. |
| Data Redundancy | Unnecessary duplication of data. |
| Data Consistency | Maintaining uniform and accurate data. |
| Data Integrity | Maintaining the correctness and reliability of data. |
| Decomposition | Dividing a table into smaller related tables. |
| Primary Key | A column or combination of columns that uniquely identifies a row. |
| Foreign Key | A column or combination of columns that references a key in another table. |
| Database Anomaly | An insertion, update, or deletion problem caused by poor table design. |

---

## 6. Normal Forms

Normalization is performed through different stages called **Normal Forms**.

Each normal form introduces additional rules for organizing relational database tables.

The commonly discussed normal forms are:

1. First Normal Form (1NF)
2. Second Normal Form (2NF)
3. Third Normal Form (3NF)
4. Boyce-Codd Normal Form (BCNF)
5. Fourth Normal Form (4NF)
6. Fifth Normal Form (5NF)

We will study these normal forms individually with examples and practical SQL-related explanations.

---

## 7. Advantages of Normalization

1. Reduces unnecessary data duplication.
2. Improves data consistency.
3. Helps prevent insertion anomalies.
4. Helps prevent update anomalies.
5. Helps prevent deletion anomalies.
6. Improves logical database organization.
7. Makes database maintenance easier.
8. Supports better data integrity through appropriate keys and constraints.

## 8. Disadvantages of Normalization

1. It can increase the number of database tables.
2. Retrieving information may require more JOIN operations.
3. Complex queries can become harder to write.
4. Excessive normalization can sometimes affect query performance because of additional joins.

**Note:** Normalization is primarily a database design technique. In some performance-sensitive applications, controlled denormalization may be used after considering the trade-offs.

---

## 9. Interview Questions and Answers

### Q1. What is Database Normalization?

**Answer:**

Database Normalization is the process of organizing data into logically related tables to reduce data redundancy and improve data consistency and integrity.

### Q2. Why do we use Normalization?

**Answer:**

We use normalization to reduce unnecessary data duplication, improve consistency, organize tables properly, and avoid insertion, update, and deletion anomalies.

### Q3. What is Data Redundancy?

**Answer:**

Data Redundancy means storing the same information unnecessarily in multiple places in a database.

### Q4. What are Database Anomalies?

**Answer:**

Database Anomalies are problems that occur because of poor database table design.

The three main types are:

1. Insertion Anomaly
2. Update Anomaly
3. Deletion Anomaly

### Q5. What is Decomposition?

**Answer:**

Decomposition is the process of dividing one large database table into smaller, logically related tables.

### Q6. What are Normal Forms?

**Answer:**

Normal Forms are a series of rules or conditions used to organize relational database tables and progressively reduce redundancy and undesirable dependencies.

### Q7. Does Normalization always improve query performance?

**Answer:**

No. Normalization improves logical database organization and reduces redundancy, but retrieving information may require additional JOIN operations. Therefore, query performance depends on the database design, indexes, queries, and workload.

### Q8. What is the difference between Normalization and Denormalization?

**Answer:**

- Normalization organizes data into related tables to reduce redundancy.
- Denormalization intentionally introduces some redundancy or combines data to simplify retrieval or improve performance in selected workloads.

---

## 10. Lesson Summary

- Database Normalization is a database design technique.
- Its main purpose is to reduce unnecessary data redundancy.
- It improves data consistency and logical organization.
- It helps prevent insertion, update, and deletion anomalies.
- Decomposition divides a large table into smaller related tables.
- Normalization is performed through different Normal Forms.
- Proper normalization requires understanding keys and functional dependencies.

**Next Topic:** Data Redundancy
