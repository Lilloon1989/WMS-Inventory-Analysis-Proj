
-- =====================================================
-- PROJECT: WMS INVENTORY ANALYSIS
-- FILE: 01_Inventory_Review.sql
-- DATABASE: IBM DB2 FOR i
-- PURPOSE: Basic warehouse inventory review
-- =====================================================


-- 1. DISPLAY ALL INVENTORY RECORDS
-- Shows item identification, descriptions,
-- physical quantities, and system quantities.

SELECT
    ITEM_ID,
    ITEM_NAME,
    PHYSICAL_QTY,
    SYSTEM_QTY
FROM LILLOON891.INVENTORY;


-- 2. IDENTIFY INVENTORY SHORTAGES
-- Finds items where physical quantity is
-- less than the quantity recorded in the WMS.

SELECT
    ITEM_ID,
    ITEM_NAME,
    SYSTEM_QTY,
    PHYSICAL_QTY
FROM LILLOON891.INVENTORY
WHERE PHYSICAL_QTY < SYSTEM_QTY;


-- 3. IDENTIFY INVENTORY OVERAGES
-- Finds items where physical quantity is
-- greater than the quantity recorded in the WMS.

SELECT
    ITEM_ID,
    ITEM_NAME,
    SYSTEM_QTY,
    PHYSICAL_QTY
FROM LILLOON891.INVENTORY
WHERE PHYSICAL_QTY > SYSTEM_QTY;
