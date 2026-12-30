USE olist_db;
SELECT c.customer_state, COUNT(*) AS orders_measured,
       ROUND(100*AVG(d.is_late),2) AS late_pct,
       ROUND(AVG(d.delivery_days),1) AS avg_days,
       RANK() OVER (ORDER BY AVG(d.is_late) DESC) AS late_rank
FROM delivered_orders d
JOIN customers c ON c.customer_id = d.customer_id
GROUP BY c.customer_state HAVING COUNT(*) >= 500
ORDER BY late_rank;