USE olist_db;
WITH m AS (
  SELECT DATE_FORMAT(order_purchase_timestamp,'%Y-%m') AS order_month,
         ROUND(100*AVG(is_late),2) AS late_pct
  FROM delivered_orders
  GROUP BY order_month HAVING COUNT(*) >= 500)
SELECT order_month, late_pct,
       LAG(late_pct) OVER (ORDER BY order_month) AS prev_late_pct,
       ROUND(late_pct - LAG(late_pct) OVER (ORDER BY order_month),2) AS change_pts
FROM m ORDER BY order_month;