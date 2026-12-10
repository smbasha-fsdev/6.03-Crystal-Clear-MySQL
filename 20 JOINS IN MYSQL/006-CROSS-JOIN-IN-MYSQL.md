# CROSS JOIN in MySQL

## 1. What is CROSS JOIN?

A **CROSS JOIN** in MySQL combines every row from the first table with every row from the second table.

It produces all possible combinations of rows between the two tables.

In simple words:

- Every row from the first table is combined with every row from the second table.
- CROSS JOIN does not require a matching condition.
- The result is called a Cartesian product.

### Example

Suppose the first table contains 2 rows and the second table contains 3 rows.

The total number of combinations will be:

2 × 3 = 6 rows.

**Important:** If the first table has M rows and the second table has N rows, CROSS JOIN produces M × N rows, assuming no additional filtering.

## 2. CROSS JOIN Syntax

```sql
SELECT columns
FROM table1
CROSS JOIN table2;
```

### Understanding the syntax

- `SELECT`: Specifies the columns to retrieve.
- `FROM`: Specifies the first table.
- `CROSS JOIN`: Combines every row from the first table with every row from the second table.
- `table2`: Specifies the second table.

Unlike INNER JOIN, CROSS JOIN does not require an ON condition.

## 3. Tables Used for Examples

Let's create two simple tables.

### COLORS table

| color_id | color_name |
|---:|---|
| 1 | Red |
| 2 | Blue |
| 3 | Green |

### SIZES table

| size_id | size_name |
|---:|---|
| 1 | Small |
| 2 | Medium |

The COLORS table contains 3 rows.

The SIZES table contains 2 rows.

Therefore:

3 × 2 = 6 combinations.

## 4. Basic CROSS JOIN Example

**Requirement:** Display every possible combination of colors and sizes.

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

**Step 1:**

```sql
FROM colors c
```

The COLORS table is selected as the first table.

**Step 2:**

```sql
CROSS JOIN sizes s
```

The SIZES table is combined with COLORS.

**Step 3:**

MySQL combines each color with every size.

For Red:

- Red + Small
- Red + Medium

For Blue:

- Blue + Small
- Blue + Medium

For Green:

- Green + Small
- Green + Medium

**Step 4:**

MySQL returns all six combinations.

### Important observation

No matching condition is required.

Every row from COLORS is combined with every row from SIZES.

## 5. Understanding the Intermediate Result

Let's understand how MySQL generates the combinations.

### First table: COLORS

| color_name |
|---|
| Red |
| Blue |
| Green |

### Second table: SIZES

| size_name |
|---|
| Small |
| Medium |

### Combination process

| Color | Small | Medium |
|---|---|---|
| Red | Red - Small | Red - Medium |
| Blue | Blue - Small | Blue - Medium |
| Green | Green - Small | Green - Medium |

### Final result

| color_name | size_name |
|---|---|
| Red | Small |
| Red | Medium |
| Blue | Small |
| Blue | Medium |
| Green | Small |
| Green | Medium |

This is called a Cartesian product.

## 6. CROSS JOIN with SELECT *

We can retrieve all columns from both tables using `SELECT *`.

```sql
SELECT *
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

- `SELECT *` retrieves all columns from both tables.
- Every color is combined with every size.
- Each color appears once for every size.

## 7. CROSS JOIN with WHERE Condition

Although CROSS JOIN does not require an ON condition, we can use WHERE to filter its results.

### Example

**Requirement:** Display only combinations containing Red.

```sql
SELECT
    c.color_name,
    s.size_name
FROM colors c
CROSS JOIN sizes s
WHERE c.color_name = 'Red';
```

### Output

| color_name | size_name |
|---|---|
| Red | Small |
| Red | Medium |

### Explanation

1. CROSS JOIN generates all possible combinations.
2. WHERE filters the result.
3. Only combinations containing Red are displayed.

## 8. CROSS JOIN with Multiple WHERE Conditions

We can use AND and OR operators to filter the combinations.

### Example 1: Using AND

```sql
SELECT
    c.color_name,
    s.size_name
FROM colors c
CROSS JOIN sizes s
WHERE c.color_name = 'Blue'
AND s.size_name = 'Medium';
```

### Output

| color_name | size_name |
|---|---|
| Blue | Medium |

### Explanation

Both conditions must be true.

- Color must be Blue.
- Size must be Medium.

### Example 2: Using OR

```sql
SELECT
    c.color_name,
    s.size_name
