# Full-Text Search Functions in MySQL

## 1. Introduction

Full-text search in MySQL is used to search for words and phrases inside text columns.

It is useful when searching large amounts of textual information, such as:

- Product descriptions.
- Articles and blog posts.
- News content.
- Employee descriptions.
- Customer reviews.
- Documents and messages.

Unlike ordinary pattern matching with `LIKE`, full-text search can identify relevant text based on words, search modes, and relevance scores.

MySQL provides full-text searching through:

- `FULLTEXT` indexes.
- `MATCH()`.
- `AGAINST()`.

**Important:** `MATCH()` and `AGAINST()` are used together to perform full-text searches. They are not ordinary scalar functions.

## 2. What Is a FULLTEXT Index?

### Definition

A `FULLTEXT` index is a special index designed for searching text data efficiently.

It can be created on supported character-based columns such as:

- `CHAR`
- `VARCHAR`
- `TEXT`

A full-text index is supported by InnoDB and MyISAM storage engines.

### Syntax

```sql
CREATE FULLTEXT INDEX index_name
ON table_name(column_name);
```

### Example: Creating a Table

```sql
CREATE TABLE articles (
    article_id INT PRIMARY KEY,
    title VARCHAR(200),
    content TEXT
);
```

### Inserting Sample Data

```sql
INSERT INTO articles VALUES
(1, 'Java Programming', 'Java is a popular programming language.'),
(2, 'Python Basics', 'Python is a beginner friendly programming language.'),
(3, 'MySQL Database', 'MySQL is a relational database management system.'),
(4, 'Java and MySQL', 'Java applications can connect to MySQL databases.'),
(5, 'Web Development', 'HTML CSS JavaScript and Java are used in web development.');
```

### Creating a FULLTEXT Index

```sql
CREATE FULLTEXT INDEX idx_article_content
ON articles(content);
```

**Explanation**

1. `CREATE FULLTEXT INDEX` creates a full-text index.
2. `idx_article_content` is the index name.
3. `articles` is the table name.
4. `content` is the text column being indexed.

**Important:** A full-text index must be available for the columns used by `MATCH()`.

## 3. MATCH() AGAINST()

### Definition

`MATCH() AGAINST()` is used to search for text within columns that have a `FULLTEXT` index.

- `MATCH()` specifies the columns to search.
- `AGAINST()` specifies the search text and optional search mode.

### Syntax

```sql
SELECT column_list
FROM table_name
WHERE MATCH(column_name)
AGAINST('search_text');
```

### Example

```sql
SELECT
    article_id,
    title,
    content
FROM articles
WHERE MATCH(content)
AGAINST('Java');
```

**Illustrative output**

| article_id | title | content |
|---:|---|---|
| 1 | Java Programming | Java is a popular programming language. |
| 4 | Java and MySQL | Java applications can connect to MySQL databases. |
| 5 | Web Development | HTML CSS JavaScript and Java are used in web development. |

**Explanation**

1. `MATCH(content)` specifies the column to search.
2. `AGAINST('Java')` specifies the search word.
3. MySQL searches the full-text index.
4. Rows matching the search are returned.

## 4. Searching Multiple Columns

A full-text search can search multiple columns together.

### Example: Creating a Multi-Column FULLTEXT Index

```sql
ALTER TABLE articles
ADD FULLTEXT INDEX idx_title_content(title, content);
```

### Searching Multiple Columns

```sql
SELECT
    article_id,
    title
FROM articles
WHERE MATCH(title, content)
AGAINST('Java');
```

**Explanation**

1. The index covers both `title` and `content`.
2. `MATCH(title, content)` searches those indexed columns together.
3. `AGAINST('Java')` specifies the search term.

**Important:** The column list in `MATCH()` must correspond to a `FULLTEXT` index defined for those columns. The same indexed column combination should be used.

## 5. Search Modes in MySQL

MySQL supports three main full-text search modes:

1. Natural Language Mode.
2. Boolean Mode.
3. Query Expansion Mode.

Each mode changes how the search text is interpreted.

## 6. Natural Language Mode

### Definition

Natural language mode searches for words using MySQL's natural language full-text search behaviour.

It is the default search mode when no explicit mode is specified.

### Syntax

```sql
MATCH(column_name)
AGAINST('search_text' IN NATURAL LANGUAGE MODE);
```

### Example

