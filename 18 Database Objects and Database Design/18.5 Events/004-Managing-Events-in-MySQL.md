# Managing Events in MySQL

## 1. Introduction

After creating events in MySQL, we may need to view their definitions, check their status, modify their schedules, enable or disable their execution, or remove them.

MySQL provides several statements and metadata sources for managing events.

The important operations are:

1. Viewing existing events.
2. Viewing the complete definition of an event.
3. Checking event information through `INFORMATION_SCHEMA`.
4. Modifying an existing event using `ALTER EVENT`.
5. Enabling and disabling events.
6. Deleting events using `DROP EVENT`.

This document explains these operations step by step.

## 2. Viewing Existing Events Using SHOW EVENTS

The `SHOW EVENTS` statement displays events created in a database.

### Syntax

```sql
SHOW EVENTS;
```

This displays events belonging to the currently selected database.

### Viewing Events from a Specific Database

```sql
SHOW EVENTS FROM database_name;
```

Here, replace `database_name` with the actual database name.

### Example

```sql
SHOW EVENTS FROM company_db;
```

This displays the events created in the `company_db` database.

### Filtering Events Using LIKE

We can filter event names using the `LIKE` clause.

```sql
SHOW EVENTS FROM company_db
LIKE 'event_name';
```

For example:

```sql
SHOW EVENTS FROM company_db
LIKE 'daily%';
```

This displays events whose names begin with `daily`.

### Understanding the Output

The `SHOW EVENTS` statement can display information such as:

| Column | Description |
|---|---|
| Db | Database containing the event |
| Name | Event name |
| Definer | Account that created the event |
| Time zone | Time zone associated with the event |
| Type | Whether the event is one-time or recurring |
| Execute at | Scheduled execution time for a one-time event |
| Interval value | Numeric interval for a recurring event |
| Interval field | Unit of the recurring interval |
| Starts | Starting time of a recurring event |
| Ends | Ending time, if specified |
| Status | Whether the event is enabled, disabled, or in another status |
| Originator | Server identifier associated with the event |
| character_set_client | Client character set used when the event was created |
| collation_connection | Connection collation used when the event was created |
| Database Collation | Database collation associated with the event |

Some columns contain `NULL` when they do not apply to the particular event type.

## 3. Viewing the Complete Event Definition Using SHOW CREATE EVENT

`SHOW EVENTS` provides event information, but it does not display the complete SQL definition of the event.

To view the statement used to create an event, use `SHOW CREATE EVENT`.

### Syntax

```sql
SHOW CREATE EVENT event_name;
```

### Example

```sql
SHOW CREATE EVENT daily_report_event;
```

This displays the event's creation statement, including its schedule, event body, and other definition details.

The output includes information such as:

- Event name.
- SQL mode.
- Event creation statement.
- Character set and collation information.

### Why Is SHOW CREATE EVENT Useful?

Suppose an event already exists, but we do not remember its schedule or SQL statements.

Instead of guessing its definition, we can execute:

```sql
SHOW CREATE EVENT daily_report_event;
```

This helps us understand the existing event before modifying it.

## 4. Viewing Event Information Using INFORMATION_SCHEMA.EVENTS

MySQL provides the `INFORMATION_SCHEMA.EVENTS` table to retrieve event metadata.

`INFORMATION_SCHEMA` contains metadata about database objects.

The `EVENTS` table stores information about events available to the current user.

### Basic Syntax

```sql
SELECT *
FROM INFORMATION_SCHEMA.EVENTS;
```

This retrieves event metadata visible to the current account.

### Viewing Events from a Particular Database

```sql
SELECT *
FROM INFORMATION_SCHEMA.EVENTS
WHERE EVENT_SCHEMA = 'company_db';
```

Here:

- `EVENT_SCHEMA` identifies the database.
- `EVENT_NAME` identifies the event.

### Viewing Selected Event Information

Instead of retrieving every column, we can select only the information we need.

```sql
SELECT
    EVENT_SCHEMA,
    EVENT_NAME,
    DEFINER,
    EVENT_TYPE,
    EXECUTE_AT,
    INTERVAL_VALUE,
    INTERVAL_FIELD,
    STARTS,
    ENDS,
    STATUS
FROM INFORMATION_SCHEMA.EVENTS
WHERE EVENT_SCHEMA = 'company_db';
```

