/*
========================================================
PROJECT: CUSTOMER CHURN ANALYSIS
DATABASE: CustomerChurnDB
TABLE: dbo.teleservice_cleaned
TOOL: Microsoft SQL Server / SSMS

OBJECTIVE:
Analyze customer churn patterns, compare customer segments,
and identify potential retention opportunities.

DATASET: Telco Customer Churn (7,043 customer records)

NOTE:
These queries identify patterns and associations; they do not
prove causation. Query 21 is rule-based filtering, not an ML model.
========================================================
*/
USE CustomerChurnDB;
GO

/* SECTION 1: OVERALL CHURN AND KPIs */

-- QUERY 1: Overall customer churn
-- How many customers churned, stayed, and what is the churn rate?
SELECT COUNT(*) AS Total_Customers,
       SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
       SUM(CASE WHEN Churn='No' THEN 1 ELSE 0 END) AS Retained_Customers,
       CONVERT(DECIMAL(5,2), SUM(CASE WHEN Churn='Yes' THEN 1.0 ELSE 0 END)*100/COUNT(*)) AS Churn_Rate_Percentage
FROM dbo.teleservice_cleaned;

-- QUERY 2: Churned vs retained distribution
-- What percentage of customers churned or stayed?
SELECT Churn, COUNT(*) AS Customer_Count,
       CONVERT(DECIMAL(5,2), COUNT(*)*100.0/(SELECT COUNT(*) FROM dbo.teleservice_cleaned)) AS Customer_Percentage
FROM dbo.teleservice_cleaned
GROUP BY Churn;

-- QUERY 3: Overall business KPIs
-- What are average charges, average tenure, and total monthly charges?
SELECT COUNT(*) AS Total_Customers,
       ROUND(AVG(MonthlyCharges),2) AS Average_Monthly_Charges,
       ROUND(AVG(tenure*1.0),2) AS Average_Tenure_Months,
       ROUND(SUM(MonthlyCharges),2) AS Total_Monthly_Charges
FROM dbo.teleservice_cleaned;


/* SECTION 2: CONTRACT, PAYMENT, AND TENURE */

-- QUERY 4: Churn by contract type
-- Which contract type has the highest churn rate?
SELECT Contract, COUNT(*) AS Total_Customers,
       SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
       CONVERT(DECIMAL(5,2), SUM(CASE WHEN Churn='Yes' THEN 1.0 ELSE 0 END)*100/COUNT(*)) AS Churn_Rate
FROM dbo.teleservice_cleaned
GROUP BY Contract
ORDER BY Churn_Rate DESC;

-- QUERY 5: Churn by payment method
-- Which payment method has the highest churn rate?
SELECT PaymentMethod, COUNT(*) AS Total_Customers,
       SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
       CONVERT(DECIMAL(5,2), SUM(CASE WHEN Churn='Yes' THEN 1.0 ELSE 0 END)*100/COUNT(*)) AS Churn_Rate
FROM dbo.teleservice_cleaned
GROUP BY PaymentMethod
ORDER BY Churn_Rate DESC;

-- QUERY 6: Churn by tenure group
-- Which tenure segment has the highest churn rate?
SELECT CASE WHEN tenure<=12 THEN 'New'
            WHEN tenure<=36 THEN 'Medium'
            ELSE 'Long' END AS Tenure_Group,
       COUNT(*) AS Total_Customers,
       SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
       CONVERT(DECIMAL(5,2), SUM(CASE WHEN Churn='Yes' THEN 1.0 ELSE 0 END)*100/COUNT(*)) AS Churn_Rate
FROM dbo.teleservice_cleaned
GROUP BY CASE WHEN tenure<=12 THEN 'New'
              WHEN tenure<=36 THEN 'Medium'
              ELSE 'Long' END
ORDER BY Churn_Rate DESC;


/* SECTION 3: SERVICE-BASED CHURN */

-- QUERY 7: Churn by internet service
SELECT InternetService, COUNT(*) AS Total_Customers,
       SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
       CONVERT(DECIMAL(5,2), SUM(CASE WHEN Churn='Yes' THEN 1.0 ELSE 0 END)*100/COUNT(*)) AS Churn_Rate
FROM dbo.teleservice_cleaned
GROUP BY InternetService
ORDER BY Churn_Rate DESC;

