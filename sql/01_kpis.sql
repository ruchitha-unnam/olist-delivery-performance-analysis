USE olist_db;
SELECT COUNT(*) AS orders_measured,
       SUM(is_late) AS late_orders,
       ROUND(100 * SUM(is_late) / COUNT(*), 2) AS late_pct,
       ROUND(AVG(delivery_days), 2) AS avg_delivery_days
FROM (
  SELECT DATEDIFF(order_delivered_customer_date, order_purchase_timestamp) AS delivery_days,
         CASE WHEN DATEDIFF(order_delivered_customer_date, order_estimated_delivery_date) > 0
              THEN 1 ELSE 0 END AS is_late
  FROM orders
  WHERE order_status = 'delivered' AND order_delivered_customer_date IS NOT NULL
) t;