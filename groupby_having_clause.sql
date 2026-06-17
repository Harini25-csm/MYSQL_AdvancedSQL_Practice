#groupby and having clauses
use mits;
select max(e.salary) as 'max_salary',min(e.salary),d.dept_name as 'min_salary' from emp e inner join department d 
on e.dept_id=d.dept_id group by d.dept_name;
select count(e.emp_id),d.dept_name from emp e inner join department d on e.dept_id=d.dept_id group by d.dept_name having count(e.emp_id)>2;
select count(e.commission) as 'commission',d.dept_id from emp e inner join department d on e.dept_id=d.dept_id
group by d.dept_id having count(e.commission)>1;
select count(e.emp_id),avg(e.salary),d.dept_name from emp e inner join department d on e.dept_id=d.dept_id where e.salary
between 15000 and 200000 group by d.dept_name ;
select count(ep.emp_id),p.pro_name,p.pro_id from project p inner join emp_pro ep on p.pro_id=ep.pro_id
group by p.pro_id,p.pro_name having count(ep.emp_id)>1;