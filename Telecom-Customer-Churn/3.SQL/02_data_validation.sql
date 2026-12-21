USE telecom_churn;

SELECT COUNT(*) AS total_records
FROM customers;

SELECT
    customerID,
    COUNT(*) AS id_count
FROM customers
GROUP BY customerID
HAVING COUNT(*) > 1;

SELECT
    SUM(customerID IS NULL) AS missing_customerID,
    SUM(gender IS NULL) AS missing_gender,
    SUM(tenure IS NULL) AS missing_tenure,
    SUM(MonthlyCharges IS NULL) AS missing_monthlycharges,
    SUM(TotalCharges IS NULL) AS missing_totalcharges,
    SUM(Churn IS NULL) AS missing_churn
FROM customers;

SELECT DISTINCT Churn
FROM customers;