-- 22130063 - Trần Anh Duy
CREATE DATABASE project;
GO
USE project;
GO

-- Tạo bảng faculty
CREATE TABLE faculty (
    FACULTY_ID INT NOT NULL,
    NAME VARCHAR(50) NOT NULL,
    HEAD_OF_FACULTY VARCHAR(30) NOT NULL,
    CONSTRAINT faculty_pk PRIMARY KEY (FACULTY_ID)
);

-- Tạo bảng class
CREATE TABLE class (
    CLASS_ID INT NOT NULL,
    NAME VARCHAR(50) NOT NULL,
    NUMBERS_OF_STUDENT INT NOT NULL,
    FACULTY_ID INT NOT NULL,
    CONSTRAINT class_pk PRIMARY KEY (CLASS_ID)
);

-- Tạo bảng section
CREATE TABLE section (
    Section_ID INT NOT NULL,
    EMAIL VARCHAR(30) NOT NULL,
    NAME VARCHAR(50) NOT NULL,
    FACULTY_ID INT NOT NULL,
    CONSTRAINT section_pk PRIMARY KEY (Section_ID)
);

-- Tạo bảng student
CREATE TABLE student (
    STUDENT_ID INT NOT NULL,
    NAME VARCHAR(50) NOT NULL,
    SEX TINYINT,  -- Sử dụng TINYINT thay vì BOOLEAN
    PHONENUMBER VARCHAR(20) NOT NULL,
    BIRTHDAY DATETIME,
    EMAIL VARCHAR(30) NOT NULL,
    CLASS_ID INT NOT NULL,
    CONSTRAINT student_pk PRIMARY KEY (STUDENT_ID)
);

-- Tạo bảng subject
CREATE TABLE subject (
    SUBJECT_ID INT NOT NULL,
    NAME VARCHAR(50) NOT NULL,
    CREDIT_HOUR INT NOT NULL,
    Section_ID INT NOT NULL,
    CONSTRAINT subject_pk PRIMARY KEY (SUBJECT_ID)
);

-- Tạo bảng lecturer
CREATE TABLE lecturer (
    LECTURE_ID INT NOT NULL,
    PHONENUMBER VARCHAR(20) NOT NULL,
    BIRTHDAY DATETIME,
    EMAIL VARCHAR(30) NOT NULL,
    NAME VARCHAR(50) NOT NULL,
    SEX TINYINT,  -- Sử dụng TINYINT thay vì BOOLEAN
    Section_ID INT NOT NULL,
    CONSTRAINT lecturer_pk PRIMARY KEY (LECTURE_ID)
);

-- Tạo bảng Course
CREATE TABLE Course (
    COURSE_ID INT NOT NULL,
    TEACHING_START_DATE DATETIME NOT NULL,
    CLOSING_DATE DATETIME NOT NULL,
    LECTURE_ID INT NOT NULL,
    SUBJECT_ID INT NOT NULL,
    CONSTRAINT Course_pk PRIMARY KEY (COURSE_ID)
);

-- Tạo bảng subject_registration
CREATE TABLE subject_registration (
    STUDENT_ID INT NOT NULL,
    REGISTER_DAY DATETIME NOT NULL,
    COURSE_ID INT NOT NULL,
    CONSTRAINT subject_registration_pk PRIMARY KEY (STUDENT_ID, COURSE_ID)
);
GO
USE project;
GO
-- Thiết lập khóa ngoại
ALTER TABLE section ADD CONSTRAINT faculty_section_fk
FOREIGN KEY (FACULTY_ID)
REFERENCES faculty (FACULTY_ID)
ON DELETE NO ACTION
ON UPDATE NO ACTION;

ALTER TABLE class ADD CONSTRAINT faculty_class_fk
FOREIGN KEY (FACULTY_ID)
REFERENCES faculty (FACULTY_ID)
ON DELETE NO ACTION
ON UPDATE NO ACTION;

ALTER TABLE student ADD CONSTRAINT class_student_fk
FOREIGN KEY (CLASS_ID)
REFERENCES class (CLASS_ID)
ON DELETE NO ACTION
ON UPDATE NO ACTION;

ALTER TABLE lecturer ADD CONSTRAINT section_lecturer_fk
FOREIGN KEY (Section_ID)
REFERENCES section (Section_ID)
ON DELETE NO ACTION
ON UPDATE NO ACTION;

ALTER TABLE subject ADD CONSTRAINT section_subject_fk
FOREIGN KEY (Section_ID)
REFERENCES section (Section_ID)
ON DELETE NO ACTION
ON UPDATE NO ACTION;

ALTER TABLE subject_registration ADD CONSTRAINT student_subject_registration_fk
FOREIGN KEY (STUDENT_ID)
REFERENCES student (STUDENT_ID)
ON DELETE NO ACTION
ON UPDATE NO ACTION;

ALTER TABLE Course ADD CONSTRAINT subject_Course_fk
FOREIGN KEY (SUBJECT_ID)
REFERENCES subject (SUBJECT_ID)
ON DELETE NO ACTION
ON UPDATE NO ACTION;

ALTER TABLE Course ADD CONSTRAINT lecturer_Course_fk
FOREIGN KEY (LECTURE_ID)
REFERENCES lecturer (LECTURE_ID)
ON DELETE NO ACTION
ON UPDATE NO ACTION;

