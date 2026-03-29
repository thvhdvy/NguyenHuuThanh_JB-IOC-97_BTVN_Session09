CREATE TABLE Customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    email VARCHAR(255)
);

CREATE TABLE Orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT,
    amount NUMERIC(12,2),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Customers (name, email) VALUES
('Nguyen Van A', 'a@gmail.com'),
('Tran Thi B', 'b@gmail.com'),
('Le Van C', 'c@gmail.com'),
('Pham Thi D', 'd@gmail.com'),
('Hoang Van E', 'e@gmail.com');

-- 1. Tạo Procedure add_order(p_customer_id INT, p_amount NUMERIC) để thêm đơn hàng
-- 2. Kiểm tra nếu customer_id không tồn tại trong bảng Customers, sử dụng RAISE EXCEPTION để báo lỗi
-- 3. Nếu khách hàng tồn tại, thêm bản ghi mới vào bảng Orders
CREATE OR REPLACE PROCEDURE add_order(p_customer_id INT, p_amount NUMERIC)
LANGUAGE plpgsql
AS $$
BEGIN
	IF NOT EXISTS (SELECT * FROM Customers WHERE customer_id = p_customer_id) THEN
		RAISE EXCEPTION 'Lỗi: Không tồn tại khách hàng';
	ELSE
		INSERT INTO Orders(customer_id, amount)
		VALUES (p_customer_id, p_amount);
		RAISE NOTICE 'Đã thêm đơn hàng';
	END IF;
END;
$$;

-- Không tồn tại khách hàng
CALL add_order(6, 345000);

-- Có khách hàng
CALL add_order(5, 23456);