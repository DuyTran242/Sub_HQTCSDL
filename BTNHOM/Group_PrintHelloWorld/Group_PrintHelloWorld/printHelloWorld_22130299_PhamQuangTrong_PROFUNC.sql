-- 22130299 - Phạm Quang Trọng
-- Nhóm : print("Hello World")
-- Đề tài: Hệ Thống Quản Lý Đào Tạo Đại Học
-- Thủ tục thêm sunh viên mới vào bảng student
CREATE PROCEDURE AddStudent
    @Name VARCHAR(50),
    @Sex TINYINT,
    @PhoneNumber VARCHAR(20),
    @Birthday DATETIME,
    @Email VARCHAR(30),
    @ClassID INT,
    @NewStudentID INT OUTPUT
AS
BEGIN
    INSERT INTO student (NAME, SEX, PHONENUMBER, BIRTHDAY, EMAIL, CLASS_ID)
    VALUES (@Name, @Sex, @PhoneNumber, @Birthday, @Email, @ClassID);

    SET @NewStudentID = SCOPE_IDENTITY(); -- Get the ID of the newly inserted student
END;