ALTER TABLE subject_registration ADD CONSTRAINT Course_subject_registration_fk
FOREIGN KEY (COURSE_ID)
REFERENCES Course (COURSE_ID)
ON DELETE NO ACTION
ON UPDATE NO ACTION;
GO
USE project;
GO-- Chèn dữ liệu vào bảng faculty
INSERT INTO faculty (FACULTY_ID, NAME, HEAD_OF_FACULTY) VALUES
(1, 'Khoa Công nghệ Thông tin', 'TS. Nguyễn Văn A'),
(2, 'Khoa Toán học', 'TS. Trần Thị B'),
(3, 'Khoa Vật lý', 'TS. Lê Văn C'),
(4, 'Khoa Hóa học', 'TS. Phạm Thị D'),
(5, 'Khoa Khoa học Xã hội', 'TS. Nguyễn Văn E'),
(6, 'Khoa Nghệ thuật', 'TS. Trần Thị F'),
(7, 'Khoa Y Dược', 'TS. Võ Văn G'),
(8, 'Khoa Thể dục Thể thao', 'TS. Đinh Thị H');

-- Chèn dữ liệu vào bảng class
INSERT INTO class (CLASS_ID, NAME, NUMBERS_OF_STUDENT, FACULTY_ID) VALUES
(1, 'CNTT101', 30, 1),
(2, 'CNTT102', 25, 1),
(3, 'TOAN101', 40, 2),
(4, 'VL101', 35, 3),
(5, 'HOA101', 20, 4),
(6, 'KHXH101', 28, 5),
(7, 'NGHE101', 32, 6),
(8, 'YDUC101', 25, 7),
(9, 'TDTT101', 20, 8);

-- Chèn dữ liệu vào bảng section
INSERT INTO section (Section_ID, EMAIL, NAME, FACULTY_ID) VALUES
(1, 'cntt_section1@truong.edu.vn', 'Phân lớp CNTT 1', 1),
(2, 'toan_section1@truong.edu.vn', 'Phân lớp Toán 1', 2),
(3, 'vl_section1@truong.edu.vn', 'Phân lớp Vật lý 1', 3),
(4, 'hoa_section1@truong.edu.vn', 'Phân lớp Hóa học 1', 4),
(5, 'khxh_section1@truong.edu.vn', 'Phân lớp KHXH 1', 5),
(6, 'nghe_section1@truong.edu.vn', 'Phân lớp Nghệ thuật 1', 6),
(7, 'yduc_section1@truong.edu.vn', 'Phân lớp Y Dược 1', 7),
(8, 'tdtt_section1@truong.edu.vn', 'Phân lớp TDTT 1', 8);

-- Chèn dữ liệu vào bảng student
INSERT INTO student (STUDENT_ID, NAME, SEX, PHONENUMBER, BIRTHDAY, EMAIL, CLASS_ID) VALUES
(1, 'Nguyễn Văn An', 1, '012-345-6789', '2000-01-15', 'an.nguyen@student.edu.vn', 1),
(2, 'Trần Thị Bích', 0, '023-456-7890', '2000-02-20', 'bich.tran@student.edu.vn', 1),
(3, 'Lê Văn Cường', 1, '034-567-8901', '2001-03-10', 'cuong.le@student.edu.vn', 2),
(4, 'Phạm Thị Duyên', 0, '045-678-9012', '2001-04-05', 'duyen.pham@student.edu.vn', 3),
(5, 'Hoàng Văn Minh', 1, '056-789-0123', '2000-05-25', 'minh.hoang@student.edu.vn', 4),
(6, 'Nguyễn Thị Hương', 0, '067-890-1234', '2000-06-15', 'huong.nguyen@student.edu.vn', 5),
(7, 'Nguyễn Văn Khải', 1, '065-432-1098', '2001-04-12', 'khai.nguyen@student.edu.vn', 8),
(8, 'Trần Thị Tuyết', 0, '054-321-0987', '2000-05-22', 'tuyet.tran@student.edu.vn', 9),
(9, 'Lê Văn Hòa', 1, '043-210-9876', '2000-06-30', 'hoa.le@student.edu.vn', 7),
(10, 'Phạm Thị Thảo', 0, '032-109-8765', '2001-07-15', 'thao.pham@student.edu.vn', 6);

-- Chèn dữ liệu vào bảng subject
INSERT INTO subject (SUBJECT_ID, NAME, CREDIT_HOUR, Section_ID) VALUES
(1, 'Giới thiệu Lập trình', 3, 1),
(2, 'Cấu trúc Dữ liệu', 4, 1),
(3, 'Giải tích I', 4, 2),
(4, 'Cơ học lượng tử', 3, 3),
(5, 'Hóa hữu cơ', 4, 4),
(6, 'Xã hội học', 3, 5),
(7, 'Âm nhạc đại cương', 2, 6),
(8, 'Giải phẫu cơ thể', 4, 7),
(9, 'Dinh dưỡng và sức khỏe', 3, 7),
(10, 'Giáo dục thể chất', 2, 8);

-- Chèn dữ liệu vào bảng lecturer
INSERT INTO lecturer (LECTURE_ID, PHONENUMBER, BIRTHDAY, EMAIL, NAME, SEX, Section_ID) VALUES
(1, '091-234-5678', '1985-09-15', 'nguyen.a@truong.edu.vn', 'Nguyễn Văn A', 1, 1),
(2, '092-345-6789', '1982-09-15', 'tran.b@truong.edu.vn', 'Trần Thị B', 0, 2),
(3, '093-456-7890', '1987-10-20', 'le.c@truong.edu.vn', 'Lê Văn C', 1, 3),
(4, '094-567-8901', '1983-11-25', 'pham.d@truong.edu.vn', 'Phạm Thị D', 0, 4),
(5, '095-678-9012', '1991-12-30', 'nguyen.e@truong.edu.vn', 'Nguyễn Văn E', 1, 5),
(6, '096-789-0123', '1985-02-01', 'vo.g@truong.edu.vn', 'Võ Văn G', 1, 7),
(7, '097-890-1234', '1990-03-15', 'dinh.h@truong.edu.vn', 'Đinh Thị H', 0, 8);

