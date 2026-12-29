# SQL Fundamentals — Lesson 01

**Level:** Beginner  
**Database:** IBM DB2 for i  
**Project:** WMS Inventory Analysis

## Learning objectives

By the end of this lesson, you should be able to:

- Explain what a database table, row, and column represent.
- Retrieve selected columns with `SELECT`.
- Filter records with `WHERE`.
- Sort results with `ORDER BY`.
- Calculate an inventory variance in a query.

## 1. What is SQL?

SQL (Structured Query Language) is used to communicate with relational databases. In a warehouse management environment, a database may store item IDs, product descriptions, system quantities, physical counts, orders, and locations.

A table is similar to a spreadsheet:

- **Columns** describe the fields, such as `ITEM_ID` or `SYSTEM_QTY`.
- **Rows** represent individual records.
- **A table** stores related records.

This project uses simulated inventory data in IBM DB2 for i. It is not connected to a live warehouse or employer system.

## 2. Retrieve records with SELECT

To return all columns and rows from the inventory table:

```sql
SELECT *
FROM LILLOON891.INVENTORY;
```

The asterisk (`*`) means all columns. To return only the fields you need:

```sql
SELECT
    ITEM_ID,
    ITEM_NAME,
    SYSTEM_QTY
FROM LILLOON891.INVENTORY;
```

**Analyst tip:** Selecting only relevant columns makes results easier to review.

## 3. Filter records with WHERE

To find items where the physical count is lower than the WMS quantity:

```sql
SELECT
    ITEM_ID,
    ITEM_NAME,
    SYSTEM_QTY,
    PHYSICAL_QTY
FROM LILLOON891.INVENTORY
WHERE PHYSICAL_QTY < SYSTEM_QTY;
```

Common comparison operators:

| Operator | Meaning |
|---|---|
| `=` | Equal to |
| `<>` | Not equal to |
| `>` | Greater than |
| `<` | Less than |
| `>=` | Greater than or equal to |
| `<=` | Less than or equal to |

## 4. Sort results with ORDER BY

To show the largest shortages first, calculate the shortage and sort it from highest to lowest:

```sql
SELECT
    ITEM_ID,
    ITEM_NAME,
    SYSTEM_QTY - PHYSICAL_QTY AS SHORTAGE
FROM LILLOON891.INVENTORY
WHERE PHYSICAL_QTY < SYSTEM_QTY
ORDER BY SHORTAGE DESC;
```

- `ASC` sorts from lowest to highest.
- `DESC` sorts from highest to lowest.

## 5. Calculate inventory variance

A useful warehouse calculation is:

```text
VARIANCE = PHYSICAL_QTY - SYSTEM_QTY
```

- Negative result = shortage.
- Positive result = overage.
- Zero = quantities match.

Use SQL to calculate and display only records with a discrepancy:

```sql
SELECT
    ITEM_ID,
    ITEM_NAME,
    PHYSICAL_QTY,
    SYSTEM_QTY,
    PHYSICAL_QTY - SYSTEM_QTY AS VARIANCE
FROM LILLOON891.INVENTORY
WHERE PHYSICAL_QTY - SYSTEM_QTY <> 0
ORDER BY VARIANCE ASC;
```

## 6. Practice exercises

Try writing each query before looking at the existing project scripts.

1. Display only `ITEM_ID` and `ITEM_NAME` for every inventory record.
2. Find items where `PHYSICAL_QTY` is greater than `SYSTEM_QTY`.
3. Display all discrepancies and calculate the variance.
4. Sort discrepancies so the most negative variance appears first.

**Check your work:** Compare your queries with [01_Inventory_Review.sql](../SQL/01_Inventory_Review.sql) and [02_Inventory_Variance.sql](../SQL/02_Inventory_Variance.sql).

## Key takeaways

- `SELECT` chooses the columns to return.
- `FROM` identifies the table.
- `WHERE` filters records.
- `ORDER BY` sorts the results.
- Calculated fields let analysts investigate differences without changing stored data.

## Environment note

These examples use the schema `LILLOON891` and table `INVENTORY` from this repository's PUB400 learning environment. If you use another DB2 for i schema, replace the schema qualifier with your own. All project inventory data is simulated.
