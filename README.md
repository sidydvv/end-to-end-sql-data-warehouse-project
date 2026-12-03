# 🏛️ END-TO-END SQL DATA WAREHOUSE PROJECT

## 📌 Project Overview

This project demonstrates the development of an end-to-end SQL Data Warehouse using SQL Server and Medallion Architecture (Bronze, Silver, and Gold layers).

The main objective is to integrate data from CRM and ERP source systems, transform raw data into clean and structured datasets, and create business-ready data for analytical reporting.

## 🎯 Project Objectives

- Build a centralized SQL Data Warehouse.
- Integrate data from multiple CRM and ERP CSV files.
- Implement ETL processes using SQL Stored Procedures.
- Clean and standardize data to improve data quality.
- Develop a Star Schema data model.
- Prepare business-ready datasets for reporting and analysis.

## 🏗️ Data Architecture

The project follows Medallion Architecture with three layers:

### 🥉 Bronze Layer – Raw Data
- Load raw CSV data from CRM and ERP systems.
- Store source data in SQL Server tables.
- Use batch processing and full-load techniques.
- Preserve the original data without transformations.

### 🥈 Silver Layer – Cleaned Data
- Perform data cleansing and standardization.
- Handle inconsistent and invalid data.
- Apply data normalization.
- Create derived columns and enrich datasets.
- Load cleaned data using SQL Stored Procedures.

### 🥇 Gold Layer – Business-Ready Data
- Integrate data from different sources.
- Apply business logic and aggregations.
- Develop a Star Schema data model.
- Create SQL Views for analytical reporting.

## 🛠️ Technologies Used

- MySQL
- ETL (Extract, Transform, Load)
- Medallion Architecture
- Star Schema
- Data Cleaning and Transformation

## 📂 Project Workflow

1. Collect raw data from CRM and ERP CSV files.
2. Load raw data into the Bronze Layer.
3. Clean and transform data in the Silver Layer.
4. Integrate and aggregate data in the Gold Layer.
5. Create business-ready SQL Views.
6. Use the final datasets for BI reporting and ad-hoc SQL queries.

   ![Modern Data Warehouse Flow](doc/Modern%20Data%20Warehouse%20Flow.png)

## 📊 Project Architecture Diagram

![Data Warehouse High-Level Architecture](doc/Data%20Warehouse%20High-Level%20Architecture.png)

## 📈 Expected Outcomes

- Centralized and structured data storage.
- Improved data quality and consistency.
- Organized analytical data using Star Schema.
- Business-ready datasets for reporting.
- Better understanding of SQL-based data warehousing and ETL processes.

## 👨‍💻 Author

**Siddharth**

GitHub: https://github.com/sidydvv

## ⭐ Acknowledgement

This project was developed as a hands-on learning project using SQL data warehousing concepts and the accompanying learning resources.
