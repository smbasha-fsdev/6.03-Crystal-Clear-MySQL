# Creating Recurring Events in MySQL

## 1. Introduction

A recurring event is a MySQL event that executes repeatedly according to a specified time interval.

Unlike a one-time event, which executes only once, a recurring event executes according to its schedule until it is disabled, dropped, or reaches its configured ending condition.

Recurring events are useful for:

- Performing daily database operations.
- Executing weekly maintenance tasks.
- Running monthly database activities.
- Updating information at regular intervals.
- Performing periodic cleanup operations.

MySQL uses the `EVERY` clause to define recurring event schedules.

## 2. Basic Syntax

```sql
CREATE EVENT event_name
ON SCHEDULE EVERY interval
DO
    SQL_statement;
```

### Explanation

| Component | Meaning |
|---|---|
| CREATE EVENT | Creates an event |
| event_name | Name assigned to the event |
| ON SCHEDULE | Defines the event schedule |
| EVERY | Specifies recurring execution |
| interval | Defines the repetition interval |
| DO | Introduces the event body |
| SQL_statement | Operation executed each time the event runs |

## 3. Understanding INTERVAL

The `INTERVAL` keyword specifies the amount of time between recurring executions.

MySQL supports several interval units.

| Unit | Meaning |
|---|---|
| SECOND | Seconds |
| MINUTE | Minutes |
| HOUR | Hours |
| DAY | Days |
| WEEK | Weeks |
| MONTH | Months |
| QUARTER | Three months |
| YEAR | Years |

An interval can also combine units where the applicable interval syntax permits it.

## 4. Creating an Event That Executes Every Minute

```sql
CREATE EVENT ev_every_minute
ON SCHEDULE EVERY 1 MINUTE
DO
    SELECT 'Recurring event executed' AS message;
```

### Explanation

- `ev_every_minute` is the event name.
- `EVERY 1 MINUTE` specifies that the event is scheduled to execute every minute.
- The SELECT statement is the event body.

**Important:** The SELECT statement does not return an interactive result set to a connected client. Use an appropriate database operation when an event must store its results.

## 5. Creating an Event That Executes Every Hour

```sql
CREATE EVENT ev_every_hour
ON SCHEDULE EVERY 1 HOUR
DO
    SELECT 'Hourly event executed' AS message;
```

This event is scheduled to execute at one-hour intervals.

## 6. Creating an Event That Executes Every Day

```sql
CREATE EVENT ev_every_day
ON SCHEDULE EVERY 1 DAY
DO
    SELECT 'Daily event executed' AS message;
```

This event is scheduled to execute every day.

## 7. Creating an Event That Executes Every Week

```sql
CREATE EVENT ev_every_week
ON SCHEDULE EVERY 1 WEEK
DO
    SELECT 'Weekly event executed' AS message;
```

This event is scheduled to execute every week.

## 8. Creating an Event That Executes Every Month

```sql
CREATE EVENT ev_every_month
ON SCHEDULE EVERY 1 MONTH
DO
    SELECT 'Monthly event executed' AS message;
```

This event is scheduled to execute every month.

**Important:** Calendar-based intervals such as MONTH and YEAR do not always correspond to a fixed number of seconds. Their execution follows calendar interval rules.

## 9. Using STARTS

The `STARTS` clause specifies when a recurring event schedule begins.

### Syntax

```sql
CREATE EVENT event_name
ON SCHEDULE
    EVERY interval
    STARTS timestamp
DO
    SQL_statement;
```

### Example

```sql
CREATE EVENT ev_daily_start_time
ON SCHEDULE
    EVERY 1 DAY
    STARTS '2027-01-01 09:00:00'
DO
    SELECT 'Daily scheduled task' AS message;
```

### Explanation

- `EVERY 1 DAY` specifies daily recurrence.
- `STARTS` specifies the beginning of the schedule.
- The first execution is scheduled according to the specified start time.

STARTS can also be expressed using a date-time expression.

## 10. Using ENDS

The `ENDS` clause specifies when a recurring event schedule stops.

### Syntax

```sql
CREATE EVENT event_name
ON SCHEDULE
    EVERY interval
    STARTS timestamp
    ENDS timestamp
DO
    SQL_statement;
```

### Example

```sql
CREATE EVENT ev_limited_daily
ON SCHEDULE
    EVERY 1 DAY
    STARTS '2027-01-01 09:00:00'
    ENDS '2027-01-10 09:00:00'
DO
    SELECT 'Scheduled task' AS message;
```

### Explanation

- `EVERY 1 DAY` defines daily recurrence.
- `STARTS` defines the schedule's starting time.
- `ENDS` defines the schedule's ending boundary.

After the schedule reaches its ending time, the event no longer has future executions.

By default, an event is dropped after completion unless `ON COMPLETION PRESERVE` is specified.

## 11. Using STARTS and ENDS with INTERVAL Expressions

