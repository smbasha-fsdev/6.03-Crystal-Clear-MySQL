# Multiple Triggers and Trigger Execution Order in MySQL

## 1. Introduction

A MySQL table can have multiple triggers associated with it.

For example, the EMP table can have multiple BEFORE INSERT triggers, provided each trigger has a unique name within the schema.

Multiple triggers are useful when different operations must be performed automatically for the same table event.

Instead of placing every operation inside one large trigger, developers can organize trigger logic into separate triggers.

However, when multiple triggers have the same timing and event, their execution order must be understood.

## 2. Can a Table Have Multiple Triggers?

Yes. MySQL allows multiple triggers for the same combination of:

- Table
- Trigger timing
- Trigger event

For example, the EMP table can have:

- Two or more BEFORE INSERT triggers.
- Multiple AFTER INSERT triggers.
- Multiple BEFORE UPDATE triggers.
- Multiple AFTER UPDATE triggers.

Each trigger must have a unique name within its database schema.

A table can therefore have several triggers for different purposes.

## 3. Understanding Trigger Execution Order

Suppose a table has two BEFORE INSERT triggers:

1. `trg_emp_check_salary`
2. `trg_emp_check_name`

Both triggers are associated with the same table and event.

MySQL must determine which trigger executes first.

When multiple triggers have the same timing and event, MySQL uses their defined execution order.

By default, triggers for the same timing and event execute in the order in which they were created.

MySQL also supports explicitly specifying the relative order using:

- `FOLLOWS`
- `PRECEDES`

## 4. Using FOLLOWS

`FOLLOWS` specifies that a newly created trigger must execute after an existing trigger for the same table, timing, and event.

### General Syntax

```sql
CREATE TRIGGER new_trigger_name
BEFORE INSERT
ON table_name
FOR EACH ROW
FOLLOWS existing_trigger_name
BEGIN
    -- Trigger statements
END;
```

### Explanation

- `new_trigger_name` is the name of the trigger being created.
- `BEFORE INSERT` specifies its timing and event.
- `existing_trigger_name` identifies the trigger that must execute before the new trigger.
- `FOLLOWS` establishes the relative execution order.

The referenced trigger must already exist and have the same table, timing, and event.

## 5. Using PRECEDES

`PRECEDES` specifies that a newly created trigger must execute before an existing trigger for the same table, timing, and event.

### General Syntax

```sql
CREATE TRIGGER new_trigger_name
BEFORE INSERT
ON table_name
FOR EACH ROW
PRECEDES existing_trigger_name
BEGIN
    -- Trigger statements
END;
```

### Explanation

- `new_trigger_name` is the trigger being created.
- `existing_trigger_name` is the trigger that should execute after the new trigger.
- `PRECEDES` establishes that the new trigger runs before the referenced trigger.

The referenced trigger must already exist and have the same table, timing, and event.

## 6. FOLLOWS vs PRECEDES

| FOLLOWS | PRECEDES |
|---|---|
| Places the new trigger after an existing trigger | Places the new trigger before an existing trigger |
| Existing trigger executes first | New trigger executes first |
| Controls relative execution order | Controls relative execution order |

Both clauses control the relative order of triggers that share the same table, timing, and event.

They do not establish an execution order between unrelated triggers.

## 7. Understanding Execution Order with an Example

Consider two BEFORE INSERT triggers associated with EMP.

Assume the first trigger is created:

```sql
CREATE TRIGGER trg_emp_first
BEFORE INSERT
ON EMP
FOR EACH ROW
BEGIN
    -- First trigger logic
END;
```

Now create another trigger using FOLLOWS:

```sql
CREATE TRIGGER trg_emp_second
BEFORE INSERT
ON EMP
FOR EACH ROW
FOLLOWS trg_emp_first
BEGIN
    -- Second trigger logic
END;
```

The relative execution order is:

1. `trg_emp_first`
2. `trg_emp_second`

The second trigger is explicitly positioned after the first trigger.

This example illustrates trigger ordering. The comments represent the locations where actual trigger statements would be written.

## 8. Trigger Ordering and Data Changes

Execution order matters when one trigger performs an operation that affects values or data used by another trigger.

For example, consider two BEFORE INSERT triggers:

- The first trigger adjusts a permitted NEW column value.
- The second trigger validates that value.

If the validation must examine the adjusted value, the adjustment trigger should execute before the validation trigger.

This is one reason why FOLLOWS and PRECEDES are useful.

However, trigger logic should remain simple and predictable. Do not create unnecessary dependencies between multiple triggers.

## 9. Important Rules

1. MySQL supports multiple triggers for the same table, timing, and event.
2. Each trigger must have a unique name within its schema.
3. By default, triggers sharing the same timing and event execute in creation order.
4. `FOLLOWS` places a new trigger after an existing trigger.
5. `PRECEDES` places a new trigger before an existing trigger.
6. FOLLOWS and PRECEDES apply only to triggers with the same table, timing, and event.
7. A referenced trigger must already exist when the new trigger is created.
8. Trigger ordering does not change the triggering event or timing.
9. Trigger ordering should be considered when one trigger's work affects another trigger's logic.

## 10. Common Mistakes

### Mistake 1: Using FOLLOWS with an Unrelated Trigger

FOLLOWS cannot establish ordering relative to a trigger that belongs to a different table or has a different timing or event.

### Mistake 2: Referencing a Trigger That Does Not Exist

The trigger specified after FOLLOWS or PRECEDES must already exist.

### Mistake 3: Assuming All Triggers Have One Global Execution Order

Trigger ordering is defined for triggers sharing the same table, timing, and event. It does not establish a universal order across all triggers in the database.

### Mistake 4: Creating Unnecessary Trigger Dependencies

If multiple triggers depend heavily on one another, maintaining and debugging them can become difficult.

Use separate triggers only when they provide a clear organizational or functional benefit.

## 11. Interview Questions and Answers

**Q1. Can MySQL have multiple triggers on the same table?**

Yes. MySQL supports multiple triggers for the same table, including multiple triggers with the same timing and event.

**Q2. How does MySQL determine the default order of multiple triggers?**

Triggers with the same timing and event execute in the order in which they were created.

**Q3. What is FOLLOWS in MySQL triggers?**

FOLLOWS specifies that a newly created trigger executes after an existing trigger with the same table, timing, and event.

**Q4. What is PRECEDES in MySQL triggers?**

PRECEDES specifies that a newly created trigger executes before an existing trigger with the same table, timing, and event.

**Q5. Can FOLLOWS reference a trigger on another table?**

No. It must reference a trigger for the same table, timing, and event.

**Q6. Why is trigger execution order important?**

It is important when one trigger's operations affect the values or data examined by another trigger.

**Q7. Are FOLLOWS and PRECEDES mandatory?**

No. They are optional. Without them, MySQL uses the default creation order for triggers sharing the same timing and event.

## 12. Summary

- A MySQL table can have multiple triggers for the same timing and event.
- Triggers sharing the same timing and event execute in creation order by default.
- `FOLLOWS` places a new trigger after an existing trigger.
- `PRECEDES` places a new trigger before an existing trigger.
- Both clauses control relative execution order within the same table, timing, and event.
- Understanding execution order helps avoid unexpected dependencies between triggers.