FROM colors c
CROSS JOIN sizes s
WHERE c.color_name = 'Red'
OR s.size_name = 'Medium';
```

### Output

| color_name | size_name |
|---|---|
| Red | Small |
| Red | Medium |
| Blue | Medium |
| Green | Medium |

### Explanation

A row is returned when at least one condition is true.

## 9. CROSS JOIN with ORDER BY

We can sort the result using ORDER BY.

### Example

```sql
SELECT
    c.color_name,
    s.size_name
FROM colors c
CROSS JOIN sizes s
ORDER BY c.color_name, s.size_name;
```

### Explanation

- CROSS JOIN generates all combinations.
- ORDER BY sorts first by color name.
- For the same color, it sorts by size name.

## 10. CROSS JOIN with DISTINCT

DISTINCT removes duplicate complete rows from the selected result.

### Example

```sql
SELECT DISTINCT
    c.color_name,
    s.size_name
FROM colors c
CROSS JOIN sizes s;
```

### Explanation

If the selected combinations contain duplicate rows, DISTINCT removes those duplicates.

In our example, the color-size combinations are unique, so the result remains unchanged.

## 11. CROSS JOIN with GROUP BY

We can use GROUP BY to group the combinations.

### Example

**Requirement:** Count how many size combinations exist for each color.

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
| Red | 2 |
| Blue | 2 |
| Green | 2 |

### Explanation

- CROSS JOIN creates two combinations for each color.
- GROUP BY groups the rows by color.
- COUNT(s.size_id) counts the size combinations.

Every color has two possible sizes.

## 12. CROSS JOIN Between Three Tables

CROSS JOIN can combine more than two tables.

Suppose we have:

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
| Wool |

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
| Red | Small | Wool |
| Red | Medium | Cotton |
| Red | Medium | Wool |
| Blue | Small | Cotton |
| Blue | Small | Wool |
| Blue | Medium | Cotton |
| Blue | Medium | Wool |

### Explanation

The total number of combinations is:

2 × 2 × 2 = 8 rows.

Every color is combined with every size, and every color-size combination is combined with every material.

**Important:** When combining three tables, the total number of rows is the product of the row counts of all three tables, before applying filters.

## 13. CROSS JOIN vs INNER JOIN

### CROSS JOIN

```sql
SELECT
    c.color_name,
    s.size_name
FROM colors c
CROSS JOIN sizes s;
```

CROSS JOIN generates all possible combinations.

### INNER JOIN

```sql
SELECT
    c.color_name,
    s.size_name
FROM colors c
INNER JOIN sizes s
ON c.color_id = s.size_id;
```

INNER JOIN returns only rows satisfying the matching condition.

### Comparison

| Feature | CROSS JOIN | INNER JOIN |
|---|---|---|
| Main purpose | Generate all combinations | Retrieve matching records |
| ON condition | Not required | Normally used |
| Matching required | No | Yes |
| Result | Cartesian product | Matching rows |
| Number of rows | M × N before filtering | Depends on matches |

**Note:** An INNER JOIN can also produce a Cartesian product if its condition is always true, but its normal purpose is to retrieve matching records.

## 14. CROSS JOIN vs LEFT JOIN

| Feature | CROSS JOIN | LEFT JOIN |
|---|---|---|
| Matching condition | Not required | Normally uses ON |
| All combinations | Yes | No |
| Preserves left table | Not its purpose | Yes |
| Unmatched rows | Combined with every right-side row | Included with NULL right-side values |
| Main purpose | Generate combinations | Preserve all left-side records |

## 15. CROSS JOIN vs RIGHT JOIN

| Feature | CROSS JOIN | RIGHT JOIN |
|---|---|---|
| Matching condition | Not required | Normally uses ON |
| All combinations | Yes | No |
| Preserves right table | Not its purpose | Yes |
| Unmatched right-side rows | Combined with every left-side row | Included with NULL left-side values |
| Main purpose | Generate combinations | Preserve all right-side records |

## 16. CROSS JOIN vs Cartesian Product

A Cartesian product means combining every row of one table with every row of another table.

CROSS JOIN is the SQL join operation commonly used to produce this result.

### Example

If:

- Table A contains 4 rows.
- Table B contains 5 rows.

Then:

4 × 5 = 20 rows.

### Formula

```text
Total rows = Rows in Table A × Rows in Table B
```

For three tables:

```text
Total rows = Rows in A × Rows in B × Rows in C
```

## 17. CROSS JOIN Without the CROSS JOIN Keyword

In MySQL, the following query also produces a Cartesian product:

```sql
SELECT
    c.color_name,
    s.size_name
