
-- WMS Inventory Analysis
-- File: 03_Inventory_Aggregates.sql
-- Purpose: Summarize inventory quantities and accuracy.

-- 1. Count total inventory records
SELECT COUNT(*) AS TOTAL_ITEMS
FROM LILLOON891.INVENTORY;

-- 2. Calculate total system quantity
SELECT SUM(SYSTEM_QTY) AS TOTAL_SYSTEM_QTY
FROM LILLOON891.INVENTORY;

-- 3. Calculate total physical quantity
SELECT SUM(PHYSICAL_QTY) AS TOTAL_PHYSICAL_QTY
FROM LILLOON891.INVENTORY;

-- 4. Calculate average physical quantity
SELECT AVG(PHYSICAL_QTY) AS AVG_PHYSICAL_QTY
FROM LILLOON891.INVENTORY;

-- 5. Count inventory records by aisle
SELECT
    SUBSTR(LOCATION, 1, 2) AS AISLE,
    COUNT(*) AS ITEM_COUNT
FROM LILLOON891.INVENTORY
GROUP BY SUBSTR(LOCATION, 1, 2)
ORDER BY AISLE;