### Understanding Important Columns

| Column | Description |
|---|---|
| EVENT_SCHEMA | Database containing the event |
| EVENT_NAME | Name of the event |
| DEFINER | Account associated with the event definition |
| TIME_ZONE | Event time zone |
| EVENT_TYPE | ONE TIME or RECURRING |
| EXECUTE_AT | Scheduled execution time for a one-time event |
| INTERVAL_VALUE | Recurring interval value |
| INTERVAL_FIELD | Recurring interval unit |
| STARTS | Recurring event start time |
| ENDS | Recurring event end time |
| STATUS | Event status |
| EVENT_DEFINITION | SQL statement executed by the event |

Additional columns provide information about completion behavior, creation, modification, and other event properties.

### Checking Whether an Event Is Enabled

```sql
SELECT
    EVENT_NAME,
    STATUS
FROM INFORMATION_SCHEMA.EVENTS
WHERE EVENT_SCHEMA = 'company_db';
```

The `STATUS` column helps identify whether an event is enabled or disabled.

Common status values include:

- `ENABLED`
- `DISABLED`
- `SLAVESIDE_DISABLED`

The exact status depends on the event configuration and server environment.

## 5. Modifying an Existing Event Using ALTER EVENT

The `ALTER EVENT` statement modifies an existing event.

We can use it to change the schedule, event definition, completion behavior, comment, or enabled/disabled status.

### General Syntax

```sql
ALTER EVENT event_name
[ON SCHEDULE schedule]
[ON COMPLETION [NOT] PRESERVE]
[RENAME TO new_event_name]
[ENABLE | DISABLE]
[COMMENT 'comment'];
```

The square brackets indicate optional clauses.

The clauses used depend on the modification required.

### Important Point

`ALTER EVENT` modifies an existing event.

It does not create a new event.

### 5.1 Changing the Event Schedule

An existing event's schedule can be changed using `ON SCHEDULE`.

Example:

```sql
ALTER EVENT daily_report_event
ON SCHEDULE EVERY 2 DAY;
```

This changes the event to a recurring schedule with an interval of two days.

The event body remains unchanged because we have modified only its schedule.

### 5.2 Changing a One-Time Event Schedule

```sql
ALTER EVENT report_event
ON SCHEDULE AT '2027-01-15 10:00:00';
```

This changes the scheduled execution time of the existing event.

The event must exist before this statement can be executed.

### 5.3 Changing the Event Definition

We can modify the SQL statement executed by an event using `DO`.

Example:

```sql
ALTER EVENT daily_report_event
DO
    SELECT CURRENT_TIMESTAMP;
```

This replaces the existing event body with the new statement.

The example is for demonstrating the `DO` clause. A production event would normally contain an appropriate scheduled task.

### 5.4 Changing the Completion Behavior

We can modify the event's completion behavior using `ON COMPLETION`.

Example:

```sql
ALTER EVENT report_event
ON COMPLETION PRESERVE;
```

This specifies that the event should be preserved after its scheduled execution.

Alternatively:

```sql
ALTER EVENT report_event
ON COMPLETION NOT PRESERVE;
```

This specifies that the event should be dropped after its scheduled execution.

This option is particularly relevant to one-time events.

## 6. Enabling an Event

An event can exist in the database without being scheduled for execution.

To enable a disabled event, use `ALTER EVENT ... ENABLE`.

### Syntax

```sql
ALTER EVENT event_name
ENABLE;
```

### Example

```sql
ALTER EVENT daily_report_event
ENABLE;
```

This enables the existing event.

If the event scheduler is running and the event is otherwise eligible for execution, MySQL can execute it according to its schedule.

**Important:** Enabling an event does not guarantee immediate execution. Its schedule and the global event scheduler must allow it to run.

## 7. Disabling an Event

To stop an event from being scheduled for execution, use `ALTER EVENT ... DISABLE`.

### Syntax

```sql
ALTER EVENT event_name
DISABLE;
```

### Example

```sql
ALTER EVENT daily_report_event
DISABLE;
```

This disables the event.

The event definition remains stored in the database, but the event scheduler will not execute it while it is disabled.

### Difference Between Disabling and Dropping

