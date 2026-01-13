drop view if exists View_IT_Enrollment_DB;

create view View_IT_Enrollment_DB as
select e.StudentID id_hocSinh,e.CourseID,e.Score diem
from Enrollment e

where e.CourseID='C00001'
WITH CHECK OPTION
;
drop procedure if exists UpdateScore_IT_DB;
DELIMITER $$
create procedure UpdateScore_IT_DB(p_StudentID CHAR(6),INOUT p_NewScore float)
begin 
if p_NewScore >10 then
	set p_NewScore=10;
    else 
    update View_IT_Enrollment_DB 
    set Score=p_NewScore
    where StudentID =p_StudentID
    ;
    end if;
end $$
DELIMITER ;
    set @newScore =5;
    call UpdateScore_IT_DB('S00001',@newScore);
    SELECT * from View_IT_Enrollment_DB; 
    

