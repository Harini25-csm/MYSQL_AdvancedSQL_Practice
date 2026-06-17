use mits;
select avg(e.salary) as 'avgSalary',d.dept_name from emp e inner join department d on e.dept_id=d.dept_id group by d.dept_name;
select count(e.emp_id) as 'countOfEmpId',d.dept_name from emp e inner join department d on e.dept_id=d.dept_id group by d.dept_name;
select e.*,d.* from emp e left join department d on e.dept_id=d.dept_id;
delimiter //
begin//
create procedure pro_details()
select p.pro_id,p.pro_name,p.budget from project p inner join emp_pro ep on p.pro_id=ep.pro_id;
end//
delimiter ;
call pro_details;
select avg(commission) as 'commission'from emp group by emp_id having commission>avg(commission);

select*from( select emp.*, row_number() over( partition by dept_id order by salary desc) 
rn from emp)t where rn=3;
select salary from( select emp.*, row_number() over(order by salary desc) rn from emp)t;




