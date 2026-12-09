# Retrieving the Data with Queries in MySQL

## 1. Introduction

In MySQL, we retrieve data stored in database tables by using the `SELECT` statement.

A query is a request given to the database to retrieve specific information.

The `SELECT` statement allows us to retrieve:

- All columns from a table.
- Selected columns from a table.
- Rows that satisfy a specified condition.
- Selected columns from rows that satisfy a specified condition.

### Basic Syntax

```sql
SELECT column_name
FROM table_name;
```

To retrieve multiple columns:

```sql
SELECT column1, column2, column3
FROM table_name;
```

To retrieve all columns:

```sql
SELECT *
FROM table_name;
```

Here:

- `SELECT` specifies which columns we want to retrieve.
- `FROM` specifies the table from which we want to retrieve the data.
- `*` represents all columns in the table.
- `;` indicates the end of the SQL statement.

## 2. Understanding Selection and Projection

Retrieving data from a table involves two basic concepts:

1. Selection
2. Projection

### 2.1 Selection

**Definition:**

Selection means retrieving specific rows from a table based on a given condition.

In simple words, selection is used to filter rows.

The `WHERE` clause is used to specify the condition.

**Syntax:**

```sql
SELECT *
FROM table_name
WHERE condition;
```

**Example:**

```sql
SELECT *
FROM student
WHERE age = 23;
```

This query retrieves all columns for students whose age is 23.

### 2.2 Projection

**Definition:**

Projection means retrieving only the required columns from a table.

In simple words, projection is used to select columns.

**Syntax:**

```sql
SELECT column_name
FROM table_name;
```

**Example:**

```sql
SELECT name
FROM student;
```

This query retrieves only the `name` column from the `student` table.

To retrieve more than one column:

```sql
SELECT name, age, gender
FROM student;
```

This query retrieves only the `name`, `age`, and `gender` columns.

### 2.3 Difference Between Selection and Projection

| Selection | Projection |
|---|---|
| Retrieves specific rows. | Retrieves specific columns. |
| Filters records based on a condition. | Chooses the required columns. |
| Uses the `WHERE` clause to specify a condition. | Specifies column names after `SELECT`. |
| Works on rows. | Works on columns. |

**Remember:**

- Selection = Rows
- Projection = Columns

## 3. Examples of Retrieving Data

Consider a table named `student` with the following records.

| name | age | gender | marks |
|---|---:|---|---:|
| Cat | 23 | Male | 93 |
| Rat | 24 | Female | 88 |
| Tiger | 26 | Female | 98 |
| Lion | 18 | male | 34 |

### Query 1: Retrieve the names of students whose gender is Male

```sql
SELECT name
FROM student
WHERE gender = 'Male';
```

**Explanation:**

- `SELECT name` retrieves only the name column.
- `FROM student` specifies the student table.
- `WHERE gender = 'Male'` filters rows based on the gender condition.

**Note:** The matching result can depend on the column's collation and case-sensitivity settings. These details are covered separately in the Case Sensitivity topic.

### Query 2: Retrieve only the names of all students

```sql
SELECT name
FROM student;
```

**Output:**

| name |
|---|
| Cat |
| Rat |
| Tiger |
| Lion |

**Explanation:**

This query retrieves only the `name` column from the `student` table.

### Query 3: Retrieve the name, age, and gender of all students

```sql
SELECT name, age, gender
FROM student;
```

**Output:**

| name | age | gender |
|---|---:|---|
| Cat | 23 | Male |
| Rat | 24 | Female |
| Tiger | 26 | Female |
| Lion | 18 | male |

**Explanation:**

This query retrieves only three columns:

- `name`
- `age`
- `gender`

The `marks` column is not included in the result.

### Query 4: Retrieve all columns from the student table

```sql
SELECT *
FROM student;
```

**Output:**

| name | age | gender | marks |
|---|---:|---|---:|
| Cat | 23 | Male | 93 |
| Rat | 24 | Female | 88 |
| Tiger | 26 | Female | 98 |
| Lion | 18 | male | 34 |

**Explanation:**

The asterisk (`*`) represents all columns.

Therefore, this query retrieves every column from the `student` table.

### Query 5: Retrieve the names of students whose age is 22

```sql
SELECT name
FROM student
WHERE age = 22;
```

**Output:**

| name |
|---|
| No rows returned |

**Explanation:**

- `SELECT name` specifies the required column.
- `FROM student` specifies the table.
- `WHERE age = 22` retrieves only records where the age is 22.

Since no student in the given sample table has age 22, the query returns an empty result.

### Query 6: Retrieve all details of students whose gender is Male

```sql
SELECT *
FROM student
WHERE gender = 'Male';
```

**Explanation:**

- `SELECT *` retrieves all columns.
- `FROM student` specifies the table.
- `WHERE gender = 'Male'` filters the records based on gender.

**Note:** The exact matching rows depend on the column's collation and case-sensitivity settings.

### Query 7: Retrieve all details of students whose marks are greater than 60

```sql
SELECT *
FROM student
WHERE marks > 60;
```

**Output:**

| name | age | gender | marks |
|---|---:|---|---:|
| Cat | 23 | Male | 93 |
| Rat | 24 | Female | 88 |
| Tiger | 26 | Female | 98 |

**Explanation:**

- `SELECT *` retrieves all columns.
- `FROM student` specifies the table.
- `WHERE marks > 60` retrieves only students whose marks are greater than 60.

Lion is not included because the marks are 34.

## 4. Quick Revision

| Requirement | Query |
|---|---|
| Retrieve one column | `SELECT name FROM student;` |
| Retrieve multiple columns | `SELECT name, age FROM student;` |
| Retrieve all columns | `SELECT * FROM student;` |
| Retrieve rows based on a condition | `SELECT * FROM student WHERE age = 23;` |
| Retrieve selected columns based on a condition | `SELECT name FROM student WHERE age = 23;` |

## 5. Important Points to Remember

1. The `SELECT` statement is used to retrieve data from a table.
2. The `FROM` clause specifies the table from which data is retrieved.
3. The asterisk (`*`) retrieves all columns.
4. Specifying column names retrieves only those columns.
5. Selection refers to filtering rows.
6. Projection refers to choosing columns.
7. The `WHERE` clause specifies a condition for filtering rows.
8. A query can retrieve selected columns and selected rows together.
9. If no rows satisfy the specified condition, MySQL returns an empty result.
10. Retrieving data using `SELECT` does not modify the original table.

**Final Revision:**

- `SELECT` → Retrieves data.
- `FROM` → Specifies the table.
- `*` → All columns.
- Selection → Specific rows.
- Projection → Specific columns.
- `WHERE` → Specifies a filtering condition.
