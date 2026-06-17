#group/aggregate/multi-row functions
use mits;
select sum(salary) from emp where manager_id in (105,106,107);
select avg(salary) from emp where dept_id in (20);
select count(emp_id) from emp where month(hire_date) in (1,3,7,10,11,8) and manager_id is not null;
select emp_name,avg(salary) from emp where salary>avg(salary);
select emp_name from emp where salary > (select avg(salary) from emp);# subquery which combines/include more than 1 query
select max(salary) from emp;
select * from emp where emp_id=(select manager_id from emp where emp_name='Rahul');
select max(salary) from emp where salary<(select max(salary)from emp);
select max(salary) from emp where salary<(select max(salary)from emp where salary<(select max(salary)from emp));
select min(salary) from emp where salary>(select min(salary)from emp);
select min(hire_date) from emp where hire_date>(select min(hire_date)from emp);
select*from emp where hire_date=(select max(hire_date) from emp);
select emp.*,max(hire_date) from emp;
select * from emp where dept_id=(select dept_id from department where location='Hyderabad');
select * from emp where emp_id in (select manager_id from emp where dept_id=(select dept_id from department where location='Hyderabad'));
select count(*) from emp where emp_id in (select manager_id from emp);
select hire_date from emp where hire_date in ( select max(hire_date) from emp where dept_id=20);
select max(salary),min(salary) from emp where dept_id=30;
select*from emp order by emp_name;
select * from emp order by emp_name desc;
select*from emp order by commission;
select*from emp order by emp_name;
select distinct a.salary from emp a where 2=(select count(distinct b.salary) from emp b where a.salary<=b.salary);#2nd largest salary without using group fun
select distinct a.salary from emp a where 3=(select count(distinct b.salary) from emp b where a.salary>=b.salary);
select*from (select*from emp) emp;
select*from (select*from emp orderby) emp;#order by(covert a selected column into desc/asc
