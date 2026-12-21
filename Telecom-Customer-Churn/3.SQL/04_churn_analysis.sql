USE telecom_churn;

SELECT
    Churn,
    COUNT(*) AS total_customers
FROM customers
GROUP BY Churn;

SELECT
    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS churned_customers,

    ROUND(
        SUM(CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM customers;

SELECT
    Contract,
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
    ) AS churn_rate_percentage

FROM customers
GROUP BY Contract
ORDER BY churn_rate_percentage DESC;

SELECT
    InternetService,
    COUNT(*) AS total_customers,

    ROUND(
        AVG(CASE
            WHEN Churn = 'Yes' THEN 1.0
            ELSE 0.0
        END) * 100,
        2
    ) AS churn_rate

FROM customers
GROUP BY InternetService
ORDER BY churn_rate DESC;

SELECT
    PaymentMethod,
    COUNT(*) AS total_customers,

    ROUND(
        AVG(CASE
            WHEN Churn = 'Yes' THEN 1.0
            ELSE 0.0
        END) * 100,
        2
    ) AS churn_rate

FROM customers
GROUP BY PaymentMethod
ORDER BY churn_rate DESC;

SELECT
    Churn,
    ROUND(AVG(tenure), 2) AS average_tenure
FROM customers
GROUP BY Churn;

SELECT
    Churn,
    ROUND(AVG(MonthlyCharges), 2) AS average_monthly_charges
FROM customers
GROUP BY Churn;