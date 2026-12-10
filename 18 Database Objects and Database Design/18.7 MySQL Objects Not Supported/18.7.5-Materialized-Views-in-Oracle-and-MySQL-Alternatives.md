# Materialized Views in Oracle and MySQL Alternatives

## 1. Introduction

A **Materialized View** is a database object that stores the result of a query physically.

It is commonly used to improve query performance when the same complex query needs to be executed repeatedly.

Oracle supports materialized views as database objects.

MySQL supports ordinary views, but it does not provide a native materialized view object with the same creation and refresh functionality as Oracle.

To understand the difference, we must first understand ordinary views and materialized views.

## 2. What Is an Ordinary View?

An ordinary view is a virtual table based on a SQL query.

It stores the query definition rather than storing a separate copy of the query result.

Example:

```sql
CREATE VIEW emp_view AS
SELECT
    EMP_ID,
    F_NAME,
    L_NAME,
    SALARY
FROM EMP;
```

To retrieve data:

```sql
SELECT *
FROM emp_view;
```

When the view is queried, the database uses its underlying query to retrieve the data.

The view does not normally maintain a separately stored result set.

## 3. What Is a Materialized View?

A materialized view stores the result of a query.

Instead of calculating the complete query result every time, the database can retrieve the previously stored result.

Conceptually:

```text
Base Tables
     |
     | Execute Query
     |
     v
Materialized View
     |
     | Stores Query Result
     |
     v
Users Retrieve Stored Result
```

For example, suppose an organization frequently needs total salary by department.

The query may involve grouping and aggregation:

```sql
SELECT
    DEPT_ID,
    COUNT(*) AS EMP_COUNT,
    SUM(SALARY) AS TOTAL_SALARY,
    AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID;
```

A materialized view can store this aggregated result.

When users query the materialized view, they can retrieve the stored summary rather than repeatedly calculating it from the base table.

## 4. Why Are Materialized Views Used?

Materialized views are useful when:

1. Queries are expensive.
2. The same aggregate calculations are executed frequently.
3. Reports need summarized data.
4. Large datasets require repeated analysis.
5. Query response time is important.
6. A slightly outdated result is acceptable for a particular workload.

For example, a business report may need total salary by department.

Calculating this result repeatedly from a large employee table can require significant work.

A materialized view can store the summary and make repeated retrieval faster.

However, performance improvements depend on query design, data volume, refresh strategy, and indexing.

## 5. Oracle Materialized Views

Oracle provides native materialized view support.

A materialized view can be created using `CREATE MATERIALIZED VIEW`.

### 5.1 Basic Syntax

```sql
CREATE MATERIALIZED VIEW view_name
AS
SELECT column1, column2
FROM table_name;
```

### 5.2 Example

```sql
CREATE MATERIALIZED VIEW dept_salary_summary
AS
SELECT
    DEPT_ID,
    COUNT(*) AS EMP_COUNT,
    SUM(SALARY) AS TOTAL_SALARY,
    AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID;
```

This creates a materialized view containing the aggregated employee salary information for each department.

The query result is stored by Oracle.

### 5.3 Retrieving Materialized View Data

```sql
SELECT *
FROM dept_salary_summary;
```

The query retrieves the stored result.

## 6. Materialized View Refresh

One important feature of Oracle materialized views is refresh management.

Because the materialized view stores query results, those results can become outdated when the underlying tables change.

A refresh updates the stored result.

Oracle supports different refresh approaches.

### 6.1 Complete Refresh

A complete refresh recomputes the materialized view using its defining query.

Conceptually:

```text
Base Tables Change
       |
       v
Complete Refresh
       |
       v
Recalculate Entire Query
       |
       v
Update Materialized View
```

Example:

```sql
BEGIN
    DBMS_MVIEW.REFRESH(
        'DEPT_SALARY_SUMMARY',
        'C'
    );
END;
/
```

Here, `'C'` specifies complete refresh.

### 6.2 Fast Refresh

Fast refresh updates a materialized view using changes recorded since the previous refresh, when the materialized view definition and required supporting structures satisfy Oracle's eligibility rules.

It can avoid recomputing the entire query result.

Fast refresh is not available for every materialized view definition.

### 6.3 Force Refresh

Force refresh attempts a fast refresh when possible and otherwise performs a complete refresh.

Example:

```sql
BEGIN
    DBMS_MVIEW.REFRESH(
        'DEPT_SALARY_SUMMARY',
        'F'
    );
END;
/
```

Here, `'F'` specifies force refresh.