-- Chèn dữ liệu vào bảng Course
INSERT INTO Course (COURSE_ID, TEACHING_START_DATE, CLOSING_DATE, LECTURE_ID, SUBJECT_ID) VALUES
(1, '2024-01-15', '2024-05-15', 1, 1),
(2, '2024-01-20', '2024-05-20', 2, 2),
(3, '2024-01-25', '2024-05-25', 3, 3),
(4, '2024-02-01', '2024-06-01', 4, 4),
(5, '2024-02-15', '2024-06-15', 5, 5),
(6, '2024-02-20', '2024-06-20', 6, 6),
(7, '2024-03-01', '2024-07-01', 7, 7);

-- Chèn dữ liệu vào bảng subject_registration
INSERT INTO subject_registration (STUDENT_ID, REGISTER_DAY, COURSE_ID) VALUES
(1, '2024-01-10', 1),
(2, '2024-01-15', 2),
(3, '2024-01-20', 3),
(4, '2024-01-25', 4),
(5, '2024-02-01', 5),
(6, '2024-02-05', 6),
(7, '2024-03-25', 7),
-- tạo login 
CREATE LOGIN TranAnhDuy
WITH PASSWORD = '123456';
-- tạo user
create user TranAnhDuy for login TranAnhDuy
-- Cấp quyền
USE project;
EXEC sp_addrolemember 'db_owner', 'TranAnhDuy';
-- Tạo schema cho học phần
CREATE SCHEMA academic;
GO

-- Tạo schema cho quản lý
CREATE SCHEMA administration;
GO

-- Tạo bảng faculty trong schema administration
CREATE TABLE administration.faculty (
    FACULTY_ID INT NOT NULL,
    NAME VARCHAR(50) NOT NULL,
    HEAD_OF_FACULTY VARCHAR(30) NOT NULL,
    CONSTRAINT faculty_pk PRIMARY KEY (FACULTY_ID)
);
GO

-- Tạo bảng class trong schema academic
CREATE TABLE academic.class (
    CLASS_ID INT NOT NULL,
    NAME VARCHAR(50) NOT NULL,
    NUMBERS_OF_STUDENT INT NOT NULL,
    FACULTY_ID INT NOT NULL,
    CONSTRAINT class_pk PRIMARY KEY (CLASS_ID),
    CONSTRAINT faculty_class_fk FOREIGN KEY (FACULTY_ID)
        REFERENCES administration.faculty (FACULTY_ID)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION
);
GO

-- Tạo bảng section trong schema academic
CREATE TABLE academic.section (
    Section_ID INT NOT NULL,
    EMAIL VARCHAR(30) NOT NULL,
    NAME VARCHAR(50) NOT NULL,
    FACULTY_ID INT NOT NULL,
    CONSTRAINT section_pk PRIMARY KEY (Section_ID),
    CONSTRAINT faculty_section_fk FOREIGN KEY (FACULTY_ID)
        REFERENCES administration.faculty (FACULTY_ID)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION
);
GO

-- Tạo bảng student trong schema academic
CREATE TABLE academic.student (
    STUDENT_ID INT NOT NULL,
    NAME VARCHAR(50) NOT NULL,
    SEX TINYINT,
    PHONENUMBER VARCHAR(20) NOT NULL,
    BIRTHDAY DATETIME,
    EMAIL VARCHAR(30) NOT NULL,
    CLASS_ID INT NOT NULL,
    CONSTRAINT student_pk PRIMARY KEY (STUDENT_ID),
    CONSTRAINT class_student_fk FOREIGN KEY (CLASS_ID)
        REFERENCES academic.class (CLASS_ID)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION
);
GO

-- Tạo bảng subject trong schema academic
CREATE TABLE academic.subject (
    SUBJECT_ID INT NOT NULL,
    NAME VARCHAR(50) NOT NULL,
    CREDIT_HOUR INT NOT NULL,
    Section_ID INT NOT NULL,
    CONSTRAINT subject_pk PRIMARY KEY (SUBJECT_ID),
    CONSTRAINT section_subject_fk FOREIGN KEY (Section_ID)
        REFERENCES academic.section (Section_ID)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION
);
GO

-- Tạo bảng lecturer trong schema academic
CREATE TABLE academic.lecturer (
    LECTURE_ID INT NOT NULL,
    PHONENUMBER VARCHAR(20) NOT NULL,
    BIRTHDAY DATETIME,
    EMAIL VARCHAR(30) NOT NULL,
    NAME VARCHAR(50) NOT NULL,
    SEX TINYINT,
    Section_ID INT NOT NULL,
    CONSTRAINT lecturer_pk PRIMARY KEY (LECTURE_ID),
    CONSTRAINT section_lecturer_fk FOREIGN KEY (Section_ID)
        REFERENCES academic.section (Section_ID)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION
);
GO

-- Tạo bảng Course trong schema academic
CREATE TABLE academic.Course (
    COURSE_ID INT NOT NULL,
    TEACHING_START_DATE DATETIME NOT NULL,
    CLOSING_DATE DATETIME NOT NULL,
    LECTURE_ID INT NOT NULL,
    SUBJECT_ID INT NOT NULL,
    CONSTRAINT Course_pk PRIMARY KEY (COURSE_ID),
    CONSTRAINT lecturer_Course_fk FOREIGN KEY (LECTURE_ID)
        REFERENCES academic.lecturer (LECTURE_ID)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION,
    CONSTRAINT subject_Course_fk FOREIGN KEY (SUBJECT_ID)
        REFERENCES academic.subject (SUBJECT_ID)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION
);
GO

