#joins 
use mits;
#inner join
select emp.emp_name, department.dept_name from emp inner join department on emp.dept_id=department.dept_id;
select e.emp_name,e.salary,d.dept_name, d.dept_id from emp e inner join department d on e.dept_id=d.dept_id;
select e.emp_id, e.emp_name,p.pro_name,ep.pro_id from emp e inner join employee_project ep on 
e.emp_id=ep.emp_id inner join project p on p.pro_id=ep.pro_id;
select e.emp_id, e.emp_name,e.salary,d.dept_id,ep.allocation_percent from emp e inner join department d on 
e.dept_id=d.dept_id  inner join employee_project ep on e.emp_id=e.emp_id;
select e.emp_name,e.salary,e.gender,d.dept_id,d.dept_name from emp e inner join department d on 
e.dept_id=d.dept_id where d.dept_id=20;
select e.emp_name,d.dept_name,e.dept_id,e.salary,m.emp_name"managername", d1.dept_name,m.dept_id, m.salary 
from emp e inner join department d on e.dept_id=d.dept_id 
join emp m on e.manager_id=m.emp_id 
inner join department d1 on m.dept_id=d1.dept_id;
select*from emp;

#cross join (creates all possible pairings between the two datasets without looking for matching IDs or columns)
select e.emp_name, d.dept_name from emp e cross join department d;
select e.emp_name, d.dept_name,p.pro_name from emp e cross join department d cross join project p;
select e.emp_name, ep.manager_id from emp e cross join emp ep;
select count(*) from emp cross join project cross join emp_pro;

#right and left join
select p.pro_name, e.emp_name from emp_pro ep right join project p on ep.pro_id=p.pro_id
left join emp e on ep.emp_id=e.emp_id; 
select e.emp_name, d.location from emp e left join department d on e.dept_id=d.dept_id;
select e.emp_name,e.salary, d.dept_name from emp e right join department d on e.dept_id=d.dept_id order by e.salary asc;
select d.dept_name, e.emp_name from department d right join emp e on e.dept_id=d.dept_id;
select d.* from emp e right join department d on e.dept_id=d.dept_id where e.emp_id is null;
select d.* from emp e right join department d on e.dept_id=d.dept_id;

#self join
select e.emp_name"empname",ep.emp_name"managername" from emp e join emp ep on e.manager_id=ep.emp_id;
select e.emp_name"empname",ep.emp_name"managername" from emp e join emp ep on e.manager_id=ep.emp_id where ep.emp_name='vikram';

