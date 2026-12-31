SELECT
    *
FROM (
  SELECT
    product_name, 
    category, 
    price, 
    avg(price) over(partition by category) avg_price
  FROM products
)T 
WHERE price > avg_price







