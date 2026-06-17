#views
use mits;
create view empdeptview as select e.emp_name,e.emp_id,d.location,d.dept_name from emp e inner join department d on e.dept_id=d.dept_id;
select *from empdeptview;
create view b as select * from emp where dept_id in (20,40,50,60);
select*from b;
create view c as select e.emp_name,e.hire_date,e.salary,m.emp_name "manager_name",m.hire_date"manager_hiredate",m.salary"manager_salary"
from emp e join emp m on e.emp_id=m.manager_id where m.salary>40000;
select*from c;
select manager_name,manager_hiredate,manager_salary from c;
drop view b;
select count(e.emp_id),d.dept_name from emp e inner join department d on e.dept_id=d.dept_id group by d.dept_name;
select e.emp_id,e.emp_name,e.salary,d.dept_name from emp e inner join department d on e.dept_id=d.dept_id order by d.dept_name;
select avg(e.salary) as 'avg_salary' from emp e inner join department d on e.dept_id=d.dept_id group by d.dept_name;