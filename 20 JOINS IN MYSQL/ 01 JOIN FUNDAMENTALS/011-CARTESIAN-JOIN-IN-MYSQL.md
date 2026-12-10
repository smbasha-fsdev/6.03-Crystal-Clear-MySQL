# CARTESIAN JOIN IN MYSQL

## 1. Introduction to CARTESIAN JOIN

A **CARTESIAN JOIN** is a join operation in which every row from the first table is combined with every row from the second table.

It produces all possible combinations of rows from both tables.

A Cartesian Join is also called a **CARTESIAN PRODUCT** or **CROSS JOIN**.

### Example

Suppose we have:

**COLORS**

| color_id | color_name |
|---|---|
| 1 | Red |
| 2 | Blue |
| 3 | Green |

**SIZES**

| size_id | size_name |
|---|---|
| 1 | Small |
| 2 | Medium |

Every color is combined with every size.

The result contains:

- Red + Small
- Red + Medium
- Blue + Small
- Blue + Medium
- Green + Small
- Green + Medium

Total combinations = 3 × 2 = 6 rows.

**Important:** Cartesian Join is not a separate MySQL keyword. In MySQL, we commonly produce a Cartesian product using `CROSS JOIN` or by listing tables in the FROM clause without a join condition.

## 2. Syntax of CARTESIAN JOIN

### Method 1: Using CROSS JOIN

```sql
SELECT column_names
FROM table1
CROSS JOIN table2;
```

### Method 2: Using comma-separated tables

```sql
SELECT column_names
FROM table1, table2;
```

Both forms produce a Cartesian product when there is no condition restricting the combinations.

## 3. Understanding the Cartesian Product Formula

The number of rows produced by a Cartesian product is:

\[
\text{Total Rows} = \text{Rows in Table 1} \times \text{Rows in Table 2}
\]

### Example 1

Table A contains 3 rows.

Table B contains 2 rows.

\[
3 \times 2 = 6
\]

The result contains 6 rows.

### Example 2

Table A contains 4 rows.

Table B contains 5 rows.

\[
4 \times 5 = 20
\]

The result contains 20 rows.

### Example 3: Three tables

Suppose:

- Table A contains 2 rows.
- Table B contains 3 rows.
- Table C contains 4 rows.

\[
2 \times 3 \times 4 = 24
\]

The result contains 24 combinations.

## 4. Sample Tables

We will use two tables:

1. COLORS
2. SIZES

### COLORS

| color_id | color_name |
|---|---|
| 1 | Red |
| 2 | Blue |
| 3 | Green |

### SIZES

| size_id | size_name |
|---|---|
| 1 | Small |
| 2 | Medium |

## 5. Creating the Sample Tables

### Create COLORS table

```sql
CREATE TABLE colors (
    color_id INT PRIMARY KEY,
    color_name VARCHAR(30)
);
```

### Insert records into COLORS

```sql
INSERT INTO colors VALUES
(1, 'Red'),
(2, 'Blue'),
(3, 'Green');
```

### Create SIZES table

```sql
CREATE TABLE sizes (
    size_id INT PRIMARY KEY,
    size_name VARCHAR(30)
);
```

### Insert records into SIZES

```sql
INSERT INTO sizes VALUES
(1, 'Small'),
(2, 'Medium');
```

### Verify COLORS table

```sql
SELECT * FROM colors;
```

Output:

| color_id | color_name |
|---|---|
| 1 | Red |
| 2 | Blue |
| 3 | Green |

### Verify SIZES table

```sql
SELECT * FROM sizes;
```

Output:

| size_id | size_name |
|---|---|
| 1 | Small |
| 2 | Medium |

## 6. Example 1: Cartesian Join Using CROSS JOIN

### Question

Display all possible combinations of colors and sizes.

### Query

```sql
SELECT
    c.color_name,
    s.size_name
FROM colors c
CROSS JOIN sizes s;
```

### Output

| color_name | size_name |
|---|---|
| Red | Small |
| Red | Medium |
| Blue | Small |
| Blue | Medium |
| Green | Small |
| Green | Medium |

### Step-by-step explanation

1. `FROM colors c` selects the COLORS table and assigns it the alias `c`.
2. `CROSS JOIN sizes s` combines the COLORS table with the SIZES table.
3. Every color is combined with every size.
4. `SELECT` displays the color name and size name.
5. Since there are 3 colors and 2 sizes, the result contains 6 rows.

### Understand the combinations

