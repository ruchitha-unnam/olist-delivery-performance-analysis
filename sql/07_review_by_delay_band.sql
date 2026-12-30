USE olist_db;
SELECT CASE WHEN d.delay_days <= 0 THEN '1 On time or early'
            WHEN d.delay_days <= 3 THEN '2 Late 1-3 days'
            WHEN d.delay_days <= 7 THEN '3 Late 4-7 days'
            ELSE '4 Late 8+ days' END AS delivery_band,
       COUNT(*) AS reviews, ROUND(AVG(r.review_score),2) AS avg_review_score
FROM delivered_orders d
JOIN order_reviews r ON r.order_id = d.order_id
GROUP BY delivery_band ORDER BY delivery_band;