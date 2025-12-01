create login VuAnhViet
	with password = '123'
;
create user VuAnhViet 
	for login VuAnhViet;

-- Tạo View StudentDetailView để hiển thị thông tin chi tiết về sinh viên cùng với thông tin về lớp và khoa của họ:

CREATE VIEW StudentDetailView AS
SELECT 
    s.STUDENT_ID, 
    s.NAME AS StudentName, 
    s.EMAIL, 
    s.PHONENUMBER,
    c.NAME AS ClassName,
    f.NAME AS FacultyName
FROM 
    student s
JOIN 
    class c ON s.CLASS_ID = c.CLASS_ID
JOIN 
    faculty f ON c.FACULTY_ID = f.FACULTY_ID;

-- Tạo View CourseDetailsView để hiển thị chi tiết khóa học với thông tin về giảng viên và môn học:
 
CREATE VIEW CourseDetailsView AS
SELECT 
    c.COURSE_ID,
    c.TEACHING_START_DATE,
    c.CLOSING_DATE,
    c.SLOT,
    l.NAME AS LecturerName,
    s.NAME AS SubjectName,
    sec.NAME AS SectionName
FROM 
    Course c
JOIN 
    lecturer l ON c.LECTURE_ID = l.LECTURE_ID
JOIN 
    subject s ON c.SUBJECT_ID = s.SUBJECT_ID
JOIN 
    section sec ON s.Section_ID = sec.Section_ID;

GRANT SELECT ON StudentDetailView TO VuAnhViet;
GRANT SELECT ON CourseDetailsView TO VuAnhViet;

-- Procedure sử dụng Cursor
-- Procedure tính tổng số sinh viên mỗi khoa bằng con trỏ:

CREATE PROCEDURE CalculateFacultyStudentCount
AS
BEGIN
    -- khai báo biến
    DECLARE @FacultyID INT
    DECLARE @FacultyName VARCHAR(50)
    DECLARE @StudentCount INT

    -- Bảng tạm lưu trữ kết quả
    CREATE TABLE #FacultyStudentCounts (
        FacultyID INT,
        FacultyName VARCHAR(50),
        TotalStudents INT
    )

    -- Khai báo cursor
    DECLARE faculty_cursor CURSOR FOR 
    SELECT FACULTY_ID, NAME FROM faculty

    -- Mở cursor
    OPEN faculty_cursor

    -- Nạp hàng đầu tiên
    FETCH NEXT FROM faculty_cursor INTO @FacultyID, @FacultyName

    -- Vòng lặp qua cursor
    WHILE @@FETCH_STATUS = 0
    BEGIN
        -- Calculate student count for this faculty
        SELECT @StudentCount = COUNT(*)
        FROM student s
        JOIN class c ON s.CLASS_ID = c.CLASS_ID
        WHERE c.FACULTY_ID = @FacultyID

        
        INSERT INTO #FacultyStudentCounts 
        VALUES (@FacultyID, @FacultyName, @StudentCount)

        -- Fetch next row
        FETCH NEXT FROM faculty_cursor INTO @FacultyID, @FacultyName
    END

    
    CLOSE faculty_cursor
    DEALLOCATE faculty_cursor

    z
    SELECT * FROM #FacultyStudentCounts

    
    DROP TABLE #FacultyStudentCounts
END

-- Procedure transaction đăng ký sinh viên vào khóa học
CREATE PROCEDURE RegisterStudentForCourse
    @StudentID INT,
    @CourseID INT
AS
BEGIN
    
    BEGIN TRANSACTION

    BEGIN TRY
        -- kiểm tra nếu sinh viên đã đăng ký chưa
        IF EXISTS (SELECT 1 FROM subject_registration 
                   WHERE STUDENT_ID = @StudentID AND COURSE_ID = @CourseID)
        BEGIN
            RAISERROR('Student already registered for this course', 16, 1)
        END

        
        INSERT INTO subject_registration (STUDENT_ID, REGISTER_DAY, COURSE_ID)
        VALUES (@StudentID, GETDATE(), @CourseID)

       
        COMMIT TRANSACTION
        
        PRINT 'Student successfully registered for the course'
    END TRY
    BEGIN CATCH
        -- Rollback transaction on error
        ROLLBACK TRANSACTION
        
        -- Raise error
        DECLARE @ErrorMessage NVARCHAR(4000)
        SET @ErrorMessage = ERROR_MESSAGE()
        RAISERROR(@ErrorMessage, 16, 1)
    END CATCH
END

-- Procedure gọi hàm lấy sinh viên theo từng khoa
CREATE FUNCTION dbo.GetStudentsByFaculty(@FacultyID INT)
RETURNS TABLE
AS
RETURN (
    SELECT 
        s.STUDENT_ID, 
        s.NAME, 
        s.EMAIL, 
        s.PHONENUMBER,
        dbo.CalculateAge(s.BIRTHDAY) AS Age,
        f.NAME AS FacultyName,
        c.NAME AS ClassName
    FROM student s
    JOIN class c ON s.CLASS_ID = c.CLASS_ID
    JOIN faculty f ON c.FACULTY_ID = f.FACULTY_ID
    WHERE f.FACULTY_ID = @FacultyID
)
SELECT * FROM dbo.GetStudentsByFaculty(1);

GRANT EXECUTE ON CalculateFacultyStudentCount TO VuAnhViet;
GRANT EXECUTE ON RegisterStudentForCourse TO VuAnhViet;
GRANT SELECT ON dbo.GetStudentsByFaculty TO VuAnhViet;

-- Trigger
-- Trigger Instead of Ngăn chặn việc thêm sinh viên đã đăng ký vào cùng một khóa học.

CREATE TRIGGER trg_BeforeStudentRegistration
ON subject_registration
INSTEAD OF INSERT
AS
BEGIN
     
    DECLARE @StudentID INT
    DECLARE @CourseID INT
    DECLARE @RegisterDay DATETIME

    
    SELECT @StudentID = STUDENT_ID, 
           @CourseID = COURSE_ID,
           @RegisterDay = REGISTER_DAY 
    FROM inserted

    
    IF EXISTS (SELECT 1 FROM subject_registration 
               WHERE STUDENT_ID = @StudentID AND COURSE_ID = @CourseID)
    BEGIN
        RAISERROR('Student is already registered for this course', 16, 1)
        RETURN
    END

    
    INSERT INTO subject_registration (STUDENT_ID, REGISTER_DAY, COURSE_ID)
    VALUES (@StudentID, @RegisterDay, @CourseID)
END

-- After Update Trigger Ghi lại các thay đổi về ngày bắt đầu/kết thúc của một khóa học vào bảng CourseChangeLog.

CREATE TABLE CourseChangeLog (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    CourseID INT,
    OldStartDate DATETIME,
    NewStartDate DATETIME,
    OldClosingDate DATETIME,
    NewClosingDate DATETIME,
    ChangedAt DATETIME DEFAULT GETDATE()
)

CREATE TRIGGER trg_AfterCourseUpdate
ON Course
AFTER UPDATE
AS
BEGIN
    INSERT INTO CourseChangeLog 
    (CourseID, OldStartDate, NewStartDate, OldClosingDate, NewClosingDate)
    SELECT 
        i.COURSE_ID, 
        d.TEACHING_START_DATE, 
        i.TEACHING_START_DATE,
        d.CLOSING_DATE, 
        i.CLOSING_DATE
    FROM inserted i
    JOIN deleted d ON i.COURSE_ID = d.COURSE_ID
    WHERE 
        i.TEACHING_START_DATE != d.TEACHING_START_DATE OR 
        i.CLOSING_DATE != d.CLOSING_DATE
END 