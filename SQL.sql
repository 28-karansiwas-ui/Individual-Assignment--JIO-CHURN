-- ============================================================
-- JIO TELECOM CUSTOMER CHURN ANALYSIS
-- SQL assignment queries written in the style of lec_16.sql
-- SQL dialect: SQLite
--
-- BUSINESS PROBLEM:
-- Identify customer groups with higher churn and understand
-- how contract type, tenure, service usage, charges and payment
-- mode are associated with churn.
--
-- IMPORTANT DATA IMPORT STEP:
-- 1. Run the CREATE TABLE statement below.
-- 2. Import Jio_Telecom_Churn_Cleaned.csv into the table named
--    customers. In DB Browser for SQLite, use:
--    File > Import > Table from CSV file.
-- 3. Keep the column names as shown in the CSV.
-- 4. Then run the remaining queries in order.
--
-- The uploaded cleaned CSV has 7,043 records and 21 columns.
-- ============================================================


-- ------------------------------------------------------------
-- PART 1: CREATING THE MAIN TABLE
-- Similar to CREATE TABLE products in lec_16.sql
-- ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS customers (
    customerID       TEXT PRIMARY KEY,
    gender           TEXT,
    SeniorCitizen    INTEGER,
    Partner          TEXT,
    Dependents       TEXT,
    tenure           INTEGER,
    PhoneService     TEXT,
    MultipleLines    TEXT,
    InternetService  TEXT,
    OnlineSecurity   TEXT,
    OnlineBackup     TEXT,
    DeviceProtection TEXT,
    TechSupport      TEXT,
    StreamingTV      TEXT,
    StreamingMovies  TEXT,
    Contract         TEXT,
    PaperlessBilling TEXT,
    MonthlyCharges   REAL,
    TotalCharges     REAL,
    Churn            TEXT,
    "Payment Mode"   TEXT
);


-- ------------------------------------------------------------
-- PART 2: BASIC DATA EXTRACTION
-- Similar to SELECT * FROM products in lec_16.sql
-- ------------------------------------------------------------

-- Query 1: View the first 10 customer records
SELECT *
FROM customers
LIMIT 10;

-- Business use:
-- View the imported customer data and check whether the columns
-- and records have been loaded correctly.


-- Query 2: Find the total number of customers
SELECT COUNT(*) AS "Total Customers"
FROM customers;

-- Business use:
-- Understand the total customer base covered by the dataset.


-- ------------------------------------------------------------
-- PART 3: SELECTING REQUIRED COLUMNS
-- Similar to selecting product_name, brand and price in lec_16.sql
-- ------------------------------------------------------------

-- Query 3: Show customer ID, contract, tenure, monthly charges
-- and churn status
SELECT customerID, Contract, tenure, MonthlyCharges, Churn
FROM customers
LIMIT 20;

-- Business use:
-- View the key variables needed to understand customer churn.


-- ------------------------------------------------------------
-- PART 4: DISTINCT FUNCTION
-- Similar to DISTINCT brand, category in lec_16.sql
-- ------------------------------------------------------------

-- Query 4: List the different contract types
SELECT DISTINCT Contract
FROM customers;

-- Query 5: List the different internet service types
SELECT DISTINCT InternetService
FROM customers;

-- Query 6: List the different payment modes
SELECT DISTINCT "Payment Mode"
FROM customers;

-- Business use:
-- Identify the categories available for comparison in the analysis.


-- ------------------------------------------------------------
-- PART 5: ALIASES
-- Similar to renaming product_name and price in lec_16.sql
-- ------------------------------------------------------------

-- Query 7: Display customer information with simpler headings
SELECT
    customerID AS "Customer ID",
    Contract AS "Contract Type",
    MonthlyCharges AS "Monthly Bill",
    TotalCharges AS "Total Bill",
    Churn AS "Customer Churn"
FROM customers
LIMIT 20;

-- Business use:
-- Make the output easier to understand for business users.


-- ------------------------------------------------------------
-- PART 6: WHERE CLAUSE AND OPERATORS
-- Similar to WHERE category = 'Biscuits' in lec_16.sql
-- ------------------------------------------------------------

-- Query 8: List customers who have churned
SELECT customerID, Contract, tenure, MonthlyCharges
FROM customers
WHERE Churn = 'Yes';

-- Query 9: Find customers on Pay-as-you-go contracts
SELECT customerID, tenure, MonthlyCharges, Churn
FROM customers
WHERE Contract = 'Pay-as-you-go';

-- Query 10: Find customers with tenure of 12 months or less
SELECT customerID, Contract, tenure, Churn
FROM customers
WHERE tenure <= 12;

-- Query 11: Find customers with monthly charges above 80
SELECT customerID, Contract, MonthlyCharges, Churn
FROM customers
WHERE MonthlyCharges > 80;

