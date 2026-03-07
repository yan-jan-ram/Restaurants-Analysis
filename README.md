![Status](https://img.shields.io/badge/Status-Complete-brightgreen)
![Built with](https://img.shields.io/badge/Built%20with-Power%20BI-yellow)
![ETL](https://img.shields.io/badge/ETL-Excel-blue)
![Measures](https://img.shields.io/badge/Measures-DAX-purple)
![Dataset](https://img.shields.io/badge/Dataset-Restaurants-orange)

# Restaurant Orders Analysis — Customer, Restaurant & Operational Insights

Repository: https://github.com/yan-jan-ram/Restaurants-Analysis

**Short summary:**  
Power BI project analysing restaurant ordering patterns, customer behaviour, restaurant performance and financial metrics using a relational data model.  
Excel was used for initial cleaning and transformations, while Power BI handled modeling, DAX calculations, and dashboards.

CSV datasets are not included for security and licensing reasons.

---

## Business Objective

Help restaurant platforms and operations teams understand:

- Customer ordering behaviour and retention.
- Restaurant performance and growth trends.
- Menu and meal preferences across cities.
- Order patterns across time (hour, weekday).
- Financial performance including revenue, commission and profit.

The analysis supports operational decision-making such as:

- Optimising peak-hour operations.
- Identifying high-value customers.
- Tracking restaurant performance and growth.
- Monitoring revenue concentration risk.

---

## Tech Stack

| Component | Usage |
|----------|------|
| Power BI Desktop | Data model, dashboards, DAX measures |
| Microsoft Excel | Initial ETL and data preparation |
| DAX | Measures, KPIs and time analysis |
| GitHub | Documentation and project hosting |

---

## Data Model

The Power BI model uses a **star-schema-like structure**.

Primary fact table:
```
Orders