FROM colors c, sizes s;
```

This syntax lists both tables separated by a comma.

It produces the same combinations as:

```sql
SELECT
    c.color_name,
    s.size_name
FROM colors c
CROSS JOIN sizes s;
```

**Important:** CROSS JOIN is generally clearer because it explicitly communicates that a Cartesian product is intended.

## 18. Common Mistakes in CROSS JOIN

### Mistake 1: Expecting only matching records

CROSS JOIN does not search for matching values.

It combines every row from the first table with every row from the second table.

### Mistake 2: Forgetting the number of combinations

If one table contains 100 rows and another contains 200 rows, the CROSS JOIN can produce:

100 × 200 = 20,000 rows.

Always consider the table sizes before running large CROSS JOIN queries.

### Mistake 3: Expecting an ON condition

A normal CROSS JOIN does not require an ON condition.

### Mistake 4: Confusing CROSS JOIN with INNER JOIN

CROSS JOIN creates all possible combinations.

INNER JOIN retrieves matching records based on its join condition.

### Mistake 5: Using CROSS JOIN when matching is required

If the requirement is to retrieve employees with their actual departments, INNER JOIN or an appropriate outer join is normally more suitable.

### Mistake 6: Forgetting WHERE filtering

CROSS JOIN can generate a large number of rows.

Use WHERE when only certain combinations are needed.

## 19. Practical Applications of CROSS JOIN

CROSS JOIN is useful when we need to generate every possible combination of values.

### Example 1: Product variations

A clothing store may have:

- Colors: Red, Blue, Green.
- Sizes: Small, Medium, Large.

CROSS JOIN can generate all possible color-size combinations.

### Example 2: Student and subject combinations

A school may have:

- 10 students.
- 5 subjects.

CROSS JOIN can generate 50 student-subject combinations.

### Example 3: Date and time combinations

A scheduling system may combine:

- Available dates.
- Available time slots.

This can generate possible appointment combinations.

### Example 4: Testing combinations

A testing team can combine different:

- Browsers.
- Operating systems.
- Device types.

This helps generate test scenarios.

## 20. Practice Questions

Use the COLORS and SIZES tables from the beginning of this topic.

### Basic practice

**Question 1:** Display every possible color and size combination.

```sql
SELECT
    c.color_name,
    s.size_name
FROM colors c
CROSS JOIN sizes s;
```

**Question 2:** Display all columns from both tables.

```sql
SELECT *
FROM colors c
CROSS JOIN sizes s;
```

**Question 3:** Display combinations containing Red.

```sql
SELECT
    c.color_name,
    s.size_name
FROM colors c
CROSS JOIN sizes s
WHERE c.color_name = 'Red';
```

**Question 4:** Display combinations containing Medium.

```sql
SELECT
    c.color_name,
    s.size_name
FROM colors c
CROSS JOIN sizes s
WHERE s.size_name = 'Medium';
```

**Question 5:** Sort all combinations alphabetically by color.

```sql
SELECT
    c.color_name,
    s.size_name
FROM colors c
CROSS JOIN sizes s
ORDER BY c.color_name;
```

### Intermediate practice

**Question 6:** Display only Blue and Small.

```sql
SELECT
    c.color_name,
    s.size_name
FROM colors c
CROSS JOIN sizes s
WHERE c.color_name = 'Blue'
AND s.size_name = 'Small';
```

**Question 7:** Count the number of size combinations for each color.

```sql
SELECT
    c.color_name,
    COUNT(s.size_id) AS total_sizes
FROM colors c
CROSS JOIN sizes s
GROUP BY c.color_name;
```

**Question 8:** Display unique color-size combinations.

```sql
SELECT DISTINCT
    c.color_name,
    s.size_name
FROM colors c
CROSS JOIN sizes s;
```

**Question 9:** Display combinations where the color is Red or the size is Medium.

```sql
SELECT
    c.color_name,
    s.size_name
