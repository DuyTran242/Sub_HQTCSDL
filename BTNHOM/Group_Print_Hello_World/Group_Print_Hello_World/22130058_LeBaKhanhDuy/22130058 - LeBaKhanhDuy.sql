--22130058 - Le Ba Khanh Duy

--part 1: views
--view 1: studentDetails
create view studentDetails
with schemabinding
as
select 
    s.STUDENT_ID,
    s.NAME as sName,
    s.EMAIL,
    s.PHONENUMBER,
    c.NAME as className,
    f.NAME as facultyName
from 
    dbo.student s
join
    dbo.class c on s.CLASS_ID = c.CLASS_ID
join
    dbo.faculty f on c.FACULTY_ID = f.FACULTY_ID;
go

--view 2: courseDetail
create view courseDetail
as
select
    cs.COURSE_ID,
    cs.TEACHING_START_DATE,
    cs.CLOSING_DATE,
    sj.NAME as SubjectName,
    sj.CREDIT_HOUR,
    l.NAME as LecturerName,
	l.EMAIL as LecturerEmail
from
    dbo.Course cs
join
    dbo.subject sj on cs.SUBJECT_ID = sj.SUBJECT_ID
join
    dbo.lecturer l on cs.LECTURE_ID = l.LECTURE_ID;
go

--part 2: stored procedures
--sp 1: updateTotalStudent
create procedure updateTotalStudent
as
begin
    declare @ClassID int, @count int
    declare classCur cursor
	for
    select CLASS_ID
    from dbo.class

    open classCur
    fetch next from classCur
	into @ClassID
    while @@FETCH_STATUS = 0
    begin
        select @count = count(STUDENT_ID)
        from dbo.student
        where CLASS_ID = @ClassID

        update dbo.class
        set NUMBERS_OF_STUDENT = @count
        where CLASS_ID = @ClassID

        fetch next from ClassCursor 
		into @ClassID
    end

    close classCur
    deallocate classCur
end
go
--test
exec updateTotalStudent
go

--2: registerStudent
create procedure registerStudent
    @StudentID int,
    @CourseID int
as
begin
    begin transaction
	begin try
        insert into dbo.subject_registration (STUDENT_ID, REGISTER_DAY, COURSE_ID)
        values (@StudentID, GETDATE(), @CourseID)
		commit transaction
        print 'Success!'
    end try
	begin catch
        rollback transaction
        print 'Failed ' + error_message()
    end catch
end
go
--test
exec registerStudent @StudentID = 8, @CourseID = 1 --success
exec registerStudent @StudentID = 9, @CourseID = 9 --failed
go

--3: getTotalStudentInFaculty
--supported function
create function getTotalStudent (@FacultyID int)
returns int
as
begin
    declare @totalStudent int
    select @totalStudent = count(s.STUDENT_ID)
    from dbo.student s
    join dbo.class c on s.CLASS_ID = c.CLASS_ID
    where c.FACULTY_ID = @FacultyID

    return @totalStudent
end
go
--procedure
create procedure getTotalStudentInFaculty
    @FacultyID int
as
begin
    declare @total int
    set @total = dbo.getTotalStudent(@FacultyID)

    print 'Total students in ' + cast(@FacultyID as varchar) + ': ' + cast(@total as varchar)
end
go
--test
exec getTotalStudentInFaculty @FacultyID = 2
go

--triggers
--1: before/after trigger
create trigger trg_updateStudentCount
on dbo.student
after insert
as
begin
    declare @ClassID int, @studentCount int
    select @ClassID = CLASS_ID from inserted

    select @StudentCount = count(STUDENT_ID)
    from dbo.student
    where CLASS_ID = @ClassID

    update dbo.class
    set NUMBERS_OF_STUDENT = @studentCount
    where CLASS_ID = @ClassID
end
go

--2: instead of trigger
create trigger trg_checkSubjectRegistration
on dbo.subject_registration
instead of insert
as
begin
  
    insert into dbo.subject_registration (STUDENT_ID, REGISTER_DAY, COURSE_ID)
    select
        inserted.STUDENT_ID,
		GETDATE() as REGISTER_DAY,
        inserted.COURSE_ID
	from inserted
    where exists (
        select 1 
        from dbo.student s 
        where s.STUDENT_ID = inserted.STUDENT_ID
    )
    and exists (
        select 1 
        from dbo.course c
        where c.COURSE_ID = inserted.COURSE_ID
    )
end
go