The actual refresh behavior depends on the materialized view definition and Oracle's refresh requirements.

## 7. Refresh Timing in Oracle

Oracle allows materialized view refresh behavior to be configured.

Common refresh options include:

- `ON DEMAND`: Refresh is requested explicitly or through a configured refresh mechanism.
- `ON COMMIT`: Refresh is associated with commits to relevant base tables, subject to Oracle's restrictions and requirements.

Example:

```sql
CREATE MATERIALIZED VIEW dept_salary_summary
BUILD IMMEDIATE
REFRESH COMPLETE
ON DEMAND
AS
SELECT
    DEPT_ID,
    COUNT(*) AS EMP_COUNT,
    SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID;
```

Explanation:

| Clause | Meaning |
|---|---|
| `BUILD IMMEDIATE` | Builds the materialized view during creation |
| `REFRESH COMPLETE` | Uses complete refresh |
| `ON DEMAND` | Refresh is requested separately |

## 8. Materialized View Logs in Oracle

Oracle can use materialized view logs to record changes made to base tables.

These logs can support fast refresh for eligible materialized views.

Example:

```sql
CREATE MATERIALIZED VIEW LOG ON EMP
WITH ROWID, SEQUENCE
INCLUDING NEW VALUES;
```

A materialized view log is a supporting database object.

It records relevant changes that Oracle may use during fast refresh.

**Important:** Creating a materialized view log does not guarantee that every materialized view can use fast refresh. Eligibility depends on the query definition and other requirements.

## 9. Managing Oracle Materialized Views

### 9.1 Dropping a Materialized View

```sql
DROP MATERIALIZED VIEW dept_salary_summary;
```

This removes the materialized view.

### 9.2 Viewing Materialized Views

Oracle provides data dictionary views such as:

```sql
SELECT *
FROM USER_MVIEWS;
```

This displays materialized views owned by the current user.

Other useful views include:

```sql
SELECT *
FROM ALL_MVIEWS;
```

```sql
SELECT *
FROM DBA_MVIEWS;
```

The DBA-level view requires appropriate administrative privileges.

## 10. Does MySQL Support Native Materialized Views?

No.

MySQL does not provide a native materialized view object with Oracle's equivalent `CREATE MATERIALIZED VIEW` and refresh mechanisms.

For example, this Oracle statement is not supported as native MySQL syntax:

```sql
CREATE MATERIALIZED VIEW dept_salary_summary
AS
SELECT
    DEPT_ID,
    SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID;
```

MySQL supports ordinary views:

```sql
CREATE VIEW dept_salary_summary AS
SELECT
    DEPT_ID,
    SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID;
```

However, this creates an ordinary view, not a materialized view.

The query result is not stored as a separate materialized result by the view itself.

## 11. MySQL Alternative 1: Summary Tables

A common approach is to create a normal table that stores precomputed query results.

Such a table is often called a **Summary Table** or **Aggregate Table**.

### 11.1 Create a Summary Table

```sql
CREATE TABLE dept_salary_summary
(
    DEPT_ID INT,
    EMP_COUNT INT,
    TOTAL_SALARY DECIMAL(12,2),
    AVG_SALARY DECIMAL(12,2)
);
```

This creates a physical table for storing aggregated information.

### 11.2 Insert Aggregated Data

```sql
INSERT INTO dept_salary_summary
(
    DEPT_ID,
    EMP_COUNT,
    TOTAL_SALARY,
    AVG_SALARY
)
SELECT
    DEPT_ID,
    COUNT(*),
    SUM(SALARY),
    AVG(SALARY)
FROM EMP
GROUP BY DEPT_ID;
```

The query calculates the department-wise summary and inserts the result into the table.

### 11.3 Retrieve Summary Data

```sql
SELECT *
FROM dept_salary_summary;
```

This retrieves the stored summary.

Unlike an ordinary view, the summary table stores physical rows.

### 11.4 Important Difference

When the EMP table changes, the summary table does not automatically update.

It must be refreshed using an appropriate process.

This is the main responsibility when implementing a summary-table approach.

## 12. Refreshing a Summary Table

There are different ways to refresh summary data.

### 12.1 Complete Recalculation

One simple approach is to remove the existing summary rows and insert the latest aggregation.

Example:

```sql
DELETE FROM dept_salary_summary;

INSERT INTO dept_salary_summary
(
    DEPT_ID,
    EMP_COUNT,
    TOTAL_SALARY,
    AVG_SALARY
)
SELECT
    DEPT_ID,
    COUNT(*),
    SUM(SALARY),
    AVG(SALARY)
FROM EMP
GROUP BY DEPT_ID;
```

