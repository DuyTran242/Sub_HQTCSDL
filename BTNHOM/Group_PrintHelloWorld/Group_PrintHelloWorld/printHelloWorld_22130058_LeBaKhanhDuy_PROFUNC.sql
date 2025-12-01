-- 22130058 - Lê Bá Khánh Duy
-- Nhóm : print("Hello World")
-- Đề tài: Hệ Thống Quản Lý Đào Tạo Đại Học
---thêm khóa học mới
--stored procedure
create procedure AddNewCourse(
    @CourseID int,
    @Name varchar(50),
    @CreditHours int,
    @InstructorID int)
as
begin
    insert into Course(Course_ID, Name, Credit_Hours, Instructor_ID)
    values (@CourseID, @Name, @CreditHours, @InstructorID)
end;

--execute
exec AddNewCourse 
    @CourseID = 101, 
    @Name = 'Introduction to Database', 
    @CreditHours = 3, 
    @InstructorID = 5;

--function 
Create function GetCourseDetails (@CourseID int)
returns table 
as
return
(   select Name, Credit_Hours, Instructor_ID 
    from Course 
    where Course_ID = @CourseID
);
--execute
select * 
from GetCourseDetails(101);
