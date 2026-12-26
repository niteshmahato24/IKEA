# IKEA Gifting: Customer Analytics and RFM Segmentation
An end to end data analytics project using SQL, Python, and Power BI

# Disclaimer
__IKEA Gifting__ is a fictional company name created for this educational portfolio project. It is not affiliated with, endorsed by, or representative of the real IKEA corporation in any way. All financial figures, customer counts, and business metrics shown in this project are derived entirely from a public, anonymized transactional dataset and do not reflect any real company's actual performance. The IKEA visual branding used in the dashboard is for design and storytelling purposes only.

# Project Overview
This project simulates a real world analytics engagement for a fictional UK based gifting and home decor ecommerce brand, __IKEA Gifting__. The goal was to take raw, messy transactional data all the way through to a decision ready business intelligence dashboard, using the same workflow a data analyst would follow inside a real company: define the business problem first, clean and validate the data in SQL, build the analytical logic in Python, and deliver the insight through an interactive Power BI report.

Built as part of a public tutorial series to teach __SQL, Python, and Power BI together as one connected skillset__, rather than as three isolated topics.

# My Thinking Process
Most portfolio projects start with a dataset and work backward to a question. I reversed that. I started by writing a __Business Requirements Document__ before touching any data, forcing myself to define exactly what business decision this analysis needed to support. Every technical step after that traces back to one of the questions in that document.

I also deliberately chose a dataset that's less commonly used in existing tutorials (Online Retail II instead of the more saturated Olist dataset), and chose to genuinely clean the data rather than use a pre cleaned version, so this project includes real data quality problems: mixed date formats, invalid row types, duplicate transactions, and missing customer identifiers. Solving these is a large part of what this project actually demonstrates.

# Business Problem
The business wants to identify its most valuable customers and reduce churn among customers who are at risk of leaving. Leadership currently has no structured view of customer value, so retention efforts are reactive instead of targeted.

# Business Questions Answered
- Who are our most valuable customers, and how much revenue do they actually contribute?
- Which customers have gone quiet and are at risk of churning?
- How does customer value and retention trend across time, by month, quarter, and year?
- How does customer value and churn differ across geographic markets?
- What specific, concrete actions should the business take for each customer segment?

# Key Findings
- __Champions__ represent roughly __22%__ of the customer base but generate close to __68% of total revenue__ — a clear 80/20 concentration.
- Overall churn sits at __50.86%__ (90 day inactivity threshold), indicating retention is a significant, not marginal, business risk.
- Average customer value varies sharply by segment, from a few hundred for Lost customers to several thousand for Champions.
- Revenue shows clear seasonal spikes in Q4, consistent with a gifting focused product category.

# Data Source
__Online Retail II__, UCI Machine Learning Repository, donated by Daqing Chen. A real, anonymized transactional dataset from a UK based, non store online retailer selling all occasion gift ware, covering December 2009 to December 2011. 1,067,371 raw transaction rows across two sheets. Licensed under Creative Commons Attribution 4.0 International.

## Tools and Tech Stack

| Tool | Purpose in this project |
| --- | --- |
| SQL Server / SSMS | Data import, cleaning, deduplication, and exploratory querying on the full 1M+ row dataset |
| Python (pandas) | RFM calculation, customer scoring, segmentation logic, and churn flagging |
| Jupyter Notebook | Interactive development environment for the Python analysis |
| Power BI Desktop | Three page interactive dashboard: executive summary and RFM deep dive |
| DAX | Measures for customer counts, revenue totals, and average customer value |

# Core Concepts Demonstrated
- __RFM Analysis__ — scoring customers on Recency, Frequency, and Monetary value to quantify customer worth on a comparable scale
- __Customer Segmentation__ — translating raw RFM scores into business meaningful groups (Champions, Loyal, At Risk, New, Needs Attention, Lost)
- __Churn Definition and Flagging__ — applying a fixed inactivity threshold to identify customers at risk of lapsing
- __Data Quality Handling__ — resolving mixed date formats, invalid type conversions, and duplicate detection using SQL window functions
- __Dimensional Modeling for BI__ — structuring a single unified table so multiple report pages can share one clean source without manual relationships
- __Interactive BI Design__ — slicers, bookmark based toggles, and a multi page navigation structure inside Power BI

# Project Workflow
__Step 1 — Business Requirements Document.__ Defined scope, business questions, key definitions, and success criteria before any data work began.

__Step 2 — SQL, Data Cleaning and Exploration.__ Imported both raw sheets into SQL Server, corrected data types, resolved a mixed date format issue affecting over half the dataset, removed 32,907 exact duplicate rows, and validated row counts at every step against the published UCI total.

__Step 3 — Python, RFM Segmentation.__ Loaded the cleaned data into pandas, calculated Recency, Frequency, and Monetary value per customer, scored each customer on a 1 to 5 scale per dimension, and assigned each of the 5,881 customers to one of six segments. Added a 90 day churn flag.

__Step 4 — Power BI, Dashboard Build.__ Merged the segmentation results back onto transaction level data to create a single analysis ready table, then built a three page report.

# Dashboard Structure
__Page 1 — Home:__ project title, navigation to the two report pages, and a glossary defining Recency, Frequency, Monetary, and Churned %.

__Page 2 — Business Overview:__ total customers, total revenue, churn %, and average customer value as headline KPIs, with a revenue/customer toggle, segment breakdowns, and month/quarter/year trend views. Filterable by month, quarter, year, country, segment, and churn status.

__Page 3 — RFM Analysis:__ a segment performance summary table showing customer count, revenue, and average R/F/M score per segment, average customer value by segment, and churn % trended over time.
