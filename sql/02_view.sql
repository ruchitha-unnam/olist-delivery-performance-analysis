USE olist_db;
CREATE OR REPLACE VIEW delivered_orders AS
SELECT order_id, customer_id, order_purchase_timestamp,
       DATEDIFF(order_delivered_customer_date, order_purchase_timestamp) AS delivery_days,
       DATEDIFF(order_delivered_customer_date, order_estimated_delivery_date) AS delay_days,
       CASE WHEN DATEDIFF(order_delivered_customer_date, order_estimated_delivery_date) > 0
            THEN 1 ELSE 0 END AS is_late
FROM orders
WHERE order_status = 'delivered' AND order_delivered_customer_date IS NOT NULL;