| DISABLE | DROP |
|---|---|
| Stops scheduled execution | Removes the event |
| Keeps the event definition | Deletes the event definition |
| Can be enabled again | Must be created again if needed |
| Uses `ALTER EVENT` | Uses `DROP EVENT` |

Disabling is useful when we temporarily want to stop an event without deleting it.

## 8. Renaming an Event

MySQL supports renaming an existing event through `ALTER EVENT ... RENAME TO`.

### Syntax

```sql
ALTER EVENT old_event_name
RENAME TO new_event_name;
```

### Example

```sql
ALTER EVENT daily_report_event
RENAME TO daily_summary_event;
```

This changes the event name from `daily_report_event` to `daily_summary_event`.

The event remains in the same database.

Renaming an event does not mean that its schedule or event body is automatically changed.

## 9. Deleting an Event Using DROP EVENT

When an event is no longer required, we can remove it using `DROP EVENT`.

### Syntax

```sql
DROP EVENT event_name;
```

### Example

```sql
DROP EVENT daily_report_event;
```

This permanently removes the specified event.

After dropping an event, MySQL no longer has its event definition.

If we need it again, we must create it again using `CREATE EVENT`.

### Using IF EXISTS

If we try to drop an event that does not exist, MySQL normally returns an error.

To avoid this error, use `IF EXISTS`.

```sql
DROP EVENT IF EXISTS daily_report_event;
```

This removes the event if it exists.

If the event does not exist, MySQL produces a warning instead of an error.

## 10. Checking the Global Event Scheduler

Creating and enabling an event does not automatically mean that it will execute.

The MySQL Event Scheduler must be running.

### Checking the Scheduler Status

```sql
SHOW VARIABLES LIKE 'event_scheduler';
```

Possible values include:

| Value | Meaning |
|---|---|
| ON | Event Scheduler is running |
| OFF | Event Scheduler is stopped |
| DISABLED | Event Scheduler is disabled at server startup and cannot be enabled through the normal runtime setting |

### Enabling the Event Scheduler

When the server configuration permits it and the account has the required administrative privileges:

```sql
SET GLOBAL event_scheduler = ON;
```

This enables the global Event Scheduler.

### Disabling the Event Scheduler

```sql
SET GLOBAL event_scheduler = OFF;
```

This stops the Event Scheduler from executing scheduled events.

**Important:** Disabling the global Event Scheduler affects event execution on the server, not just one event.

It does not delete the event definitions.

Changing the global scheduler setting requires appropriate administrative privileges. The setting's availability also depends on how the MySQL server was started and configured.

## 11. Important Points About Event Management

1. `SHOW EVENTS` displays information about existing events.
2. `SHOW CREATE EVENT` displays the complete event creation definition.
3. `INFORMATION_SCHEMA.EVENTS` provides event metadata.
4. `ALTER EVENT` modifies an existing event.
5. `ENABLE` allows an event to be considered for scheduled execution.
6. `DISABLE` prevents an event from being scheduled for execution.
7. `RENAME TO` changes the event name.
8. `DROP EVENT` permanently removes an event.
9. `IF EXISTS` prevents an error when the event being dropped does not exist.
10. The global Event Scheduler must be running for scheduled events to execute.
11. A disabled event is not deleted.
12. Disabling the global Event Scheduler does not delete existing events.
13. Event execution depends on the event's schedule, status, scheduler state, and execution environment.

## 12. Event Privileges

MySQL uses privileges to control who can create, modify, and delete events.

The `EVENT` privilege controls event operations within a database.

A user generally needs the appropriate `EVENT` privilege on the relevant schema to create, alter, or drop events.

For example, an administrator can grant the privilege using:

```sql
GRANT EVENT
ON company_db.*
TO 'app_user'@'localhost';
```

Here:

- `EVENT` is the privilege.
- `company_db.*` specifies the database scope.
- `'app_user'@'localhost'` identifies the MySQL account.

The account must already exist.

To remove the privilege:

```sql
REVOKE EVENT
ON company_db.*
FROM 'app_user'@'localhost';
```

Event execution also depends on the privileges of the event's definer account. Creating or modifying an event does not automatically grant the definer every privilege required by the event body.

## 13. Common Mistakes

