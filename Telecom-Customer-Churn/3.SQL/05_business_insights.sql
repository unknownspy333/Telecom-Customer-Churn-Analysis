USE telecom_churn;

SELECT
    CASE
        WHEN tenure <= 12 THEN 'New Customer'
        WHEN tenure <= 48 THEN 'Medium-Term Customer'
        ELSE 'Long-Term Customer'
    END AS customer_segment,

    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS churned_customers,

    ROUND(
        AVG(CASE
            WHEN Churn = 'Yes' THEN 1.0
            ELSE 0.0
        END) * 100,
        2
    ) AS churn_rate

FROM customers
GROUP BY customer_segment
ORDER BY churn_rate DESC;


SELECT
    customerID,
    Contract,
    tenure,
    MonthlyCharges,
    Churn
FROM customers
ORDER BY MonthlyCharges DESC
LIMIT 10;

SELECT
    Churn,
    COUNT(*) AS total_customers,
    ROUND(SUM(MonthlyCharges), 2) AS total_monthly_charges,
    ROUND(AVG(MonthlyCharges), 2) AS average_monthly_charges
FROM customers
GROUP BY Churn;

SELECT
    customerID,
    Contract,
    tenure,
    MonthlyCharges,
    PaymentMethod
FROM customers
WHERE Churn = 'Yes'
AND MonthlyCharges > 80
ORDER BY MonthlyCharges DESC;

