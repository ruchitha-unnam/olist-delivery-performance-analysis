USE olist_db;
SELECT DATE_FORMAT(order_purchase_timestamp,'%Y-%m') AS order_month,
       COUNT(*) AS orders_measured,
       ROUND(100*AVG(is_late),2) AS late_pct,
       ROUND(AVG(delivery_days),1) AS avg_days
FROM delivered_orders
GROUP BY order_month HAVING COUNT(*) >= 500
ORDER BY order_month;