| Color | Available sizes |
|---|---|
| Red | Small, Medium |
| Blue | Small, Medium |
| Green | Small, Medium |

Every row in the COLORS table is combined with every row in the SIZES table.

## 7. Example 2: Cartesian Join Using Comma-Separated Tables

We can also write a Cartesian product by specifying multiple tables in the FROM clause without a join condition.

### Query

```sql
SELECT
    c.color_name,
    s.size_name
FROM colors c, sizes s;
```

### Output

| color_name | size_name |
|---|---|
| Red | Small |
| Red | Medium |
| Blue | Small |
| Blue | Medium |
| Green | Small |
| Green | Medium |

### Explanation

- Both tables are listed in the FROM clause.
- No join condition is provided.
- MySQL generates every possible combination.
- The result is the same as the CROSS JOIN query.

**Recommended:** Use explicit `CROSS JOIN` syntax because it clearly communicates that a Cartesian product is intended.

## 8. Example 3: Cartesian Join with Additional Columns

### Question

Display color IDs, color names, size IDs and size names for all possible combinations.

### Query

```sql
SELECT
    c.color_id,
    c.color_name,
    s.size_id,
    s.size_name
FROM colors c
CROSS JOIN sizes s;
```

### Output

| color_id | color_name | size_id | size_name |
|---:|---|---:|---|
| 1 | Red | 1 | Small |
| 1 | Red | 2 | Medium |
| 2 | Blue | 1 | Small |
| 2 | Blue | 2 | Medium |
| 3 | Green | 1 | Small |
| 3 | Green | 2 | Medium |

### Explanation

All four columns are displayed, but the combination logic remains the same.

## 9. Example 4: Cartesian Join with WHERE Clause

A Cartesian product can be filtered using the WHERE clause.

### Question

Display all combinations except those where the color is Red.

### Query

```sql
SELECT
    c.color_name,
    s.size_name
FROM colors c
CROSS JOIN sizes s
WHERE c.color_name <> 'Red';
```

### Output

| color_name | size_name |
|---|---|
| Blue | Small |
| Blue | Medium |
| Green | Small |
| Green | Medium |

### Step-by-step explanation

1. CROSS JOIN first creates all 6 possible combinations.
2. WHERE checks the color name.
3. `<> 'Red'` excludes combinations containing Red.
4. The final result contains 4 rows.

**Remember:** WHERE filters the Cartesian product. It does not change the basic CROSS JOIN operation.

## 10. Example 5: Cartesian Join Using Three Tables

A Cartesian product can be generated using three or more tables.

Consider these tables:

### COLORS

| color_name |
|---|
| Red |
| Blue |

### SIZES

| size_name |
|---|
| Small |
| Medium |

### MATERIALS

| material_name |
|---|
| Cotton |
| Polyester |

### Query

```sql
SELECT
    c.color_name,
    s.size_name,
    m.material_name
FROM colors c
CROSS JOIN sizes s
CROSS JOIN materials m;
```

### Output

| color_name | size_name | material_name |
|---|---|---|
| Red | Small | Cotton |
| Red | Small | Polyester |
| Red | Medium | Cotton |
| Red | Medium | Polyester |
| Blue | Small | Cotton |
| Blue | Small | Polyester |
| Blue | Medium | Cotton |
| Blue | Medium | Polyester |

### Explanation

- COLORS contains 2 rows.
- SIZES contains 2 rows.
- MATERIALS contains 2 rows.

Total combinations:

\[
2 \times 2 \times 2 = 8
\]

**Note:** This example uses an additional `materials` table. Create and populate it with the displayed sample records before executing the query.

## 11. Example 6: Cartesian Join with COUNT()

### Question

Find the total number of possible color and size combinations.

### Query

```sql
SELECT
    COUNT(*) AS total_combinations
FROM colors c
CROSS JOIN sizes s;
```

### Output

| total_combinations |
|---:|
| 6 |

### Explanation

1. CROSS JOIN produces 6 combinations.
2. COUNT(*) counts all result rows.
3. The final result displays 6.

## 12. Example 7: Cartesian Join with ORDER BY

### Question

Display all color and size combinations in alphabetical order of color names.

### Query

```sql
SELECT
    c.color_name,
    s.size_name
FROM colors c
CROSS JOIN sizes s
ORDER BY c.color_name ASC, s.size_name ASC;
```

### Output

| color_name | size_name |
|---|---|
| Blue | Medium |
| Blue | Small |
| Green | Medium |
| Green | Small |
| Red | Medium |
| Red | Small |

