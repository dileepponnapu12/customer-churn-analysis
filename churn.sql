-- Overall churn rate
SELECT COUNT(*) AS customers, ROUND(100.0*AVG(Churn='Yes'),1) AS churn_rate FROM telco_churn;

SELECT Contract AS segment, COUNT(*) AS customers,
       ROUND(100.0*AVG(Churn='Yes'),1) AS churn_rate
FROM telco_churn GROUP BY 1 ORDER BY churn_rate DESC;

SELECT PaymentMethod AS segment, COUNT(*) AS customers,
       ROUND(100.0*AVG(Churn='Yes'),1) AS churn_rate
FROM telco_churn GROUP BY 1 ORDER BY churn_rate DESC;

SELECT InternetService AS segment, COUNT(*) AS customers,
       ROUND(100.0*AVG(Churn='Yes'),1) AS churn_rate
FROM telco_churn GROUP BY 1 ORDER BY churn_rate DESC;

SELECT CASE WHEN CAST(tenure AS INTEGER)<=12 THEN '0-12 months' WHEN CAST(tenure AS INTEGER)<=36 THEN '13-36 months' ELSE '37+ months' END AS segment, COUNT(*) AS customers,
       ROUND(100.0*AVG(Churn='Yes'),1) AS churn_rate
FROM telco_churn GROUP BY 1 ORDER BY churn_rate DESC;
