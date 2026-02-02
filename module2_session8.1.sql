CREATE SCHEMA session8_1;
USE session8_1;
CREATE TABLE students (
student_id INT AUTO_INCREMENT PRIMARY KEY,
student_name VARCHAR (100) NOT NULL,
class VARCHAR (100) NOT NULL
);
-- Tạo một Stored Procedure có tên sp_get_all_students
-- truy vấn danh sách toàn bộ sinh viên
DELIMITER //
CREATE PROCEDURE sp_get_all_students()
BEGIN
SELECT student_id FROM students;
END //
DELIMITER ;
-- Viết câu lệnh gọi procedure bằng CALL
CALL sp_get_all_students()