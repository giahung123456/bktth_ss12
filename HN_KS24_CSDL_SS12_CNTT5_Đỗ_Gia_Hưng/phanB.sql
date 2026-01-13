-- phần b
-- 04
drop view View_StudentCountByDept;
create view View_StudentCountByDept as
 SELECT d.DeptName,count(s.StudentID) TotalStudents
FROM student s
    join department d
    on s.DeptID=d.DeptID
    group by s.DeptID
    ;
select * from View_StudentCountByDept;


-- 05
select max(v.TotalStudents)
from View_StudentCountByDept v;

-- 06
-- a
DELIMITER $$
CREATE PROCEDURE GetTopScoreStudent(p_CourseID int)
begin 
