-- II. PHÂN QUYỀN
CREATE LOGIN PhamQuangTrong WITH PASSWORD = 'PhamQuangTrong';
USE project;
GO
CREATE USER PhamQuangTrong FOR LOGIN PhamQuangTrong;
GO
GRANT EXECUTE TO PhamQuangTrong;

GRANT SELECT ON SCHEMA::dbo TO PhamQuangTrong;
GRANT INSERT ON SCHEMA::dbo TO PhamQuangTrong;
GRANT UPDATE ON SCHEMA::dbo TO PhamQuangTrong;
GRANT DELETE ON SCHEMA::dbo TO PhamQuangTrong;

GO

-- VI. VIEWS
-- View sinh viên đăng ký các khóa hocj nào
CREATE VIEW ViewStudentCourseRegistration AS
SELECT 
    s.STUDENT_ID, 
    s.NAME AS STUDENT_NAME, 
    s.EMAIL AS STUDENT_EMAIL, 
    c.COURSE_ID, 
    sub.NAME AS SUBJECT_NAME, 
    c.TEACHING_START_DATE, 
    c.CLOSING_DATE
FROM 
    student s
JOIN 
    subject_registration sr ON s.STUDENT_ID = sr.STUDENT_ID
JOIN 
    Course c ON sr.COURSE_ID = c.COURSE_ID
JOIN 
    subject sub ON c.SUBJECT_ID = sub.SUBJECT_ID;

GO

-- View giảng viên dạy những môn học nào
CREATE VIEW ViewLecturerSubject AS
SELECT 
    l.LECTURE_ID, 
    l.NAME AS LECTURER_NAME, 
    l.EMAIL AS LECTURER_EMAIL, 
    l.PHONENUMBER, 
    sub.NAME AS SUBJECT_NAME, 
    c.TEACHING_START_DATE, 
    c.CLOSING_DATE
FROM 
    lecturer l
JOIN 
    Course c ON l.LECTURE_ID = c.LECTURE_ID
JOIN 
    subject sub ON c.SUBJECT_ID = sub.SUBJECT_ID
WHERE 
    c.CLOSING_DATE >= GETDATE();

GO

-- VII. Store Procedure
-- Lấy thông tin sinh viên trong lớp học
CREATE PROCEDURE GetStudentsInClass
    @ClassID INT
AS
BEGIN
    DECLARE @StudentID INT, @StudentName VARCHAR(50);
    
    -- Cursor để duyệt qua danh sách sinh viên
    DECLARE student_cursor CURSOR FOR
        SELECT STUDENT_ID, NAME 
        FROM student
        WHERE CLASS_ID = @ClassID;

    OPEN student_cursor;
    FETCH NEXT FROM student_cursor INTO @StudentID, @StudentName;

    -- Duyệt qua tất cả các sinh viên và in ra tên
    WHILE @@FETCH_STATUS = 0
    BEGIN
        PRINT 'Student ID: ' + CAST(@StudentID AS VARCHAR) + ', Name: ' + @StudentName;
        FETCH NEXT FROM student_cursor INTO @StudentID, @StudentName;
    END

    CLOSE student_cursor;
    DEALLOCATE student_cursor;
END;

GO

-- Cập nhật sinh viên vào lớp mới
CREATE PROCEDURE UpdateStudentClass
    @StudentID INT,
    @NewClassID INT
AS
BEGIN
    BEGIN TRANSACTION;

    BEGIN TRY
        -- Cập nhật lớp học cho sinh viên
        UPDATE student
        SET CLASS_ID = @NewClassID
        WHERE STUDENT_ID = @StudentID;

        -- Commit giao dịch nếu thành công
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        -- Nếu có lỗi, rollback giao dịch
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        -- In ra thông báo lỗi
        PRINT 'Error occurred: ' + ERROR_MESSAGE();
    END CATCH
END;
GO

-- Hàm tính tổng sinh viên
CREATE FUNCTION GetTotalStudents(@ClassID INT)
RETURNS INT
AS
BEGIN
    DECLARE @Count INT;
    SELECT @Count = COUNT(*)
    FROM student
    WHERE CLASS_ID = @ClassID;
    RETURN @Count;
END;
GO

-- Đếm số lượng sinh viên trong lớp
CREATE PROCEDURE GetStudentCountInClass
    @ClassID INT
AS
BEGIN
    DECLARE @TotalStudents INT;
    
    -- Gọi hàm GetTotalStudents
    SET @TotalStudents = dbo.GetTotalStudents(@ClassID);

    PRINT 'Total Students in Class ' + CAST(@ClassID AS VARCHAR) + ': ' + CAST(@TotalStudents AS VARCHAR);
END;
GO

-- VIII. Trigger
-- trigger sử dụng after (Thêm sinh viên)
CREATE TRIGGER InsertStudentAfter
ON student
AFTER INSERT
AS
BEGIN
    DECLARE @max_students INT;
    DECLARE @class_id INT;

    -- Lấy CLASS_ID của sinh viên vừa chèn vào
    SELECT @class_id = CLASS_ID FROM INSERTED;

    -- Lấy số sinh viên hiện tại trong lớp
    SELECT @max_students = NUMBERS_OF_STUDENT
    FROM class
    WHERE CLASS_ID = @class_id;

    -- Kiểm tra nếu số sinh viên đã vượt quá giới hạn
    IF @max_students >= 50
    BEGIN
        RAISERROR ('Lớp đã đầy, không thể thêm sinh viên', 16, 1);
        ROLLBACK TRANSACTION; -- Hủy bỏ hành động chèn
    END
    ELSE
    BEGIN
        -- Cập nhật số sinh viên trong lớp
        UPDATE class
        SET NUMBERS_OF_STUDENT = NUMBERS_OF_STUDENT + 1
        WHERE CLASS_ID = @class_id;
    END
END;
GO

-- trigger sử dụng instead of (Xóa sinh viên)
CREATE TRIGGER DeleteStudentInsteadOf
ON student
INSTEAD OF DELETE
AS
BEGIN
    -- Xóa sinh viên trong bảng student
    DELETE s
    FROM student s
    INNER JOIN DELETED d ON s.STUDENT_ID = d.STUDENT_ID;

    -- Giảm số lượng sinh viên trong lớp tương ứng
    UPDATE c
    SET c.NUMBERS_OF_STUDENT = c.NUMBERS_OF_STUDENT - d.DeletedCount
    FROM class c
    INNER JOIN (
        SELECT CLASS_ID, COUNT(*) AS DeletedCount
        FROM DELETED
        GROUP BY CLASS_ID
    ) d ON c.CLASS_ID = d.CLASS_ID;
END;