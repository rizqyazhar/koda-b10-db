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

-- 3
SELECT * FROM sales

SELECT customer_id, product, SUM(price_per_unit * quantity) AS total_harga_pembelian
FROM sales
WHERE product = 'Keyboard'
GROUP BY customer_id, product
HAVING SUM(price_per_unit * quantity) > 30

WITH
    total_harga_pembelian AS (
        SELECT customer_id, product, SUM(price_per_unit * quantity) AS total_harga_perproduk 
        FROM sales
        GROUP BY customer_id, product
    )

SELECT customer_id, product, total_harga_perproduk
FROM total_harga_pembelian
WHERE product = 'Keyboard' AND total_harga_perproduk > 30