--   Business Analytics with SQL Joins 
--         Which product categories generate the highest revenue? 
--            Business Question Answered
--     This helps the business:
--                          Decide which categories deserve more marketing
--                           Prioritize inventory.
--                           Identify underperforming categories.
--                          Optimize product assortment.
--                          This is exactly the type of insight an executive dashboard should provide.

select * from products ;
select * from order_items ;
select * from category_translation ;

select pct.product_category_name_english ,
round(sum(oi.price),2) as total_revenue 
from order_items oi
join products p
on oi.product_id =p.product_id 
JOIN category_translation pct
-- ON p.product_category_name = pct.product_category_name
ON p.product_category_name = pct.product_category_name_english
group by pct.product_category_name_english
order by total_revenue desc ;

SELECT COUNT(*) AS total_categories
FROM (
    SELECT
        pct.product_category_name_english,
        ROUND(SUM(oi.price),2) AS total_revenue
    FROM order_items oi
    JOIN products p
        ON oi.product_id = p.product_id
    JOIN category_translation pct
        ON p.product_category_name = pct.product_category_name_english
    GROUP BY pct.product_category_name_english
) t;

SELECT COUNT(*) 
FROM category_translation ;
DESCRIBE category_translation;
SHOW COLUMNS FROM category_translation;

ALTER TABLE category_translation
CHANGE COLUMN `ï»¿product_category_name`
product_category_name TEXT;

SELECT
    pct.product_category_name_english,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
JOIN category_translation pct
    ON p.product_category_name = pct.product_category_name
GROUP BY pct.product_category_name_english
ORDER BY total_revenue DESC;