-- Tạo bảng subject_registration trong schema academic
CREATE TABLE academic.subject_registration (
    STUDENT_ID INT NOT NULL,
    REGISTER_DAY DATETIME NOT NULL,
    COURSE_ID INT NOT NULL,
    CONSTRAINT subject_registration_pk PRIMARY KEY (STUDENT_ID, COURSE_ID),
    CONSTRAINT student_subject_registration_fk FOREIGN KEY (STUDENT_ID)
        REFERENCES academic.student (STUDENT_ID)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION,
    CONSTRAINT Course_subject_registration_fk FOREIGN KEY (COURSE_ID)
        REFERENCES academic.Course (COURSE_ID)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION
);
GO
-- xem bảng có trong schema administration
use project
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'administration';
-- xemmbangr có trong schema academic
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'academic';
-- Tạo view hiển thị danh sách sinh viên cùng với thông tin về các khóa học mà họ đã đăng ký
CREATE VIEW StudentRegistrationView 
AS
 SELECT 
    s.STUDENT_ID,
    s.NAME AS StudentName,
    s.EMAIL AS StudentEmail,
    sr.COURSE_ID,
    sr.REGISTER_DAY
 FROM 
    student s
 JOIN 
    subject_registration sr ON s.STUDENT_ID = sr.STUDENT_ID
GO
-- Xem view 
select * from StudentRegistrationView 
-- View này sẽ hiển thị thông tin về các khóa học và giảng viên phụ trách những khóa học đó
CREATE VIEW CourseLecturerView 
AS
  SELECT 
    c.COURSE_ID,
    c.TEACHING_START_DATE,
    c.CLOSING_DATE,
    l.NAME AS LecturerName,
    l.EMAIL AS LecturerEmail
 FROM 
    Course c
 JOIN 
    lecturer l ON c.LECTURE_ID = l.LECTURE_ID;
GO
-- xem view
select * from CourseLecturerView 



-- PROJECT: STORE PROCEDURE + FUNCTION
-- 22130063 - Trần Anh Duy
-- Nhóm : print("Hello World")
-- Đề tài: Hệ Thống Quản Lý Đào Tạo Đại Học
-- Câu 1
-- "Đếm số lượng sinh viên theo từng giới tính trong một lớp học cụ thể."
USE project
GO
CREATE PROCEDURE CountStudentByGenderInClass(
  @input_class_id INT
)
AS
BEGIN
 SELECT 
  [dbo].[student].SEX AS Gender,
  COUNT([dbo].[student].STUDENT_ID) AS StudentCount
 FROM 
  [dbo].[student]
  INNER JOIN 
  [dbo].[class] ON [dbo].[student].CLASS_ID = [dbo].[class].CLASS_ID
 WHERE
  [dbo].[class].CLASS_ID = @input_class_id
 GROUP BY
  [dbo].[student].SEX
END;

USE project;
GO
EXEC CountStudentByGenderInClass @input_class_id = 2;

-- Câu 2
-- "Lấy danh sách các lớp học trong một khoa cụ thể, cùng tên giảng viên phụ trách
-- và tổng số tín chỉ của các môn học mà giảng viên đó đang giảng dạy trong lớp."

USE PROJECT
GO
CREATE PROCEDURE GETCLASSESLECTURERSANDTOTALCREDITS(
  @input_faculty_id INT
)
AS
BEGIN
 SELECT [dbo].[class].NAME AS Classname,
        [dbo].[lecturer].NAME AS Lecturename,
		SUM([dbo].[subject].CREDIT_HOUR) AS Totalcredit 
 FROM 
  [dbo].[class]
  INNER JOIN
  [dbo].[lecturer] ON [dbo].[class].FACULTY_ID = [dbo].[lecturer].Section_ID
  INNER JOIN 
  [dbo].[subject] ON [dbo].[lecturer].Section_ID = [dbo].[subject].Section_ID
 WHERE
  [dbo].[class].FACULTY_ID = @input_faculty_id
 GROUP BY
  [dbo].[class].CLASS_ID, [dbo].[lecturer].LECTURE_ID,
  [dbo].[class].NAME,              -- 
  [dbo].[lecturer].NAME
 ORDER BY
  Totalcredit DESC
END;

USE PROJECT 
GO
EXEC GETCLASSESLECTURERSANDTOTALCREDITS @input_faculty_id = 5;

SELECT * FROM [dbo].[class]


-- Câu 3
-- "Tính tổng số tín chỉ của các môn học mà một giảng viên đang dạy trong khoa cụ thể."-> FUNCTION

USE PROJECT
GO

CREATE FUNCTION GetTotalCreditsByLecturerAndFaculty(
    @lecturer_id INT,
    @faculty_id INT
)
RETURNS INT
AS
BEGIN 
    DECLARE @total_credits INT;
    
    SELECT 
        @total_credits = SUM([dbo].[subject].CREDIT_HOUR)
    FROM 
        [dbo].[lecturer]
    INNER JOIN 
        [dbo].[subject] ON [dbo].[lecturer].Section_ID = [dbo].[subject].Section_ID
    WHERE 
        [dbo].[lecturer].LECTURE_ID = @lecturer_id 
        AND [dbo].[lecturer].Section_ID = @faculty_id
    GROUP BY 
        [dbo].[lecturer].LECTURE_ID;
    
    RETURN ISNULL(@total_credits, 0); -- Trả về 0 nếu tổng tín chỉ là NULL
END;

USE PROJECT
GO
SELECT dbo.GetTotalCreditsByLecturerAndFaculty(5, 5) AS TotalCredits;

SELECT * FROM [dbo].[lecturer]



-- 22130063 - Trần Anh Duy
-- Bài báo cáo giữa kì
-- Đề tài: Quản Lí Đào Tạo Đại Học
-- Group: Print("Hello World")
-- Phần View
-- Câu hỏi: Hiển thị danh sách môn học và thông tin về các khoa phụ trách môn học đó.
use project 
go
CREATE VIEW SubjectFacultyView 
AS
SELECT 
    sub.SUBJECT_ID AS SubjectID,
    sub.NAME AS SubjectName,
    sub.CREDIT_HOUR AS CreditHour,
    sec.Section_ID AS SectionID,
    sec.NAME AS SectionName,
    fac.FACULTY_ID AS FacultyID,
    fac.NAME AS FacultyName
