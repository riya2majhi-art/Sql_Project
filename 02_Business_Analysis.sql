use [Brazilian_Dataset]

--1. Executive Sales & Revenue Metrics
SELECT 
    ROUND(SUM(i.price), 2) AS total_revenue,
    ROUND(SUM(i.freight_value), 2) AS total_freight_cost,
    ROUND(AVG(i.price), 2) AS avg_item_price
FROM dbo.olist_orders_dataset o
JOIN dbo.olist_order_items_dataset i ON o.order_id = i.order_id
WHERE o.order_status = 'DELIVERED';

--Monthly revenue trend
SELECT 
    FORMAT(CAST(o.order_purchase_timestamp AS DATE), 'yyyy-MM') AS order_month,
    ROUND(SUM(i.price), 2) AS monthly_revenue,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM dbo.olist_orders_dataset o
JOIN dbo.olist_order_items_dataset i ON o.order_id = i.order_id
WHERE o.order_status = 'DELIVERED'
GROUP BY FORMAT(CAST(o.order_purchase_timestamp AS DATE), 'yyyy-MM')
ORDER BY order_month;

--Rate of cancelation percentage and Lost Revenue
SELECT 
    ROUND(COUNT(CASE WHEN o.order_status = 'CANCELED' THEN 1 END) * 100.0 / COUNT(*), 2) AS cancellation_rate_pct,
    ROUND(SUM(CASE WHEN o.order_status = 'CANCELED' THEN i.price END), 2) AS lost_revenue
FROM dbo.olist_orders_dataset o
LEFT JOIN dbo.olist_order_items_dataset i ON o.order_id = i.order_id;

--Top 5 States with Highest orders
SELECT TOP 5
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT c.customer_unique_id) AS unique_customers
FROM dbo.olist_customers_dataset c
JOIN dbo.olist_orders_dataset o ON c.customer_id = o.customer_id
GROUP BY c.customer_state
ORDER BY total_orders DESC;

--Customer Retention Rate
WITH CustomerOrderCounts AS (
    SELECT 
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM dbo.olist_customers_dataset c
    JOIN dbo.olist_orders_dataset o ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
)
SELECT 
    SUM(CASE WHEN total_orders > 1 THEN 1 ELSE 0 END) AS repeat_customers,
    SUM(CASE WHEN total_orders = 1 THEN 1 ELSE 0 END) AS single_order_customers,
    ROUND(SUM(CASE WHEN total_orders > 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS repeat_customer_pct
FROM CustomerOrderCounts;

--Top 5 cities with Highest Order
SELECT TOP 5
    c.customer_city,
    COUNT(DISTINCT c.customer_unique_id) AS total_customers,
    ROUND(SUM(i.price) / COUNT(DISTINCT c.customer_unique_id), 2) AS avg_spend_per_customer
FROM dbo.olist_customers_dataset c
JOIN dbo.olist_orders_dataset o ON c.customer_id = o.customer_id
JOIN dbo.olist_order_items_dataset i ON o.order_id = i.order_id
GROUP BY c.customer_city
ORDER BY total_customers DESC;

--Product & Category Performance
SELECT TOP 5
    COALESCE(t.Product_category2, p.product_category_name, 'Unknown') AS category_english,
    COUNT(DISTINCT i.order_id) AS total_orders,
    ROUND(SUM(i.price), 2) AS total_revenue
FROM dbo.olist_order_items_dataset i
JOIN dbo.olist_products_dataset p ON i.product_id = p.product_id
LEFT JOIN dbo.product_category_name_translation t ON p.product_category_name = t.Product_category1
GROUP BY COALESCE(t.Product_category2, p.product_category_name, 'Unknown')
ORDER BY total_revenue DESC;

--Top 3 highest-rated product categories
SELECT TOP 3
    COALESCE(t.Product_category2, p.product_category_name, 'Unknown') AS category_english,
    COUNT(r.review_id) AS review_count,
    ROUND(AVG(CAST(r.review_score AS FLOAT)), 2) AS avg_rating
FROM dbo.olist_order_items_dataset i
JOIN dbo.olist_products_dataset p ON i.product_id = p.product_id
LEFT JOIN dbo.product_category_name_translation t ON p.product_category_name = t.Product_category1
JOIN dbo.olist_order_reviews_dataset r ON i.order_id = r.order_id
GROUP BY COALESCE(t.Product_category2, p.product_category_name, 'Unknown')
HAVING COUNT(r.review_id) >= 100
ORDER BY avg_rating DESC;

--Payment type and the values 
SELECT 
    payment_type,
    COUNT(DISTINCT order_id) AS transaction_count,
    ROUND(SUM(payment_value), 2) AS total_payment_value,
    ROUND(SUM(payment_value) * 100.0 / SUM(SUM(payment_value)) OVER(), 2) AS value_share_pct
FROM dbo.olist_order_payments_dataset
WHERE payment_type IS NOT NULL
GROUP BY payment_type
ORDER BY total_payment_value DESC;

--Delivery & Logistics SLAs
SELECT 
    ROUND(AVG(DATEDIFF(day, CAST(order_purchase_timestamp AS DATETIME), CAST(order_delivered_customer_date AS DATETIME))), 1) AS avg_actual_days,
    ROUND(AVG(DATEDIFF(day, CAST(order_purchase_timestamp AS DATETIME), CAST(order_estimated_delivery_date AS DATETIME))), 1) AS avg_estimated_days
FROM dbo.olist_orders_dataset
WHERE order_status = 'DELIVERED' 
  AND order_delivered_customer_date IS NOT NULL;

--Percentage of Late order deliver 
SELECT 
    COUNT(CASE WHEN CAST(order_delivered_customer_date AS DATE) > CAST(order_estimated_delivery_date AS DATE) THEN 1 END) AS late_orders,
    COUNT(*) AS total_delivered_orders,
    ROUND(COUNT(CASE WHEN CAST(order_delivered_customer_date AS DATE) > CAST(order_estimated_delivery_date AS DATE) THEN 1 END) * 100.0 / COUNT(*), 2) AS late_delivery_pct
FROM dbo.olist_orders_dataset
WHERE order_status = 'DELIVERED' 
  AND order_delivered_customer_date IS NOT NULL;

 --1 star vs 5 star reviews
SELECT 
    ROUND(COUNT(CASE WHEN review_score = 1 THEN 1 END) * 100.0 / COUNT(*), 2) AS pct_1_star,
    ROUND(COUNT(CASE WHEN review_score = 5 THEN 1 END) * 100.0 / COUNT(*), 2) AS pct_5_star
FROM dbo.olist_order_reviews_dataset;

--dELIVERY AND Shipping perfomamnce
SELECT 
    AVG(DATEDIFF(day, order_purchase_timestamp, order_delivered_customer_date)) AS avg_delivery_days
FROM dbo.olist_orders_dataset
WHERE order_status = 'DELIVERED';

--Count of Late deliveries

SELECT 
    COUNT(order_id) AS late_orders
FROM dbo.olist_orders_dataset
WHERE order_delivered_customer_date > order_estimated_delivery_date;

--Number of reviews by star rating 
SELECT 
    review_score, 
    COUNT(review_id) AS review_count
FROM dbo.olist_order_reviews_dataset
GROUP BY review_score
ORDER BY review_score DESC;