```sql
SELECT
    article_id,
    title
FROM articles
WHERE MATCH(content)
AGAINST('Java programming' IN NATURAL LANGUAGE MODE);
```

**Explanation**

1. `MATCH(content)` identifies the indexed column.
2. `AGAINST()` specifies the search phrase.
3. `IN NATURAL LANGUAGE MODE` explicitly selects natural language mode.
4. MySQL returns matching records according to its full-text search rules.

### Important Points

- Natural language mode is the default mode.
- It considers the words in the search text.
- Relevance scores can be calculated for matching rows.
- Very common words may be excluded as stopwords.
- Minimum and maximum indexed word lengths may affect which words are searchable.

## 7. Relevance Score

### Definition

A relevance score indicates how closely a row matches the supplied search text.

In natural language mode, `MATCH() AGAINST()` can be used in the `SELECT` list to display the relevance score.

### Example

```sql
SELECT
    article_id,
    title,
    MATCH(content)
    AGAINST('Java' IN NATURAL LANGUAGE MODE) AS relevance
FROM articles
WHERE MATCH(content)
AGAINST('Java' IN NATURAL LANGUAGE MODE)
ORDER BY relevance DESC;
```

**Illustrative output**

| article_id | title | relevance |
|---:|---|---:|
| 1 | Java Programming | 0.000001 |
| 4 | Java and MySQL | 0.000001 |
| 5 | Web Development | 0.000001 |

The exact relevance values depend on the indexed data, search terms, storage engine, and MySQL's full-text scoring calculation. The values above are illustrative, not guaranteed output.

### Explanation

1. `MATCH(content) AGAINST(...)` calculates the relevance score.
2. The score is displayed with the alias `relevance`.
3. `ORDER BY relevance DESC` sorts the most relevant results first.

**Important:** Relevance scores are not fixed percentages. They are calculated values used to compare matching results.

## 8. Boolean Mode

### Definition

Boolean mode allows users to control full-text searches using special operators.

It supports required terms, excluded terms, optional terms, phrases, and other search conditions.

### Syntax

```sql
MATCH(column_name)
AGAINST('search_expression' IN BOOLEAN MODE);
```

### Example 1: Basic Search

```sql
SELECT
    article_id,
    title
FROM articles
WHERE MATCH(content)
AGAINST('Java' IN BOOLEAN MODE);
```

This searches for records matching the term `Java`.

### Important Boolean Search Operators

| Operator | Meaning |
|---|---|
| `+` | Word must be present |
| `-` | Word must not be present |
| `>` | Increases the word's contribution to relevance |
| `<` | Decreases the word's contribution to relevance |
| `~` | Makes the word contribute negatively to relevance |
| `*` | Wildcard at the end of a word |
| `"` | Searches for a phrase |
| `()` | Groups search expressions |

## 9. Boolean Mode: Required Word (+)

### Definition

The plus (`+`) operator specifies that a word must be present in the matching record.

### Example

```sql
SELECT
    article_id,
    title
FROM articles
WHERE MATCH(content)
AGAINST('+Java +MySQL' IN BOOLEAN MODE);
```

**Output**

| article_id | title |
|---:|---|
| 4 | Java and MySQL |

### Explanation

Both `Java` and `MySQL` are required. A record must contain both terms to match.

## 10. Boolean Mode: Excluded Word (-)

### Definition

The minus (`-`) operator excludes records containing a specified word.

### Example

```sql
SELECT
    article_id,
    title
FROM articles
WHERE MATCH(content)
AGAINST('Java -MySQL' IN BOOLEAN MODE);
```

**Illustrative output**

| article_id | title |
|---:|---|
| 1 | Java Programming |
| 5 | Web Development |

### Explanation

- `Java` is the required search term in this expression.
- `-MySQL` excludes records containing `MySQL`.

**Important:** In Boolean mode, a term without `+` or `-` is generally optional when combined with other terms. Use `+` when a term must be present.

## 11. Boolean Mode: Optional Word

### Definition

A word without a required (`+`) or excluded (`-`) operator is optional when combined with other search terms.

### Example

```sql
SELECT
    article_id,
    title
FROM articles
WHERE MATCH(content)
AGAINST('+Java Python' IN BOOLEAN MODE);
```

### Explanation

- `+Java` must be present.
- `Python` is optional.
- Matching records must contain `Java`, but they do not have to contain `Python`.

## 12. Boolean Mode: Phrase Search

### Definition

Double quotation marks can be used to search for a phrase in the specified order.

### Example

