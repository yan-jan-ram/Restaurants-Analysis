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

#### Primary fact table:
```
Orders
```

#### Connected dimension tables:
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

#### Structure

![Model View](Screenshots/Model-View.png)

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
```

### Total Sales

```DAX
Total Sales =
SUM(orders[total_order])
```

### Sales per Order

```DAX
Sales per Order =
DIVIDE(
    [Total Sales],
    [Total Orders]
)
```

### Commission

```DAX
Total Commission =
SUM(orders[commission])
```

### Order Concentration (Top Restaurants)

```DAX
Order Concentration =
DIVIDE(
    [Top 3 Orders],
    [Total Orders]
)
```

## Key Dashboards / Screenshots

### 1. Overview Dashboard

![Dashboard](Screenshots/Overview-Dashboard.png)

#### Shows platform-level KPIs:

Total Orders

Total Sales

Commission

Sales per Order

Meal Volume

Orders across cities

### 2. Restaurant & Menu Insights

![Dashboard](Screenshots/Restaurant-and-Menu-Insights.png)

#### Highlights:

Menu depth

Price spread

Most ordered meal types

Popular serve types

Best-selling meals

### 3. Member Behavioural Analysis

![Dashboard](Screenshots/Member-Behavioral-Analysis.png)

#### Key analysis:

Retention and churn

Average spend per member

High-value customer identification

Budget vs spending patterns

### 4. Order Behaviour & Growth

![Dashboard](Screenshots/Order-Behavior-and-Growth-Analysis.png)

#### Focus areas:

Orders by weekday

Orders by hour of day

Meal count distribution

Weekend vs weekday behaviour

Restaurant growth comparison

### 5. Financial & Operational Metrics

![Dashboard](Screenshots/Financial-and-Operational-Metrics.png)

#### Insights:

Profit analysis

Revenue concentration

Top restaurants by revenue

Commission by city

Most profitable meals

## Project Structure
```
Restaurants-Analysis
│
├── README.md
│
├── data
│   ├── raw
│   │   ├── cities.csv
│   │   ├── meals.csv
│   │   ├── meal_types.csv
│   │   ├── members.csv
│   │   ├── restaurants.csv
│   │   ├── restaurant_types.csv
│   │   ├── serve_types.csv
│   │   └── orders.csv
│   │
│   └── processed
│       └── monthly_member_totals.csv
│
├── powerbi
│   └── Restaurants-Analysis.pbix
│
├── sql
│   ├── order_analysis.sql
│   ├── members_analysis.sql
│   ├── restaurant_and_meal_analysis.sql
│   ├── meal_and_menu_insights_analysis.sql
│   ├── member_behaviour_and_retention_analysis.sql
│   ├── orders_trends_and_patterns_analysis.sql
│   ├── financial_and_performance_analysis.sql
│   ├── financial_and_operational_metrics_analysis.sql
│   └── valid_months_view.sql
│
├── screenshots
│   ├── Overview-Dashboard.png
│   ├── Restaurant-and-Menu-Insights.png
│   ├── Member-Behavioral-Analysis.png
│   ├── Order-Behavior-and-Growth-Analysis.png
│   ├── Financial-and-Operational-Metrics.png
│   └── Model-View.png
│
└── docs
    └── project_notes.md
```

## Future Improvements

#### Possible extensions:

Add cohort retention analysis.

Add forecasting for order demand.

Implement customer segmentation (RFM).

Build drill-through reports for restaurants.

---

#### Author
Janakiram Yandapalli

#### LinkedIn
www.linkedin.com/in/janaki-ram-yandapalli

#### GitHub
https://github.com/yan-jan-ram
