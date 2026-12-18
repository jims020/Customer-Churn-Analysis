# Customer Churn Analysis

## Project Overview
This is an end-to-end Customer Churn Analysis project using the IBM Telco Customer Churn dataset. The goal is to identify customer churn patterns, understand the factors influencing churn, and provide actionable business recommendations to improve customer retention.

## Tools & Technologies
- Python
- Pandas, NumPy
- Matplotlib, Seaborn
- SQL Server
- Power BI
- DAX

## Project Workflow
1. Data loading and exploration using Python.
2. Data cleaning and preprocessing.
3. Exploratory Data Analysis (EDA).
4. SQL-based analysis of customer churn.
5. Interactive Power BI dashboard development.
6. Business insights and recommendations.

## Data Cleaning
- Analyzed 7,043 customer records.
- Identified 11 blank values in `TotalCharges`.
- Converted `TotalCharges` into a numeric data type.
- Replaced the 11 blank values with 0 because those customers had zero tenure.
- Retained all customer records.

## Key Findings
- Overall customer churn rate: **26.54%**.
- Month-to-month contract customers had the highest churn rate: **42.71%**.
- Electronic check users had a churn rate of **45.29%**.
- Fiber optic customers had a churn rate of **41.89%**.
- Customers with 0–12 months of tenure had a churn rate of **47.44%**.
- Senior citizens had a higher churn rate (**41.68%**) than non-senior citizens (**23.61%**).
- Female and male customer churn rates were nearly equal.

## Power BI Dashboard
The interactive dashboard includes:
- Total customers, churned customers, and retained customers.
- Churn rate and retention rate KPIs.
- Average monthly charges and average tenure.
- Churn analysis by contract type, tenure group, internet service, payment method, senior citizen status, and gender.
- Interactive slicers for filtering customer segments.

## Business Recommendations
- Encourage month-to-month customers to move to longer-term contracts.
- Provide incentives for customers using electronic check payments to adopt automatic payment methods.
- Investigate service-related issues among fiber optic customers.
- Improve onboarding and engagement for customers during their first year.
- Develop targeted retention strategies for senior citizens.

## Repository Structure
- `Notebooks/` – Python analysis and EDA.
- `Sql/` – SQL queries for customer churn analysis.
- `Powerbi/` – Power BI dashboard file.
- `Visuals/` – Exploratory data analysis charts.

## Dataset
IBM Telco Customer Churn dataset.

## Project Status
Completed – Portfolio project for Data Analyst skills development.
