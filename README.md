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
```

Connected dimension tables:
```
calendar
meal_types
meals
member_cities
members
monthly_member_totals
order_details
order_details_for_meals
restaurant_cities
restaurant_types
restaurants
serve_types
```

### Structure
```
model-view
│
├── orders (fact table)
│
├── members
├── restaurants
├── meals
├── restaurant_types
├── member_cities
├── restaurant_cities
├── serve_types
└── calendar
```

This structure enables efficient filtering across dashboards.

---

## Key Insights & Findings

### 1. Customer Behaviour

- A small percentage of members contribute disproportionately to total spending.
- Members typically order **~2 meals per order**, indicating moderate order sizes.
- Budget vs spending analysis shows that many members consistently spend close to their monthly budget limits.

---

### 2. Restaurant Performance

- Restaurant revenue is concentrated among a small number of high-performing restaurants.
- Some restaurants show strong month-over-month order growth.
- Menu depth varies significantly between restaurants.

---

### 3. Order Patterns

- Orders peak during **midday hours**, aligning with lunch demand.
- Certain weekdays show consistently higher order volumes.
- Multi-meal orders contribute significantly to overall sales.

---

### 4. Financial Performance

- Commission revenue represents a consistent share of total sales.
- Some restaurants show higher income efficiency (revenue per order).
- Revenue concentration analysis highlights potential platform dependency on top restaurants.

---

## DAX Measures

### Total Orders

```DAX
Total Orders =
COUNT(orders[id])