-- QUERY 8: Churn by senior citizen status
SELECT CASE WHEN SeniorCitizen=1 THEN 'Senior' ELSE 'Non-Senior' END AS Customer_Group,
       COUNT(*) AS Total_Customers,
       SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
       CONVERT(DECIMAL(5,2), SUM(CASE WHEN Churn='Yes' THEN 1.0 ELSE 0 END)*100/COUNT(*)) AS Churn_Rate
FROM dbo.teleservice_cleaned
GROUP BY SeniorCitizen
ORDER BY Churn_Rate DESC;

-- QUERY 9: Churn by gender
SELECT gender, COUNT(*) AS Total_Customers,
       SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
       CONVERT(DECIMAL(5,2), SUM(CASE WHEN Churn='Yes' THEN 1.0 ELSE 0 END)*100/COUNT(*)) AS Churn_Rate
FROM dbo.teleservice_cleaned
GROUP BY gender
ORDER BY Churn_Rate DESC;

-- QUERY 10: Churn by monthly charge group
-- Cutoffs: Low <=35.50; Medium <=89.85; High >89.85
SELECT CASE WHEN MonthlyCharges<=35.50 THEN 'Low'
            WHEN MonthlyCharges<=89.85 THEN 'Medium'
            ELSE 'High' END AS Monthly_Charge_Group,
       COUNT(*) AS Total_Customers,
       SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
       CONVERT(DECIMAL(5,2), SUM(CASE WHEN Churn='Yes' THEN 1.0 ELSE 0 END)*100/COUNT(*)) AS Churn_Rate
FROM dbo.teleservice_cleaned
GROUP BY CASE WHEN MonthlyCharges<=35.50 THEN 'Low'
              WHEN MonthlyCharges<=89.85 THEN 'Medium'
              ELSE 'High' END
ORDER BY Churn_Rate DESC;

-- QUERY 11: Churn by Online Security
SELECT OnlineSecurity, COUNT(*) AS Total_Customers,
       SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
       CONVERT(DECIMAL(5,2), SUM(CASE WHEN Churn='Yes' THEN 1.0 ELSE 0 END)*100/COUNT(*)) AS Churn_Rate
FROM dbo.teleservice_cleaned
GROUP BY OnlineSecurity
ORDER BY Churn_Rate DESC;

-- QUERY 12: Churn by Online Backup
SELECT OnlineBackup, COUNT(*) AS Total_Customers,
       SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
       CONVERT(DECIMAL(5,2), SUM(CASE WHEN Churn='Yes' THEN 1.0 ELSE 0 END)*100/COUNT(*)) AS Churn_Rate
FROM dbo.teleservice_cleaned
GROUP BY OnlineBackup
ORDER BY Churn_Rate DESC;

-- QUERY 13: Churn by Device Protection
SELECT DeviceProtection, COUNT(*) AS Total_Customers,
       SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
       CONVERT(DECIMAL(5,2), SUM(CASE WHEN Churn='Yes' THEN 1.0 ELSE 0 END)*100/COUNT(*)) AS Churn_Rate
FROM dbo.teleservice_cleaned
GROUP BY DeviceProtection
ORDER BY Churn_Rate DESC;

-- QUERY 14: Churn by Tech Support
SELECT TechSupport, COUNT(*) AS Total_Customers,
       SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
       CONVERT(DECIMAL(5,2), SUM(CASE WHEN Churn='Yes' THEN 1.0 ELSE 0 END)*100/COUNT(*)) AS Churn_Rate
FROM dbo.teleservice_cleaned
GROUP BY TechSupport
ORDER BY Churn_Rate DESC;

-- QUERY 15: Churn by Streaming TV
SELECT StreamingTV, COUNT(*) AS Total_Customers,
       SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
       CONVERT(DECIMAL(5,2), SUM(CASE WHEN Churn='Yes' THEN 1.0 ELSE 0 END)*100/COUNT(*)) AS Churn_Rate
FROM dbo.teleservice_cleaned
GROUP BY StreamingTV
ORDER BY Churn_Rate DESC;

-- QUERY 16: Churn by Streaming Movies
SELECT StreamingMovies, COUNT(*) AS Total_Customers,
       SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
       CONVERT(DECIMAL(5,2), SUM(CASE WHEN Churn='Yes' THEN 1.0 ELSE 0 END)*100/COUNT(*)) AS Churn_Rate
