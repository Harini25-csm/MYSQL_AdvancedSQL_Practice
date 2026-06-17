use mits;
select emp_id, emp_name, gender, dept_name, location from emp e 
 join department d 
 on e.dept_id=d.dept_id;