FROM colors c
CROSS JOIN sizes s
WHERE c.color_name = 'Red'
OR s.size_name = 'Medium';
```

**Question 10:** Display the total number of combinations.

```sql
SELECT COUNT(*) AS total_combinations
FROM colors c
CROSS JOIN sizes s;
```

### Advanced practice

**Question 11:** Generate all combinations of colors, sizes, and materials.

```sql
SELECT
    c.color_name,
    s.size_name,
    m.material_name
FROM colors c
CROSS JOIN sizes s
CROSS JOIN materials m;
```

**Question 12:** Count all possible combinations of colors, sizes, and materials.

```sql
SELECT COUNT(*) AS total_combinations
FROM colors c
CROSS JOIN sizes s
CROSS JOIN materials m;
```

## 21. CROSS JOIN Interview Questions and Answers

**Q1. What is CROSS JOIN in MySQL?**

CROSS JOIN combines every row from the first table with every row from the second table.

**Q2. What is a Cartesian product?**

A Cartesian product is the result of combining every row from one table with every row from another table.

**Q3. Does CROSS JOIN require an ON condition?**

No. CROSS JOIN does not require an ON condition.

**Q4. What is the formula for CROSS JOIN row count?**

Rows in the first table multiplied by rows in the second table.

**Q5. If the first table contains 3 rows and the second contains 4 rows, how many rows are returned?**

3 × 4 = 12 rows.

**Q6. Can CROSS JOIN be used with three tables?**

Yes. We can use multiple CROSS JOIN operations in one query.

**Q7. What is the difference between CROSS JOIN and INNER JOIN?**

CROSS JOIN generates all possible combinations. INNER JOIN returns records satisfying the join condition.

**Q8. Can we use WHERE with CROSS JOIN?**

Yes. WHERE filters the generated combinations.

**Q9. Can we use ORDER BY with CROSS JOIN?**

Yes. ORDER BY sorts the result.

**Q10. Can we use GROUP BY with CROSS JOIN?**

Yes. GROUP BY groups the generated combinations.

**Q11. Can we use DISTINCT with CROSS JOIN?**

Yes. DISTINCT removes duplicate complete rows from the selected result.

**Q12. Does CROSS JOIN produce duplicate records?**

It can produce repeated values because each row is combined with every row from the other table. Duplicate complete rows are possible if the source data contains duplicates.

**Q13. What happens if one table contains zero rows?**

The CROSS JOIN returns zero rows because there are no rows available from that table to combine.

**Q14. What is the difference between CROSS JOIN and comma-separated table syntax?**

Both can produce a Cartesian product. CROSS JOIN explicitly communicates the intended operation.

**Q15. Can CROSS JOIN produce a large result?**

Yes. The number of combinations increases by multiplying the row counts of the tables.

**Q16. Is CROSS JOIN useful for generating test combinations?**

Yes. It can generate combinations of browsers, devices, operating systems, and other testing parameters.

**Q17. Can CROSS JOIN be used with aliases?**

Yes. Table aliases can be used to make queries shorter and easier to read.

**Q18. Is CROSS JOIN an inner join or outer join?**

CROSS JOIN is a separate join operation that produces a Cartesian product. It is not a LEFT or RIGHT outer join.

**Q19. Can CROSS JOIN be used with WHERE to get selected combinations?**

Yes. WHERE filters the combinations according to the specified conditions.

**Q20. What is the main purpose of CROSS JOIN?**

Its main purpose is to generate all possible combinations between rows of two or more tables.

## 22. Quick Revision

| Concept | Explanation |
|---|---|
| CROSS JOIN | Combines every row from both tables |
| Other name | Cartesian product |
| ON condition | Not required |
| WHERE condition | Optional |
| ORDER BY | Supported |
| GROUP BY | Supported |
| DISTINCT | Supported |
| Two-table row count | M × N |
| Three-table row count | M × N × P |
| Zero rows in either table | Result contains zero rows |

### Remember These Five Points

1. CROSS JOIN generates all possible combinations between two tables.
2. CROSS JOIN does not require an ON condition.
3. Its result is called a Cartesian product.
4. The number of rows is calculated by multiplying the row counts of the tables.
5. Use WHERE to filter combinations when necessary.

**Final understanding:** CROSS JOIN is useful when we need every possible combination of records rather than only matching records.