FROM dbo.teleservice_cleaned
GROUP BY StreamingMovies
ORDER BY Churn_Rate DESC;


/* SECTION 4: CHARGES AND TENURE COMPARISON */

-- QUERY 17: Monthly charges by churn status
SELECT Churn, COUNT(*) AS Total_Customers,
       ROUND(AVG(MonthlyCharges),2) AS Average_Monthly_Charges,
       ROUND(MIN(MonthlyCharges),2) AS Minimum_Monthly_Charges,
       ROUND(MAX(MonthlyCharges),2) AS Maximum_Monthly_Charges
FROM dbo.teleservice_cleaned
GROUP BY Churn;

-- QUERY 18: Total accumulated charges by churn status
SELECT Churn, COUNT(*) AS Total_Customers,
       ROUND(AVG(TotalCharges),2) AS Average_Total_Charges,
       ROUND(MIN(TotalCharges),2) AS Minimum_Total_Charges,
       ROUND(MAX(TotalCharges),2) AS Maximum_Total_Charges
FROM dbo.teleservice_cleaned
GROUP BY Churn;

-- QUERY 19: Tenure by churn status
SELECT Churn, COUNT(*) AS Total_Customers,
       ROUND(AVG(tenure*1.0),2) AS Average_Tenure_Months,
       MIN(tenure) AS Minimum_Tenure_Months,
       MAX(tenure) AS Maximum_Tenure_Months
FROM dbo.teleservice_cleaned
GROUP BY Churn;


/* SECTION 5: SEGMENTATION AND ADVANCED SQL */

-- QUERY 20: Churn by contract and payment method
SELECT Contract, PaymentMethod, COUNT(*) AS Total_Customers,
       SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
       CONVERT(DECIMAL(5,2), SUM(CASE WHEN Churn='Yes' THEN 1.0 ELSE 0 END)*100/COUNT(*)) AS Churn_Rate
FROM dbo.teleservice_cleaned
GROUP BY Contract, PaymentMethod
ORDER BY Churn_Rate DESC;

-- QUERY 21: Rule-based shortlist of potential at-risk customers
-- This is a business-rule filter, not a predictive model.
SELECT customerID, tenure, Contract, PaymentMethod, MonthlyCharges,
       OnlineSecurity, TechSupport, Churn
FROM dbo.teleservice_cleaned
WHERE Churn='No'
  AND tenure<=12
  AND Contract='Month-to-month'
  AND MonthlyCharges>=70
ORDER BY MonthlyCharges DESC;

-- QUERY 22: CTE - churn analysis by contract
WITH ContractChurn AS
(
    SELECT Contract, COUNT(*) AS Total_Customers,
           SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers
    FROM dbo.teleservice_cleaned
    GROUP BY Contract
)
SELECT Contract, Total_Customers, Churned_Customers,
       CONVERT(DECIMAL(5,2), Churned_Customers*100.0/Total_Customers) AS Churn_Rate
FROM ContractChurn
ORDER BY Churn_Rate DESC;

-- QUERY 23: Subquery - customers paying above the overall average
SELECT customerID, Contract, tenure, MonthlyCharges, Churn
FROM dbo.teleservice_cleaned
WHERE MonthlyCharges >
(
    SELECT AVG(MonthlyCharges)
    FROM dbo.teleservice_cleaned
)
ORDER BY MonthlyCharges DESC;

-- QUERY 24: RANK - rank contract types by churn rate
WITH ContractChurn AS
(
    SELECT Contract,
           CONVERT(DECIMAL(5,2), SUM(CASE WHEN Churn='Yes' THEN 1.0 ELSE 0 END)*100/COUNT(*)) AS Churn_Rate
    FROM dbo.teleservice_cleaned
    GROUP BY Contract
)
SELECT Contract, Churn_Rate,
       RANK() OVER (ORDER BY Churn_Rate DESC) AS Churn_Rank
FROM ContractChurn
ORDER BY Churn_Rank;

-- QUERY 25: ROW_NUMBER - number customers within each contract
SELECT customerID, Contract, MonthlyCharges, Churn,
       ROW_NUMBER() OVER
       (
           PARTITION BY Contract
           ORDER BY MonthlyCharges DESC
       ) AS Customer_Rank
FROM dbo.teleservice_cleaned
ORDER BY Contract, Customer_Rank;

-- END OF CUSTOMER CHURN ANALYSIS SQL SCRIPT