MySQL allows date-time expressions to define the schedule.

Example:

```sql
CREATE EVENT ev_future_daily
ON SCHEDULE
    EVERY 1 DAY
    STARTS CURRENT_TIMESTAMP + INTERVAL 1 DAY
    ENDS CURRENT_TIMESTAMP + INTERVAL 10 DAY
DO
    SELECT 'Future scheduled task' AS message;
```

This defines a daily schedule beginning one day after the current timestamp and ending ten days after the current timestamp.

The expressions are evaluated when the event is created or altered.

## 12. Using ON COMPLETION PRESERVE

A recurring event can be configured to remain in the database after its schedule completes.

### Syntax

```sql
CREATE EVENT event_name
ON SCHEDULE
    EVERY interval
    STARTS timestamp
    ENDS timestamp
ON COMPLETION PRESERVE
DO
    SQL_statement;
```

`ON COMPLETION PRESERVE` retains the event definition after its schedule completes.

It does not cause the event to execute beyond its ENDS time.

## 13. Creating an Event with a Compound Body

An event can contain multiple SQL statements.

Use `BEGIN ... END` to define a compound statement.

### Syntax

```sql
DELIMITER //

CREATE EVENT event_name
ON SCHEDULE EVERY 1 DAY
DO
BEGIN
    SQL_statement_1;
    SQL_statement_2;
    SQL_statement_3;
END//

DELIMITER ;
```

### Explanation

- `BEGIN` starts the compound event body.
- Multiple SQL statements can be included.
- Each statement ends with a semicolon.
- `END` closes the compound body.
- `DELIMITER` changes the client statement delimiter so that the complete CREATE EVENT statement can be submitted.

`DELIMITER` is a client-side command, not a SQL statement executed by the MySQL server.

## 14. Important Rules

1. Use `EVERY` to create a recurring event.
2. Use `INTERVAL` to specify the repetition period.
3. Use `STARTS` to define when the recurring schedule begins.
4. Use `ENDS` to define when the recurring schedule stops.
5. A recurring event requires the Event Scheduler to be enabled for execution.
6. The event can contain one statement or a compound statement.
7. `ON COMPLETION PRESERVE` retains the event definition after schedule completion.
8. Preserving an event does not make it execute beyond its schedule.
9. Calendar intervals such as MONTH and YEAR follow calendar rules.
10. Events execute in the background and do not return interactive result sets to clients.

## 15. Common Mistakes

### Mistake 1: Using AT for Recurring Execution

`AT` is used for one-time events.

Use `EVERY` for recurring events.

### Mistake 2: Assuming a Recurring Event Starts Immediately

A recurring event can have a future STARTS time.

Check the schedule before expecting execution.

### Mistake 3: Confusing STARTS and ENDS

- STARTS defines when the schedule begins.
- ENDS defines when the schedule stops.

### Mistake 4: Assuming EVERY 1 MONTH Means Exactly 30 Days

MONTH is a calendar interval, not a fixed 30-day duration.

### Mistake 5: Forgetting the Event Scheduler

A correctly created recurring event will not execute while the Event Scheduler is OFF.

### Mistake 6: Assuming ON COMPLETION PRESERVE Extends the Schedule

It retains the completed event definition. It does not extend the schedule or create additional executions.

## 16. Interview Questions and Answers

**Q1. How do we create a recurring event in MySQL?**

Use `CREATE EVENT` with `ON SCHEDULE EVERY`.

**Q2. Which clause specifies the recurring interval?**

`EVERY`.

**Q3. What is the purpose of STARTS?**

It specifies when the recurring event schedule begins.

**Q4. What is the purpose of ENDS?**

It specifies when the recurring event schedule stops.

**Q5. Can a recurring event execute every day?**

Yes. Use `EVERY 1 DAY`.

**Q6. Can a recurring event contain multiple SQL statements?**

Yes. Use a compound statement with `BEGIN ... END`.

**Q7. Does EVERY 1 MONTH always mean 30 days?**

No. MONTH follows calendar interval rules.

**Q8. What happens after a recurring event reaches its ENDS time?**

It has no further scheduled executions. Its definition is dropped by default after completion unless `ON COMPLETION PRESERVE` is specified.

**Q9. Does ON COMPLETION PRESERVE make an event execute forever?**

No. It retains the event definition after completion but does not extend its schedule.

**Q10. What is required for recurring events to execute?**

The MySQL Event Scheduler must be enabled, and the event must be enabled and due according to its schedule.

## 17. Summary

- Recurring events execute repeatedly according to a defined schedule.
- Use `EVERY` to specify the interval.
- Use `STARTS` to define the beginning of the schedule.
- Use `ENDS` to define the ending boundary.
- Use `ON COMPLETION PRESERVE` to retain the event definition after completion.
- Compound event bodies can contain multiple SQL statements.
- Calendar intervals follow calendar rules.
- The Event Scheduler must be enabled for execution.
