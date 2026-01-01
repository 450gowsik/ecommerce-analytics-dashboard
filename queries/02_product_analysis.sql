-- =============================================
-- E-COMMERCE BUSINESS ANALYTICS QUERIES
-- Product Performance Analysis
-- =============================================

USE ecommerce_analytics;

-- =============================================
-- 1. TOP 10 PRODUCTS BY REVENUE
-- Identifies best-selling products
-- =============================================
SELECT 
    p.product_id,
    p.product_name,
    p.category,
    COUNT(DISTINCT oi.order_id) AS times_ordered,
    SUM(oi.quantity) AS total_units_sold,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_revenue DESC
LIMIT 10;


-- =============================================
-- 2. BOTTOM 10 PRODUCTS (LOW PERFORMERS)
-- Products that need marketing attention or removal
-- =============================================
SELECT 
    p.product_id,
    p.product_name,
    p.category,
    COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_revenue
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_units_sold ASC
LIMIT 10;


-- =============================================
-- 3. CATEGORY-WISE REVENUE BREAKDOWN
-- Which categories drive the most sales?
-- =============================================
SELECT 
    p.category,
    COUNT(DISTINCT p.product_id) AS num_products,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.unit_price) AS category_revenue,
    ROUND(AVG(oi.quantity * oi.unit_price), 2) AS avg_order_item_value
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;


-- =============================================
-- 4. CATEGORY CONTRIBUTION TO TOTAL REVENUE
-- What % of revenue each category contributes
-- =============================================
WITH category_revenue AS (
    SELECT 
        p.category,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM products p
    JOIN order_items oi ON p.product_id = oi.product_id
    GROUP BY p.category
),
total AS (
    SELECT SUM(revenue) AS total_revenue FROM category_revenue
)
SELECT 
    cr.category,
    cr.revenue,
    ROUND(cr.revenue * 100.0 / t.total_revenue, 2) AS revenue_percentage
FROM category_revenue cr
CROSS JOIN total t
ORDER BY cr.revenue DESC;


-- =============================================
-- 5. PRODUCT RANKING WITHIN CATEGORIES
-- Uses RANK() window function
-- =============================================
WITH product_sales AS (
    SELECT 
        p.product_id,
        p.product_name,
        p.category,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM products p
    JOIN order_items oi ON p.product_id = oi.product_id
    GROUP BY p.product_id, p.product_name, p.category
)
SELECT 
    product_id,
    product_name,
    category,
    revenue,
    RANK() OVER (PARTITION BY category ORDER BY revenue DESC) AS category_rank
FROM product_sales
ORDER BY category, category_rank;


-- =============================================
-- 6. PRODUCTS NEVER SOLD
-- Inventory that might need attention
-- =============================================
SELECT 
    p.product_id,
    p.product_name,
    p.category,
    p.price
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.order_item_id IS NULL;


-- =============================================
-- 7. MONTHLY PRODUCT PERFORMANCE TREND
-- Track how product sales change over time
-- =============================================
SELECT 
    DATE_FORMAT(o.order_date, '%Y-%m') AS month,
    p.product_name,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.unit_price) AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE p.product_id IN (1, 2, 3)  -- Top 3 products
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m'), p.product_name
ORDER BY month, revenue DESC;
