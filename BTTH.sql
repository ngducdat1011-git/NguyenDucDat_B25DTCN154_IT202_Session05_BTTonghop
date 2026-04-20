CREATE DATABASE btth;
USE btth;

CREATE TABLE orders(
	id INT PRIMARY KEY,
    user_id INT,
    total_amount DECIMAL(15, 2) NOT NULL,
    status VARCHAR(50) NOT NULL,
	NOTE VARCHAR(80) NOT NULL
);

INSERT INTO orders (id, user_id, total_amount, status, note) VALUES
(1, 101, 2500000, 'PAID', N'giao gấp cho khách VIP'),
(2, NULL, 3000000, 'PAID', N'đơn hệ thống'),
(3, 102, 4500000, 'SHIPPED', N'xử lý gấp'),
(4, NULL, 4800000, 'PAID', N'auto generate'),
(5, 103, 2100000, 'PROCESSING', N'gấp nhẹ'),
(6, NULL, 3900000, 'PAID', N'đơn test hệ thống'),
(7, 104, 3000000, 'CANCELLED', N'gấp nhưng đã hủy'),
(8, NULL, 4000000, 'CANCELLED', N'auto nhưng hủy'),
(9, 105, 1000000, 'PAID', N'gấp nhưng quá nhỏ'),
(10, NULL, 6000000, 'PAID', N'auto nhưng quá lớn'),
(11, 106, 3000000, 'PAID', N'bình thường'),
(12, 107, 3500000, 'SHIPPED', N'không có gì đặc biệt'),
(13, NULL, 7000000, 'PAID', N'auto lớn bất thường'),
(14, 108, 3000000, 'CANCELLED', N'gấp cực'),
(15, 109, 2200000, 'PAID', N'gấp xử lý ngay'),
(16, NULL, 4100000, 'PROCESSING', N'auto urgent'),
(17, 110, 5000000, 'PAID', N'gấp cuối ngày'),
(18, NULL, 2000000, 'SHIPPED', N'đơn hệ thống'),
(19, 111, 4300000, 'PAID', N'gấp nhanh'),
(20, NULL, 2600000, 'PROCESSING', N'auto order');

SELECT *,
	CASE
		WHEN total_amount > 4000000 THEN 'Nguy hiểm'
        ELSE 'Đơn hàng bình thường'
	END AS Alert_level 
FROM orders
WHERE total_amount BETWEEN (2000000 AND 500000) AND status != 'CANCELLED' AND (note LIKE '%gấp%' OR user_id IS NULL)
ORDER BY total_amount DESC
LIMIT 20
OFFSET 40;