-- Query 12: Find customers who have churned AND have tenure
-- of 12 months or less
SELECT customerID, Contract, tenure, MonthlyCharges
FROM customers
WHERE Churn = 'Yes'
  AND tenure <= 12;

-- Query 13: Find customers who use JioFiber OR Jio True 5G
SELECT customerID, InternetService, Contract, Churn
FROM customers
WHERE InternetService = 'JioFiber'
   OR InternetService = 'Jio True 5G';

-- Query 14: Find customers whose monthly charges are between 50 and 100
SELECT customerID, MonthlyCharges, Contract, Churn
FROM customers
WHERE MonthlyCharges BETWEEN 50 AND 100;

-- Business use:
-- These filters help identify specific customer groups that may
-- need attention, such as recently joined or high-bill customers.


-- ------------------------------------------------------------
-- PART 7: FUNCTIONS AND AGGREGATIONS
-- Uses COUNT, SUM, AVG, ROUND, MIN and MAX
-- ------------------------------------------------------------

-- Query 15: Count customers by churn status
SELECT
    Churn,
    COUNT(*) AS "Number of Customers"
FROM customers
GROUP BY Churn;

-- Query 16: Calculate the overall churn percentage
SELECT
    COUNT(*) AS "Total Customers",
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS "Churned Customers",
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS "Churn Percentage"
FROM customers;

-- Query 17: Find average tenure and charges by churn status
SELECT
    Churn,
    ROUND(AVG(tenure), 2) AS "Average Tenure",
    ROUND(AVG(MonthlyCharges), 2) AS "Average Monthly Charges",
    ROUND(AVG(TotalCharges), 2) AS "Average Total Charges"
FROM customers
GROUP BY Churn;

-- Query 18: Find minimum, maximum and average monthly charges
SELECT
    MIN(MonthlyCharges) AS "Minimum Monthly Charge",
    MAX(MonthlyCharges) AS "Maximum Monthly Charge",
    ROUND(AVG(MonthlyCharges), 2) AS "Average Monthly Charge"
FROM customers;

-- Business use:
-- These calculations provide an overall picture of churn,
-- customer tenure and billing patterns.


-- ------------------------------------------------------------
-- PART 8: GROUP BY AND ORDER BY
-- ------------------------------------------------------------

-- Query 19: Compare churn rate across contract types
SELECT
    Contract AS "Contract Type",
    COUNT(*) AS "Total Customers",
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS "Churned Customers",
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS "Churn Rate Percentage"
FROM customers
GROUP BY Contract
ORDER BY "Churn Rate Percentage" DESC;

-- Query 20: Compare churn rate across internet services
SELECT
    InternetService AS "Internet Service",
    COUNT(*) AS "Total Customers",
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS "Churned Customers",
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS "Churn Rate Percentage"
FROM customers
GROUP BY InternetService
ORDER BY "Churn Rate Percentage" DESC;

-- Query 21: Compare churn rate by payment mode
SELECT
    "Payment Mode" AS "Payment Mode",
    COUNT(*) AS "Total Customers",
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS "Churned Customers",
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS "Churn Rate Percentage"
FROM customers
GROUP BY "Payment Mode"
ORDER BY "Churn Rate Percentage" DESC;

-- Query 22: Compare churn across tenure groups
SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 48 THEN '25-48 Months'
        ELSE 'Above 48 Months'
    END AS "Tenure Group",
    COUNT(*) AS "Total Customers",
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS "Churned Customers",
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS "Churn Rate Percentage"
FROM customers
GROUP BY "Tenure Group"
ORDER BY
    CASE "Tenure Group"
        WHEN '0-12 Months' THEN 1
        WHEN '13-24 Months' THEN 2
        WHEN '25-48 Months' THEN 3
        ELSE 4
    END;

-- Query 23: Show only contract groups with churn rate above 20%
-- Demonstrates HAVING after GROUP BY
SELECT
    Contract,
    COUNT(*) AS "Total Customers",
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS "Churn Rate Percentage"
FROM customers
GROUP BY Contract
HAVING
    100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
    / COUNT(*) > 20
ORDER BY "Churn Rate Percentage" DESC;

-- Business use:
-- Grouping helps Jio compare customer segments and prioritise
-- the groups with the highest churn percentages.


-- ------------------------------------------------------------
-- PART 9: CREATING TWO RELATED TABLES FOR JOIN
-- The lecture and assignment require table use and JOINs.
-- These tables are created from the imported customers table.
-- Run this section once after importing the CSV.
-- ------------------------------------------------------------

DROP TABLE IF EXISTS customer_profile;
CREATE TABLE customer_profile (
    customerID    TEXT PRIMARY KEY,
    gender        TEXT,
    SeniorCitizen INTEGER,
    Partner       TEXT,
    Dependents    TEXT
);

INSERT INTO customer_profile
    (customerID, gender, SeniorCitizen, Partner, Dependents)
