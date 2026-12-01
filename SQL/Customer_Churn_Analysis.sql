CREATE DATABASE customer_churn_analysis;
USE customer_churn_analysis;
CREATE TABLE telco_customers (
    customerID VARCHAR(20) PRIMARY KEY,
    gender VARCHAR(10),
    SeniorCitizen TINYINT,
    Partner VARCHAR(5),
    Dependents VARCHAR(5),
    tenure INT,
    PhoneService VARCHAR(5),
    MultipleLines VARCHAR(30),
    InternetService VARCHAR(30),
    OnlineSecurity VARCHAR(30),
    OnlineBackup VARCHAR(30),
    DeviceProtection VARCHAR(30),
    TechSupport VARCHAR(30),
    StreamingTV VARCHAR(30),
    StreamingMovies VARCHAR(30),
    Contract VARCHAR(30),
    PaperlessBilling VARCHAR(5),
    PaymentMethod VARCHAR(50),
    MonthlyCharges DECIMAL(10,2),
    TotalCharges DECIMAL(10,2),
    Churn VARCHAR(5)
);

SHOW GLOBAL VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;
SHOW GLOBAL VARIABLES LIKE 'local_infile';
SHOW VARIABLES LIKE 'local_infile';
LOAD DATA LOCAL INFILE 'C:/Users/Lenovo/Downloads/Telecom_Customer_Churn_Analysis/Telco-Customer-Churn.csv'
INTO TABLE telco_customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(customerID, gender, SeniorCitizen, Partner, Dependents, tenure,
 PhoneService, MultipleLines, InternetService, OnlineSecurity,
 OnlineBackup, DeviceProtection, TechSupport, StreamingTV,
 StreamingMovies, Contract, PaperlessBilling, PaymentMethod,
 MonthlyCharges, @TotalCharges, Churn)
SET TotalCharges = NULLIF(TRIM(@TotalCharges), '');



SELECT
    COUNT(*) AS total_customers,
    COUNT(DISTINCT customerID) AS unique_customers
FROM telco_customers;

SELECT
    Churn,
    COUNT(*) AS customer_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM telco_customers), 2) AS percentage
FROM telco_customers
GROUP BY Churn;

SELECT gender, churn, COUNT(*) AS customer_count
FROM telco_customers
GROUP BY gender, churn
ORDER BY gender, churn;

SELECT contract, churn, COUNT(*) AS customer_count
FROM telco_customers
GROUP BY contract, churn
ORDER BY contract, churn;

SELECT
    PaymentMethod,
    Churn,
    COUNT(*) AS customer_count
FROM telco_customers
GROUP BY PaymentMethod, Churn;

SELECT
    InternetService,
    Churn,
    COUNT(*) AS customer_count
FROM telco_customers
GROUP BY InternetService, Churn
ORDER BY InternetService, Churn;

SELECT 
CASE 
    WHEN tenure <= 12 THEN '0-12 Months'
	WHEN tenure <= 24 THEN '13-24 Months'
    WHEN tenure <= 48 THEN '25-48 Months'
    ELSE '49-72 Months'
END AS tenure_group,
Churn, COUNT(*) AS customer_count
FROM telco_customers
GROUP BY tenure_group, Churn
ORDER BY 
      CASE tenure_group
      WHEN '0-12 Months' THEN 1
      WHEN '13-24 Months' THEN 2
      WHEN '25-48 Months' THEN 3
      ELSE 4
 END, Churn;     
 
 SELECT
    Churn,
    COUNT(*) AS customer_count,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges
FROM telco_customers
GROUP BY Churn;

SELECT
    Churn,
    ROUND(AVG(tenure), 2) AS avg_tenure_months
FROM telco_customers
GROUP BY Churn;

SELECT Churn, COUNT(*) AS customer_count,
    ROUND(SUM(MonthlyCharges), 2) AS total_monthly_revenue,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_revenue
FROM telco_customers
GROUP BY Churn;

SELECT SeniorCitizen, Churn,
    COUNT(*) AS customer_count
FROM telco_customers
GROUP BY SeniorCitizen, Churn
ORDER BY SeniorCitizen, Churn;

SELECT Dependents, Churn,
    COUNT(*) AS customer_count
FROM telco_customers
GROUP BY Dependents, Churn
ORDER BY Dependents, Churn;

SELECT Partner, Churn,
    COUNT(*) AS customer_count
FROM telco_customers
GROUP BY Partner, Churn
ORDER BY Partner, Churn;

SELECT PaperlessBilling, Churn,
    COUNT(*) AS customer_count
FROM telco_customers
GROUP BY PaperlessBilling, Churn
ORDER BY PaperlessBilling, Churn;

SELECT OnlineSecurity, Churn,
    COUNT(*) AS customer_count
