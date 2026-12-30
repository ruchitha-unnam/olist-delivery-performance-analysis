USE olist_db;
SELECT p.product_category_name AS category,
       COUNT(DISTINCT d.order_id) AS orders_measured,
       ROUND(100*COUNT(DISTINCT CASE WHEN d.is_late=1 THEN d.order_id END)
             / COUNT(DISTINCT d.order_id),2) AS late_pct
FROM delivered_orders d
JOIN order_items oi ON oi.order_id = d.order_id
JOIN products p ON p.product_id = oi.product_id
WHERE p.product_category_name IS NOT NULL
GROUP BY p.product_category_name HAVING COUNT(DISTINCT d.order_id) >= 300
ORDER BY late_pct DESC LIMIT 10;