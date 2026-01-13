-- PHẦN A 
-- 01
create view View_StudentBasic as
select  s.StudentID,s.FullName,d.DeptName
from Student s
join Department d
on s.DeptID=d.DeptID;
select * from View_StudentBasic;


-- 02
create index idx_Student_FullName on student(FullName);

-- 03
drop procedure if exists GetStudentsIT;
DELIMITER $$

CREATE PROCEDURE GetStudentsIT()
BEGIN
    SELECT s.*,d.DeptName
    FROM student s
    join department d
    on s.DeptID=d.DeptID
    where d.DeptName='Information Technology'
    ;
END $$

DELIMITER ;

CALL GetStudentsIT();

