-------Data cleaning 
-----product_category_name_translation TABLE


select *from [dbo].[product_category_name_translation]

DELETE FROM [dbo].[product_category_name_translation]
WHERE Product_category1 = 'product_category_name'

UPDATE [dbo].[product_category_name_translation]
SET 
    Product_category1 = TRIM(Product_category1),
    Product_category2 = TRIM(Product_category2);

UPDATE [dbo].[product_category_name_translation]
SET Product_category1 = NULL WHERE Product_category1 = '';

UPDATE [dbo].[product_category_name_translation]
SET Product_category2 = NULL WHERE Product_category2 = '';

----olist_sellers_dataset TABLE 

UPDATE [dbo].[olist_sellers_dataset]
SET 
    seller_id = TRIM(seller_id),
    seller_city = TRIM(seller_city),
    seller_state = TRIM(seller_state);

UPDATE [dbo].[olist_sellers_dataset] SET seller_city = NULL WHERE seller_city = '';
UPDATE [dbo].[olist_sellers_dataset] SET seller_state = NULL WHERE seller_state = '';

UPDATE [dbo].[olist_sellers_dataset]
SET 
    seller_city = UPPER(seller_city),
    seller_state = UPPER(seller_state);

---[dbo].[olist_products_dataset] TABLE

UPDATE [dbo].[olist_products_dataset]
SET
   product_id = TRIM(product_id),
   product_category_name = TRIM(product_category_name)

UPDATE [dbo].[olist_products_dataset]
SET product_category_name = NULL 
WHERE product_category_name = '';

---[dbo].[olist_orders_dataset] TABLE

UPDATE [dbo].[olist_orders_dataset]
SET 
    order_id = TRIM(order_id),
    customer_id = TRIM(customer_id),
    order_status = UPPER(TRIM(order_status));

UPDATE [dbo].[olist_orders_dataset] SET order_approved_at = NULL WHERE order_approved_at = '';
UPDATE [dbo].[olist_orders_dataset] SET order_delivered_carrier_date = NULL WHERE order_delivered_carrier_date = '';
UPDATE [dbo].[olist_orders_dataset] SET order_delivered_customer_date = NULL WHERE order_delivered_customer_date = '';

--------- [dbo].[olist_order_reviews_dataset] TABLE

UPDATE [dbo].[olist_order_reviews_dataset]
SET 
    review_id = TRIM(review_id),
    order_id = TRIM(order_id);

UPDATE [dbo].[olist_order_reviews_dataset]
SET 
    review_comment_title = TRIM(review_comment_title),
    review_comment_message = TRIM(review_comment_message);

UPDATE [dbo].[olist_order_reviews_dataset] 
SET review_comment_title = NULL WHERE review_comment_title = '';

UPDATE [dbo].[olist_order_reviews_dataset] 
SET review_comment_message = NULL WHERE review_comment_message = '';

---[dbo].[olist_order_payments_dataset]TABLE

update [dbo].[olist_order_payments_dataset]
set 
order_id = trim(order_id),
payment_type = trim(payment_type),
payment_value = CAST(ROUND(payment_value, 2) AS DECIMAL(10,2))

UPDATE [dbo].[olist_order_payments_dataset] 
SET payment_type = NULL WHERE payment_type = '';

---[dbo].[olist_order_items_dataset]

update [dbo].[olist_order_items_dataset]
set 
order_id = trim(order_id),
product_id = trim(product_id),
seller_id = trim(seller_id),
price = CAST(ROUND(price, 2) AS DECIMAL(10,2)),
freight_value = CAST(ROUND(freight_value, 2) AS DECIMAL(10,2))

----[dbo].[olist_geolocation_dataset]

UPDATE [dbo].[olist_geolocation_dataset]
SET 
    geolocation_zip_code_prefix = TRIM(geolocation_zip_code_prefix),
    geolocation_city = UPPER(TRIM(geolocation_city)),
    geolocation_state = UPPER(TRIM(geolocation_state));

UPDATE [dbo].[olist_geolocation_dataset]
SET geolocation_city = 'SAO PAULO'
WHERE geolocation_city = 'SÃO PAULO';

-------[dbo].[olist_customers_dataset]

UPDATE [dbo].[olist_customers_dataset]
SET 
    customer_id = TRIM(customer_id),
    customer_unique_id = TRIM(customer_unique_id),
    customer_zip_code_prefix = TRIM(customer_zip_code_prefix),
    customer_city = UPPER(TRIM(customer_city)),
    customer_state = UPPER(TRIM(customer_state));

UPDATE [dbo].[olist_customers_dataset] SET customer_city = NULL WHERE customer_city = '';
UPDATE [dbo].[olist_customers_dataset] SET customer_state = NULL WHERE customer_state = '';

