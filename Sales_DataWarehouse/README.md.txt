# Sales Data Warehouse and Analytics Dashboard

## Project Overview

This project demonstrates the complete process of building a Data Warehouse and creating analytical dashboards using PostgreSQL and Power BI.

The project starts with an OLTP database that stores transactional data, transforms that data into a Star Schema Data Warehouse, performs OLAP analysis, and finally visualizes business insights using Power BI.

---

## Architecture

```
OLTP Database
      ↓
ETL Process
      ↓
Data Warehouse (Star Schema)
      ↓
OLAP Queries
      ↓
Power BI Dashboard
```

---

## Technologies Used

- PostgreSQL
- pgAdmin4
- SQL
- Power BI
- Star Schema
- OLTP
- OLAP
- ETL

---

# Phase 1: OLTP Database

The transactional database consists of four normalized tables.

### Customers

Stores customer information.

| Column |
|----------|
| CustomerID |
| CustomerName |
| City |

---

### Products

Stores product information.

| Column |
|----------|
| ProductID |
| ProductName |
| Category |
| Price |

---

### Orders

Stores order information.

| Column |
|----------|
| OrderID |
| CustomerID |
| OrderDate |

---

### OrderDetails

Stores product quantities for each order.

| Column |
|----------|
| OrderDetailID |
| OrderID |
| ProductID |
| Quantity |

---

## Mock Data

Generated approximately:

- 1000 Customers
- 100 Products
- 5000 Orders
- 10000 Order Details

using PostgreSQL functions such as:

- generate_series()
- random()
- floor()

---

# Phase 2: Data Warehouse

A separate schema called:

```sql
warehouse
```

was created to store analytical tables.

---

## Dimension Tables

### DimCustomer

Contains customer information.

| Column |
|---------|
| CustomerKey |
| CustomerName |
| City |

---

### DimProduct

Contains product information.

| Column |
|---------|
| ProductKey |
| ProductName |
| Category |

---

### DimDate

Contains date information.

| Column |
|---------|
| DateKey |
| Month |
| Year |

---

## Fact Table

### FactSales

Stores measurable business metrics.

| Column |
|---------|
| DateKey |
| CustomerKey |
| ProductKey |
| QuantitySold |
| SalesAmount |

---

# Star Schema

```
             DimCustomer
                  |
                  |
DimDate ----- FactSales ----- DimProduct
```

---

# ETL Process

Data was extracted from the OLTP tables and loaded into the Data Warehouse.

### Extract

Data from:

- Customers
- Products
- Orders
- OrderDetails

### Transform

Business metrics such as:

```sql
SalesAmount = Quantity × Price
```

were calculated.

### Load

Data was inserted into:

- DimCustomer
- DimProduct
- DimDate
- FactSales

---

# OLAP Analysis

The following analytical queries were performed:

### Total Revenue

```sql
SELECT SUM(SalesAmount)
FROM warehouse.FactSales;
```

---

### Revenue by Month

- Monthly sales trends

---

### Revenue by Category

- Category-wise revenue analysis

---

### Top Products

- Best-selling products

---

### Top Customers

- Highest spending customers

---

### Revenue by City

- Sales performance by city

---

# Power BI Dashboard

The warehouse data was connected to Power BI and interactive visualizations were created.

## Dashboard Components

### KPI Card

- Total Revenue

### Pie Chart

- Revenue by Category

### Line Chart

- Revenue by Month

### Bar Chart

- Revenue by City

### Top Products

- Highest revenue-generating products

### Top Customers

- Customers with maximum spending

### Slicer

- City filter for interactive analysis

---

# Folder Structure

```
Sales-Data-Warehouse-Project
│
├── OLTP
│   ├── create_tables.sql
│   └── insert_data.sql
│
├── Warehouse
│   ├── create_schema.sql
│   ├── dimension_tables.sql
│   ├── fact_table.sql
│   └── load_data.sql
│
├── Queries
│   └── olap_queries.sql
│
├── Dashboard
│   └── sales_dashboard.pbix
│
└── README.md
```

---

# Concepts Covered

- OLTP
- OLAP
- ETL
- Data Warehouse
- Star Schema
- Fact Tables
- Dimension Tables
- PostgreSQL
- SQL Joins
- Aggregate Functions
- Power BI
- Business Intelligence

---

# Key Learnings

This project helped in understanding:

- The difference between OLTP and OLAP systems.
- How Data Warehouses are designed.
- Star Schema architecture.
- ETL workflows.
- Analytical SQL queries.
- Building dashboards in Power BI.
- End-to-end Business Intelligence pipelines.

---

# Future Improvements

- Add more dimensions.
- Implement Snowflake Schema.
- Build advanced DAX measures.
- Create time-series analysis.
- Integrate Python for data generation.
- Automate ETL pipelines using Apache Airflow.

---

# Author

Shahmeer Abdullah