FROM 
    subject sub
JOIN 
    section sec 
ON 
    sub.Section_ID = sec.Section_ID
JOIN 
    faculty fac 
ON 
    sec.FACULTY_ID = fac.FACULTY_ID;
GO
-- test
select * from SubjectFacultyView 
-- Câu hỏi: Hiển thị danh sách các khoa và số lượng lớp học thuộc mỗi khoa.
use project 
go
CREATE VIEW FacultyClassCountView 
AS
SELECT 
    f.FACULTY_ID AS FacultyID,
    f.NAME AS FacultyName,
    f.HEAD_OF_FACULTY AS HeadOfFaculty,
    COUNT(c.CLASS_ID) AS NumberOfClasses
FROM 
    faculty f
LEFT JOIN 
    class c 
ON 
    f.FACULTY_ID = c.FACULTY_ID
GROUP BY 
    f.FACULTY_ID, f.NAME, f.HEAD_OF_FACULTY;
GO
-- test
select * from FacultyClassCountView 

-- 
-- Phần Procedure 
--"Cập nhật lại số tín chỉ của mỗi môn học dựa trên tổng số sinh viên đã đăng ký vào các khóa học của môn học đó. 
-- Nếu có hơn 30 sinh viên đăng ký, số tín chỉ sẽ được tăng thêm 1. Nếu ít hơn 15 sinh viên đăng ký, số tín chỉ sẽ giảm đi 1. 
-- Số tín chỉ không thay đổi trong các trường hợp còn lại."

--Sử dụng CURSOR để duyệt qua từng môn học trong bảng subject.
--Với mỗi môn học, đếm số lượng sinh viên đã đăng ký thông qua bảng subject_registration.
-- Cập nhật số tín chỉ (CREDIT_HOUR) của môn học dựa trên số lượng sinh viên đăng ký.
CREATE PROC UPDATE_CREDIT_HOUR_BASED_ON_REGISTRATION
AS
BEGIN
    -- Biến lưu thông tin từ con trỏ
    DECLARE @SUBJECT_ID INT;
    DECLARE @CURRENT_CREDIT_HOUR INT;
    DECLARE @TOTAL_STUDENTS INT;

    -- Con trỏ để duyệt qua từng môn học
    DECLARE SUBJECT_CURSOR CURSOR
    FOR
        SELECT SUBJECT_ID, CREDIT_HOUR
        FROM subject;

    -- Mở con trỏ
    OPEN SUBJECT_CURSOR;

    -- Lấy bản ghi đầu tiên từ con trỏ
    FETCH NEXT FROM SUBJECT_CURSOR INTO @SUBJECT_ID, @CURRENT_CREDIT_HOUR;

    -- Bắt đầu vòng lặp
    WHILE @@FETCH_STATUS = 0
    BEGIN
        -- Đếm số lượng sinh viên đã đăng ký vào môn học hiện tại
        SELECT @TOTAL_STUDENTS = COUNT(*)
        FROM subject_registration sr
        JOIN course c ON sr.COURSE_ID = c.COURSE_ID
        WHERE c.SUBJECT_ID = @SUBJECT_ID;

        -- Cập nhật số tín chỉ dựa trên số lượng sinh viên đăng ký
        IF @TOTAL_STUDENTS > 30
        BEGIN
            UPDATE subject
            SET CREDIT_HOUR = @CURRENT_CREDIT_HOUR + 1
            WHERE SUBJECT_ID = @SUBJECT_ID;
        END
        ELSE IF @TOTAL_STUDENTS < 15
        BEGIN
            UPDATE subject
            SET CREDIT_HOUR = @CURRENT_CREDIT_HOUR - 1
            WHERE SUBJECT_ID = @SUBJECT_ID;
        END

        -- Lấy bản ghi tiếp theo từ con trỏ
        FETCH NEXT FROM SUBJECT_CURSOR INTO @SUBJECT_ID, @CURRENT_CREDIT_HOUR;
    END

    -- Đóng và giải phóng con trỏ
    CLOSE SUBJECT_CURSOR;
    DEALLOCATE SUBJECT_CURSOR;
END;
use project
go
select * from [dbo].[subject_registration]
select * from [dbo].[Course]
select * from [dbo].[subject]

-- thực thi
EXEC UPDATE_CREDIT_HOUR_BASED_ON_REGISTRATION;

-- xem lại dữ liệu
select * from [dbo].[subject]


-- Đăng ký cho môn học 1 (Giới thiệu Lập trình) - 35 sinh viên
use project
go
INSERT INTO subject_registration (STUDENT_ID, REGISTER_DAY, COURSE_ID)
VALUES 
(2, '2024-01-11', 1),
(3, '2024-01-12', 1),
(4, '2024-01-13', 1),
(5, '2024-01-14', 1),
(6, '2024-01-15', 1),
(7, '2024-01-16', 1),
(8, '2024-01-17', 1),
(9, '2024-01-18', 1),
(10, '2024-01-19', 1),
(11, '2024-01-20', 1),
(12, '2024-01-21', 1),
(13, '2024-01-22', 1),
(14, '2024-01-23', 1),
(15, '2024-01-24', 1),
(16, '2024-01-25', 1),
(17, '2024-01-26', 1),
(18, '2024-01-27', 1),
(19, '2024-01-28', 1),
(20, '2024-01-29', 1),
(21, '2024-01-30', 1),
(22, '2024-01-31', 1),
(23, '2024-02-01', 1),
(24, '2024-02-02', 1),
(25, '2024-02-03', 1),
(26, '2024-02-04', 1),
(27, '2024-02-05', 1),
(28, '2024-02-06', 1),
(29, '2024-02-07', 1),
(30, '2024-02-08', 1),
(31, '2024-02-09', 1),
(32, '2024-02-10', 1),
(33, '2024-02-11', 1),
(34, '2024-02-12', 1),
(35, '2024-02-13', 1);