### Explanation

- CROSS JOIN creates all combinations.
- ORDER BY sorts first by color name.
- It then sorts by size name within each color.

## 13. Example 8: Cartesian Join with GROUP BY

### Question

Count the number of size combinations available for each color.

### Query

```sql
SELECT
    c.color_name,
    COUNT(s.size_id) AS total_sizes
FROM colors c
CROSS JOIN sizes s
GROUP BY c.color_name;
```

### Output

| color_name | total_sizes |
|---|---:|
| Blue | 2 |
| Green | 2 |
| Red | 2 |

### Explanation

1. CROSS JOIN creates all color-size combinations.
2. GROUP BY groups combinations by color.
3. COUNT(s.size_id) counts the available size combinations for each color.
4. Every color has 2 combinations.

## 14. Difference Between CROSS JOIN and INNER JOIN

| CROSS JOIN | INNER JOIN |
|---|---|
| Produces every possible combination of rows. | Produces only rows satisfying the join condition. |
| Does not require a matching condition. | Normally uses an ON or USING condition to specify matching. |
| Can produce many rows. | The number of rows depends on the matching values. |
| Example: `CROSS JOIN sizes` | Example: `INNER JOIN departments ON ...` |

### CROSS JOIN example

```sql
SELECT *
FROM colors c
CROSS JOIN sizes s;
```

This produces 6 combinations.

### INNER JOIN example

```sql
SELECT
    e.emp_name,
    d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```

This returns only employees whose department IDs match a department record.

## 15. Difference Between CROSS JOIN and EQUI JOIN

| CROSS JOIN | EQUI JOIN |
|---|---|
| Produces all possible combinations. | Matches rows using equality (`=`). |
| Does not need a matching condition. | Uses an equality condition. |
| Example: `CROSS JOIN sizes` | Example: `ON e.dept_id = d.dept_id` |

## 16. Difference Between CROSS JOIN and Cartesian Product

These terms are closely related.

- **Cartesian Product** describes the mathematical operation of combining every row from one set with every row from another set.
- **CROSS JOIN** is the SQL syntax commonly used to perform that operation.

For practical MySQL learning, they are often used interchangeably.

## 17. Important Points to Remember

1. Cartesian Join combines every row from the first table with every row from the second table.
2. It is also called a Cartesian Product.
3. CROSS JOIN is the common SQL syntax used to produce it.
4. A Cartesian product does not require a matching condition.
5. If table A has 3 rows and table B has 2 rows, the result contains 6 rows.
6. For three tables, multiply the row counts of all three tables.
7. WHERE can filter the generated combinations.
8. GROUP BY can summarize combinations.
9. ORDER BY can sort the result.
10. CROSS JOIN can be performed on two or more tables.
11. Large Cartesian products can produce a very large number of rows.
12. Use CROSS JOIN when all combinations are actually required.

## 18. Common Mistakes

### Mistake 1: Confusing CROSS JOIN with INNER JOIN

CROSS JOIN produces all combinations.

INNER JOIN produces only matching records.

They are not interchangeable when a matching condition is required.

### Mistake 2: Forgetting the number of generated rows

If a table contains 100 rows and another table contains 200 rows:

\[
100 \times 200 = 20,000
\]

The Cartesian product contains 20,000 rows.

Always consider the expected result size before executing a large CROSS JOIN.

### Mistake 3: Assuming CROSS JOIN needs ON

A basic CROSS JOIN does not need an ON condition.

Correct:

```sql
SELECT *
FROM colors
CROSS JOIN sizes;
```

### Mistake 4: Using comma-separated tables accidentally

Incorrect when a matching relationship is intended:

```sql
SELECT *
FROM employees e, departments d;
```

This creates all employee-department combinations rather than matching department IDs.

Correct:

```sql
SELECT *
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id;
```

### Mistake 5: Assuming result row order

SQL does not guarantee a particular result order without ORDER BY.

Use ORDER BY when a specific display order is required.

## 19. Practice Queries

Use the COLORS and SIZES tables.

### Practice 1

Display all color and size combinations.

```sql
SELECT
    c.color_name,
    s.size_name
FROM colors c
CROSS JOIN sizes s;
```

Expected number of rows: 6.

### Practice 2

Display combinations for the Blue color only.

```sql
SELECT
    c.color_name,
    s.size_name
FROM colors c
CROSS JOIN sizes s
WHERE c.color_name = 'Blue';
```

Expected output:

| color_name | size_name |
|---|---|
| Blue | Small |
| Blue | Medium |

