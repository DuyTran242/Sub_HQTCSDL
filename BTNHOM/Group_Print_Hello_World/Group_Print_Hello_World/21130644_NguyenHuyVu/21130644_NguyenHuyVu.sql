--Nguyễn Huy Vũ 21130644

use [project]
--II. PHÂN QUYỀN

-- Tạo login và user cho admin
CREATE LOGIN admin WITH PASSWORD = 'admin_password';
CREATE USER admin FOR LOGIN admin;
-- Cấp quyền sysadmin cho admin
ALTER SERVER ROLE sysadmin ADD MEMBER admin;

-- Tạo login và user cho phòng đào tạo
CREATE LOGIN phongdaotao WITH PASSWORD = 'phongdaotao_password';
CREATE USER phongdaotao FOR LOGIN phongdaotao;

-- Tạo login và user cho faculty
CREATE LOGIN faculty WITH PASSWORD = 'faculty_password';
CREATE USER faculty FOR LOGIN faculty;

-- Thêm quyền cho phòng đào tạo
GRANT SELECT, INSERT, UPDATE, DELETE ON Course TO phongdaotao;
GRANT SELECT, INSERT, UPDATE, DELETE ON subject_registration TO phongdaotao;

-- Thêm quyền cho faculty
GRANT SELECT, INSERT, UPDATE, DELETE ON lecturer TO faculty;
GRANT SELECT, INSERT, UPDATE, DELETE ON section TO faculty;
GRANT SELECT, INSERT, UPDATE, DELETE ON subject TO faculty;

--VI. VIEWS:

--View kiểm tra số lượng đăng ký trong khóa học
Go
CREATE VIEW v_course_registration_summary  
WITH SCHEMABINDING  
AS  
SELECT  
    c.COURSE_ID,  
    c.SUBJECT_ID,  
    c.SLOT AS MAX_SLOT,  
    COUNT(sr.STUDENT_ID) AS CURRENT_REGISTERED,  
    (c.SLOT - COUNT(sr.STUDENT_ID)) AS REMAINING_SLOT  
FROM  
    dbo.Course c  
LEFT JOIN  
    dbo.subject_registration sr  
ON  
    c.COURSE_ID = sr.COURSE_ID  
GROUP BY  
    c.COURSE_ID, c.SUBJECT_ID, c.SLOT;  
SELECT * FROM v_course_registration_summary;

--View hiển thị thông tin chi tiết đăng ký môn học của sinh viên
GO
CREATE VIEW v_student_registration_details  
AS  
SELECT  
    sr.STUDENT_ID,  
    s.NAME AS STUDENT_NAME,  
    s.EMAIL AS STUDENT_EMAIL,  
    c.COURSE_ID,  
    sub.NAME AS SUBJECT_NAME,  
    l.NAME AS LECTURER_NAME,  
    sr.REGISTER_DAY  
FROM  
    subject_registration sr  
INNER JOIN  
    student s  
ON  
    sr.STUDENT_ID = s.STUDENT_ID  
INNER JOIN  
    Course c  
ON  
    sr.COURSE_ID = c.COURSE_ID  
INNER JOIN  
    subject sub  
ON  
    c.SUBJECT_ID = sub.SUBJECT_ID  
INNER JOIN  
    lecturer l  
ON  
    c.LECTURE_ID = l.LECTURE_ID  
SELECT * FROM v_student_registration_details;  

--VII. STORE PROCEDURE:

