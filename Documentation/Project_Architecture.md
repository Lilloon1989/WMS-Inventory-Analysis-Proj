# Project Architecture

This diagram shows the planned data and reporting flow for the WMS inventory analysis project.

```mermaid
flowchart TD
    A["IBM DB2 for i<br/>PUB400 simulated warehouse database"]
    B["SQL analysis<br/>Inventory review, variance, aggregates"]
    C["Cycle count task tables<br/>Task header and count details"]
    D["Power BI<br/>Dashboard and operational reporting"]
    E["Warehouse insights<br/>Discrepancy follow-up and prioritization"]

    A --> B
    A --> C
    B --> D
    B --> E
    C --> E
    D --> E
```

## Data flow

1. Inventory records are stored in the IBM DB2 for i schema `LILLOON891`.
2. SQL queries identify shortages, overages, accurate records, and location-level patterns.
3. Cycle count task tables are designed to associate count tasks with inventory items and expected quantities.
4. Power BI reporting is a planned next step for communicating inventory and count results.

> **Project note:** This is a portfolio learning project using simulated warehouse data. The diagram describes the current analytical workflow and planned reporting layer; it is not a production WMS integration.