The first statement removes the old summary data.

The second statement recalculates and inserts the latest summary.

**Important:** These statements are illustrative. In a production system, the refresh process should be designed to avoid exposing an incomplete summary to concurrent readers. A transaction or staging-and-swap strategy may be appropriate, depending on the table engine and workload.

### 12.2 Incremental Updates

Instead of recalculating the entire summary, an application or controlled database process can update only the affected department totals.

For example, when an employee's salary changes, the corresponding department summary may need adjustment.

Incremental maintenance can be more efficient for large datasets, but it is more complex.

The process must correctly handle:

- INSERT operations.
- UPDATE operations.
- DELETE operations.
- Department changes.
- NULL values.
- Failed updates.
- Duplicate processing.

## 13. MySQL Alternative 2: Scheduled Refresh Using Events

MySQL provides the Event Scheduler.

It can execute scheduled SQL statements.

A scheduled event can be used to refresh a summary table periodically.

Example:

```sql
CREATE EVENT refresh_dept_salary_summary
ON SCHEDULE EVERY 1 DAY
DO
BEGIN
    DELETE FROM dept_salary_summary;

    INSERT INTO dept_salary_summary
    (
        DEPT_ID,
        EMP_COUNT,
        TOTAL_SALARY,
        AVG_SALARY
    )
    SELECT
        DEPT_ID,
        COUNT(*),
        SUM(SALARY),
        AVG(SALARY)
    FROM EMP
    GROUP BY DEPT_ID;
END;
```

This event refreshes the summary once per day.

For the event to execute:

- The Event Scheduler must be enabled.
- The event must be enabled.
- The event definer must have the required privileges.
- The database server must be running when the scheduled execution is due.

The event is not a materialized view. It is a scheduled mechanism for maintaining a normal table.

## 14. MySQL Alternative 3: Stored Procedures

A stored procedure can contain the statements required to refresh a summary table.

For example:

```sql
DELIMITER //

CREATE PROCEDURE refresh_dept_salary_summary()
BEGIN
    DELETE FROM dept_salary_summary;

    INSERT INTO dept_salary_summary
    (
        DEPT_ID,
        EMP_COUNT,
        TOTAL_SALARY,
        AVG_SALARY
    )
    SELECT
        DEPT_ID,
        COUNT(*),
        SUM(SALARY),
        AVG(SALARY)
    FROM EMP
    GROUP BY DEPT_ID;
END //

DELIMITER ;
```

The procedure can be executed whenever a refresh is required:

```sql
CALL refresh_dept_salary_summary();
```

The procedure can also be called by an application or scheduled through a MySQL event.

The stored procedure provides reusable refresh logic, but it does not automatically maintain the summary table when the base table changes.

## 15. MySQL Alternative 4: Application-Level Refresh

An application can calculate and maintain summary data.

For example, a Java application can:

1. Detect relevant data changes.
2. Calculate the required aggregates.
3. Update the summary table.
4. Handle failures.
5. Maintain consistency between source data and summary data.

This approach is useful when refresh rules are part of application business logic.

The application must carefully handle concurrent updates and failed operations.

## 16. Comparing Oracle Materialized Views with MySQL Alternatives

| Feature | Oracle Materialized View | MySQL Ordinary View | MySQL Summary Table |
|---|---|---|---|
| Stores query result separately | Yes | No | Yes |
| Stores data physically | Yes | No separate result storage | Yes |
| Native materialized view object | Yes | No | No |
| Automatic refresh options | Yes, subject to configuration | Not applicable | Must be implemented |
| Complete refresh | Supported | Not applicable | Can be implemented |
| Fast refresh | Supported for eligible definitions | Not applicable | Custom incremental logic |
| Scheduled refresh | Supported through refresh mechanisms | Not applicable | Can use events or external scheduling |

## 17. Important Differences and Limitations

### 17.1 Summary Tables Are Not Native Materialized Views

A summary table stores query results, but MySQL does not automatically understand it as a materialized view.

The developer must manage its refresh logic.

### 17.2 Data Can Become Outdated

If the base table changes but the summary table is not refreshed, the summary data becomes stale.

### 17.3 Refreshing Can Be Expensive

Complete recalculation may be costly for large tables.

### 17.4 Incremental Refresh Requires Careful Design

Incremental updates can improve efficiency, but they introduce additional logic and consistency requirements.

### 17.5 Ordinary Views Do Not Store Independent Query Results

