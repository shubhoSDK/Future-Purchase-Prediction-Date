SELECT
    p1.customer_id,
    p1.purchase_id,
    p1.purchase_date,
    MIN(p2.purchase_date) AS next_purchase_date,
    DATEDIFF(MIN(p2.purchase_date),p1.purchase_date ) AS days_until_next_purchase
FROM purchases AS p1
JOIN purchases AS p2
    ON p1.customer_id = p2.customer_id
   AND p2.purchase_date > p1.purchase_date
GROUP BY p1.customer_id, p1.purchase_id, p1.purchase_date
ORDER BY p1.customer_id,p1.purchase_date;
