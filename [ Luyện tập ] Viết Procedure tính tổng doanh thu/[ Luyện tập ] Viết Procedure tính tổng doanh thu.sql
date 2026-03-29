CREATE TABLE Sales (
    sale_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    sale_date DATE NOT NULL
);
select * from sales
INSERT INTO Sales (customer_id, amount, sale_date)
SELECT
    (RANDOM() * 20)::INT + 1,              -- 20 khách hàng
    (RANDOM() * 1000 + 100)::DECIMAL(12,2),-- tiền 100 → 1100
    DATE '2026-01-01' + (RANDOM() * 90)::INT -- từ Jan → Mar
FROM generate_series(1, 3000);

-- 1. Tạo Procedure calculate_total_sales(start_date DATE, end_date DATE, OUT total NUMERIC) 
-- để tính tổng amount trong khoảng start_date đến end_date
CREATE OR REPLACE PROCEDURE calculate_total_sales(start_date DATE, end_date DATE, OUT total NUMERIC) 
LANGUAGE plpgsql
AS $$
BEGIN
	IF start_date >= end_date THEN
		RAISE NOTICE 'Thời gian không hợp lệ';
	ELSE
		SELECT SUM(amount) into total
		FROM Sales
		WHERE sale_date BETWEEN start_date AND end_date;
	END IF;
END;
$$;

-- 2. Gọi Procedure với các ngày mẫu và hiển thị kết quả
CALL calculate_total_sales('2026-01-01', '2026-01-31', NULL); -- tháng 1/2026
CALL calculate_total_sales('2026-02-01', '2026-02-27', NULL); -- tháng 2/2026
CALL calculate_total_sales('2026-03-01', '2026-03-31', NULL); -- tháng 3/2026
