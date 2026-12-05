# 🚦 Road Safety Analytics – UK 2024
### Collision Severity, Vehicle Involvement & Casualty Outcomes

## 📌 Project Overview

Road Safety Analytics is an end-to-end data analytics project based on the UK Department for Transport's 2024 Road Safety Open Dataset.

The project focuses on analysing road collisions, vehicle involvement and casualty outcomes to identify patterns and trends related to collision severity, road conditions, weather conditions, vehicle types, driver age groups and casualties.

The objective is to transform raw road safety data into meaningful insights through data cleaning, data transformation, Excel analysis, SQL querying and interactive Power BI visualisation.

## 🎯 Project Objectives

- Analyse road collision patterns across different months and days.
- Understand the distribution of collisions by severity.
- Compare collision patterns in urban and rural areas.
- Examine weather and road surface conditions associated with collisions.
- Identify vehicle types involved in road collisions.
- Analyse driver age groups and vehicle involvement.
- Understand casualty age groups and casualty severity.
- Analyse different road-user groups.
- Develop an interactive Power BI dashboard.
- Generate meaningful insights from real-world datasets.

## 📂 Dataset Information

**Data Source:** UK Department for Transport – Road Safety Open Data  
**Dataset Year:** 2024

Official Dataset: [UK Road Safety Open Data](https://www.gov.uk/government/statistical-data-sets/road-safety-open-data)

Three datasets were used:

| Dataset | Records | Original Columns |
|---|---:|---:|
| Collisions | 100,927 | 44 |
| Vehicles | 183,514 | 32 |
| Casualties | 128,272 | 24 |
| **Total** | **412,713** | **100** |

The datasets were connected using the common identifier `collision_index`.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data analysis, Pivot Tables and Pivot Charts |
| Power Query | Data profiling, cleaning and transformation |
| Python | Data processing and integration within the Power BI workflow |
| MySQL | Database creation and data storage |
| SQL | Data querying and business analysis |
| Power BI | Interactive dashboard development |
| DAX | KPI calculations and analytical measures |

## 🧹 Data Cleaning & Preparation

Data cleaning and transformation were performed using Power Query.

Key activities included:

- Examining dataset structure and data quality.
- Checking missing, invalid and duplicate records.
- Replacing selected `-1` values with `Unknown` according to the project's cleaning rules.
- Changing column data types where required.
- Removing `local_authority_district` from the Collision dataset because all 100,927 records contained `-1`.
- Retaining `local_authority_ons_district` for geographical analysis.
- Validating dataset identifiers and relationships.
- Performing data quality checks after cleaning.

### Dataset Validation

| Dataset | Records | Columns After Cleaning |
|---|---:|---:|
| Collisions | 100,927 | 43 |
| Vehicles | 183,514 | 32 |
| Casualties | 128,272 | 24 |
| **Total** | **412,713** | **99** |

## 📊 Excel Analysis

Microsoft Excel was used for additional analysis and data quality assessment.

Activities included:

- Pivot Tables and Pivot Charts.
- Data quality analysis.
- Identification of Unknown values across datasets.
- Calculation of Unknown records and percentages.
- Analysis of collision, vehicle and casualty information.

## 🗄️ MySQL & SQL Analysis

The three datasets were loaded into a MySQL database named:

`road_safety_analytics`

SQL queries were developed to answer 10 business questions.

### 📋 Business Questions

**1. Monthly Collision Analysis**

How do road collisions vary month by month in 2024?

**2. Day-wise Collision Analysis**

Which days of the week experience the highest number of road collisions?

**3. Collision Severity Analysis**

What is the distribution of collisions by severity (Fatal, Serious and Slight)?

**4. Urban and Rural Analysis**

How do road collisions differ between urban and rural areas?

**5. Weather and Road Surface Analysis**

Which weather and road surface conditions are associated with the highest number of collisions?

**6. Vehicle Type Analysis**

Which types of vehicles are involved in the highest number of collisions?

**7. Driver Age Group Analysis**

Which driver age groups have the highest vehicle involvement in collisions?

**8. Casualty Age Group Analysis**

Which age groups account for the highest number of casualties?

**9. Casualty Severity Analysis**

What is the distribution of casualties by severity (Fatal, Serious and Slight)?

**10. Road User Analysis**

Which road-user groups (Drivers, Passengers and Pedestrians) account for the highest number of casualties?

## 📈 Power BI Dashboard

An interactive, single-page Power BI dashboard was developed to present the major findings.

### Dashboard Features

- 4 KPI cards.
- 8 visualisations.
- 3 interactive slicers.
- 21 DAX measures.
- Collision severity analysis.
- Monthly collision trends.
- Weather and road conditions.
- Vehicle type analysis.
- Driver and casualty age group analysis.
- Interactive filtering and exploration.

### Dashboard Preview

![Road Safety Analytics Dashboard Preview](04_PowerBI/Road_Safety_Analytics_Dashboard_Preview.png)

**Power BI Dashboard File:**

[View Power BI Dashboard](04_PowerBI/Road_Safety_Analytics_Dashboard.pbix)

## 🔍 Key Findings

| Analysis | Result |
|---|---|
| Total Collisions | 100,927 |
| Total Vehicles | 183,514 |
| Total Casualties | 128,272 |
| Fatal Collisions | 1,502 |
| Serious Collisions | 23,567 |
| Slight Collisions | 75,858 |
| Highest Collision Month | October – 9,069 |
| Lowest Collision Month | February – 7,537 |
| Highest Collision Day | Friday – 16,444 |
| Lowest Collision Day | Sunday – 11,388 |
| Urban Collisions | 67,304 |
| Rural Collisions | 33,620 |
| Most Common Vehicle Type | Car |
| Highest Driver Age Group | 26–35 |
| Highest Casualty Age Group | 26–35 |

*These findings describe the analysed dataset. Associations between road conditions and collisions do not establish causation.*

## 📁 Project Structure

```text
road-safety-analytics-uk-2024/
│
├── README.md
│
├── 01_Project_Report/
│   └── Documentation.pdf
│
├── 02_Excel_Data_Cleaning/
│
├── 03_Excel_Analysis/
│
├── 04_PowerBI/
│   ├── Road_Safety_Analytics_Dashboard.pbix
│   └── Road_Safety_Analytics_Dashboard_Preview.png
│
└── 05_MySQL_SQL/
    └── Road_Safety_MySQL.sql
```

## 📥 Project Files

### 1. Project Report

[📄 View Project Report (PDF)](01_Project_Report/Documentation.pdf)

### 2. Cleaned Excel Datasets

Contains three cleaned datasets:

- Collisions
- Vehicles
- Casualties

[📥 Download Cleaned Datasets (Excel)](https://drive.google.com/uc?export=download&id=1_15GxJBZVKQ1mCfJH1xp8EqaNl9GNbW9)

### 3. Excel Analysis Workbook

Contains:

- Collision, Vehicles and Casualties datasets.
- Data Quality Analysis.
- Pivot Tables.
- Pivot Charts.

[📥 Download Excel Analysis Workbook](https://drive.google.com/uc?export=download&id=1U2vqKhyDxheeFvnEE7QerrCCdQZ0qire)

### 4. Power BI Dashboard

[📊 View Power BI Dashboard](04_PowerBI/Road_Safety_Analytics_Dashboard.pbix)

### 5. MySQL SQL Queries

[💻 View MySQL SQL Analysis](05_MySQL_SQL/Road_Safety_MySQL.sql)

## 📌 Conclusion

This project provided practical experience in working with multiple real-world datasets, performing data cleaning and transformation, analysing data using SQL, creating Excel-based analysis, developing DAX measures and building an interactive Power BI dashboard.

It demonstrates how data analytics tools can be used to explore road safety patterns, identify trends and communicate meaningful insights from large datasets.

---

**Project Domain:** Data Analytics | Road Safety Analytics  
**Dataset:** UK Department for Transport – 2024  
**Author:** Sai Ganesh Gaddam
