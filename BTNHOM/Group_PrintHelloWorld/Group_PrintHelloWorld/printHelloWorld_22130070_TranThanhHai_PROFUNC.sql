---22130070 - Trần Thanh Hải 
-- Nhóm : print("Hello World")
-- Đề tài: Hệ Thống Quản Lý Đào Tạo Đại Học
---hàm lấy email
use project
go
CREATE FUNCTION get_email(
    @entity_type NVARCHAR(20),
    @id INT
)
RETURNS NVARCHAR(30)
AS
BEGIN
    DECLARE @email NVARCHAR(30);

    IF @entity_type = 'student'
    BEGIN
        SELECT @email = EMAIL
        FROM student
        WHERE STUDENT_ID = @id;
    END
    ELSE IF @entity_type = 'lecturer'
    BEGIN
        SELECT @email = EMAIL
        FROM lecturer
        WHERE LECTURE_ID = @id;
    END
    ELSE IF @entity_type = 'section'
    BEGIN
        SELECT @email = EMAIL
        FROM section
        WHERE Section_ID = @id;
    END
    ELSE
        SET @email = NULL; 
    RETURN @email; 
END;

--Thủ tục cập nhật email cho các bảng
CREATE PROCEDURE update_email
    @id INT,
    @new_email NVARCHAR(30),
    @entity_type NVARCHAR(20)
AS
BEGIN
    IF @entity_type = 'student'
    BEGIN
        UPDATE student
        SET EMAIL = @new_email
        WHERE STUDENT_ID = @id;
    END
    ELSE IF @entity_type = 'lecturer'
    BEGIN
        UPDATE lecturer
        SET EMAIL = @new_email
        WHERE LECTURE_ID = @id;
    END
    ELSE IF @entity_type = 'section'
    BEGIN
        UPDATE section
        SET EMAIL = @new_email
        WHERE Section_ID = @id;
    END
    ELSE
        RAISERROR('Invalid entity type', 16, 1);
END;
