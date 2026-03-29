CREATE TABLE Orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    total_amount DECIMAL(12,2) NOT NULL
);
INSERT INTO Orders (customer_id, order_date, total_amount)
SELECT 
    1,
    CURRENT_DATE - (i || ' days')::interval,
    (RANDOM() * 500000 + 100000)::DECIMAL(12,2)
FROM generate_series(1, 1000) AS s(i);

-- Tạo index cho cột customer_id
CREATE INDEX idx_orders_customer_id ON Orders(customer_id);

-- Truy vấn
EXPLAIN ANALYZE 
SELECT * FROM Orders WHERE customer_id = 1;
-- Trước Index
-- Seq Scan on orders  (cost=0.00..19.50 rows=1000 width=20) (actual time=0.023..0.076 rows=1000.00 loops=1)

-- Sau Index
-- Seq Scan on orders  (cost=0.00..19.50 rows=1000 width=20) (actual time=0.010..0.060 rows=1000.00 loops=1)


