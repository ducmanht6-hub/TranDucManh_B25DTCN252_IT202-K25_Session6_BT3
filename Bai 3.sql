CREATE DATABASE booking;
USE booking;

CREATE TABLE Bookings (
    id INT PRIMARY KEY,
    user_id INT,
    status VARCHAR(20)
);

INSERT INTO Bookings (id, user_id, status) VALUES
(1, 1, 'COMPLETED'),
(2, 1, 'CANCELLED'),
(3, 1, 'CANCELLED'),
(4, 1, 'COMPLETED'),
(5, 1, 'CANCELLED'),
(6, 1, 'PENDING'),
(7, 1, 'CANCELLED'),
(8, 1, 'COMPLETED'),
(9, 1, 'CANCELLED'),
(10, 1, 'COMPLETED'),
(11, 1, 'CANCELLED'),
(12, 1, 'COMPLETED'),
(13, 2, 'CANCELLED'),
(14, 2, 'CANCELLED'),
(15, 2, 'COMPLETED'),
(16, 2, 'COMPLETED'),
(17, 2, 'PENDING'),
(18, 2, 'CANCELLED'),
(19, 2, 'COMPLETED'),
(20, 2, 'CANCELLED'),
(21, 2, 'COMPLETED'),
(22, 3, 'COMPLETED'),
(23, 3, 'COMPLETED'),
(24, 3, 'CANCELLED'),
(25, 3, 'COMPLETED'),
(26, 3, 'CANCELLED'),
(27, 3, 'COMPLETED'),
(28, 3, 'COMPLETED'),
(29, 3, 'CANCELLED'),
(30, 3, 'COMPLETED'),
(31, 3, 'COMPLETED'),
(32, 3, 'CANCELLED'),
(33, 3, 'COMPLETED'),
(34, 3, 'COMPLETED'),
(35, 3, 'PENDING'),
(36, 3, 'COMPLETED'),
(37, 4, 'CANCELLED'),
(38, 4, 'CANCELLED'),
(39, 4, 'CANCELLED'),
(40, 4, 'CANCELLED'),
(41, 4, 'CANCELLED'),
(42, 4, 'CANCELLED'),
(43, 4, 'CANCELLED'),
(44, 4, 'COMPLETED'),
(45, 4, 'COMPLETED'),
(46, 4, 'PENDING'),
(47, 4, 'COMPLETED');

SELECT 
    user_id,
    COUNT(*) AS total_bookings,
    SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) AS cancelled_bookings
FROM Bookings
GROUP BY user_id
HAVING 
    COUNT(*) >= 10
    AND SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) > 5;
    
-- Ý tưởng logic (I/O & Luồng)

-- Chỉ cần tính 2 chỉ số trên cùng một nhóm user_id:

-- Tổng số booking → dùng COUNT(*)
-- Số booking bị hủy → chỉ đếm những dòng có status = 'CANCELLED'

-- Làm sao để “đếm có điều kiện” trong cùng một phép GROUP BY?

-- Cách giải:

-- Dùng CASE WHEN bên trong hàm tổng hợp:

-- SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END)

-- Mỗi dòng:

-- Nếu là CANCELLED → cộng 1
-- Nếu không → cộng 0

-- Tổng lại = số đơn bị hủy