CREATE TABLE Users (
    user_id SERIAL PRIMARY KEY,
    email VARCHAR(255),
    username VARCHAR(100) NOT NULL
);

INSERT INTO Users (email, username)
SELECT 
    'test@gmail.com',
    'user_' || i
FROM generate_series(1, 1000) AS s(i);

-- Truy vấn
EXPLAIN ANALYZE
SELECT * FROM Users WHERE email = 'test@gmail.com';

-- Trước index
-- Seq Scan on users  (cost=0.00..11.25 rows=1 width=738) (actual time=0.017..0.094 rows=1000.00 loops=1)

-- Tạo index 
CREATE INDEX idx_users_email ON Users USING HASH (email);

-- Sau index
-- Seq Scan on users  (cost=0.00..20.50 rows=1000 width=27) (actual time=0.013..0.079 rows=1000.00 loops=1)