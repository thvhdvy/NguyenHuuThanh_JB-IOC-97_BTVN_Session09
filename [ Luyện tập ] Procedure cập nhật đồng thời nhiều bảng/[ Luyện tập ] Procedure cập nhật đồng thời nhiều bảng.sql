CREATE TABLE Customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    total_spent NUMERIC(12,2) DEFAULT 0
);

CREATE TABLE Orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT,
    total_amount NUMERIC(12,2)
);

INSERT INTO Customers (name, total_spent) VALUES
('Nguyen Van A', 1000),
('Tran Thi B', 2000),
('Le Van C', 1500),
('Pham Thi D', 500),
('Hoang Van E', 0);

-- 1. Tạo Procedure add_order_and_update_customer(p_customer_id INT, p_amount NUMERIC) để:
-- a. Thêm đơn hàng mới vào bảng Orders
-- b. Cập nhật total_spent trong bảng Customers
-- 2. Sử dụng biến và xử lý điều kiện để đảm bảo khách hàng tồn tại
-- 3. Sử dụng EXCEPTION để báo lỗi nếu thêm đơn hàng thất bại
-- 4. Gọi Procedure với tham số mẫu và kiểm tra kết quả trên cả hai bảng
CREATE OR REPLACE PROCEDURE add_order_and_update_customer(p_customer_id INT, p_amount NUMERIC)
LANGUAGE plpgsql
AS $$
BEGIN
	IF NOT EXISTS (SELECT * FROM Customers WHERE customer_id = p_customer_id) THEN
		RAISE NOTICE 'Lỗi: Không tồn tại khách hàng';
	ELSE
		INSERT INTO Orders(customer_id, total_amount)
		VALUES (p_customer_id, p_amount);
		RAISE NOTICE 'Đã thêm đơn hàng';

		UPDATE Customers SET total_spent = total_spent + p_amount WHERE customer_id = p_customer_id;
		RAISE NOTICE 'Đã cập nhật total_spent';
	END IF;

EXCEPTION 
	WHEN OTHERS THEN
		RAISE NOTICE 'Lỗi hệ thống: %', SQLERRM;
		ROLLBACK;
END;
$$;

CALL add_order_and_update_customer(6, 1000);

CALL add_order_and_update_customer(1, 1000);