-- Đăng ký cho môn học 2 (Cấu trúc Dữ liệu) - 10 sinh viên
INSERT INTO subject_registration (STUDENT_ID, REGISTER_DAY, COURSE_ID)
VALUES 
(1, '2024-01-10', 2),
(3, '2024-01-12', 2),
(4, '2024-01-13', 2),
(5, '2024-01-14', 2),
(6, '2024-01-15', 2),
(7, '2024-01-16', 2),
(8, '2024-01-17', 2),
(9, '2024-01-18', 2),
(10, '2024-01-19', 2);

-- Đăng ký cho môn học 3 (Giải tích I) - 20 sinh viên
INSERT INTO subject_registration (STUDENT_ID, REGISTER_DAY, COURSE_ID)
VALUES 
(1, '2024-01-10', 3),
(2, '2024-01-11', 3),
(4, '2024-01-13', 3),
(5, '2024-01-14', 3),
(6, '2024-01-15', 3),
(7, '2024-01-16', 3),
(8, '2024-01-17', 3),
(9, '2024-01-18', 3),
(10, '2024-01-19', 3),
(11, '2024-01-20', 3),
(12, '2024-01-21', 3),
(13, '2024-01-22', 3),
(14, '2024-01-23', 3),
(15, '2024-01-24', 3),
(16, '2024-01-25', 3),
(17, '2024-01-26', 3),
(18, '2024-01-27', 3),
(19, '2024-01-28', 3),
(20, '2024-01-29', 3);


-- Thêm dữ liệu vào bảng student
INSERT INTO student (STUDENT_ID, NAME, SEX, PHONENUMBER, BIRTHDAY, EMAIL, CLASS_ID)
VALUES
(11, 'Nguyễn Hoàng Hải', 1, '091-111-1111', '2000-05-10', 'hai.nguyen@student.edu.vn', 1),
(12, 'Trần Minh Hằng', 0, '091-222-2222', '2000-06-15', 'hang.tran@student.edu.vn', 1),
(13, 'Lê Thanh Bình', 1, '091-333-3333', '2000-07-20', 'binh.le@student.edu.vn', 2),
(14, 'Phạm Hữu Khoa', 1, '091-444-4444', '2000-08-25', 'khoa.pham@student.edu.vn', 3),
(15, 'Hoàng Thị Linh', 0, '091-555-5555', '2000-09-30', 'linh.hoang@student.edu.vn', 4),
(16, 'Nguyễn Thanh Sơn', 1, '091-666-6666', '2000-10-05', 'son.nguyen@student.edu.vn', 5),
(17, 'Võ Anh Tuấn', 1, '091-777-7777', '2000-11-10', 'tuan.vo@student.edu.vn', 6),
(18, 'Phạm Thị Mai', 0, '091-888-8888', '2000-12-15', 'mai.pham@student.edu.vn', 7),
(19, 'Nguyễn Hồng Hạnh', 0, '091-999-9999', '2000-01-20', 'hanh.nguyen@student.edu.vn', 8),
(20, 'Trần Văn Long', 1, '092-111-1111', '2000-02-25', 'long.tran@student.edu.vn', 9),
(21, 'Nguyễn Văn Hậu', 1, '092-222-2222', '2000-03-05', 'hau.nguyen@student.edu.vn', 1),
(22, 'Trần Thị Thanh', 0, '092-333-3333', '2000-04-10', 'thanh.tran@student.edu.vn', 2),
(23, 'Phạm Hồng Phúc', 1, '092-444-4444', '2000-05-15', 'phuc.pham@student.edu.vn', 3),
(24, 'Lê Thị Hồng', 0, '092-555-5555', '2000-06-20', 'hong.le@student.edu.vn', 4),
(25, 'Nguyễn Văn Nam', 1, '092-666-6666', '2000-07-25', 'nam.nguyen@student.edu.vn', 5),
(26, 'Võ Thị Anh', 0, '092-777-7777', '2000-08-30', 'anh.vo@student.edu.vn', 6),
(27, 'Hoàng Văn Phong', 1, '092-888-8888', '2000-09-05', 'phong.hoang@student.edu.vn', 7),
(28, 'Phạm Thị Huyền', 0, '092-999-9999', '2000-10-10', 'huyen.pham@student.edu.vn', 8),
(29, 'Lê Quang Hải', 1, '093-111-1111', '2000-11-15', 'hai.le@student.edu.vn', 9),
(30, 'Nguyễn Thị Ánh', 0, '093-222-2222', '2000-12-20', 'anh.nguyen@student.edu.vn', 1),
(31, 'Hoàng Văn Lâm', 1, '093-333-3333', '2000-01-25', 'lam.hoang@student.edu.vn', 2),
(32, 'Trần Thị Lan', 0, '093-444-4444', '2000-02-15', 'lan.tran@student.edu.vn', 3),
(33, 'Phạm Thái Bình', 1, '093-555-5555', '2000-03-20', 'thai.pham@student.edu.vn', 4),
(34, 'Nguyễn Văn Tùng', 1, '093-666-6666', '2000-04-25', 'tung.nguyen@student.edu.vn', 5),
(35, 'Lê Thị Hồng Nhung', 0, '093-777-7777', '2000-05-30', 'nhung.le@student.edu.vn', 6);

select * from student;



