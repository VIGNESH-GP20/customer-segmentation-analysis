use costomer churn 
SELECT COUNT(customerID) AS total_customers
FROM churn;
SELECT COUNT(churn) AS churn_customers
FROM churn
where churn='Yes'  ;
SELECT Churn,COUNT(Churn) AS customers
FROM churn
GROUP BY Churn;
#Monthly Revenue Impact
SELECT Churn,ROUND(SUM(Monthly_Charges)) AS monthly_revenue
FROM churn
GROUP BY Churn ;
# Churn by Contract Type
SELECT Contract,COUNT(*) AS total_customers,
SUM(CASE WHEN Churn='Yes'
THEN 1 ELSE 0 END) AS churn_count,ROUND(
SUM(CASE WHEN Churn='Yes'
THEN 1 ELSE 0 END)*100.0
/COUNT(*),2) AS churn_rate
FROM churn
GROUP BY Contract;

retail_sales_dataset.csv
Spreadsheet
How can a company increase revenue and improve sales?
Sales Performance & Revenue Analysis
Skills shown:
Excel / SQL data cleaning
KPI analysis
Trend analysis
Power BI/Tableau dashboard
Business recommendations
Analyze:
Monthly sales growth
Best-selling products
Top customers
Regional performance
Profit margin
Customer buying patterns
Tools:
SQL analysis  + Power BI visual + python cleaning
cleaned_retail_sales_data.xls
Spreadsheet
this is my clean data
Revenue Performance
What is the total revenue generated?
How is revenue growing month-over-month?
Which months have the highest and lowest sales?
What are the main factors affecting revenue growth?
Product Analysis
Which products generate the highest revenue?
Which products sell the most quantity?
Which products have high sales but low profitability?
Which categories should the company focus on?
Customer Analysis
Who are the top customers by revenue?
Which customer segments contribute the most sales?
What customer groups should receive targeted promotions?

Screen Recording 2026-06-23 221131.mp4
File
how to share this linkedin
Pasted text(2).txt
Document
give quary

I understand — you need SQL queries for Customer Churn & Retention Analysis Dashboard. Below are portfolio-level SQL queries suitable for a 2-year Data Analyst project.

Assume table name:

customer_churn

Columns:

customerID
gender
tenure
Contract
MonthlyCharges
TotalCharges
PaymentMethod
InternetService
Churn
1. Total Customers
Business Question:

How many customers does the company have?

SELECT
COUNT(customerID) AS total_customers
FROM customer_churn;
2. Overall Churn Rate
Business Question:

What percentage of customers are leaving?

SELECT
COUNT(*) AS total_customers,

SUM(CASE 
WHEN Churn='Yes' THEN 1 
ELSE 0 
END) AS churn_customers,

ROUND(
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) *100.0 
/ COUNT(*),2
) AS churn_rate_percentage

FROM customer_churn;
3. Churn vs Retained Customers
SELECT
Churn,
COUNT(*) AS customers
FROM customer_churn
GROUP BY Churn;

Output:

Churn	Customers
Yes	Lost
No	Retained
4. Revenue Lost Due to Churn
Business Question:

How much revenue is lost from customers leaving?

SELECT

SUM(TotalCharges) AS revenue_lost

FROM customer_churn

WHERE Churn='Yes';
5. Monthly Revenue Impact
SELECT

Churn,

SUM(MonthlyCharges) AS monthly_revenue

FROM customer_churn

GROUP BY Churn;
6. Churn by Contract Type
Business Question:

Which contract customers leave most?

SELECT

Contract,

COUNT(*) AS total_customers,

SUM(CASE WHEN Churn='Yes'
THEN 1 ELSE 0 END) AS churn_count,

ROUND(
SUM(CASE WHEN Churn='Yes'
THEN 1 ELSE 0 END)*100.0
/COUNT(*),2
) AS churn_rate

FROM customer_churn

GROUP BY Contract;

#7. Churn by Tenure 


