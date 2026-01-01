-- =============================================
-- E-COMMERCE BUSINESS ANALYTICS QUERIES
-- Core Revenue & Trend Analysis
-- =============================================

USE ecommerce_analytics;

-- =============================================
-- 1. DAILY REVENUE
-- Shows revenue generated each day
-- =============================================
SELECT 
    DATE(o.order_date) AS day,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.unit_price) AS daily_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY DATE(o.order_date)
ORDER BY day;


-- =============================================
-- 2. MONTHLY REVENUE
-- Aggregated monthly performance
-- =============================================
SELECT 
    YEAR(o.order_date) AS year,
    MONTH(o.order_date) AS month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.unit_price) AS monthly_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY YEAR(o.order_date), MONTH(o.order_date)
ORDER BY year, month;


-- =============================================
-- 3. MONTHLY REVENUE WITH GROWTH PERCENTAGE
-- Uses Window Functions (LAG) for trend analysis
-- =============================================
WITH monthly_revenue AS (
    SELECT 
        DATE_FORMAT(o.order_date, '%Y-%m') AS month,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT
    month,
    revenue,
    LAG(revenue) OVER (ORDER BY month) AS prev_month_revenue,
    ROUND(
        (revenue - LAG(revenue) OVER (ORDER BY month)) * 100.0 
        / NULLIF(LAG(revenue) OVER (ORDER BY month), 0), 2
    ) AS growth_pct
FROM monthly_revenue
ORDER BY month;


-- =============================================
-- 4. QUARTERLY REVENUE ANALYSIS
-- High-level business performance view
-- =============================================
SELECT 
    YEAR(o.order_date) AS year,
    QUARTER(o.order_date) AS quarter,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT o.customer_id) AS unique_customers,
    SUM(oi.quantity * oi.unit_price) AS quarterly_revenue,
    ROUND(AVG(o.total_amount), 2) AS avg_order_value
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY YEAR(o.order_date), QUARTER(o.order_date)
ORDER BY year, quarter;


-- =============================================
-- 5. CUMULATIVE REVENUE (RUNNING TOTAL)
-- Shows business growth over time
-- =============================================
WITH monthly_revenue AS (
    SELECT 
        DATE_FORMAT(o.order_date, '%Y-%m') AS month,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT
    month,
    revenue AS monthly_revenue,
    SUM(revenue) OVER (ORDER BY month) AS cumulative_revenue
FROM monthly_revenue;
