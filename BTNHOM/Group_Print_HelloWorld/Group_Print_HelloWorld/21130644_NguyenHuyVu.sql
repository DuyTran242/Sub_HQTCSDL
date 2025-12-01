-- 21130644 - Nguyễn Huy Vũ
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


create login NguyenHuyVu
	with password = '1'
;
create user NguyenHuyVu 
	for login NguyenHuyVu;



GO
-- View coi tất cả học sinh của trường
CREATE VIEW ViewSeeAllStudents 
AS
	SELECT student.NAME
	FROM faculty
		JOIN class ON class.FACULTY_ID = faculty.FACULTY_ID
		JOIN student ON student.CLASS_ID = class.CLASS_ID

GO

-- View coi tất cả giáo viên của trường
CREATE VIEW ViewSeeAllLecturer
AS
	SELECT lecturer.NAME
	FROM faculty
		JOIN section ON section.FACULTY_ID = faculty.FACULTY_ID
		JOIN lecturer ON lecturer.Section_ID= section.Section_ID
GO

GRANT SELECT ON [dbo].[ViewSeeAllLecturer]TO NguyenHuyVu;
GRANT SELECT ON [dbo].[ViewSeeAllStudents]TO NguyenHuyVu;





