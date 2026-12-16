-- 1
WITH
    total_harga_pembelian AS (
        SELECT customer_id, product, SUM(price_per_unit * quantity) AS total_harga_perproduk 
        FROM sales
        GROUP BY customer_id, product
    )

SELECT customer_id, product, total_harga_perproduk
FROM total_harga_pembelian
WHERE product = 'Keyboard' AND total_harga_perproduk > 30

-- 2
SELECT * FROM sales

WITH frekuensi_produk_dibeli AS (
    SELECT product, COUNT(product) AS frekuensi_dibeli
    FROM sales
    GROUP BY product
    HAVING COUNT(product) = 1
)

SELECT s.customer_id, s.product, f.frekuensi_dibeli
FROM sales s
JOIN frekuensi_produk_dibeli f 
ON s.product = f.product

-- 3
WITH total_penjualan AS (
    SELECT p.name, SUM(s.quantity) AS total_penjualan_perproduk
    FROM products p
    JOIN sales s ON p.id = s.product_id
    GROUP BY p.name
)

SELECT name, total_penjualan_perproduk
FROM total_penjualan
WHERE total_penjualan_perproduk >= 7

