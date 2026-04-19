--“What behaviors are most associated with customer churn?”
--Q1 is churn high or low?
SELECT 
    COUNT(*) AS total_customers,
    SUM(churned) AS churned_customers,
    ROUND(AVG(churned::NUMERIC) * 100, 2) AS churn_rate_percent
FROM customer_churn;

--Q2 DO churned users engage less
SELECT 
    churned,
    ROUND(AVG(login_frequency::NUMERIC),2) AS avg_logins,
    ROUND(AVG(session_duration_avg::NUMERIC),2) AS avg_session_time,
    ROUND(AVG(pages_per_session::NUMERIC),2) AS avg_pages
FROM customer_churn
GROUP BY churned;

SELECT 
    CASE 
        WHEN login_frequency < 8 THEN 'Low Engagement'
        WHEN login_frequency BETWEEN 8 AND 12 THEN 'Medium'
        ELSE 'High'
    END AS engagement_level,
    ROUND(AVG(churned::NUMERIC) * 100, 2) AS churn_rate
FROM customer_churn
GROUP BY engagement_level
ORDER BY churn_rate DESC;

--What kind of low-engagement users are most at risk?
SELECT 
    country,
    ROUND(AVG(churned::NUMERIC) * 100, 2) AS churn_rate
FROM customer_churn
WHERE login_frequency < 8
GROUP BY country
ORDER BY churn_rate DESC;

--Q3 Do high spenders stay longer?
SELECT 
    churned,
    ROUND(AVG(total_purchases::NUMERIC),2) AS avg_purchases,
    ROUND(AVG(average_order_value::NUMERIC),2) AS avg_order_value,
    ROUND(AVG(lifetime_value::NUMERIC),2) AS avg_ltv
FROM customer_churn
GROUP BY churned;

--RECENCY 
SELECT 
    churned,
    ROUND(AVG(days_since_last_purchase::NUMERIC),2) AS avg_days_since_purchase
FROM customer_churn
GROUP BY churned;

--SEGMENTATION
--By Country
SELECT 
    country,
    COUNT(*) AS total_customers,
    ROUND(AVG(churned::NUMERIC) * 100, 2) AS churn_rate
FROM customer_churn
GROUP BY country
ORDER BY churn_rate DESC;

--By Gender
SELECT 
    gender,
    ROUND(AVG(churned::NUMERIC) * 100, 2) AS churn_rate
FROM customer_churn
GROUP BY gender;

--By Membership Duration
SELECT 
    membership_years,
    ROUND(AVG(churned::NUMERIC) * 100, 2) AS churn_rate
FROM customer_churn
GROUP BY membership_years
ORDER BY membership_years;

SELECT 
    churned,
    ROUND(AVG(cart_abandonment_rate::NUMERIC),2) AS avg_cart_abandonment
FROM customer_churn
GROUP BY churned;

SELECT 
    churned,
    ROUND(AVG(discount_usage_rate::NUMERIC),2) AS avg_discount_usage
FROM customer_churn
GROUP BY churned;

SELECT 
    churned,
    ROUND(AVG(customer_service_calls::NUMERIC),2) AS avg_support_calls
FROM customer_churn
GROUP BY churned;

--Segment + behavior together:
--Which countries have engagement problems
SELECT 
    country,
    churned,
    ROUND(AVG(login_frequency::NUMERIC),2) AS avg_logins
FROM customer_churn
GROUP BY country, churned
ORDER BY country;

select churned
from customer_churn
limit 20;