--Stored Procedure có dùng cursor: Kiểm tra đăng ký đủ 14 tín chỉ
CREATE PROCEDURE sp_check_student_credits
AS
BEGIN
    -- Biến để lưu thông tin sinh viên và tín chỉ
    DECLARE @student_id INT;
    DECLARE @student_name NVARCHAR(50);
    DECLARE @total_credits INT;

    -- Khai báo CURSOR để duyệt qua danh sách sinh viên
    DECLARE student_cursor CURSOR FOR
    SELECT STUDENT_ID, NAME
    FROM student;

    -- Mở CURSOR
    OPEN student_cursor;

    -- Lấy dòng đầu tiên từ CURSOR
    FETCH NEXT FROM student_cursor INTO @student_id, @student_name;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        -- Tính tổng tín chỉ của sinh viên đang xét
        SELECT @total_credits = SUM(s.CREDIT_HOUR)
        FROM subject_registration sr
        INNER JOIN Course c ON sr.COURSE_ID = c.COURSE_ID
        INNER JOIN subject s ON c.SUBJECT_ID = s.SUBJECT_ID
        WHERE sr.STUDENT_ID = @student_id;

        -- Nếu không có môn học nào, gán giá trị tổng tín chỉ = 0
        IF @total_credits IS NULL
            SET @total_credits = 0;

        -- In kết quả kiểm tra cho sinh viên
        IF @total_credits >= 14
            PRINT 'Student: ' + @student_name + ' (ID: ' + CAST(@student_id AS NVARCHAR) + ') has registered at least 14 credits.';
        ELSE
            PRINT 'Student: ' + @student_name + ' (ID: ' + CAST(@student_id AS NVARCHAR) + ') has registered only ' + CAST(@total_credits AS NVARCHAR) + ' credits.';

        -- Lấy dòng tiếp theo từ CURSOR
        FETCH NEXT FROM student_cursor INTO @student_id, @student_name;
    END;

    -- Đóng và giải phóng CURSOR
    CLOSE student_cursor;
    DEALLOCATE student_cursor;
END;
EXEC sp_check_student_credits;

--Stored Procedure dùng transaction: Kiểm tra Slot
CREATE PROCEDURE sp_add_subject_registration
    @student_id INT,       -- Mã sinh viên
    @course_id INT         -- Mã khóa học
AS
BEGIN
    BEGIN TRY
        -- Bắt đầu giao dịch
        BEGIN TRANSACTION;

        -- Biến lưu tổng số tín chỉ đã đăng ký, số tín chỉ của khóa học mới và slot còn trống
        DECLARE @current_credits INT;
        DECLARE @new_course_credits INT;
        DECLARE @current_students INT;
        DECLARE @max_slot INT;

        -- Kiểm tra sinh viên đã đăng ký khóa học này chưa
        IF EXISTS (
            SELECT 1 
            FROM subject_registration 
            WHERE STUDENT_ID = @student_id AND COURSE_ID = @course_id
        )
        BEGIN
            RAISERROR('Student has already registered for this course.', 16, 1);
            ROLLBACK TRANSACTION;
            RETURN;
        END

        -- Lấy tổng số tín chỉ hiện tại của sinh viên
        SELECT @current_credits = ISNULL(SUM(s.CREDIT_HOUR), 0)
        FROM subject_registration sr
        INNER JOIN Course c ON sr.COURSE_ID = c.COURSE_ID
        INNER JOIN subject s ON c.SUBJECT_ID = s.SUBJECT_ID
        WHERE sr.STUDENT_ID = @student_id;

        -- Lấy số tín chỉ của khóa học muốn đăng ký
        SELECT @new_course_credits = s.CREDIT_HOUR
        FROM Course c
        INNER JOIN subject s ON c.SUBJECT_ID = s.SUBJECT_ID
        WHERE c.COURSE_ID = @course_id;

        -- Kiểm tra nếu tổng tín chỉ vượt quá 14
        IF @current_credits + @new_course_credits > 14
        BEGIN
            RAISERROR('Student cannot register for more than 14 credits.', 16, 1);
            ROLLBACK TRANSACTION;
            RETURN;
        END

        -- Lấy số lượng sinh viên hiện tại và số lượng slot tối đa của khóa học
        SELECT 
            @current_students = COUNT(sr.STUDENT_ID),
            @max_slot = c.SLOT
        FROM Course c
        LEFT JOIN subject_registration sr ON c.COURSE_ID = sr.COURSE_ID
        WHERE c.COURSE_ID = @course_id
        GROUP BY c.SLOT;

        -- Kiểm tra nếu slot còn trống
        IF @current_students >= @max_slot
        BEGIN
            RAISERROR('This course is full. No available slots.', 16, 1);
            ROLLBACK TRANSACTION;
            RETURN;
        END

        -- Thêm bản ghi mới vào bảng subject_registration
        INSERT INTO subject_registration (STUDENT_ID, REGISTER_DAY, COURSE_ID)
        VALUES (@student_id, GETDATE(), @course_id);

        -- Commit giao dịch nếu mọi thứ hợp lệ
        COMMIT TRANSACTION;

        PRINT 'Subject registration added successfully!';
    END TRY
    BEGIN CATCH
        -- Rollback giao dịch nếu có lỗi
        ROLLBACK TRANSACTION;

        -- In thông báo lỗi
        PRINT 'Error occurred: ' + ERROR_MESSAGE();
    END CATCH
