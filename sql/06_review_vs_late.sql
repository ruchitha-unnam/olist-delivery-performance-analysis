USE olist_db;
SELECT d.is_late, COUNT(*) AS reviews, ROUND(AVG(r.review_score),2) AS avg_review_score
FROM delivered_orders d
JOIN order_reviews r ON r.order_id = d.order_id
GROUP BY d.is_late;