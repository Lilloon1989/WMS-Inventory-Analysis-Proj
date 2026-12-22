
## Project Architecture

```mermaid
flowchart TD
    A["IBM DB2 for i<br/>PUB400 Database"]
    B["SQL Analysis<br/>Inventory Queries"]
    C["Cycle Count Management<br/>Task Assignment and Verification"]
    D["Power BI<br/>Inventory Dashboard"]
    E["Warehouse Management<br/>Operational Decisions"]

    A --> B
    B --> C
    B --> D
    C --> E
    D --> E
```