END;
EXEC sp_add_subject_registration @student_id = 1, @course_id = 3;

--Stored Procedure có gọi hàm: Hiển thị thông tin chi tiết số slot còn lại
CREATE FUNCTION fn_remaining_slots
(
    @course_id INT
)
RETURNS INT
AS
BEGIN
    DECLARE @remaining_slots INT;

    SELECT @remaining_slots = (SLOT - COUNT(sr.STUDENT_ID))
    FROM Course c
    LEFT JOIN subject_registration sr ON c.COURSE_ID = sr.COURSE_ID
    WHERE c.COURSE_ID = @course_id
    GROUP BY c.SLOT;

    RETURN @remaining_slots;
END;

Go
CREATE PROCEDURE sp_get_course_remaining_slots
    @course_id INT
AS
BEGIN
    DECLARE @remaining_slots INT;

    -- Call the function to get the remaining slots
    SET @remaining_slots = dbo.fn_remaining_slots(@course_id);

    -- Print or return the result
    PRINT 'Remaining slots for course ' + CAST(@course_id AS NVARCHAR) + ': ' + CAST(@remaining_slots AS NVARCHAR);

    RETURN @remaining_slots;
END;
EXEC sp_get_course_remaining_slots @course_id = 1;

--VIII. TRIGGER

--Trigger AFTER: Chuẩn hóa toàn bộ tên
CREATE TRIGGER after_insert_student
ON student
AFTER INSERT
AS
BEGIN
    -- Chuẩn hóa toàn bộ tên (mỗi chữ cái đầu viết hoa)
    UPDATE student
    SET NAME = (SELECT STRING_AGG(UPPER(LEFT(value, 1)) + LOWER(SUBSTRING(value, 2, LEN(value))), ' ')
                FROM STRING_SPLIT(student.NAME, ' '))
    FROM student
    JOIN inserted ON student.STUDENT_ID = inserted.STUDENT_ID;
END;
INSERT INTO student (STUDENT_ID, NAME, SEX, PHONENUMBER, BIRTHDAY, EMAIL, CLASS_ID) VALUES
(12, 'nguyễn văn an', 1, '012-345-6789', '2000-01-15', 'an.nguyen@student.edu.vn', 1)

SELECT * FROM student;


--Tạo trigger INSTEAD OF INSERT: Chèn sinh viên vào lớp ít sinh viên nhất
CREATE TRIGGER instead_of_insert_student_least_class
ON student
INSTEAD OF INSERT
AS
BEGIN
    -- Tìm lớp có số lượng sinh viên ít nhất
    DECLARE @least_class_id INT;

    SELECT TOP 1 @least_class_id = CLASS_ID
    FROM class
    ORDER BY NUMBERS_OF_STUDENT ASC;

    -- Chèn sinh viên mới vào lớp ít nhất
    INSERT INTO student (STUDENT_ID, NAME, SEX, PHONENUMBER, BIRTHDAY, EMAIL, CLASS_ID)
    SELECT STUDENT_ID, NAME, SEX, PHONENUMBER, BIRTHDAY, EMAIL, @least_class_id
    FROM inserted;

    -- Cập nhật số lượng sinh viên trong lớp
    UPDATE class
    SET NUMBERS_OF_STUDENT = NUMBERS_OF_STUDENT + 1
    WHERE CLASS_ID = @least_class_id;
END;

