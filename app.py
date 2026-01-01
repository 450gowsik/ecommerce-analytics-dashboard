"""
E-Commerce Analytics Dashboard
Flask Backend - Connects SQL to UI
"""

from flask import Flask, render_template, jsonify
import mysql.connector
from mysql.connector import pooling

app = Flask(__name__)

# Database connection pool
db_config = {
    "host": "localhost",
    "user": "root",
    "password": "gowsik",
    "database": "ecommerce_analytics"
}

connection_pool = pooling.MySQLConnectionPool(
    pool_name="ecommerce_pool",
    pool_size=5,
    **db_config
)

def get_db():
    """Get database connection from pool"""
    return connection_pool.get_connection()


# ============================================
# MAIN DASHBOARD ROUTE
# ============================================
@app.route("/")
def dashboard():
    conn = get_db()
    cursor = conn.cursor(dictionary=True)
    
    # KPI Summary
    cursor.execute("""
        SELECT 
            COUNT(DISTINCT customer_id) AS total_customers,
            COUNT(DISTINCT order_id) AS total_orders,
            SUM(total_amount) AS total_revenue,
            AVG(total_amount) AS avg_order_value
        FROM orders
    """)
    kpis = cursor.fetchone()
    
    # Monthly Revenue Trend
    cursor.execute("""
        SELECT 
            DATE_FORMAT(order_date, '%Y-%m') AS month,
            SUM(total_amount) AS revenue,
            COUNT(*) AS order_count
        FROM orders
        GROUP BY DATE_FORMAT(order_date, '%Y-%m')
        ORDER BY month
    """)
    monthly_revenue = cursor.fetchall()
    
    # Top 5 Products by Revenue
    cursor.execute("""
        SELECT 
            p.product_name,
            SUM(oi.quantity * oi.unit_price) AS revenue,
            SUM(oi.quantity) AS units_sold
        FROM order_items oi
        JOIN products p ON oi.product_id = p.product_id
        GROUP BY p.product_id, p.product_name
        ORDER BY revenue DESC
        LIMIT 5
    """)
    top_products = cursor.fetchall()
    
    # Revenue by Category
    cursor.execute("""
        SELECT 
            p.category,
            SUM(oi.quantity * oi.unit_price) AS revenue
        FROM order_items oi
        JOIN products p ON oi.product_id = p.product_id
        GROUP BY p.category
        ORDER BY revenue DESC
    """)
    category_revenue = cursor.fetchall()
    
    # Top 5 Customers
    cursor.execute("""
        SELECT 
            c.name,
            c.city,
            COUNT(o.order_id) AS orders,
            SUM(o.total_amount) AS total_spent
        FROM customers c
        JOIN orders o ON c.customer_id = o.customer_id
        GROUP BY c.customer_id, c.name, c.city
        ORDER BY total_spent DESC
        LIMIT 5
    """)
    top_customers = cursor.fetchall()
    
    # Order Status Distribution
    cursor.execute("""
        SELECT 
            order_status,
            COUNT(*) AS count
        FROM orders
        GROUP BY order_status
    """)
    order_status = cursor.fetchall()
    
    # Recent Orders
    cursor.execute("""
        SELECT 
            o.order_id,
            c.name AS customer_name,
            o.order_date,
            o.order_status,
            o.total_amount
        FROM orders o
        JOIN customers c ON o.customer_id = c.customer_id
        ORDER BY o.order_date DESC
        LIMIT 10
    """)
    recent_orders = cursor.fetchall()
    
    cursor.close()
    conn.close()
    
    return render_template("dashboard.html",
        kpis=kpis,
        monthly_revenue=monthly_revenue,
        top_products=top_products,
        category_revenue=category_revenue,
        top_customers=top_customers,
        order_status=order_status,
        recent_orders=recent_orders
    )


# ============================================
# API ENDPOINTS (for AJAX calls)
# ============================================
@app.route("/api/revenue")
def api_revenue():
    conn = get_db()
    cursor = conn.cursor(dictionary=True)
    cursor.execute("""
        SELECT 
            DATE_FORMAT(order_date, '%Y-%m') AS month,
            SUM(total_amount) AS revenue
        FROM orders
        GROUP BY DATE_FORMAT(order_date, '%Y-%m')
        ORDER BY month
    """)
    data = cursor.fetchall()
    cursor.close()
    conn.close()
    return jsonify(data)


@app.route("/api/categories")
def api_categories():
    conn = get_db()
    cursor = conn.cursor(dictionary=True)
    cursor.execute("""
        SELECT 
            p.category,
            SUM(oi.quantity * oi.unit_price) AS revenue
        FROM order_items oi
        JOIN products p ON oi.product_id = p.product_id
        GROUP BY p.category
    """)
    data = cursor.fetchall()
    cursor.close()
    conn.close()
    return jsonify(data)


if __name__ == "__main__":
    print("=" * 50)
    print("  E-Commerce Analytics Dashboard")
    print("  Open: http://127.0.0.1:5000")
    print("=" * 50)
    app.run(debug=True)