--Yêu cầu: Xây dựng một thủ tục lưu trữ thêm giảng viên mới vào một phân khoa (Section) 
--và đồng thời cập nhật thông tin số lượng giảng viên trong khoa (Faculty) một cách tự động. 
--Nếu việc thêm hoặc cập nhật thất bại, mọi thay đổi phải được hoàn tác (ROLLBACK TRANSACTION).
CREATE PROCEDURE ADD_LECTURER_TO_SECTION
    @lecturerID INT,
    @name NVARCHAR(50),
    @phoneNumber NVARCHAR(20),
    @birthday DATE,
    @email NVARCHAR(30),
    @sex TINYINT,
    @sectionID INT,
    @result BIT OUTPUT
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        -- Mặc định kết quả là thất bại
        SET @result = 0;

        -- Kiểm tra Section có tồn tại hay không
        IF NOT EXISTS (SELECT 1 FROM section WHERE Section_ID = @sectionID)
        BEGIN
            RAISERROR('Section không tồn tại.', 16, 1);
            ROLLBACK TRANSACTION;
            RETURN;
        END

        -- Thêm giảng viên vào bảng lecturer
        INSERT INTO lecturer (LECTURE_ID, PHONENUMBER, BIRTHDAY, EMAIL, NAME, SEX, Section_ID)
        VALUES (@lecturerID, @phoneNumber, @birthday, @email, @name, @sex, @sectionID);

        -- Tự động cập nhật số lượng giảng viên trong Faculty
        UPDATE faculty
        SET HEAD_OF_FACULTY = CONCAT('Updated at ', CAST(GETDATE() AS NVARCHAR))
        WHERE FACULTY_ID = (SELECT FACULTY_ID FROM section WHERE Section_ID = @sectionID);

        -- Thành công, commit giao dịch
        SET @result = 1;
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        -- Xử lý lỗi
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        -- Trả thông báo lỗi
        DECLARE @error_message NVARCHAR(4000) = ERROR_MESSAGE();
        RAISERROR(@error_message, 16, 1);
    END CATCH
END;
-- Test 
DECLARE @result BIT;
EXEC ADD_LECTURER_TO_SECTION 
    @lecturerID = 13, 
    @name = 'Lê Văn Hùng',
@phoneNumber = '097-888-9999', 
    @birthday = '1987-03-25', 
    @email = 'hung.le@school.edu.vn', 
    @sex = 1, 
    @sectionID = 3, 
    @result OUTPUT;
PRINT 'Kết quả: ' + CAST(@result AS NVARCHAR);

--Yêu cầu: Tạo một thủ tục lưu trữ để tìm tổng số tín chỉ mà một sinh viên đã đăng ký trong một kỳ học.
--Thủ tục này sẽ sử dụng một hàm để tính tổng số tín chỉ cho từng môn học mà sinh viên đã đăng ký.
USE PROJECT
GO
CREATE FUNCTION CALCULATE_TOTAL_CREDIT(@studentID INT)
RETURNS INT
AS
BEGIN
    DECLARE @totalCredit INT;

    SELECT @totalCredit = SUM(s.CREDIT_HOUR)
    FROM subject_registration sr
    JOIN Course c ON sr.COURSE_ID = c.COURSE_ID
    JOIN subject s ON c.SUBJECT_ID = s.SUBJECT_ID
    WHERE sr.STUDENT_ID = @studentID;

    -- Trả về tổng số tín chỉ
    RETURN ISNULL(@totalCredit, 0);
END;
USE PROJECT
GO
CREATE PROCEDURE GET_TOTAL_CREDIT_FOR_STUDENT
    @studentID INT,
    @totalCredit INT OUTPUT
AS
BEGIN
    BEGIN TRY
        -- Gọi hàm để lấy tổng số tín chỉ
        SET @totalCredit = dbo.CALCULATE_TOTAL_CREDIT(@studentID);

        -- Trả về kết quả
        PRINT 'Tổng số tín chỉ cho sinh viên có ID ' + CAST(@studentID AS NVARCHAR) + ': ' + CAST(@totalCredit AS NVARCHAR);
    END TRY
    BEGIN CATCH
        -- Xử lý lỗi
        PRINT 'Đã xảy ra lỗi: ' + ERROR_MESSAGE();
    END CATCH
END;
-- Thêm dữ liệu cho subject_registration (nếu chưa đủ)
INSERT INTO subject_registration (STUDENT_ID, REGISTER_DAY, COURSE_ID) VALUES
(8, '2024-03-15', 1), -- Sinh viên 8 đăng ký Course ID 1 (3 tín chỉ)
(8, '2024-03-15', 2), -- Sinh viên 8 đăng ký Course ID 2 (4 tín chỉ)
(9, '2024-04-10', 3), -- Sinh viên 9 đăng ký Course ID 3 (4 tín chỉ)
(10, '2024-04-12', 6); -- Sinh viên 10 đăng ký Course ID 6 (3 tín chỉ)
-- Biến OUTPUT để nhận kết quả
DECLARE @totalCredit INT;

-- Test Case 1: Sinh viên có ID = 8 (đã đăng ký 2 môn, tổng tín chỉ = 7)
EXEC GET_TOTAL_CREDIT_FOR_STUDENT @studentID = 8, @totalCredit = @totalCredit OUTPUT;
PRINT 'Tổng tín chỉ của sinh viên ID 8: ' + CAST(@totalCredit AS NVARCHAR);

-- Test Case 2: Sinh viên có ID = 9 (đã đăng ký 1 môn, tổng tín chỉ = 4)
EXEC GET_TOTAL_CREDIT_FOR_STUDENT @studentID = 9, @totalCredit = @totalCredit OUTPUT;
PRINT 'Tổng tín chỉ của sinh viên ID 9: ' + CAST(@totalCredit AS NVARCHAR);

-- Test Case 3: Sinh viên có ID = 10 (đã đăng ký 1 môn, tổng tín chỉ = 3)
EXEC GET_TOTAL_CREDIT_FOR_STUDENT @studentID = 10, @totalCredit = @totalCredit OUTPUT;
PRINT 'Tổng tín chỉ của sinh viên ID 10: ' + CAST(@totalCredit AS NVARCHAR);

