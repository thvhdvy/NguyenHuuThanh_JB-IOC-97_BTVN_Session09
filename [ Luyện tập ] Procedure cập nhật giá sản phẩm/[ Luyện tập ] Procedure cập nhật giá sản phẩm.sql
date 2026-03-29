CREATE TABLE Products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    price NUMERIC(10,2),
    category_id INT
);
INSERT INTO Products (name, price, category_id) VALUES
('Product A', 100, 1),
('Product B', 150, 1),
('Product C', 200, 1),
('Product D', 120, 2),
('Product E', 180, 2),
('Product F', 250, 2),
('Product G', 300, 3),
('Product H', 350, 3),
('Product I', 400, 3);

-- 1. Tạo Procedure update_product_price(p_category_id INT, p_increase_percent NUMERIC) 
-- để tăng giá tất cả sản phẩm trong một category_id theo phần trăm
CREATE OR REPLACE PROCEDURE update_product_price(p_category_id INT, p_increase_percent NUMERIC)
LANGUAGE plpgsql
AS $$
BEGIN
	UPDATE Products
	SET price = price + price * (p_increase_percent / 100)
	WHERE category_id = p_category_id;
END;
$$;
-- 2. Sử dụng biến để tính giá mới cho từng sản phẩm trong vòng lặp
CREATE OR REPLACE PROCEDURE preview_new_price(p_category_id INT, p_increase_percent NUMERIC)
LANGUAGE plpgsql
AS $$
DECLARE
	v_pd RECORD;
	v_new_price NUMERIC;
BEGIN	
	FOR v_pd IN
		SELECT * FROM Products WHERE category_id = p_category_id
	LOOP
		v_new_price = v_pd.price + v_pd.price * (p_increase_percent / 100);
		RAISE NOTICE 'Sản phẩm: %, giá cũ: %, giá mới: %', v_pd."name", v_pd.price, v_new_price;
	END LOOP;
END;
$$;

-- Thử gọi Procedure với các tham số mẫu và kiểm tra kết quả trong bảng Products
-- Thử giá mới
CALL preview_new_price(2, 5);

-- Cập nhật thật
CALL update_product_price(2, 5);
