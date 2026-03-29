CREATE TABLE Sales (
    sale_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    sale_date DATE NOT NULL,
    amount DECIMAL(12,2) NOT NULL
);

INSERT INTO Sales (customer_id, product_id, sale_date, amount)
SELECT
    (RANDOM() * 20)::INT + 1,              -- 20 khách hàng
    (RANDOM() * 50)::INT + 1,              -- 50 sản phẩm
    CURRENT_DATE - (i || ' days')::interval,
    (RANDOM() * 500 + 50)::DECIMAL(12,2)   -- mỗi đơn 50 → 550
FROM generate_series(1, 5000) AS s(i);


-- 1. Tạo View CustomerSales tổng hợp tổng amount theo từng customer_id
CREATE VIEW v_CustomerSales AS
SELECT customer_id, SUM(amount) AS total_amount
FROM Sales
GROUP BY customer_id

SELECT * FROM v_customersales;

-- 2. Viết truy vấn SELECT * FROM CustomerSales WHERE total_amount > 1000; để xem khách hàng mua nhiều
SELECT * FROM v_customersales WHERE total_amount > 1000;

-- 3. Thử cập nhật một bản ghi qua View và quan sát kết quả
UPDATE v_customersales 
SET total_amount = 9999
WHERE customer_id = 1;

-- THÔNG BÁO LỖI DO total_amount là dữ liệu tính toán, không phải ánh xạ tới 1 bản ghi riêng biệt
-- ERROR:  cannot update view "v_customersales"
-- Views containing GROUP BY are not automatically updatable. 

-- SQL state: 55000
-- Detail: Views containing GROUP BY are not automatically updatable.
-- Hint: To enable updating the view, provide an INSTEAD OF UPDATE trigger or an unconditional ON UPDATE DO INSTEAD rule.