### Mistake 1: Confusing SHOW EVENTS with SHOW CREATE EVENT

`SHOW EVENTS` provides event information.

`SHOW CREATE EVENT` provides the complete event definition.

### Mistake 2: Assuming DISABLE Deletes an Event

Incorrect:

```sql
ALTER EVENT daily_report_event
DISABLE;
```

This does not delete the event.

It only disables scheduled execution.

To delete the event:

```sql
DROP EVENT daily_report_event;
```

### Mistake 3: Assuming ENABLE Guarantees Immediate Execution

Incorrect assumption:

If an event is enabled, it must execute immediately.

Correct understanding:

The event executes according to its schedule when the global Event Scheduler is running and the event is eligible for execution.

### Mistake 4: Forgetting the Global Event Scheduler

An event may be correctly created and enabled but still not execute if the global Event Scheduler is not running.

Always check:

```sql
SHOW VARIABLES LIKE 'event_scheduler';
```

### Mistake 5: Dropping an Event When Only Temporary Disabling Is Required

If an event may be needed later, use:

```sql
ALTER EVENT daily_report_event
DISABLE;
```

Do not drop it unnecessarily.

## 14. Interview Questions and Answers

### Q1. How do you view all events in a database?

**Answer:**

```sql
SHOW EVENTS;
```

To view events from a specific database:

```sql
SHOW EVENTS FROM company_db;
```

### Q2. How do you view the complete definition of an event?

**Answer:**

```sql
SHOW CREATE EVENT event_name;
```

### Q3. Which INFORMATION_SCHEMA table stores event information?

**Answer:**

`INFORMATION_SCHEMA.EVENTS` stores metadata about events.

### Q4. Which statement is used to modify an existing event?

**Answer:**

`ALTER EVENT` is used to modify an existing event.

### Q5. How do you enable a disabled event?

**Answer:**

```sql
ALTER EVENT event_name
ENABLE;
```

### Q6. How do you disable an event?

**Answer:**

```sql
ALTER EVENT event_name
DISABLE;
```

### Q7. Does disabling an event delete it?

**Answer:**

No. Disabling an event only prevents its scheduled execution. Its definition remains in the database.

### Q8. How do you delete an event?

**Answer:**

```sql
DROP EVENT event_name;
```

### Q9. What is the purpose of IF EXISTS in DROP EVENT?

**Answer:**

It prevents an error when the specified event does not exist. MySQL produces a warning instead.

### Q10. How do you check whether the Event Scheduler is running?

**Answer:**

```sql
SHOW VARIABLES LIKE 'event_scheduler';
```

### Q11. Can an event execute when the global Event Scheduler is OFF?

**Answer:**

No. The global Event Scheduler must be running for scheduled events to execute.

### Q12. What is the difference between ALTER EVENT and DROP EVENT?

**Answer:**

- `ALTER EVENT` modifies an existing event.
- `DROP EVENT` permanently removes an existing event.

### Q13. Can we rename an existing event?

**Answer:**

Yes. We can use `ALTER EVENT` with the `RENAME TO` clause.

```sql
ALTER EVENT old_event_name
RENAME TO new_event_name;
```

### Q14. Which privilege is required for event management?

**Answer:**

The `EVENT` privilege is used to control event operations within a database. Additional privileges may be needed for statements executed inside the event or for global scheduler administration.

## 15. Summary

MySQL provides different statements for managing scheduled events.

| Operation | Statement |
|---|---|
| View events | `SHOW EVENTS` |
| View complete event definition | `SHOW CREATE EVENT` |
| View event metadata | `INFORMATION_SCHEMA.EVENTS` |
| Modify an event | `ALTER EVENT` |
| Enable an event | `ALTER EVENT ... ENABLE` |
| Disable an event | `ALTER EVENT ... DISABLE` |
| Rename an event | `ALTER EVENT ... RENAME TO` |
| Delete an event | `DROP EVENT` |
| Delete only if it exists | `DROP EVENT IF EXISTS` |
| Check scheduler status | `SHOW VARIABLES LIKE 'event_scheduler'` |

**Final Understanding:**

Event management allows database administrators and developers to inspect, control, modify, and remove scheduled tasks.

Understanding these operations is important for maintaining scheduled database activities safely and efficiently.