```sql
SELECT
    article_id,
    title
FROM articles
WHERE MATCH(content)
AGAINST('"programming language"' IN BOOLEAN MODE);
```

**Illustrative output**

| article_id | title |
|---:|---|
| 1 | Java Programming |
| 2 | Python Basics |

The search looks for the phrase `programming language` rather than treating the words as completely independent terms.

## 13. Boolean Mode: Wildcard (*)

### Definition

The asterisk (`*`) acts as a trailing wildcard for a word prefix.

It can match words beginning with the specified characters.

### Example

```sql
SELECT
    article_id,
    title
FROM articles
WHERE MATCH(content)
AGAINST('program*' IN BOOLEAN MODE);
```

This can match indexed words beginning with `program`, such as `programming`.

**Important:** The wildcard is placed at the end of a word. It is not a general-purpose wildcard that can be placed anywhere in a search term.

## 14. Boolean Mode: Relevance Modifiers

Boolean mode provides operators that influence relevance.

### 14.1 Greater Than (>)

The `>` operator increases the contribution of a word to the relevance score.

**Example**

```sql
SELECT
    article_id,
    title,
    MATCH(content)
    AGAINST('>Java MySQL' IN BOOLEAN MODE) AS relevance
FROM articles
WHERE MATCH(content)
AGAINST('>Java MySQL' IN BOOLEAN MODE);
```

### 14.2 Less Than (<)

The `<` operator decreases the contribution of a word to the relevance score.

**Example**

```sql
SELECT
    article_id,
    title,
    MATCH(content)
    AGAINST('Java <MySQL' IN BOOLEAN MODE) AS relevance
FROM articles
WHERE MATCH(content)
AGAINST('Java <MySQL' IN BOOLEAN MODE);
```

### 14.3 Tilde (~)

The `~` operator makes a word contribute negatively to relevance. It does not simply exclude records containing that word.

**Example**

```sql
SELECT
    article_id,
    title,
    MATCH(content)
    AGAINST('Java ~MySQL' IN BOOLEAN MODE) AS relevance
FROM articles
WHERE MATCH(content)
AGAINST('Java ~MySQL' IN BOOLEAN MODE);
```

## 15. Boolean Mode: Grouping with Parentheses

### Definition

Parentheses group search expressions so that Boolean operators can be applied to related terms.

### Example

```sql
SELECT
    article_id,
    title
FROM articles
WHERE MATCH(content)
AGAINST('+(Java Python) +MySQL' IN BOOLEAN MODE);
```

### Explanation

- At least one of `Java` or `Python` must match.
- `MySQL` must also be present.
- Parentheses group the alternatives.

## 16. Query Expansion Mode

### Definition

Query expansion mode performs a search using the original search terms and then expands the search using relevant words found in the initial results.

It can help find related records that do not contain every original search term.

### Syntax

```sql
MATCH(column_name)
AGAINST('search_text' WITH QUERY EXPANSION);
```

### Example

```sql
SELECT
    article_id,
    title
FROM articles
WHERE MATCH(content)
AGAINST('Java' WITH QUERY EXPANSION);
```

### Explanation

1. MySQL performs an initial search using `Java`.
2. It examines the initial matching records.
3. Relevant terms from those records can be used to expand the search.
4. MySQL performs an expanded search.
5. Additional related records may be returned.

**Important:** Query expansion can return less directly related results. It should be used when finding related content is more important than restricting results to the original search terms.

## 17. Difference Between Full-Text Search and LIKE

| FULLTEXT Search | LIKE Operator |
|---|---|
| Searches using a full-text index | Performs pattern matching |
| Designed for text searching | Designed for matching character patterns |
| Supports natural language mode | Does not provide natural language search |
| Supports Boolean search operators | Uses `%` and `_` wildcards |
| Can calculate relevance scores | Does not calculate full-text relevance scores |
| Uses `MATCH() AGAINST()` | Uses `LIKE` |

### Example Using LIKE

```sql
SELECT *
FROM articles
WHERE content LIKE '%Java%';
```

### Example Using FULLTEXT

```sql
SELECT *
FROM articles
WHERE MATCH(content)
AGAINST('Java' IN NATURAL LANGUAGE MODE);
```

Both can find text containing `Java`, but their search behaviour and indexing mechanisms are different.

## 18. FULLTEXT Index on Multiple Columns

A single full-text index can cover multiple text columns.

### Example