Creating a normal MySQL view does not provide the same performance characteristics as a stored materialized result.

## 18. Oracle-to-MySQL Migration Considerations

When migrating Oracle materialized views to MySQL, follow these steps.

### Step 1: Identify Existing Materialized Views

In Oracle:

```sql
SELECT
    MVIEW_NAME,
    REFRESH_MODE,
    REFRESH_METHOD,
    BUILD_MODE
FROM USER_MVIEWS;
```

Review the existing materialized view definitions and refresh settings.

### Step 2: Understand the Query

Identify:

- Source tables.
- Joins.
- Aggregate functions.
- Grouping conditions.
- Filtering conditions.
- Refresh requirements.

### Step 3: Identify Refresh Behavior

Determine whether the Oracle materialized view uses:

- Complete refresh.
- Fast refresh.
- Force refresh.
- On-demand refresh.
- On-commit refresh.

### Step 4: Evaluate MySQL Requirements

Decide whether the application requires:

- A virtual query result.
- A physically stored summary.
- Periodic refresh.
- Near-real-time updates.
- Incremental maintenance.

### Step 5: Choose an Alternative

Possible designs include:

- Ordinary MySQL view.
- Summary table.
- Summary table with a stored procedure.
- Summary table with an event.
- Application-managed refresh.

### Step 6: Validate Results

Compare Oracle and MySQL results for:

- Row counts.
- Aggregate values.
- NULL handling.
- Data types.
- Refresh timing.
- Data consistency.

### Step 7: Test Performance

Measure query response time and refresh cost using representative data volumes.

Do not assume that a summary table will always improve performance. Its benefits depend on how frequently it is read and how expensive it is to maintain.

## 19. Common Mistakes

### Mistake 1: Confusing Views with Materialized Views

An ordinary view stores a query definition, whereas a materialized view stores the query result.

### Mistake 2: Assuming MySQL Supports CREATE MATERIALIZED VIEW

MySQL does not support Oracle's native materialized view syntax.

### Mistake 3: Assuming a Summary Table Refreshes Automatically

A summary table requires a refresh mechanism.

### Mistake 4: Assuming Every Oracle Materialized View Supports Fast Refresh

Fast refresh is available only when the materialized view satisfies the relevant Oracle requirements.

### Mistake 5: Forgetting to Handle Data Changes

INSERT, UPDATE, and DELETE operations can make stored summary results outdated.

### Mistake 6: Using an Ordinary View for Every Performance Problem

An ordinary view does not automatically cache its result. Query optimization, indexing, and data design should also be considered.

## 20. Interview Questions and Answers

### Q1. What is a materialized view?

**Answer:**

A materialized view is a database object that physically stores the result of a query.

### Q2. What is the main difference between a view and a materialized view?

**Answer:**

An ordinary view stores a query definition, whereas a materialized view stores the query result.

### Q3. Does Oracle support materialized views?

**Answer:**

Yes. Oracle provides native materialized view objects and supports different refresh methods.

### Q4. Does MySQL support native materialized views?

**Answer:**

No. MySQL does not provide a native materialized view object with Oracle-equivalent refresh functionality.

### Q5. What is a summary table?

**Answer:**

A summary table is a normal physical table used to store precomputed or aggregated data.

### Q6. How can a summary table be refreshed in MySQL?

**Answer:**

It can be refreshed using SQL statements, stored procedures, scheduled events, or application logic.

### Q7. What is a complete refresh?

**Answer:**

A complete refresh recalculates the entire query result and updates the stored materialized result.

### Q8. What is a fast refresh in Oracle?

**Answer:**

Fast refresh uses recorded changes to update an eligible materialized view without recalculating the entire result.

### Q9. Can a MySQL event refresh a summary table?

**Answer:**

Yes. A scheduled MySQL event can execute SQL statements that recalculate and update a summary table.

### Q10. Are MySQL summary tables exactly equivalent to Oracle materialized views?

**Answer:**

No. Summary tables can provide similar stored-result functionality, but their refresh logic and management must be implemented separately.

## 21. Summary

Oracle supports materialized views that physically store query results and provide refresh mechanisms.

MySQL supports ordinary views but does not provide an equivalent native materialized view object.

Common MySQL alternatives include:

1. Summary tables.
2. Scheduled refresh using events.
3. Stored procedures.
4. Application-level refresh.

**Final Understanding:**

A materialized view stores the result of a query, while an ordinary view stores the query definition. In MySQL, a summary table can be used to store precomputed results, but the refresh and consistency logic must be designed and maintained separately.
