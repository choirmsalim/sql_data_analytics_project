# SQL Data Warehouse Project — Analytics & Reporting

A **Microsoft SQL Server (T-SQL) Data Analytics** project serving as the continuation (**Part 2: BI — Analytics & Reporting**) of the [SQL Data Warehouse Project](https://github.com/choirmsalim/sql_data_warehouse_project). Built on top of the Gold Layer **Star Schema** (`gold.dim_customers`, `gold.dim_products`, `gold.fact_sales`), this repository progresses from foundational **Exploratory Data Analysis (EDA)** through **Advanced Analytics** to reusable **SQL Reporting Views** delivering insights into customer behavior, product performance, and sales trends.

---

## Project Overview

In this project, you:
1. **Set up the analytics database:** initialize `DataWarehouseAnalytics` with the Gold Layer Star Schema tables (via CSV `BULK INSERT` or the `.bak` backup).
2. **Explore the data (EDA):** inspect metadata, dimensions, date boundaries, key metrics, distributions, and top/bottom performers.
3. **Run advanced analytics:** analyze trends over time, cumulative growth, YoY/benchmark performance, part-to-whole contributions, and data segmentation.
4. **Build reporting views:** consolidate customer and product KPIs into business-ready views (`gold.report_customers` and `gold.report_products`).

---

## Connection to the Data Warehouse Project

This repository continues directly from **Part 1 (Building the Data Warehouse — Data Engineering**) in [`sql_data_warehouse_project`](https://github.com/choirmsalim/sql_data_warehouse_project), fulfilling **Part 2 (BI: Analytics & Reporting)** of the project requirements:

* **Customer Behavior:** Segmentation (VIP, Regular, New; age groups), lifespan, recency, and spending KPIs.
* **Product Performance:** Revenue rankings, category contribution, performance benchmarking, and revenue tier segmentation.
* **Sales Trends:** Time-series changes, running totals, moving averages, and year-over-year comparisons.

---

## Data Analysis Roadmap

<img src="docs/roadmap_data_analysis%20(SQL).png" alt="SQL Data Analysis Roadmap" width="100%">

The SQL scripts follow a structured analytical progression:

* **Database Setup (`00`):** Initializes `DataWarehouseAnalytics` and the `gold` schema (`dim_customers`, `dim_products`, `fact_sales`).
* **Exploratory Data Analysis (`01`–`06`):** Profiles structure, categorical dimensions, date spans, aggregate measures, magnitude distributions, and rankings.
* **Advanced Analytics (`07`–`11`):** Applies date functions, window functions, CTEs, and `CASE` logic for trends, cumulative metrics, benchmarking, proportions, and segmentation.
* **Reporting Views (`12`–`13`):** Creates reusable Gold Layer reporting views (`gold.report_customers`, `gold.report_products`) ready for BI dashboards.

---

## Repository Structure

```text
sql_data_analytics_project/
├── datasets/                              # Gold Layer datasets (ready for analytics)
│   ├── DataWarehouseAnalytics.bak         # SQL Server database backup
│   └── csv_files/
│       ├── dim_customers.csv
│       ├── dim_products.csv
│       └── fact_sales.csv
├── docs/                                  # Visual roadmap & project documentation
│   ├── project_data_analytics (SQL).pdf
│   └── roadmap_data_analysis (SQL).png
├── scripts/                               # Sequential T-SQL analytics & reporting scripts
│   ├── 00.init_database.sql
│   ├── 01.database_explorations.sql
│   ├── 02.dimensions_exploration.sql
│   ├── 03.date_range_exploration.sql
│   ├── 04.measures_explorations.sql
│   ├── 05.magnitude_analysis.sql
│   ├── 06.ranking_analysis.sql
│   ├── 07.change_over_time_analysis.sql
│   ├── 08.cumulative_analysis.sql
│   ├── 09.performance_analysis.sql
│   ├── 10.part_to_whole_analysis.sql
│   ├── 11.data_segmentation.sql
│   ├── 12.report_customers.sql
│   └── 13.report_products.sql
├── LICENSE
└── README.md
```

---

## Documentation (`docs/`)

Supporting documentation and the visual analytics roadmap are stored in `docs/`:

| File | Type | Description |
| :--- | :--- | :--- |
| [Data Analysis Roadmap (SQL)](docs/roadmap_data_analysis%20%28SQL%29.png) | PNG Diagram | Visual roadmap outlining the progression from EDA to advanced analytics and reporting. |
| [Project Data Analytics (SQL)](docs/project_data_analytics%20%28SQL%29.pdf) | PDF | Project documentation for the SQL data analytics phase. |

---

## Analytics Scripts (`scripts/`)

All scripts are written in **T-SQL** for **Microsoft SQL Server** and numbered in recommended execution order.

> **Setup Note:** Before running `scripts/00.init_database.sql`, update the hardcoded Windows `BULK INSERT` paths (`E:\data c\Downloads\...`) to point to your local `datasets/csv_files/` folder—or restore `datasets/DataWarehouseAnalytics.bak` directly in SSMS. Running `00.init_database.sql` drops and recreates `DataWarehouseAnalytics` if it already exists.

| Script & Stage | Purpose & Key Checks | SQL Techniques Used |
| :--- | :--- | :--- |
| **`00.init_database.sql`**<br>*Setup* | Creates `DataWarehouseAnalytics` and the `gold` schema, then loads `dim_customers`, `dim_products`, and `fact_sales`. | <ul><li>`CREATE DATABASE` / `SCHEMA`</li><li>`BULK INSERT`</li></ul> |
| **`01.database_explorations.sql`**<br>*EDA* | Inspects database tables, schemas, column definitions, and metadata. | <ul><li>`INFORMATION_SCHEMA.TABLES`</li><li>`INFORMATION_SCHEMA.COLUMNS`</li></ul> |
| **`02.dimensions_exploration.sql`**<br>*EDA* | Explores unique values across key categorical dimensions (countries, categories, etc.). | <ul><li>`DISTINCT`</li><li>`ORDER BY`</li></ul> |
| **`03.date_range_exploration.sql`**<br>*EDA* | Determines temporal boundaries of sales orders and customer birthdates / ages. | <ul><li>`MIN()`, `MAX()`</li><li>`DATEDIFF()`</li></ul> |
| **`04.measures_explorations.sql`**<br>*EDA* | Calculates headline KPIs (total sales, quantity sold, average price, counts) to spot anomalies. | <ul><li>`SUM()`, `COUNT()`, `AVG()`</li></ul> |
| **`05.magnitude_analysis.sql`**<br>*EDA* | Quantifies data distributions across low- and high-cardinality dimensions. | <ul><li>`SUM()`, `COUNT()`, `AVG()`</li><li>`GROUP BY`, `ORDER BY`</li></ul> |
| **`06.ranking_analysis.sql`**<br>*EDA* | Ranks products and customers to identify top performers and laggards. | <ul><li>`RANK()`, `DENSE_RANK()`</li><li>`ROW_NUMBER()`, `TOP`</li></ul> |
| **`07.change_over_time_analysis.sql`**<br>*Advanced Analytics* | Tracks sales trends, growth, and seasonality across time periods. | <ul><li>`YEAR()`, `MONTH()`, `DATEPART()`</li><li>`DATETRUNC()`, `FORMAT()`</li></ul> |
| **`08.cumulative_analysis.sql`**<br>*Advanced Analytics* | Computes running totals and moving averages resetting annually or cumulatively. | <ul><li>`SUM() OVER()`</li><li>`AVG() OVER()`</li></ul> |
| **`09.performance_analysis.sql`**<br>*Advanced Analytics* | Benchmarks yearly product sales against average performance and prior-year sales (YoY). | <ul><li>`LAG()`</li><li>`AVG() OVER()`</li><li>`CASE`</li></ul> |
| **`10.part_to_whole_analysis.sql`**<br>*Advanced Analytics* | Measures each product category's percentage contribution to overall sales revenue. | <ul><li>CTEs</li><li>`SUM()`, `SUM() OVER()`</li></ul> |
| **`11.data_segmentation.sql`**<br>*Advanced Analytics* | Groups products into cost ranges and customers into targeted segments. | <ul><li>`CASE`</li><li>`GROUP BY`</li></ul> |
| **`12.report_customers.sql`**<br>*Reporting View* | Builds `gold.report_customers` consolidating customer attributes, segments, metrics, and KPIs. | <ul><li>`CREATE VIEW`</li><li>CTEs, `CASE`, Aggregations</li></ul> |
| **`13.report_products.sql`**<br>*Reporting View* | Builds `gold.report_products` consolidating product attributes, revenue tiers, metrics, and KPIs. | <ul><li>`CREATE VIEW`</li><li>CTEs, `CASE`, Aggregations</li></ul> |

---

## Reporting Views Summary

### 1. `gold.report_customers` (`scripts/12.report_customers.sql`)
Consolidates customer behavior and demographic KPIs into a single analytical view:
* **Customer Segments:** **VIP**, **Regular**, and **New**, plus **age groups**.
* **Aggregated Metrics:** Total orders, total sales, total quantity purchased, total products, and lifespan (in months).
* **Calculated KPIs:** Recency (months since last order), average order value (AOV), and average monthly spend.

### 2. `gold.report_products` (`scripts/13.report_products.sql`)
Consolidates product performance metrics and revenue classifications:
* **Revenue Segments:** **High-Performers**, **Mid-Range**, and **Low-Performers**.
* **Aggregated Metrics:** Total orders, total sales, total quantity sold, unique customers, and lifespan (in months).
* **Calculated KPIs:** Recency (months since last sale), average order revenue (AOR), and average monthly revenue.

---

## Tools & Technologies

- **Microsoft SQL Server (T-SQL):** Core database engine used to host `DataWarehouseAnalytics`, run EDA and advanced analytical queries (CTEs, window functions, date functions), and deploy reusable reporting views.
- **SQL Server Management Studio (SSMS):** Primary SQL client for restoring backups, executing sequential scripts, and inspecting query results.
- **Markdown:** Used for version-controlled technical documentation (`README.md`).
- **Git & GitHub:** Used for version control, commit tracking, documentation hosting, and portfolio presentation.

---

## Acknowledgement

This project is inspired by the **SQL Data Analytics Project** course by **Data With Baraa (Baraa Khatib Salkini)**, building directly on the companion [SQL Data Warehouse Project](https://github.com/choirmsalim/sql_data_warehouse_project). All SQL scripts, reporting views, and documentation in this repository were independently implemented by me (`choirmsalim`).

---

## License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.  
Copyright (c) 2026 `choirmsalim`.
