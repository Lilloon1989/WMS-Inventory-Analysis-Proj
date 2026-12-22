# WMS-Inventory-Analysis-Proj
SQL-based Warehouse Management System project demonstrating DB2 inventory analysis, cycle counting, inventory variance reporting, and Power BI dashboard development.

# Warehouse Management System (WMS) – Inventory Analysis

## Project Overview

This project demonstrates the use of SQL and IBM DB2 to analyze warehouse inventory data and support warehouse management operations.

The project uses a simulated warehouse inventory database to identify inventory discrepancies, calculate stock variances, summarize inventory by aisle, and develop cycle counting capabilities.

The objective is to demonstrate practical database and analytical skills relevant to Warehouse Management Systems (WMS) and Operations Systems Analyst roles.

## Technologies Used

- IBM DB2 for i
- IBM i Access Client Solutions (ACS)
- IBM i 5250 Terminal
- SQL
- Microsoft Power BI (planned dashboard development)
- GitHub

## Database Information

**Database Schema:** `LILLOON891`

**Primary Table:** `INVENTORY`

The inventory table includes:

| Column | Description |
|---|---|
| ITEM_ID | Unique inventory item identifier |
| ITEM_NAME | Item description |
| LOCATION | Warehouse storage location |
| SYSTEM_QTY | Quantity recorded in the system |
| PHYSICAL_QTY | Physically counted quantity |

## SQL Skills Demonstrated

### 1. Inventory Analysis
- SELECT statements
- WHERE filtering
- Comparison operators
- Inventory overage identification
- Inventory shortage identification

### 2. Inventory Variance Reporting
- Calculated columns
- Column aliases
- ORDER BY
- ASC and DESC sorting
- FETCH FIRST

### 3. Aggregate Functions
- COUNT()
- SUM()
- AVG()
- MAX()

### 4. Warehouse Location Reporting
- GROUP BY
- SUBSTR()
- Inventory summaries by aisle
- Inventory summaries by location

### 5. Conditional Reporting
- CASE expressions
- WHEN and THEN
- ELSE
- Automated aisle status classification

## Inventory Analysis Results

Using the simulated inventory dataset:

| Metric | Result |
|---|---:|
| Total inventory records | 15 |
| Accurate inventory records | 6 |
| Shortage records | 6 |
| Overage records | 3 |
| Total units short | 19 |
| Total units over | 12 |
| Inventory accuracy | 40% |

**Inventory variance calculation:**

Physical Quantity - System Quantity

- Negative result = Shortage
- Positive result = Overage
- Zero = Accurate

## Cycle Count Management

A cycle count management feature is currently being developed.

Planned capabilities include:

- Creating cycle count tasks by aisle or individual location
- Assigning tasks to employees
- Tracking task status
- Recording physical inventory counts
- Calculating inventory discrepancies

## Power BI Dashboard

A Power BI dashboard is planned to visualize:

- Inventory accuracy
- Shortage and overage quantities
- Inventory discrepancies
- Aisle-level inventory variance
- Cycle count performance

## Project Goals

This project is intended to demonstrate practical skills in:

- SQL database querying
- Warehouse inventory analysis
- Data aggregation and reporting
- Inventory discrepancy investigation
- Warehouse task management concepts
- Operational reporting and data visualization

## Project Status

**Current status:** SQL inventory analysis completed; cycle count management and Power BI dashboard development in progress.

## Author

Terrance Sutton

**Professional Focus:** Warehouse Management Systems, SQL, Inventory Analysis, and Operations Systems Analysis.
