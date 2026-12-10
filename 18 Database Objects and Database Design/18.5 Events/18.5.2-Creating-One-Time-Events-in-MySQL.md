# Creating One-Time Events in MySQL

## 1. Introduction

A one-time event is a MySQL scheduled event that executes once at a specified date and time.

After its scheduled execution, the event is automatically dropped by default.

One-time events are useful when a database operation must happen only once in the future.

Examples include:

- Executing a scheduled database task.
- Performing a one-time data update.
- Generating a report at a specified time.
- Running a planned maintenance operation.

One-time events use the `AT` clause in the `CREATE EVENT` statement.

## 2. Basic Syntax

```sql
CREATE EVENT event_name
ON SCHEDULE AT timestamp
DO
    SQL_statement;
```

### Explanation

| Component | Meaning |
|---|---|
| CREATE EVENT | Creates a new event |
| event_name | Name assigned to the event |
| ON SCHEDULE AT | Specifies one-time scheduling |
| timestamp | Date and time when the event should execute |
| DO | Introduces the event body |
| SQL_statement | Operation executed when the event runs |

The timestamp can be a constant or an expression that evaluates to a valid date and time.

## 3. Creating a Simple One-Time Event

The following example creates an event scheduled for a future date.

```sql
CREATE EVENT ev_one_time_example
ON SCHEDULE AT '2027-01-01 10:00:00'
DO
    SELECT 'One-time event executed' AS message;
```

### Explanation

- `ev_one_time_example` is the event name.
- `ON SCHEDULE AT` defines a one-time execution.
- The timestamp specifies the scheduled execution date and time.
- The SELECT statement is the event body.

**Important:** A SELECT statement inside an event is not returned as an interactive result set to a client. Use an appropriate database operation, such as INSERT into a logging table, when persistent results are required.

## 4. Using CURRENT_TIMESTAMP

A one-time event can also be scheduled using a time expression.

For example:

```sql
CREATE EVENT ev_after_one_hour
ON SCHEDULE AT CURRENT_TIMESTAMP + INTERVAL 1 HOUR
DO
    SELECT 'Scheduled task executed' AS message;
```

### Explanation

- `CURRENT_TIMESTAMP` returns the current date and time.
- `INTERVAL 1 HOUR` adds one hour.
- The event is scheduled for the resulting date and time.

This is useful when an event must execute after a specified delay.

## 5. Using STARTS in Event Scheduling

For recurring events, `STARTS` defines when the schedule begins.

For a one-time event, use `AT` to define its execution time.

Do not confuse:

- `AT`: one-time execution.
- `STARTS`: starting time of a recurring schedule.

## 6. Preserving a One-Time Event After Execution

By default, a one-time event is dropped after it executes.

To retain the event definition after execution, use:

```sql
CREATE EVENT ev_preserve_one_time
ON SCHEDULE AT '2027-01-01 10:00:00'
ON COMPLETION PRESERVE
DO
    SELECT 'One-time event executed' AS message;
```

### Understanding ON COMPLETION

MySQL supports two completion behaviors:

| Option | Meaning |
|---|---|
| ON COMPLETION NOT PRESERVE | Event is dropped after completion; this is the default |
| ON COMPLETION PRESERVE | Event remains in the database after completion |

Preserving the event does not make it execute repeatedly. It remains as a completed event definition.

## 7. Enabling or Disabling a One-Time Event

An event can be created in an enabled or disabled state.

### Creating an Enabled Event

Events are enabled by default unless another status is specified.

```sql
CREATE EVENT ev_enabled_example
ON SCHEDULE AT '2027-01-01 10:00:00'
ENABLE
DO
    SELECT 'Enabled event' AS message;
```

### Creating a Disabled Event

```sql
CREATE EVENT ev_disabled_example
ON SCHEDULE AT '2027-01-01 10:00:00'
DISABLE
DO
    SELECT 'Disabled event' AS message;
```

A disabled event does not execute while it remains disabled.

It can be enabled later using ALTER EVENT.

## 8. Understanding Event Execution Time

MySQL uses the event schedule and server time settings when determining when an event becomes due.

The `time_zone` associated with an event is important when interpreting its scheduled date and time.

MySQL stores the event's time-zone information when the event is created.

Therefore, consider the server and session time-zone configuration when creating events.

## 9. What Happens If the Scheduled Time Has Already Passed?

If an event is created with a scheduled time in the past, MySQL treats the event as overdue.

When the Event Scheduler is enabled, the event can execute as soon as the scheduler processes it.

If the event is disabled, it will not execute until it is enabled and the scheduler processes it.

Avoid scheduling events with unintended past timestamps.

## 10. Viewing a One-Time Event

Use:

```sql
SHOW EVENTS;
```

This displays events in the selected database.

To display the creation statement of a particular event:

```sql
SHOW CREATE EVENT ev_one_time_example;
```

These statements are useful for checking the event definition and schedule.

## 11. Important Rules

1. One-time events use the `AT` clause.
2. A one-time event executes once at its scheduled time.
3. The Event Scheduler must be enabled for execution.
4. A one-time event is dropped after completion by default.
5. `ON COMPLETION PRESERVE` retains the completed event definition.
6. Preserving an event does not make it recurring.
7. Events can be created using ENABLE or DISABLE.
8. A disabled event does not execute.
9. Time-zone settings affect interpretation of the scheduled time.
10. A SELECT statement inside an event does not behave like an interactive query returning rows to a client.

## 12. Common Mistakes

### Mistake 1: Using EVERY Instead of AT

`EVERY` creates a recurring schedule.

For a one-time event, use `AT`.

### Mistake 2: Assuming ON COMPLETION PRESERVE Makes an Event Repeat

It only retains the event definition after execution.

### Mistake 3: Forgetting the Event Scheduler

Creating an event does not guarantee execution. The Event Scheduler must be enabled.

### Mistake 4: Assuming SELECT Results Are Returned to the Client

An event runs in the background. Its SELECT statements do not produce an interactive result set for a connected client.

### Mistake 5: Ignoring Time Zones

A timestamp may be interpreted differently depending on the time-zone context. Check the relevant time-zone settings before scheduling important tasks.

## 13. Interview Questions and Answers

**Q1. How do we create a one-time event in MySQL?**

Use `CREATE EVENT` with the `ON SCHEDULE AT` clause.

**Q2. Which clause is used for one-time event scheduling?**

`AT`.

**Q3. What happens to a one-time event after execution by default?**

It is automatically dropped.

**Q4. How can we retain a one-time event after execution?**

Use `ON COMPLETION PRESERVE`.

**Q5. Does ON COMPLETION PRESERVE make an event recurring?**

No. It only retains the completed event definition.

**Q6. Can we create a disabled event?**

Yes. Use the `DISABLE` keyword.

**Q7. How can we inspect an event definition?**

Use `SHOW CREATE EVENT event_name`.

**Q8. Can an event be scheduled relative to the current time?**

Yes. Use an expression such as `CURRENT_TIMESTAMP + INTERVAL 1 HOUR`.

**Q9. Does a disabled event execute?**

No. It must be enabled before it can execute.

**Q10. Does a SELECT statement inside an event return rows to the user?**

No. An event executes in the background and does not return an interactive result set to a client.

## 14. Summary

- One-time events execute once at a specified date and time.
- Use `ON SCHEDULE AT` to create them.
- By default, a completed one-time event is dropped.
- Use `ON COMPLETION PRESERVE` to retain its definition.
- ENABLE and DISABLE control whether an event is eligible for execution.
- The Event Scheduler must be enabled.
- Consider time-zone settings when scheduling important tasks.
