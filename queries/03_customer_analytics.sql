-- =============================================
-- E-COMMERCE BUSINESS ANALYTICS QUERIES
-- Customer Analytics (LTV, Segmentation, Churn Risk)
-- =============================================

USE ecommerce_analytics;

-- =============================================
-- 1. CUSTOMER LIFETIME VALUE (LTV)
-- Total revenue from each customer
-- =============================================
SELECT 
    c.customer_id,
    c.name,
    c.email,
    c.city,
    c.signup_date,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.unit_price) AS lifetime_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_id, c.name, c.email, c.city, c.signup_date
ORDER BY lifetime_value DESC;


-- =============================================
-- 2. TOP 10 HIGHEST VALUE CUSTOMERS
-- VIP customers for special treatment
-- =============================================
SELECT 
    c.customer_id,
    c.name,
    c.city,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.unit_price) AS lifetime_value,
    ROUND(SUM(oi.quantity * oi.unit_price) / COUNT(DISTINCT o.order_id), 2) AS avg_order_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_id, c.name, c.city
ORDER BY lifetime_value DESC
LIMIT 10;


-- =============================================
-- 3. REVENUE FROM TOP 10% CUSTOMERS
-- Pareto Analysis (80/20 rule check)
-- =============================================
WITH customer_revenue AS (
    SELECT 
        c.customer_id,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_id
),
ranked AS (
    SELECT 
        customer_id,
        revenue,
        NTILE(10) OVER (ORDER BY revenue DESC) AS decile
    FROM customer_revenue
),
total AS (
    SELECT SUM(revenue) AS total_revenue FROM customer_revenue
)
SELECT 
    ROUND(SUM(r.revenue) * 100.0 / t.total_revenue, 2) AS top_10_percent_revenue_share
FROM ranked r
CROSS JOIN total t
WHERE r.decile = 1;


-- =============================================
-- 4. CUSTOMER SEGMENTATION BY SPEND
-- Bronze, Silver, Gold, Platinum tiers
-- =============================================
WITH customer_revenue AS (
    SELECT 
        c.customer_id,
        c.name,
        SUM(oi.quantity * oi.unit_price) AS total_spent
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_id, c.name
)
SELECT 
    customer_id,
    name,
    total_spent,
    CASE 
        WHEN total_spent >= 200000 THEN 'Platinum'
        WHEN total_spent >= 100000 THEN 'Gold'
        WHEN total_spent >= 50000 THEN 'Silver'
        ELSE 'Bronze'
    END AS customer_tier
FROM customer_revenue
ORDER BY total_spent DESC;


-- =============================================
-- 5. CUSTOMER TIER SUMMARY
-- Count and revenue by segment
-- =============================================
WITH customer_revenue AS (
    SELECT 
        c.customer_id,
        SUM(oi.quantity * oi.unit_price) AS total_spent
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_id
),
segmented AS (
    SELECT 
        customer_id,
        total_spent,
        CASE 
            WHEN total_spent >= 200000 THEN 'Platinum'
            WHEN total_spent >= 100000 THEN 'Gold'
            WHEN total_spent >= 50000 THEN 'Silver'
            ELSE 'Bronze'
        END AS tier
    FROM customer_revenue
)
SELECT 
    tier,
    COUNT(*) AS customer_count,
    SUM(total_spent) AS tier_revenue,
    ROUND(AVG(total_spent), 2) AS avg_customer_value
FROM segmented
GROUP BY tier
ORDER BY tier_revenue DESC;


-- =============================================
-- 6. CHURN RISK ANALYSIS
-- Customers who haven't ordered recently
-- =============================================
SELECT 
    c.customer_id,
    c.name,
    c.email,
    c.city,
    MAX(o.order_date) AS last_order_date,
    DATEDIFF('2023-12-31', MAX(o.order_date)) AS days_since_last_order,
    COUNT(o.order_id) AS total_orders,
    CASE 
        WHEN DATEDIFF('2023-12-31', MAX(o.order_date)) > 180 THEN 'High Risk'
        WHEN DATEDIFF('2023-12-31', MAX(o.order_date)) > 90 THEN 'Medium Risk'
        ELSE 'Active'
    END AS churn_status
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name, c.email, c.city
HAVING MAX(o.order_date) IS NOT NULL
ORDER BY days_since_last_order DESC;


-- =============================================
-- 7. CITY-WISE REVENUE ANALYSIS
-- Geographic performance insights
-- =============================================
SELECT 
    c.city,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.unit_price) AS city_revenue,
    ROUND(SUM(oi.quantity * oi.unit_price) / COUNT(DISTINCT c.customer_id), 2) AS revenue_per_customer
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.city
ORDER BY city_revenue DESC;


-- =============================================
-- 8. CUSTOMER COHORT ANALYSIS
-- Performance by signup month
-- =============================================
SELECT 
    DATE_FORMAT(c.signup_date, '%Y-%m') AS cohort_month,
    COUNT(DISTINCT c.customer_id) AS customers_acquired,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.unit_price) AS cohort_revenue,
    ROUND(SUM(oi.quantity * oi.unit_price) / COUNT(DISTINCT c.customer_id), 2) AS ltv_per_customer
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY DATE_FORMAT(c.signup_date, '%Y-%m')
ORDER BY cohort_month;


-- =============================================
-- 9. REPEAT CUSTOMER ANALYSIS
-- How many customers order more than once?
-- =============================================
WITH customer_orders AS (
    SELECT 
        customer_id,
        COUNT(DISTINCT order_id) AS order_count
    FROM orders
    WHERE order_status = 'delivered'
    GROUP BY customer_id
)
SELECT 
    CASE 
        WHEN order_count = 1 THEN 'One-time'
        WHEN order_count BETWEEN 2 AND 3 THEN 'Repeat (2-3)'
        WHEN order_count BETWEEN 4 AND 5 THEN 'Loyal (4-5)'
        ELSE 'VIP (6+)'
    END AS customer_type,
    COUNT(*) AS customer_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_orders), 2) AS percentage
FROM customer_orders
GROUP BY 
    CASE 
        WHEN order_count = 1 THEN 'One-time'
        WHEN order_count BETWEEN 2 AND 3 THEN 'Repeat (2-3)'
        WHEN order_count BETWEEN 4 AND 5 THEN 'Loyal (4-5)'
        ELSE 'VIP (6+)'
    END
ORDER BY customer_count DESC;
