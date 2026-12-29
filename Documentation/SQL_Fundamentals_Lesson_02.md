# SQL Fundamentals — Lesson 02: Filtering with AND, OR, LIKE, and IN

**Level:** Beginner  
**Database:** IBM DB2 for i  
**Project:** WMS Inventory Analysis

## Learning objectives

By the end of this lesson, you should be able to:

- Combine conditions with `AND` and `OR`.
- Search text patterns with `LIKE`.
- Match values from a list with `IN`.
- Use parentheses to make multi-condition filters clear.

## 1. Combine conditions with AND

Use `AND` when every condition must be true.

Example: find records where the physical quantity is below the system quantity **and** the system quantity is at least 10.

```sql
SELECT
    ITEM_ID,
    ITEM_NAME,
    SYSTEM_QTY,
    PHYSICAL_QTY
FROM LILLOON891.INVENTORY
WHERE PHYSICAL_QTY < SYSTEM_QTY
  AND SYSTEM_QTY >= 10;
```

The query returns only records that meet both conditions.

## 2. Combine conditions with OR

Use `OR` when either condition can be true.

Example: find items with no physical inventory or items with a physical quantity greater than the system quantity.

```sql
SELECT
    ITEM_ID,
    ITEM_NAME,
    SYSTEM_QTY,
    PHYSICAL_QTY
FROM LILLOON891.INVENTORY
WHERE PHYSICAL_QTY = 0
   OR PHYSICAL_QTY > SYSTEM_QTY;
```

A record is returned when at least one condition is true.

## 3. Search text with LIKE

Use `LIKE` to find text that matches a pattern.

| Pattern | Meaning |
|---|---|
| `'A%'` | Starts with A |
| `'%A'` | Ends with A |
| `'%A%'` | Contains A |
| `'M_nitor'` | One character can appear where the underscore is |

Example: find product names that begin with the letter M.

```sql
SELECT
    ITEM_ID,
    ITEM_NAME
FROM LILLOON891.INVENTORY
WHERE ITEM_NAME LIKE 'M%';
```

The percent sign (`%`) represents zero or more characters. The underscore (`_`) represents one character. Pattern matching and case sensitivity can depend on the database configuration.

## 4. Match a list with IN

Use `IN` when you want to match one value from a list.

```sql
SELECT
    ITEM_ID,
    ITEM_NAME,
    SYSTEM_QTY,
    PHYSICAL_QTY
FROM LILLOON891.INVENTORY
WHERE ITEM_ID IN (1001, 1002, 1004);
```

This is a shorter alternative to writing multiple conditions joined by `OR`:

```sql
WHERE ITEM_ID = 1001
   OR ITEM_ID = 1002
   OR ITEM_ID = 1004;
```

Use the example IDs only if they exist in your current sample data.

## 5. Combine filters with parentheses

When a query mixes `AND` and `OR`, parentheses make the intended logic clear.

Example: find records that are shortages and have a system quantity of at least 10, or records with zero physical quantity.

```sql
SELECT
    ITEM_ID,
    ITEM_NAME,
    SYSTEM_QTY,
    PHYSICAL_QTY
FROM LILLOON891.INVENTORY
WHERE (PHYSICAL_QTY < SYSTEM_QTY AND SYSTEM_QTY >= 10)
   OR PHYSICAL_QTY = 0;
```

The parentheses group the shortage conditions together. This prevents ambiguity and makes the query easier for another analyst to review.

## 6. Analyst practice

Try writing these queries before checking the examples above.

1. Find items where physical quantity is below system quantity **and** physical quantity is greater than zero.
2. Find items where physical quantity is zero **or** physical quantity is greater than system quantity.
3. Find item names that begin with the letter M.
4. Find records for a list of three item IDs that you confirm exist in your dataset.
5. Find shortages with a system quantity of at least 10, or records with zero physical quantity.

## 7. Key takeaways

- `AND` requires all joined conditions to be true.
- `OR` requires at least one joined condition to be true.
- `LIKE` searches text using wildcard patterns.
- `IN` checks whether a value matches one of several listed values.
- Parentheses make combined filter logic explicit and easier to maintain.

## Environment note

These examples use the schema `LILLOON891` and table `INVENTORY` from this repository's PUB400 learning environment. Confirm item IDs against your own data before using the `IN` example. All inventory data in this project is simulated.
