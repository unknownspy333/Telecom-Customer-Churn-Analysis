USE telecom_churn;

SELECT COUNT(DISTINCT customerID) AS total_customers
FROM customers;

SELECT
    gender,
    COUNT(*) AS total_customers
FROM customers
GROUP BY gender;

SELECT
    Contract,
    COUNT(*) AS total_customers
FROM customers
GROUP BY Contract
ORDER BY total_customers DESC;

SELECT
    ROUND(AVG(MonthlyCharges), 2) AS average_monthly_charges
FROM customers;

SELECT
    ROUND(AVG(tenure), 2) AS average_tenure_months
FROM customers;