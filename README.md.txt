Retail Business Intelligence Analytics Platform
Project Overview

This project demonstrates a complete end-to-end Business Intelligence and Data Analytics workflow built on real-world e-commerce transaction data containing over 530,000 cleaned sales records.

The objective was to transform raw transactional data into actionable business insights through advanced SQL analytics, KPI development, Excel reporting, and interactive Power BI dashboards.

The project simulates the responsibilities of a Data Analyst working within a retail organization by covering the full analytics lifecycle from data acquisition to executive reporting.

Business Objectives

The project was designed to answer critical business questions:

Which countries generate the highest revenue?
What are the top-performing products?
Who are the most valuable customers?
How does revenue change over time?
Which customer segments drive the majority of sales?
What KPIs should executives monitor regularly?
Tech Stack
Database & SQL Analytics
PostgreSQL
Advanced SQL
CTEs (Common Table Expressions)
Window Functions
DENSE_RANK()
ROW_NUMBER()
CASE WHEN
HAVING
Views
Aggregations
Data Analytics
KPI Design
Revenue Analysis
Customer Segmentation
Product Performance Analysis
Time Series Analysis
Business Intelligence
Microsoft Excel
Pivot Tables
Pivot Charts
Slicers
Power Query
Data Visualization
Microsoft Power BI
Interactive Dashboards
KPI Cards
Cross-Filtering
Business Reporting
Data Preparation & Cleaning

The raw dataset contained over 541,000 transactions.

A complete data quality assessment was performed including:

Missing value detection
Customer ID validation
Product description validation
Negative quantity identification
Invalid pricing detection
Cancellation transaction analysis

Business rules were applied to create a clean analytical dataset:

Removed cancelled invoices
Removed negative quantities
Removed invalid prices
Created standardized revenue calculations

Final analytical dataset:

530,100 transactions
4,338 customers
3,921 products
38 countries
Advanced SQL Analytics

The SQL layer was developed using production-style analytical queries.

Revenue Analysis

Calculated:

Total Revenue
Monthly Revenue
Revenue Contribution %
Running Revenue Totals
Product Performance

Used:

CTEs
DENSE_RANK()

to identify:

Top-selling products
Highest revenue-generating products
Product ranking across the catalog
Customer Analytics

Built customer-level analytics including:

Total spending
Average order value
Purchase frequency
Country-level rankings

Customer segmentation was implemented using CASE WHEN logic:

VIP Customers
High-Value Customers
Standard Customers
Window Functions

Implemented:

ROW_NUMBER()
DENSE_RANK()
Running Totals

to simulate real-world enterprise reporting requirements.

Analytical View Layer

Created reusable SQL Views to serve as the data source for downstream Business Intelligence tools.

Key Business KPIs
Financial KPIs
Total Revenue
Monthly Revenue
Revenue Growth Trends
Revenue Contribution %
Customer KPIs
Top Customers
Customer Segmentation
Average Order Value
Purchase Frequency
Product KPIs
Top Products
Product Revenue Ranking
Product Demand Analysis
Excel Executive Dashboard

An interactive Excel dashboard was developed using:

Pivot Tables
Pivot Charts
Dynamic Slicers
Revenue Analysis Visualizations

Features:

Country filtering
Year filtering
Product performance tracking
Monthly trend analysis
Power BI Executive Dashboard

A modern executive dashboard was built in Power BI to support strategic decision-making.

Key components:

Executive KPI Layer
Total Revenue
Revenue by Country
Revenue Trends
Interactive Filtering
Country Slicer
Sales Year Slicer
Business Insights
Country Performance Analysis
Sales Trend Monitoring
Product Performance Tracking
Project Structure
Retail-Business-Intelligence-Analytics-Platform/
│
├── data/
│   └── retail_data_master.csv
│
├── sql/
│   └── retail_analytics.sql
│
├── excel/
│   └── retail_analytics_dashboard.xlsx
│
├── power_bi/
│   └── retail_executive_dashboard.pbix
│
├── screenshots/
│   ├── excel_dashboard.png
│   ├── powerbi_dashboard.png
│   └── sql_analysis.png
│
└── README.md
Skills Demonstrated
PostgreSQL
SQL Analytics
Data Cleaning
Business Intelligence
KPI Development
Customer Segmentation
Window Functions
Data Visualization
Excel Analytics
Power BI
Dashboard Design
Business Reporting