SELECT
    customerID, gender, SeniorCitizen, Partner, Dependents
FROM customers;


DROP TABLE IF EXISTS customer_plan;
CREATE TABLE customer_plan (
    customerID       TEXT PRIMARY KEY,
    tenure           INTEGER,
    PhoneService     TEXT,
    MultipleLines    TEXT,
    InternetService  TEXT,
    Contract         TEXT,
    MonthlyCharges   REAL,
    TotalCharges     REAL,
    Churn            TEXT,
    "Payment Mode"   TEXT
);

INSERT INTO customer_plan
    (customerID, tenure, PhoneService, MultipleLines,
     InternetService, Contract, MonthlyCharges, TotalCharges,
     Churn, "Payment Mode")
SELECT
    customerID, tenure, PhoneService, MultipleLines,
    InternetService, Contract, MonthlyCharges, TotalCharges,
    Churn, "Payment Mode"
FROM customers;


-- Query 24: Join customer profile and customer plan
SELECT
    p.customerID AS "Customer ID",
    p.gender AS "Gender",
    p.SeniorCitizen AS "Senior Citizen",
    s.Contract AS "Contract Type",
    s.tenure AS "Tenure",
    s.MonthlyCharges AS "Monthly Charges",
    s.Churn AS "Churn Status"
FROM customer_profile AS p
INNER JOIN customer_plan AS s
    ON p.customerID = s.customerID
LIMIT 20;

-- Query 25: Use JOIN to compare churn by gender
SELECT
    p.gender AS "Gender",
    COUNT(*) AS "Total Customers",
    SUM(CASE WHEN s.Churn = 'Yes' THEN 1 ELSE 0 END)
        AS "Churned Customers",
    ROUND(
        100.0 * SUM(CASE WHEN s.Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS "Churn Rate Percentage"
FROM customer_profile AS p
INNER JOIN customer_plan AS s
    ON p.customerID = s.customerID
GROUP BY p.gender
ORDER BY "Churn Rate Percentage" DESC;

-- Query 26: Use JOIN to identify churn among senior citizens
SELECT
    p.SeniorCitizen AS "Senior Citizen",
    COUNT(*) AS "Total Customers",
    SUM(CASE WHEN s.Churn = 'Yes' THEN 1 ELSE 0 END)
        AS "Churned Customers",
    ROUND(
        100.0 * SUM(CASE WHEN s.Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS "Churn Rate Percentage"
FROM customer_profile AS p
INNER JOIN customer_plan AS s
    ON p.customerID = s.customerID
GROUP BY p.SeniorCitizen
ORDER BY "Churn Rate Percentage" DESC;

-- Business use:
-- The JOIN queries combine customer profile information with
-- subscription information using customerID as the common key.


-- ------------------------------------------------------------
-- PART 10: BUSINESS-FOCUSED FINAL ANALYSIS
-- ------------------------------------------------------------

-- Query 27: Find the combination of contract and internet service
-- with the highest churn rate
SELECT
    Contract AS "Contract Type",
    InternetService AS "Internet Service",
    COUNT(*) AS "Total Customers",
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS "Churned Customers",
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS "Churn Rate Percentage"
FROM customers
GROUP BY Contract, InternetService
HAVING COUNT(*) >= 20
ORDER BY "Churn Rate Percentage" DESC;

-- Query 28: Compare monthly charges for customers who stayed
-- and customers who churned, within each contract type
SELECT
    Contract AS "Contract Type",
    Churn AS "Churn Status",
    COUNT(*) AS "Customer Count",
    ROUND(AVG(MonthlyCharges), 2) AS "Average Monthly Charges",
    ROUND(AVG(tenure), 2) AS "Average Tenure"
FROM customers
GROUP BY Contract, Churn
ORDER BY Contract, Churn;

-- Query 29: Find the number of churned customers with short tenure
SELECT
    COUNT(*) AS "Churned Short-Tenure Customers",
    ROUND(AVG(MonthlyCharges), 2) AS "Average Monthly Charges"
FROM customers
WHERE Churn = 'Yes'
  AND tenure <= 12;

-- Query 30: Identify high monthly charge customers who churned
SELECT
    customerID AS "Customer ID",
    Contract AS "Contract Type",
    InternetService AS "Internet Service",
    tenure AS "Tenure",
    MonthlyCharges AS "Monthly Charges",
    "Payment Mode" AS "Payment Mode"
FROM customers
WHERE Churn = 'Yes'
  AND MonthlyCharges >= 80
ORDER BY MonthlyCharges DESC;

-- Business use:
-- These final queries help identify combinations of customer
-- characteristics associated with churn and potential groups
-- for retention campaigns.

-- ============================================================
-- END OF JIO TELECOM CUSTOMER CHURN SQL ANALYSIS
-- ============================================================
