SELECT   
    p.category as category, 
    COUNT(DISTINCT t.product_id), 
    SUM(total_amount) total_revenue
FROM transactions t  
JOIN products p  
ON t.product_id = p.product_id 
AND in_stock = True 
GROUP BY p.category 
ORDER BY total_revenue DESC 



