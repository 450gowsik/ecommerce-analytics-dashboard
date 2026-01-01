-- =============================================
-- E-COMMERCE BUSINESS ANALYTICS QUERIES
-- Business Intelligence KPIs & Stakeholder Questions
-- =============================================

USE ecommerce_analytics;

-- =============================================
-- STAKEHOLDER QUESTION 1:
-- How many high-value customers do we have?
-- =============================================
SELECT 
    CASE 
        WHEN total_spent >= 200000 THEN 'Platinum (₹200K+)'
        WHEN total_spent >= 100000 THEN 'Gold (₹100K-200K)'
        WHEN total_spent >= 50000 THEN 'Silver (₹50K-100K)'
        ELSE 'Bronze (<₹50K)'
    END AS customer_segment,
    COUNT(*) AS customer_count
FROM (
    SELECT 
        c.customer_id,
        SUM(oi.quantity * oi.unit_price) AS total_spent
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id
) AS customer_totals
GROUP BY 
    CASE 
        WHEN total_spent >= 200000 THEN 'Platinum (₹200K+)'
        WHEN total_spent >= 100000 THEN 'Gold (₹100K-200K)'
        WHEN total_spent >= 50000 THEN 'Silver (₹50K-100K)'
        ELSE 'Bronze (<₹50K)'
    END
ORDER BY MIN(total_spent) DESC;


-- =============================================
-- STAKEHOLDER QUESTION 2:
-- Which city generates the highest revenue?
-- =============================================
SELECT 
    c.city,
    COUNT(DISTINCT c.customer_id) AS customers,
    SUM(oi.quantity * oi.unit_price) AS total_revenue,
    ROUND(SUM(oi.quantity * oi.unit_price) / COUNT(DISTINCT c.customer_id), 2) AS avg_revenue_per_customer
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.city
ORDER BY total_revenue DESC;


-- =============================================
-- STAKEHOLDER QUESTION 3:
-- What % of revenue comes from top 10% customers?
-- =============================================
WITH customer_revenue AS (
    SELECT 
        c.customer_id,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id
),
ranked AS (
    SELECT 
        customer_id,
        revenue,
        NTILE(10) OVER (ORDER BY revenue DESC) AS percentile_bucket
    FROM customer_revenue
)
SELECT 
    'Top 10% Customers' AS segment,
    COUNT(*) AS customer_count,
    SUM(revenue) AS segment_revenue,
    ROUND(SUM(revenue) * 100.0 / (SELECT SUM(revenue) FROM customer_revenue), 2) AS revenue_percentage
FROM ranked
WHERE percentile_bucket = 1
UNION ALL
SELECT 
    'Remaining 90% Customers' AS segment,
    COUNT(*) AS customer_count,
    SUM(revenue) AS segment_revenue,
    ROUND(SUM(revenue) * 100.0 / (SELECT SUM(revenue) FROM customer_revenue), 2) AS revenue_percentage
FROM ranked
WHERE percentile_bucket > 1;


-- =============================================
-- STAKEHOLDER QUESTION 4:
-- Which products should be promoted or discontinued?
-- =============================================
-- Products to PROMOTE (high margin, good sales)
SELECT 'PROMOTE' AS recommendation, 
    p.product_name,
    p.category,
    SUM(oi.quantity * oi.unit_price) AS revenue,
    COUNT(DISTINCT oi.order_id) AS order_count
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY revenue DESC
LIMIT 5;

-- Products to FIX/DISCONTINUE (low sales)
SELECT 'FIX/DISCONTINUE' AS recommendation,
    p.product_name,
    p.category,
    COALESCE(SUM(oi.quantity), 0) AS units_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS revenue
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY units_sold ASC
LIMIT 5;


-- =============================================
-- STAKEHOLDER QUESTION 5:
-- Are we growing month-over-month?
-- =============================================
WITH monthly AS (
    SELECT 
        DATE_FORMAT(o.order_date, '%Y-%m') AS month,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT 
    month,
    revenue,
    LAG(revenue) OVER (ORDER BY month) AS prev_month,
    CASE 
        WHEN LAG(revenue) OVER (ORDER BY month) IS NULL THEN 'N/A'
        WHEN revenue > LAG(revenue) OVER (ORDER BY month) THEN '📈 GROWING'
        WHEN revenue < LAG(revenue) OVER (ORDER BY month) THEN '📉 DECLINING'
        ELSE '➡️ STABLE'
    END AS trend,
    ROUND((revenue - LAG(revenue) OVER (ORDER BY month)) * 100.0 / 
          NULLIF(LAG(revenue) OVER (ORDER BY month), 0), 2) AS growth_pct
FROM monthly
ORDER BY month;


-- =============================================
-- EXECUTIVE DASHBOARD SUMMARY
-- One-stop view for leadership
-- =============================================
SELECT 
    (SELECT COUNT(DISTINCT customer_id) FROM customers) AS total_customers,
    (SELECT COUNT(DISTINCT order_id) FROM orders WHERE order_status = 'delivered') AS total_orders,
    (SELECT SUM(quantity * unit_price) FROM order_items oi 
     JOIN orders o ON oi.order_id = o.order_id 
     WHERE o.order_status = 'delivered') AS total_revenue,
    (SELECT COUNT(DISTINCT product_id) FROM products) AS total_products,
    (SELECT ROUND(AVG(total_amount), 2) FROM orders WHERE order_status = 'delivered') AS avg_order_value;


-- =============================================
-- KPI: AVERAGE ORDER VALUE (AOV) TREND
-- =============================================
SELECT 
    DATE_FORMAT(o.order_date, '%Y-%m') AS month,
    COUNT(DISTINCT o.order_id) AS orders,
    SUM(oi.quantity * oi.unit_price) AS revenue,
    ROUND(SUM(oi.quantity * oi.unit_price) / COUNT(DISTINCT o.order_id), 2) AS aov
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY month;
