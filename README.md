Customer Churn Analysis
An end-to-end analysis of the IBM Telco Customer Churn dataset. The project finds which customers leave, why they are likely leaving, and what the business can do to keep them.
Dashboard Preview
Page 1 - Overview
![Customer Churn Overview](images/01_dashboard_overview.png)
Page 2 - Deep Dive
![Customer Churn Deep Dive](images/02_dashboard_deep_dive.png)
Filtered view (example)
Contract slicer set to Month-to-month: every KPI and chart updates (3,875 customers, 1,655 churned, 42.71% churn rate).
![Dashboard filtered by contract type](images/03_dashboard_filtered.png)
Business Problem
Customer churn directly reduces revenue. This project answers three questions:
How many customers are leaving?
Which customer segments leave the most?
What should the business do to reduce churn?
Tools & Technologies
Area	Tools
Data analysis	Python, Pandas, NumPy
Visualization	Matplotlib, Seaborn, Power BI
Database	SQL Server
Calculations	DAX
Project Workflow
Data loading and exploration using Python.
Data cleaning and preprocessing.
Exploratory Data Analysis (EDA).
SQL-based analysis of customer churn.
Interactive Power BI dashboard development.
Business insights and recommendations.
Data Cleaning
Analyzed 7,043 customer records.
Identified 11 blank values in `TotalCharges`.
Converted `TotalCharges` into a numeric data type.
Replaced the 11 blank values with 0 because those customers had zero tenure.
Retained all customer records.
Dashboard KPIs (all customers)
KPI	Value
Total Customers	7,043
Churned Customers	1,869
Retained Customers	5,174
Churn Rate	26.54%
Retention Rate	73.46%
Average Tenure (months)	32.37
Average Monthly Charges	64.76
Key Findings
Segment	Churn rate
Overall	26.54%
Month-to-month contract	42.71%
Electronic check payment	45.29%
Fiber optic internet	41.89%
Tenure 0-12 months	47.44%
Senior citizens	41.68%
Non-senior citizens	23.61%
Female and male customers churn at nearly the same rate (26.92% and 26.16%), so gender is not a useful retention lever.
Power BI Dashboard
The dashboard has two pages and three slicers (Contract, Payment Method, Internet Service) that filter every visual.
Page 1 - Overview
7 KPI cards: Total Customers, Churned Customers, Retained Customers, Churn Rate, Retention Rate, Average Monthly Charges, Average Tenure.
Churn rate by contract type, churn rate by tenure group, churned customers by internet service.
Page 2 - Deep Dive
Churn rate by internet service, payment method, senior citizen status and gender.
A Key Business Insights panel summarizing the main findings.
Business Recommendations
Encourage month-to-month customers to move to longer-term contracts.
Provide incentives for customers using electronic check payments to adopt automatic payment methods.
Investigate service-related issues among fiber optic customers.
Improve onboarding and engagement for customers during their first year.
Develop targeted retention strategies for senior citizens.
Repository Structure
```
Customer-Churn-Analysis/
├── Notebooks/   Python analysis and EDA
├── Sql/         SQL queries for churn analysis
├── Powerbi/     Power BI dashboard file (.pbix)
├── Visuals/     Exploratory data analysis charts
├── images/      Dashboard screenshots used in this README
└── README.md
```
How to Use
Download the `.pbix` file from the `Powerbi/` folder.
Open it in Power BI Desktop (free).
Use the slicers to filter by contract, payment method and internet service.
Dataset
IBM Telco Customer Churn dataset (7,043 customers).
Project Status
Completed - portfolio project for Data Analyst skills development.
