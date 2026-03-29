CREATE TABLE Products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock_quantity INT NOT NULL
);
INSERT INTO Products (category_id, price, stock_quantity)
SELECT
    (RANDOM() * 10)::INT + 1,              -- category từ 1 → 10
    (RANDOM() * 1000 + 50)::DECIMAL(10,2), -- giá từ 50 → 1050
    (RANDOM() * 100)::INT + 1              -- tồn kho
FROM generate_series(1, 10000);

-- 1. Tạo Clustered Index trên cột category_id
CREATE INDEX idx_product_category_id ON Products(category_id);
CLUSTER Products USING idx_product_category_id;

-- 2. Tạo Non-clustered Index trên cột price
CREATE INDEX idx_product_price ON Products(price);

-- 3. Thực hiện truy vấn 
EXPLAIN ANALYZE
SELECT * FROM Products WHERE category_id = 5 ORDER BY price;
-- Bitmap Index Scan on idx_product_category_id  (cost=0.00..15.70 rows=988 width=0) (actual time=0.033..0.033 rows=988.00 loops=1)
-- Index hỗ trợ tối ưu nhất là dùng Composite Index (category_id, price) thay vì 2 index riêng lẻ