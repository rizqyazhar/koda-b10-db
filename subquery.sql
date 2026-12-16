-- 1
SELECT product_name, price                 
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);

UPDATE products
SET price = 700
WHERE product_id = 3

-- 2
SELECT t1.customer_id, t1.amount
FROM transactions t1
WHERE t1.amount > (
    SELECT AVG(t2.amount)
    FROM transactions t2
    WHERE t2.customer_id = t1.customer_id
    GROUP BY t2.customer_id
)