### Practice 3

Display combinations excluding the Medium size.

```sql
SELECT
    c.color_name,
    s.size_name
FROM colors c
CROSS JOIN sizes s
WHERE s.size_name <> 'Medium';
```

Expected output:

| color_name | size_name |
|---|---|
| Red | Small |
| Blue | Small |
| Green | Small |

### Practice 4

Find the total number of combinations.

```sql
SELECT COUNT(*) AS total_combinations
FROM colors c
CROSS JOIN sizes s;
```

Expected output:

| total_combinations |
|---:|
| 6 |

### Practice 5

Display combinations in alphabetical order of size names.

```sql
SELECT
    c.color_name,
    s.size_name
FROM colors c
CROSS JOIN sizes s
ORDER BY s.size_name ASC, c.color_name ASC;
```

Expected output:

| color_name | size_name |
|---|---|
| Blue | Medium |
| Green | Medium |
| Red | Medium |
| Blue | Small |
| Green | Small |
| Red | Small |

## 20. Interview Questions and Answers

### Q1. What is Cartesian Join?

**Answer:** Cartesian Join combines every row from the first table with every row from the second table.

### Q2. What is another name for Cartesian Join?

**Answer:** Cartesian Product.

### Q3. Which JOIN keyword is used to produce a Cartesian product?

**Answer:** CROSS JOIN.

### Q4. What is the formula for Cartesian Product?

**Answer:**

Total rows = Rows in first table × Rows in second table.

### Q5. If the first table contains 4 rows and the second contains 5 rows, how many rows are generated?

**Answer:** 4 × 5 = 20 rows.

### Q6. Does CROSS JOIN require an ON condition?

**Answer:** No. A basic CROSS JOIN does not require an ON condition.

### Q7. Can we perform Cartesian Join using comma-separated tables?

**Answer:** Yes. Listing multiple tables in FROM without a restricting join condition produces a Cartesian product.

### Q8. What happens when we perform CROSS JOIN on three tables?

**Answer:** Every row from the first table is combined with every row from the second and third tables. The total row count is the product of their row counts.

### Q9. Can we use WHERE with CROSS JOIN?

**Answer:** Yes. WHERE filters the generated combinations.

### Q10. Can we use GROUP BY with CROSS JOIN?

**Answer:** Yes. GROUP BY can group the generated combinations and calculate summaries.

### Q11. Can we use ORDER BY with CROSS JOIN?

**Answer:** Yes. ORDER BY sorts the generated result.

### Q12. What is the difference between CROSS JOIN and INNER JOIN?

**Answer:** CROSS JOIN produces all possible combinations, while INNER JOIN returns rows satisfying the specified join condition.

### Q13. What is the difference between CROSS JOIN and EQUI JOIN?

**Answer:** CROSS JOIN produces every combination without requiring equality matching. EQUI JOIN matches rows using an equality condition.

### Q14. What happens if one table is empty?

**Answer:** The Cartesian product contains zero rows because there are no rows from the empty table to combine.

### Q15. What happens if both tables are empty?

**Answer:** The Cartesian product contains zero rows.

### Q16. Can Cartesian Join generate a large number of rows?

**Answer:** Yes. The number of rows grows by multiplying the row counts of the participating tables.

### Q17. Is CROSS JOIN the same as Cartesian Product?

**Answer:** CROSS JOIN is the SQL operation commonly used to produce a Cartesian Product.

### Q18. Can we use aliases in CROSS JOIN?

**Answer:** Yes. Table aliases can be used to make queries shorter and easier to read.

### Q19. Does CROSS JOIN guarantee the order of records?

**Answer:** No. SQL does not guarantee row order unless ORDER BY is specified.

### Q20. When should we use Cartesian Join?

**Answer:** Use Cartesian Join when all possible combinations are required, such as generating product variations from colors, sizes and materials.

## 21. Final Summary

- Cartesian Join combines every row from one table with every row from another table.
- It is also called Cartesian Product.
- CROSS JOIN is the common MySQL syntax used to produce it.
- It does not require a matching condition.
- The total row count is calculated by multiplying the row counts of the tables.
- WHERE can filter the combinations.
- GROUP BY and ORDER BY can be used with CROSS JOIN.
- Be careful when joining large tables because the result can become very large.

### Most Important Query

```sql
SELECT
    c.color_name,
    s.size_name
FROM colors c
CROSS JOIN sizes s;
```

This query generates every possible combination of colors and sizes.