FROM telco_customers
GROUP BY OnlineSecurity, Churn
ORDER BY OnlineSecurity, Churn;

SELECT TechSupport, Churn,
    COUNT(*) AS customer_count
FROM telco_customers
GROUP BY TechSupport, Churn
ORDER BY TechSupport, Churn;

SELECT OnlineBackup, Churn,
    COUNT(*) AS customer_count
FROM telco_customers
GROUP BY OnlineBackup, Churn
ORDER BY OnlineBackup, Churn;

SELECT DeviceProtection, Churn,
    COUNT(*) AS customer_count
FROM telco_customers
GROUP BY DeviceProtection, Churn
ORDER BY DeviceProtection, Churn;

SELECT StreamingTV, Churn,
    COUNT(*) AS customer_count
FROM telco_customers
GROUP BY StreamingTV, Churn
ORDER BY StreamingTV, Churn;

SELECT StreamingMovies, Churn,
    COUNT(*) AS customer_count
FROM telco_customers
GROUP BY StreamingMovies, Churn
ORDER BY StreamingMovies, Churn;

SELECT Contract,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges,
    ROUND(AVG(TotalCharges), 2) AS avg_total_charges,
    COUNT(*) AS customer_count
FROM telco_customers
GROUP BY Contract
ORDER BY avg_monthly_charges DESC;

SELECT Contract, Churn,
    COUNT(*) AS customer_count,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges
FROM telco_customers
GROUP BY Contract, Churn
ORDER BY Contract, Churn;

SELECT Contract,
    CASE
        WHEN tenure <= 12 THEN '0-12 months'
        WHEN tenure <= 24 THEN '13-24 months'
        WHEN tenure <= 48 THEN '25-48 months'
        ELSE '49-72 months'
    END AS tenure_group,
    COUNT(*) AS customer_count,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate
FROM telco_customers
GROUP BY Contract, tenure_group
ORDER BY Contract, tenure_group;

SELECT Churn,
    COUNT(*) AS customer_count,
    ROUND(AVG(CAST(TotalCharges AS DECIMAL(10,2))), 2) AS avg_total_charges,
    ROUND(AVG(tenure), 2) AS avg_tenure
FROM telco_customers
GROUP BY Churn;

SELECT SeniorCitizen, Partner,
    COUNT(*) AS customer_count,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate
FROM telco_customers
GROUP BY SeniorCitizen, Partner
ORDER BY SeniorCitizen, Partner;

SELECT Dependents, Partner,
    COUNT(*) AS customer_count,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate
FROM telco_customers
GROUP BY Dependents, Partner
ORDER BY Dependents, Partner;

SELECT Contract, PaymentMethod,
    COUNT(*) AS customer_count,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate
FROM telco_customers
GROUP BY Contract, PaymentMethod
ORDER BY Contract, PaymentMethod;

SELECT Contract, Churn,
    COUNT(*) AS customer_count,
    ROUND(SUM(MonthlyCharges), 2) AS total_monthly_revenue,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges
FROM telco_customers
GROUP BY Contract, Churn
ORDER BY Contract, Churn;

SELECT InternetService, Churn,
    COUNT(*) AS customer_count,
    ROUND(SUM(MonthlyCharges), 2) AS total_monthly_revenue,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges
FROM telco_customers
GROUP BY InternetService, Churn
ORDER BY InternetService, Churn;

SELECT customerID, Contract, InternetService, MonthlyCharges,
    DENSE_RANK() OVER (
        ORDER BY MonthlyCharges DESC
    ) AS charge_rank
FROM telco_customers
LIMIT 20;

WITH CustomerRanking AS (
    SELECT
        customerID,
        Contract,
        InternetService,
        MonthlyCharges,
        Churn,
        DENSE_RANK() OVER (
            ORDER BY MonthlyCharges DESC
        ) AS charge_rank
    FROM telco_customers
)
SELECT *
FROM CustomerRanking
WHERE Churn = 'Yes'
ORDER BY MonthlyCharges DESC
LIMIT 20;

SELECT
    CASE
        WHEN MonthlyCharges < 35 THEN 'Low'
        WHEN MonthlyCharges < 70 THEN 'Medium'
        ELSE 'High'
    END AS charge_category,
    COUNT(*) AS customer_count,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate
FROM telco_customers
GROUP BY charge_category
ORDER BY
    CASE charge_category
        WHEN 'Low' THEN 1
        WHEN 'Medium' THEN 2
        WHEN 'High' THEN 3
    END;
    
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END) AS retained_customers,
    ROUND(SUM(MonthlyCharges), 2) AS total_monthly_charges,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN MonthlyCharges ELSE 0 END), 2) AS churned_monthly_charges
FROM telco_customers;