-- PHẠM QUANG TRỌNG - 22130299

-- Tạo Login cho người dùng
CREATE LOGIN [Pham Quang Trong] WITH PASSWORD = '80803306';

-- Chuyển đến cơ sở dữ liệu 'project'
USE project;

-- Tạo User cho Login
CREATE USER [Pham Quang Trong] FOR LOGIN [Pham Quang Trong];

-- Thêm người dùng vào vai trò db_datareader và db_datawriter
ALTER ROLE db_datareader ADD MEMBER [Pham Quang Trong];
ALTER ROLE db_datawriter ADD MEMBER [Pham Quang Trong];

-- Cấp quyền SELECT cho tất cả bảng trong cơ sở dữ liệu 'project'
GRANT SELECT ON SCHEMA::dbo TO [Pham Quang Trong];

GO

-- Tạo View ClassStudentView
CREATE OR ALTER VIEW ClassStudentView AS
SELECT 
    c.CLASS_ID, 
    c.NAME AS class_name, 
    c.NUMBERS_OF_STUDENT, 
    s.NAME AS student_name, 
    s.SEX, 
    s.PHONENUMBER, 
    s.BIRTHDAY, 
    s.EMAIL 
FROM 
    class c 
LEFT JOIN 
    student s ON c.CLASS_ID = s.CLASS_ID;