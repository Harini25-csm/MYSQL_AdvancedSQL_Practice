use mits;
#stored procedures
DELIMITER //
create procedure A()
begin
select emp_name from emp where dept_id in (20,30);
end//
delimiter ;
call A;
DELIMITER //
create procedure c()
begin
select e.emp_name,e.salary, e.hire_date,d.location from emp e 
inner join department d on e.dept_id=d.dept_id;
end//
delimiter ;
call c;
DELIMITER //
create procedure d()
begin
select p.pro_name,p.pro_id,e.emp_name from emp e inner join emp_pro ep on 
e.emp_id=ep.emp_id inner join project p on p.pro_id=ep.pro_id where dept_id in (20,30);
end//
delimiter ;
call d
DELIMITER //
create procedure e(in emp int)
begin
select *from emp where emp_id=emp;
end//
delimiter ;
call e(106);
DELIMITER //
create procedure f(in emp1 int, in empn varchar(25))
begin
select emp_id,emp_name from emp where emp_id=emp1 and emp_name=empn 
order by emp_id desc;
select*from project;
select*from department;
end//
delimiter ;
call f(106,'kavya');
SHOW CREATE PROCEDURE e;