-- Test Case 4: Sinh viên có ID = 11 (không tồn tại)
EXEC GET_TOTAL_CREDIT_FOR_STUDENT @studentID = 11, @totalCredit = @totalCredit OUTPUT;
PRINT 'Tổng tín chỉ của sinh viên ID 11: ' + CAST(@totalCredit AS NVARCHAR);
-- Test Case 5: Sinh viên có ID = 12 (tồn tại nhưng không đăng ký môn nào)
EXEC GET_TOTAL_CREDIT_FOR_STUDENT @studentID = 12, @totalCredit = @totalCredit OUTPUT;
PRINT 'Tổng tín chỉ của sinh viên ID 12: ' + CAST(@totalCredit AS NVARCHAR);



-- Phần Trigger
-- Bài toán
-- Khi một sinh viên đăng ký môn học mới (INSERT INTO subject_registration), nếu tổng số tín chỉ của sinh viên vượt quá 20 tín chỉ
-- hệ thống sẽ tự động xóa bản ghi vừa được thêm mà không sử dụng transaction và ghi lại thông báo vào bảng log_messages.
select * from [dbo].[subject_registration]
select * from [dbo].[subject]
select * from [dbo].[Course]
use project 
go
CREATE TRIGGER trg_check_credit_limit
ON subject_registration
AFTER INSERT
AS
BEGIN
    -- Khai báo các biến
    DECLARE @studentID INT, @courseID INT, @totalCredit INT;

    -- Lấy thông tin từ bản ghi vừa thêm
    SELECT @studentID = STUDENT_ID, @courseID = COURSE_ID
    FROM inserted;

    -- Tính tổng tín chỉ của sinh viên
    SELECT @totalCredit = SUM(s.CREDIT_HOUR)
    FROM subject_registration sr
    JOIN Course c ON sr.COURSE_ID = c.COURSE_ID
    JOIN subject s ON c.SUBJECT_ID = s.SUBJECT_ID
    WHERE sr.STUDENT_ID = @studentID;

    -- Kiểm tra nếu tổng tín chỉ vượt quá 20
    IF @totalCredit > 10
    BEGIN
        -- Xóa bản ghi vừa thêm
        DELETE FROM subject_registration
        WHERE STUDENT_ID = @studentID AND COURSE_ID = @courseID;

        -- Ghi log vào bảng log_messages
        INSERT INTO log_messages (STUDENT_ID, COURSE_ID, MESSAGE)
        VALUES (@studentID, @courseID, N'Tổng số tín chỉ vượt quá giới hạn (20 tín chỉ). Đăng ký bị hủy.');
    END
END;
-- tạo bảng log để lưu các khóa học mà sinh viên đăng ký bị hủy do vượt quá số tín chỉ
CREATE TABLE log_messages (
    LOG_ID INT IDENTITY(1,1) PRIMARY KEY, -- ID tự tăng để đánh dấu từng log
    STUDENT_ID INT NOT NULL,             -- Mã sinh viên gây ra lỗi
    COURSE_ID INT NOT NULL,              -- Mã khóa học liên quan đến lỗi
    MESSAGE NVARCHAR(255) NOT NULL,      -- Nội dung thông báo lỗi
    CREATED_AT DATETIME DEFAULT GETDATE() -- Thời gian log được tạo
);


-- Thêm đăng ký để kiểm tra trigger
INSERT INTO subject_registration (STUDENT_ID, REGISTER_DAY, COURSE_ID) VALUES
--(8, GETDATE(), 4), -- Thêm một môn để vượt giới hạn
--(8, GETDATE(), 5); -- Thêm một môn khác để tiếp tục kiểm tra
(8, GETDATE(), 7);

select * from log_messages


-- Đặt bài toán: Khi cố gắng chèn một bản ghi mới vào bảng student, nếu CLASS_ID không tồn tại trong bảng class, 
-- hệ thống sẽ không thực hiện việc chèn, mà thay vào đó ghi log thông báo vào bảng log_messages để người quản trị
-- có thể kiểm tra.
use project 
go
CREATE TRIGGER trg_instead_of_insert_student
ON student
INSTEAD OF INSERT
AS
BEGIN
-- Chèn vào bảng student các bản ghi có CLASS_ID hợp lệ
    INSERT INTO student (STUDENT_ID, NAME, SEX, PHONENUMBER, BIRTHDAY, EMAIL, CLASS_ID)
    SELECT STUDENT_ID, NAME, SEX, PHONENUMBER, BIRTHDAY, EMAIL, CLASS_ID
    FROM INSERTED
    WHERE CLASS_ID IN (SELECT CLASS_ID FROM class);

    -- Ghi log các bản ghi có CLASS_ID không hợp lệ
    INSERT INTO log_messages (STUDENT_ID, COURSE_ID, MESSAGE)
    SELECT STUDENT_ID, null, N'CLASS_ID không tồn tại.'
    FROM INSERTED
    WHERE CLASS_ID NOT IN (SELECT CLASS_ID FROM class);
END;
-- dữ liệu hợp lệ
INSERT INTO student (STUDENT_ID, NAME, SEX, PHONENUMBER, BIRTHDAY, EMAIL, CLASS_ID)
VALUES (36, 'Nguyễn Văn Tài', 1, '012-345-6789', '2002-02-14', 'tai.nguyen@student.edu.vn', 1);
-- dữ liệu sai
INSERT INTO student (STUDENT_ID, NAME, SEX, PHONENUMBER, BIRTHDAY, EMAIL, CLASS_ID)
VALUES (37, 'Trần Thị Lan', 0, '098-765-4321', '2003-03-20', 'lan.tran@student.edu.vn', 99);
select * from student


-- thay đổi kdl
ALTER TABLE log_messages
ALTER COLUMN COURSE_ID INT NULL;
use project 
go
select * from log_messages

