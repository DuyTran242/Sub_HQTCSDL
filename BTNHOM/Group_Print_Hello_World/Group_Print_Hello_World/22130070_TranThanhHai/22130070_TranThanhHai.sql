-- Trần Thanh Hải 22130070
use project
go
--II. PHÂN QUYỀN
--tao login cho giao vien
CREATE LOGIN tthai WITH PASSWORD = '123';
CREATE USER tthai FOR LOGIN tthai;

-- Cấp quyền xem thông tin khóa học và lớp học
GRANT SELECT ON Course TO tthai;
GRANT SELECT ON class TO tthai;

-- Cấp quyền xem thông tin của sinh viên và thông tin đăng ký môn học
GRANT SELECT ON student TO tthai;
GRANT SELECT ON subject_registration TO tthai;

-- Cấp quyền thêm thông tin nếu cần (thêm môn học hoặc thông tin đăng ký)
GRANT INSERT ON subject_registration TO tthai;

-- Cấp quyền cập nhật thông tin (cập nhật thông tin sinh viên, môn học, hoặc thông tin lớp)
GRANT UPDATE ON student TO tthai;
GRANT UPDATE ON subject_registration TO tthai;

-- Không cấp quyền xoá dữ liệu (ngăn ngừa lỗi xoá không đáng có)
DENY DELETE ON student TO tthai;
DENY DELETE ON subject_registration TO tthai;
DENY DELETE ON class TO tthai;

--VI. VIEWS:
--View hiển thị các lớp và số lượng sinh viên:

CREATE VIEW v_class_student_count AS
SELECT
    c.CLASS_ID,
    c.NAME AS CLASS_NAME,
    c.NUMBERS_OF_STUDENT,
    f.NAME AS FACULTY_NAME
FROM class c
INNER JOIN faculty f ON c.FACULTY_ID = f.FACULTY_ID;
GO

SELECT * FROM v_class_student_count;

-- View hiển thị danh sách giảng viên và các khóa học họ dạy:
CREATE VIEW v_lecturer_courses AS
SELECT
    l.LECTURE_ID,
    l.NAME AS LECTURER_NAME,
    l.EMAIL AS LECTURER_EMAIL,
    c.COURSE_ID,
    sub.NAME AS SUBJECT_NAME,
    c.TEACHING_START_DATE,
    c.CLOSING_DATE
FROM lecturer l
INNER JOIN Course c ON l.LECTURE_ID = c.LECTURE_ID
INNER JOIN subject sub ON c.SUBJECT_ID = sub.SUBJECT_ID;
GO

SELECT * FROM v_lecturer_courses;

--VII. STORE PROCEDURE:
--Stored Procedure sử dụng cursor - Kiểm tra số lượng sinh viên theo khoa:
CREATE PROCEDURE sp_check_faculty_students
AS
BEGIN
    DECLARE @faculty_id INT;
    DECLARE @faculty_name NVARCHAR(50);
    DECLARE @total_students INT;

    DECLARE faculty_cursor CURSOR FOR
    SELECT FACULTY_ID, NAME
    FROM faculty;

    OPEN faculty_cursor;

    FETCH NEXT FROM faculty_cursor INTO @faculty_id, @faculty_name;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        SELECT @total_students = COUNT(s.STUDENT_ID)
        FROM student s
        INNER JOIN class c ON s.CLASS_ID = c.CLASS_ID
        WHERE c.FACULTY_ID = @faculty_id;

        PRINT 'Faculty: ' + @faculty_name + ' has ' + CAST(@total_students AS NVARCHAR) + ' students.';

        FETCH NEXT FROM faculty_cursor INTO @faculty_id, @faculty_name;
    END;

    CLOSE faculty_cursor;
    DEALLOCATE faculty_cursor;
END;
EXEC sp_check_faculty_students;
--Stored Procedure sử dụng transaction - Xóa khóa học và các ràng buộc liên quan:
CREATE PROCEDURE sp_delete_course
    @course_id INT
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        DELETE FROM subject_registration WHERE COURSE_ID = @course_id;
        DELETE FROM Course WHERE COURSE_ID = @course_id;

        COMMIT TRANSACTION;
        PRINT 'Course deleted successfully.';
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        PRINT 'Error occurred: ' + ERROR_MESSAGE();
    END CATCH
END;
EXEC sp_delete_course @course_id = 1;
--Stored Procedure sử dụng hàm - Lấy thông tin chi tiết về môn học:
CREATE FUNCTION fn_get_subject_details
(
    @subject_id INT
)
RETURNS TABLE
AS
RETURN (
    SELECT
        s.SUBJECT_ID,
        s.NAME AS SUBJECT_NAME,
        s.CREDIT_HOUR,
        sec.NAME AS SECTION_NAME,
        f.NAME AS FACULTY_NAME
    FROM subject s
    INNER JOIN section sec ON s.Section_ID = sec.Section_ID
    INNER JOIN faculty f ON sec.FACULTY_ID = f.FACULTY_ID
    WHERE s.SUBJECT_ID = @subject_id
);

CREATE PROCEDURE sp_get_subject_info
    @subject_id INT
AS
BEGIN
    SELECT * FROM dbo.fn_get_subject_details(@subject_id);
END;
EXEC sp_get_subject_info @subject_id = 1;
--VIII. TRIGGER
--Trigger AFTER INSERT - Tự động gán giảng viên vào section khi thêm mới:
CREATE TRIGGER after_insert_lecturer
ON lecturer
AFTER INSERT
AS
BEGIN
    UPDATE lecturer
    SET Section_ID = (SELECT TOP 1 Section_ID FROM section ORDER BY NEWID())
    WHERE LECTURE_ID IN (SELECT LECTURE_ID FROM inserted);
END;
INSERT INTO lecturer (LECTURE_ID, PHONENUMBER, BIRTHDAY, EMAIL, NAME, SEX) 
VALUES (101, '0123456789', '1985-01-01', 'example@university.edu.vn', 'Dr. Example', 1);
--Trigger INSTEAD OF UPDATE - Giới hạn số lượng sinh viên trong lớp khi cập nhật:

CREATE TRIGGER instead_of_update_class_students
ON class
INSTEAD OF UPDATE
AS
BEGIN
    DECLARE @new_student_count INT;
    SELECT @new_student_count = NUMBERS_OF_STUDENT FROM inserted;

    IF @new_student_count > 50
    BEGIN
        RAISERROR('Cannot have more than 50 students in a class.', 16, 1);
        ROLLBACK;
    END
    ELSE
    BEGIN
        UPDATE class
        SET NUMBERS_OF_STUDENT = @new_student_count
        WHERE CLASS_ID = (SELECT CLASS_ID FROM inserted);
    END
END;
UPDATE class SET NUMBERS_OF_STUDENT = 51 WHERE CLASS_ID = 1;

