show tables ;
SELECT * FROM customers LIMIT 5;
SELECT COUNT(*) FROM customers;
sELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM order_items;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM sellers;
SELECT COUNT(*) FROM order_payments;
select count(*) from  category_translation;

-- CHECK COUNTS OF ALL TABLES 

SELECT 'customers' AS table_name, COUNT(*) AS total_rows FROM customers
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'order_payments', COUNT(*) FROM order_payments
UNION ALL
SELECT 'sellers', COUNT(*) FROM sellers;


SELECT
    COUNT(*) AS customer_records,
    COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM customers;

SELECT COUNT(distinct   customer_unique_id)
FROM customers;

-- Based on the orders table in our project, try these three queries:

SELECT COUNT(*) FROM orders;
SELECT COUNT(order_delivered_customer_date) FROM orders;
SELECT COUNT(DISTINCT customer_id) FROM orders;

SELECT
    COUNT(*) AS total_orders,
    COUNT(order_delivered_customer_date) AS delivered_orders
FROM orders;

SELECT COUNT(*)
FROM orders
WHERE order_delivered_customer_date IS NULL;

SELECT COUNT(*)
FROM orders
WHERE order_delivered_customer_date IS NULL;

SELECT DISTINCT order_status
FROM orders;

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status;

SELECT
    COUNT(*)
FROM orders
WHERE order_delivered_customer_date = ''
UNION  ALL
SELECT
    COUNT(*)
FROM orders
WHERE order_delivered_customer_date = '0000-00-00 00:00:00';

-- clean the data before analysis  convert it to Null from blank.

UPDATE orders
SET order_delivered_customer_date = NULL
WHERE order_delivered_customer_date = '';

SELECT COUNT(*)
FROM orders
WHERE order_delivered_customer_date IS NULL;

SELECT COUNT(*) FROM orders
union all
SELECT COUNT(order_delivered_customer_date)
FROM orders
union all
select count(distinct order_delivered_customer_date) from orders ;

COMMIT ;

select * from orders ;
desc orders ;

-------- Step 1: Check Order Status Distribution 
   -- What percentage of orders were delivered, canceled, or still processing?
SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(COUNT(*) * 100 / (SELECT COUNT(*) FROM orders), 2) AS percentage
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

------ ----Monthly Order Trend
--------   A line chart immediately shows:  📈 Growth  📉 Decline   🔁 Seasonal patterns 📊 Peaks and dips


SELECT
    YEAR(order_purchase_timestamp) AS year,
    MONTH(order_purchase_timestamp) AS month,
    COUNT(*) AS total_orders
FROM orders
GROUP BY
    YEAR(order_purchase_timestamp),
    MONTH(order_purchase_timestamp) 
   ORDER BY total_orders DESC  ;--  gives us which month has highest orders 
   -- limit 1 ; --  if we  have to find only one month and year 
   -- ORDER BY   year, month  ;
    
    --
    
    
    select * from orders ;
    -- select year(count(order_purchase_timestamp)) from orders  ;
    select  distinct year(order_purchase_timestamp)  from orders ;
    
    
    -- Step 3: Top 10 Customer States 
    --                                 Business Question
--                                      Which states have the most customers?
--                                     Power BI Visual: Horizontal Bar Chart
    select * from customers ;
    
    select customer_state ,
    count(distinct customer_state) as total_customer_state 
    from customers 
    group by customer_state 
    order by total_customer_state  desc 
    limit 10 ;
    
    select customer_city ,
    count(distinct customer_city) as total_customer_city
    from customers 
    group by customer_city
    order by total_customer_city  desc 
      limit 10 ;
    -- Extra knowledge 
    SELECT
    customer_state,
    COUNT(DISTINCT customer_unique_id) as unique_id
FROM customers
GROUP BY customer_state 
 order by unique_id    desc ; 
 
 -- Step 4: Top 10 Sellers
  --                      Power BI Visual: Bar Chart 
  
 select * from order_items ;
 select seller_id ,count(*) as Product_sold
 from order_items 
 group by seller_id 
 order by Product_sold desc;
 
 commit ;