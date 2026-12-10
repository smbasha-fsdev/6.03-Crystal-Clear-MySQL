# Introduction to Events in MySQL

## 1. What Is an Event in MySQL?

An **Event** is a database object that contains SQL statements scheduled to execute automatically at a specified time or repeatedly according to a defined schedule.

MySQL Events are similar to scheduled tasks.

Instead of manually executing SQL statements, we can create an event and let MySQL execute those statements according to the schedule.

For example, events can be used to:

- Perform scheduled database maintenance.
- Execute periodic data cleanup.
- Generate scheduled summaries.
- Update information at regular intervals.
- Perform routine database operations automatically.

An event is executed by the MySQL Event Scheduler.

## 2. Why Are Events Used?

Events are useful when database operations must happen automatically at a particular time or at regular intervals.

Consider the following requirements:

1. Execute a task once at a future date.
2. Execute a task every day.
3. Execute a task every week.
4. Execute a task every month.
5. Execute a task repeatedly until a specified end date.

These requirements can be handled using MySQL Events.

Without events, an application or an external scheduling system would generally need to initiate these operations.

With events, MySQL can execute the scheduled SQL statements internally when the Event Scheduler is enabled.

## 3. What Is the Event Scheduler?

The **Event Scheduler** is the MySQL component responsible for executing scheduled events.

Creating an event does not automatically guarantee that it will execute.

The Event Scheduler must be enabled.

MySQL provides the system variable:

```sql
event_scheduler
```

It controls whether the Event Scheduler is running.

The variable has three possible values:

| Value | Meaning |
|---|---|
| ON | Event Scheduler is enabled |
| OFF | Event Scheduler is disabled |
| DISABLED | Event Scheduler is disabled and cannot be enabled at runtime |

When the Event Scheduler is OFF, scheduled events are not executed.

When it is DISABLED, it cannot be enabled using a runtime SET statement.

## 4. Checking Event Scheduler Status

Use the following statement to check the current status:

```sql
SHOW VARIABLES LIKE 'event_scheduler';
```

This displays the current value of the Event Scheduler system variable.

Another method is:

```sql
SELECT @@GLOBAL.event_scheduler;
```

This retrieves the global Event Scheduler setting.

## 5. Enabling the Event Scheduler

If the Event Scheduler is OFF and the user has sufficient privileges, it can be enabled at runtime:

```sql
SET GLOBAL event_scheduler = ON;
```

This enables the Event Scheduler for the running MySQL server.

**Important:**

- This operation requires appropriate administrative privileges.
- The setting is global.
- A runtime change does not necessarily persist after the server restarts.
- Permanent configuration should be handled through the MySQL server configuration.

If the variable is DISABLED, it cannot be changed to ON at runtime.

## 6. Types of Events in MySQL

MySQL supports two main scheduling types.

### 6.1 One-Time Event

A one-time event executes once at a specified date and time.

For example, a database operation can be scheduled to execute once at a future time.

The scheduling clause uses:

```sql
AT timestamp
```

### 6.2 Recurring Event

A recurring event executes repeatedly according to a defined interval.

For example:

- Every day.
- Every week.
- Every month.
- Every specified number of hours.

The scheduling clause uses:

```sql
EVERY interval
```

A recurring event can also have an optional ending condition.

## 7. Basic Syntax of CREATE EVENT

The general syntax is:

```sql
CREATE EVENT event_name
ON SCHEDULE schedule
DO
    event_body;
```

The main components are:

| Component | Meaning |
|---|---|
| CREATE EVENT | Creates a scheduled event |
| event_name | Name assigned to the event |
| ON SCHEDULE | Specifies when the event executes |
| schedule | Defines one-time or recurring execution |
| DO | Introduces the SQL statement or statements |
| event_body | Contains the SQL operation to execute |

The schedule can be defined using AT or EVERY.

## 8. Basic Syntax of a One-Time Event

```sql
CREATE EVENT event_name
ON SCHEDULE AT timestamp
DO
    SQL_statement;
```

Explanation:

- `CREATE EVENT` creates an event object.
- `event_name` identifies the event.
- `ON SCHEDULE AT` defines a one-time execution schedule.
- `timestamp` specifies the scheduled date and time.
- `DO` introduces the SQL statement to execute.

A one-time event is useful when a database operation must execute once at a future date and time.

## 9. Basic Syntax of a Recurring Event

```sql
CREATE EVENT event_name
ON SCHEDULE EVERY interval
DO
    SQL_statement;
```

Explanation:

- `EVERY` specifies recurring execution.
- `interval` defines how frequently the event executes.
- The SQL statement after DO is executed according to that schedule.

The interval can use units such as:

- SECOND
- MINUTE
- HOUR
- DAY
- WEEK
- MONTH
- YEAR

## 10. Understanding Event Execution

The execution flow is:

1. A database user creates an event.
2. MySQL stores the event definition.
3. The Event Scheduler checks scheduled events.
4. When an enabled event becomes due, MySQL executes its event body.
5. For recurring events, MySQL schedules the next execution according to the defined interval, provided the event remains enabled and has not reached its ending condition.

**Important:** Events execute automatically through the Event Scheduler. They do not need to be called using CALL like stored procedures.

## 11. Difference Between Triggers and Events

Both triggers and events execute automatically, but they work differently.

| Triggers | Events |
|---|---|
| Execute when a specified table operation occurs | Execute according to a schedule |
| Associated with a table | Stored as scheduled database objects |
| Activated by INSERT, UPDATE, or DELETE | Activated by time and schedule |
| Execute for each affected row | Execute when the scheduled time arrives |
| Do not require an explicit scheduler | Require the Event Scheduler to be enabled |
| Cannot be called manually using CALL | Do not require CALL for scheduled execution |

### Example Difference

**Trigger:**

A trigger executes automatically when a new row is inserted into EMP.

**Event:**

An event executes automatically every day at its scheduled time.

Therefore, triggers are event-driven by table operations, while MySQL Events are time-driven.

## 12. Difference Between Events and Stored Procedures

| Events | Stored Procedures |
|---|---|
| Execute automatically according to a schedule | Execute when explicitly called or invoked |
| Require Event Scheduler | Do not require Event Scheduler |
| Created using CREATE EVENT | Created using CREATE PROCEDURE |
| Scheduled using ON SCHEDULE | No built-in time scheduling |
| Event body contains SQL statements | Procedure body contains SQL statements |

A stored procedure can also be called from an event, provided the procedure satisfies the restrictions applicable to event execution.

## 13. Important Rules

1. Events are database objects.
2. Events execute according to a schedule.
3. MySQL provides one-time and recurring events.
4. One-time scheduling uses AT.
5. Recurring scheduling uses EVERY.
6. Events execute through the MySQL Event Scheduler.
7. The Event Scheduler must be enabled for events to execute.
8. Creating an event does not mean it will execute immediately.
9. Events do not require an explicit CALL statement.
10. Appropriate privileges are required to create and manage events.

## 14. Common Mistakes

### Mistake 1: Creating an Event Without Checking the Event Scheduler

An event may be created successfully but will not execute while the Event Scheduler is OFF.

Always check its status.

### Mistake 2: Confusing AT and EVERY

- AT defines one-time execution.
- EVERY defines recurring execution.

### Mistake 3: Confusing Events with Triggers

Triggers execute because of table operations.

Events execute according to time-based schedules.

### Mistake 4: Assuming Events Need CALL

Events execute automatically through the Event Scheduler. They are not invoked using CALL.

### Mistake 5: Assuming SET GLOBAL Is a Permanent Configuration Change

Enabling the Event Scheduler at runtime does not necessarily preserve the setting after a server restart.

Use the server configuration when permanent enablement is required.

## 15. Interview Questions and Answers

**Q1. What is an Event in MySQL?**

An event is a database object that executes SQL statements automatically according to a scheduled time or interval.

**Q2. What is the Event Scheduler?**

It is the MySQL component responsible for executing scheduled events.

**Q3. How can we check whether the Event Scheduler is enabled?**

Use:

```sql
SHOW VARIABLES LIKE 'event_scheduler';
```

**Q4. How can we enable the Event Scheduler at runtime?**

Use:

```sql
SET GLOBAL event_scheduler = ON;
```

This requires sufficient privileges and does not necessarily make the setting permanent.

**Q5. What are the two types of events in MySQL?**

One-time events and recurring events.

**Q6. Which clause is used for one-time event scheduling?**

`AT`.

**Q7. Which clause is used for recurring event scheduling?**

`EVERY`.

**Q8. Do MySQL Events require CALL?**

No. They execute automatically through the Event Scheduler.

**Q9. What happens when the Event Scheduler is OFF?**

Scheduled events are not executed.

**Q10. What is the main difference between a trigger and an event?**

A trigger executes when a specified table operation occurs, whereas an event executes according to a time-based schedule.

## 16. Summary

- An event is a scheduled database object in MySQL.
- Events execute SQL statements automatically.
- MySQL provides one-time and recurring events.
- AT is used for one-time scheduling.
- EVERY is used for recurring scheduling.
- The Event Scheduler controls event execution.
- The Event Scheduler must be enabled for scheduled events to execute.
- Events differ from triggers because they are time-driven rather than activated by table operations.
