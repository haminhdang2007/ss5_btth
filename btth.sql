CREATE DATABASE BTTH;
USE BTTH;
CREATE TABLE orders(
	order_id INT,
	total_amount INT,
	note TEXT,
    user_id INT,
    status varchar(10)
);

SELECT * FROM orders WHERE total_amount BETWEEN 2000000 AND 5000000;

SELECT * FROM orders WHERE (total_amount BETWEEN 2000000 AND 5000000
  AND status != 'CANCELLED'
  AND note LIKE '%gấp%')
  OR user_id IS NULL;

-- Theo em tim hieu. Menh de or chia dieu kien ra lam hai phan neu neu user id = null thi vx du dieu kien de qua truy xuat neu khong them ngoac don vao phan and phia truoc.