-- 21130644 - Nguyễn Huy Vũ
-- Nhóm : print("Hello World")
-- Đề tài: Hệ Thống Quản Lý Đào Tạo Đại Học
CREATE FUNCTION ViewAllStudentsClass (@idClass INT)
RETURNS TABLE
AS
RETURN 
(
    SELECT 
        s.STUDENT_ID,
        s.NAME,
        s.SEX,
        s.PHONENUMBER,
        s.BIRTHDAY,
        s.EMAIL,
        s.CLASS_ID
    FROM 
        student s
    WHERE 
        s.CLASS_ID = @idClass
);
SELECT * FROM ViewAllStudentsClass(1);

Create PROCEDURE subjectRegistration(@idStudent INT, @idCourse INT,  @isSuccess BIT OUTPUT)
AS
BEGIN
	DECLARE @slotVar INT;
	SET @slotVar = (	select slot
					from course
					where COURSE_ID = @idCourse) 
	 IF EXISTS (
        SELECT 1 
        FROM subject_registration 
        WHERE STUDENT_ID = @idStudent AND COURSE_ID = @idCourse
    )
    BEGIN
       
        SET @isSuccess = 0;
        RETURN;
    END
	if(@slotVar > 0) BEGIN
		UPDATE course
		set slot = slot - 1
		where COURSE_ID = @idCourse;
		
		INSERT INTO subject_registration (STUDENT_ID, REGISTER_DAY,COURSE_ID) 
			values
			(@idStudent,GETDATE(), @idCourse);
		 SET @isSuccess = 1;
	END
		ELSE
    BEGIN
        SET @isSuccess = 0;
    END
END;

DECLARE @resuld BIT;

EXEC subjectRegistration @idStudent = 1, 
                         @idCourse = 10000, 
                         @isSuccess = @resuld OUTPUT;

SELECT @resuld AS RegistrationStatus;