```sql
ALTER TABLE articles
ADD FULLTEXT INDEX idx_title_content(title, content);
```

Search both columns:

```sql
SELECT
    article_id,
    title
FROM articles
WHERE MATCH(title, content)
AGAINST('Java' IN NATURAL LANGUAGE MODE);
```

**Important:** The `MATCH()` column list must match a suitable full-text index definition.

## 19. Viewing FULLTEXT Indexes

### SHOW INDEX

The `SHOW INDEX` statement displays index information for a table.

```sql
SHOW INDEX FROM articles;
```

The output includes index names, indexed columns, index types, and other index details.

A full-text index is identified by its `FULLTEXT` index type.

## 20. Dropping a FULLTEXT Index

### Definition

A full-text index can be removed when it is no longer required.

### Syntax

```sql
DROP INDEX index_name
ON table_name;
```

### Example

```sql
DROP INDEX idx_article_content
ON articles;
```

This removes the specified full-text index. It does not delete the table or its data.

## 21. Important FULLTEXT Search Rules

1. A `FULLTEXT` index is required for columns used in a full-text search.
2. InnoDB and MyISAM support full-text indexes.
3. Full-text indexes can be created on supported `CHAR`, `VARCHAR`, and `TEXT` columns.
4. A multi-column `MATCH()` must correspond to a suitable multi-column full-text index.
5. Natural language mode is the default search mode.
6. Boolean mode supports search operators such as `+`, `-`, `*`, and parentheses.
7. Query expansion mode searches for related content using terms from initial results.
8. Common stopwords may not be indexed.
9. Minimum and maximum token lengths can affect which words are indexed.
10. Full-text search behaviour depends on the storage engine, parser, collation, and configuration.
11. Full-text indexes are maintained as table data changes.
12. Relevance scores depend on the indexed content and search terms.
13. Full-text search is different from ordinary `LIKE` pattern matching.

## 22. Important Interview Questions

**1. What is full-text search in MySQL?**

Full-text search is a feature used to search words and phrases inside text columns efficiently.

**2. What is a FULLTEXT index?**

It is a special index designed for searching text data.

**3. Which storage engines support FULLTEXT indexes?**

InnoDB and MyISAM support full-text indexes.

**4. What are MATCH() and AGAINST()?**

`MATCH()` specifies the indexed columns to search, and `AGAINST()` specifies the search expression and mode.

**5. What are the three full-text search modes?**

- Natural Language Mode.
- Boolean Mode.
- Query Expansion Mode.

**6. What is natural language mode?**

It searches using MySQL's natural language full-text search behaviour and is the default search mode.

**7. What is Boolean mode?**

It allows users to control searches using operators such as `+`, `-`, `*`, and parentheses.

**8. What does the plus (+) operator mean in Boolean mode?**

It indicates that a search term must be present.

**9. What does the minus (-) operator mean in Boolean mode?**

It excludes records containing the specified term.

**10. What is query expansion mode?**

It expands a search using relevant terms found in the initial matching records.

**11. What is a relevance score?**

It is a calculated value that indicates how closely a record matches a full-text search.

**12. What is the difference between LIKE and FULLTEXT search?**

`LIKE` performs character pattern matching, whereas full-text search uses indexed text-search rules and can calculate relevance.

**13. Can a full-text index cover multiple columns?**

Yes. A full-text index can cover multiple supported text columns.

**14. What are stopwords?**

Stopwords are common words that may be excluded from full-text indexing and searching.

**15. Can we remove a FULLTEXT index?**

Yes. Use `DROP INDEX index_name ON table_name`.

## 23. Practical Applications

| Application | Full-Text Search Use |
|---|---|
| E-commerce | Search product descriptions |
| News websites | Search articles and headlines |
| Blogs | Search posts and content |
| Learning platforms | Search course descriptions |
| Document systems | Search document text |
| Customer support | Search support messages |

## 24. Summary

| Feature | MySQL Syntax |
|---|---|
| Create a full-text index | `CREATE FULLTEXT INDEX` |
| Search text | `MATCH() AGAINST()` |
| Natural language mode | `IN NATURAL LANGUAGE MODE` |
| Boolean mode | `IN BOOLEAN MODE` |
| Query expansion mode | `WITH QUERY EXPANSION` |
| Display index information | `SHOW INDEX` |
| Remove a full-text index | `DROP INDEX` |

**Reference:** MySQL 8.4 Reference Manual – Full-Text Search Functions.
