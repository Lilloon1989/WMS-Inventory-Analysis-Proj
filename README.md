# Warehouse Management System (WMS) — Inventory Analysis

A supporting technical portfolio project demonstrating **SQL, relational database concepts, operational data analysis, and reporting** through a simulated warehouse inventory scenario.

This project is part of a broader technology portfolio with a primary career direction in **cybersecurity and SOC analysis**. It is included to demonstrate transferable technical skills: working with structured data, investigating exceptions, validating records, and communicating findings.

> **Project type:** Simulated warehouse environment for learning and portfolio demonstration. This is not a production WMS or a live DHL system.

## Project at a glance

| Area | Demonstration |
|---|---|
| Database | IBM DB2 for i on PUB400 |
| SQL environment | IBM i Access Client Solutions (ACS) |
| Analysis | Inventory review, shortage/overage variance, aggregates, location and aisle reporting |
| Operations concept | Cycle-count task header and detail tables |
| Visualization | Power BI dashboard — planned/in progress |
| Repository | SQL scripts and project documentation |

## Business problem

Warehouse teams need reliable inventory records to support replenishment, picking, slotting, and operational decisions. Differences between system quantities and physical counts can create service issues and extra work.

This project uses a simulated inventory dataset to demonstrate how an analyst can query structured data, identify exceptions, quantify discrepancies, and present findings that support operational decisions.

## Key analysis results

The current sample contains 15 inventory records.

| Measure | Result |
|---|---:|
| Inventory records reviewed | 15 |
| Accurate records | 6 |
| Shortage records | 6 |
| Overage records | 3 |
| Units short | 19 |
| Units over | 12 |
| Record-level accuracy | 40% |

**Accuracy definition:** accurate records divided by total records reviewed. This is a record-count accuracy measure, not unit-level accuracy.

**Variance formula:** `PHYSICAL_QTY - SYSTEM_QTY`

- Negative variance = shortage
- Positive variance = overage
- Zero variance = accurate

## Technical skills demonstrated

- SQL filtering with `WHERE` and comparison operators
- Calculated fields and aliases
- Sorting with `ORDER BY` and limiting results with `FETCH FIRST`
- Aggregations using `COUNT`, `SUM`, and `AVG`
- Grouped reporting with `GROUP BY`
- Warehouse aisle parsing with `SUBSTR`
- Conditional classification with `CASE`
- Relational table design concepts, primary keys, and foreign keys
- Translating query results into operational findings

## Why this project is in a cybersecurity portfolio

Although this is an inventory analytics project rather than a security operations lab, it demonstrates foundational skills that are useful across IT and security work:

- Querying and interpreting structured data
- Recognizing unusual values and exceptions
- Applying consistent rules to classify records
- Understanding relational databases and data integrity
- Documenting a technical workflow clearly

It does **not** demonstrate SIEM monitoring, threat hunting, incident response, or security alert investigation. Those capabilities should be demonstrated in separate cybersecurity-focused labs and projects.

## Repository structure

```text
WMS-Inventory-Analysis-Proj/
├── SQL/
│   ├── 01_Inventory_Review.sql
│   ├── 02_Inventory_Variance.sql
│   ├── 03_Inventory_Aggregates.sql
│   ├── 04_Location_Analysis.sql
│   ├── 05_Aisle_Reporting.sql
│   └── 06_Cycle_Count_Tasks.sql
├── Documentation/
│   ├── Project_Architecture.md
│   └── SQL_Fundamentals_Lesson_01.md
└── README.md
```

## Architecture

See [Project Architecture](Documentation/Project_Architecture.md) for the workflow diagram and data-flow explanation.

## SQL learning guide

Start with [SQL Fundamentals — Lesson 01](Documentation/SQL_Fundamentals_Lesson_01.md), a beginner-friendly introduction to SELECT, WHERE, ORDER BY, and inventory variance using this project's DB2 for i table and field names.

Continue with [SQL Fundamentals — Lesson 02](Documentation/SQL_Fundamentals_Lesson_02.md) to practice AND, OR, LIKE, IN, and combining filter conditions.

## How to explore the SQL

1. Review the inventory table structure and sample data assumptions.
2. Run the scripts in numerical order in a compatible IBM DB2 for i environment.
3. Compare the output with the documented sample results.
4. Review the cycle-count table design separately; it creates task header and detail tables and assumes the referenced inventory table exists.

**Environment note:** The scripts reference schema `LILLOON891`, which was used in the PUB400 learning environment. Change the schema qualifier if running elsewhere. The cycle-count script creates tables and should only be run once unless the tables have been removed.

## Project status

- [x] Core inventory review and variance SQL
- [x] Aggregate and location reporting SQL
- [x] Aisle-level reporting
- [x] Initial cycle-count task table design
- [x] Architecture documentation
- [ ] Validate cycle-count task workflow with sample task records
- [ ] Build and document Power BI dashboard
- [ ] Add dashboard screenshots and findings

## Author

**Terrance Sutton**  
Career direction: Cybersecurity / SOC Analyst  
Supporting technical project: SQL, database fundamentals, and operational data analysis

---

*All inventory data in this repository is simulated and intended for educational and portfolio use.*
