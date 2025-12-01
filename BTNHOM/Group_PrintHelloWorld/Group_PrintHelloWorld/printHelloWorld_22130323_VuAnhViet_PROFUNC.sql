-- 22130323 - Vũ Anh Việt
-- Nhóm : print("Hello World")
-- Đề tài: Hệ Thống Quản Lý Đào Tạo Đại Học
---hàm lấy email


---function
use project
go
CREATE PROCEDURE AddStudentIfNotExists(
    IN p_student_id INT,
    IN p_name VARCHAR(100),
    IN p_class_id INT,
    IN p_faculty_id INT,
    IN p_section_id INT
)
BEGIN
    -- kiem tra neu sinh vien da ton tai
    IF StudentExists(p_student_id) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Student with this ID already exists';
    END IF;

    -- kiem tra class ID da ton tai chua
    IF NOT IsClassValid(p_class_id) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid class ID';
    END IF;

    -- kiem tra faculty ID co hop le ko
    IF NOT IsFacultyValid(p_faculty_id) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid faculty ID';
    END IF;

    -- neu da pass 3 cai tren, add sinh vien vao
    INSERT INTO student (student_id, name, class_id, faculty_id, section_id)
    VALUES (p_student_id, p_name, p_class_id, p_faculty_id, p_section_id);
    
    
    SELECT CONCAT('Student ', p_name, ' added successfully with ID ', p_student_id) AS Result;
END //