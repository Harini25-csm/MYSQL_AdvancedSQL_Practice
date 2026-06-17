use mits;
create table emp(
emp_id int primary key,
emp_name varchar(30),
dept_id int,
gender char(1),
foreign key (dept_id) references department(dept_id)
);
insert into emp values
(1,'Harini',10,'F'),
(2,'Iqra',20,'F'),
(3,'Shazia',30,'M');
insert into emp (emp_id, emp_name, dept_id, gender) values(4,"kavya",10,'F');
select *from emp where (emp_id%2=0);
select *from emp where (dept_id=10 and emp_id%2=0) ;
select * from emp;
show tables;
DELETE FROM emp WHERE emp_id > 0;
ALTER TABLE emp
ADD salary INT,
ADD commission INT,
ADD manager_id INT;
desc emp;
INSERT INTO emp
(emp_id, emp_name, gender, salary, commission, dept_id, manager_id)
VALUES
(101,'Amit','M',55000,NULL,20,105),
(102,'Priya','F',62000,5000,20,105),
(103,'Rahul','M',45000,NULL,10,106),
(104,'Sneha','F',75000,8000,30,107),
(105,'Vikram','M',90000,NULL,20,107),
(106,'Kavya','F',85000,3000,10,NULL),
(107,'Arjun','M',120000,10000,30,NULL);
select * from emp;
alter table emp add hire_date date;
INSERT INTO emp
(emp_id, emp_name, gender, salary, commission, dept_id, manager_id)
VALUES
(108,'reddy','M',75000,NULL,10,105);
update emp set commission=(salary*0.12) where emp_id=108;
update emp set hire_date='2026-07-15' where emp_id=101;
update emp set hire_date='2026-07-15' where emp_id=102;
update emp set hire_date='2026-07-15' where emp_id=103;
update emp set hire_date='2026-07-15' where emp_id=104;
update emp set hire_date='2026-07-15' where emp_id=105;
update emp set hire_date='2026-07-15' where emp_id=106;
update emp set hire_date='2026-07-15' where emp_id=107;
select*from emp where commission is null;
delete from emp where emp_id=108;
select gender from emp;
select *,gender,salary from emp;
select*,((salary*12)*0.26) as anual_salary from emp;
select*,(salary*6) as halfter_salary from emp where dept_id=20;
select*,(commission*0.13) as commission from emp where dept_id=20;
select*,salary-(commission*0.12) as 12_percent_deduction from emp where commission>0;
select distinct salary from emp;
select distinct(dept_id),salary from emp;
select * from emp where commission>0 and gender='M';
select *,salary*12 as anual_salary from emp where salary*12>500000;
select*,salary*3 as quorter_salary from emp where dept_id=20;
select*,((salary*12)+(salary*0.13)) as increment_salary from emp;
select*from emp where length(salary)>7;
select*from emp;
select emp_name from emp where emp_name like '%h';
select *,emp_name from emp where salary between 50000 and 100000;
select *from emp where salary>25000 and dept_id in (10,60,70,80);
select *from emp where manager_id is null;
select dept_name, location from department where dept_id in (20,40,60,80);
select*from emp where gender='F' and dept_id=20 and year(hire_date) between 2026 and 2028;
select*from emp where dept_id in (10,20) and salary<60000 and emp_name like '_____';
select*from emp where emp_name like '%a' and month(hire_date) between 01 and 09;
select emp_name,salary,month(hire_date) as month,week(hire_date) as week,day(hire_date) as day from emp;
select year(current_date())-year(hire_date) as experiance from emp where salary>65000;
select *,year(curdate())-2022 as experiance from emp where salary>65000;
select*from emp where dept_id in (10,20,70,80,90) and emp_name like '___%a_';
select emp_name from emp where emp_name like 'a%' or 'e%' or 'i%' or 'o%'or 'u%';
select emp_name from emp where emp_name like '%a' and emp_name not like 'a%' or 'e%' or 'i%' or 'o%'or 'u%';
select emp_name from emp where emp_name like 'a%' or emp_name like 'e%' or emp_name like 'i%' or emp_name like 'o%' or emp_name like 'u%';
select*from emp where dept_id in (10,20,30) and manager_id is null and month(hire_date)=07;
select emp_name,hire_date from emp where month(hire_date) in (01,03,07,08,10);
select*from emp where manager_id in (105,106) and year(hire_date) in (2021,2023,2026) and commission is not null;
select sum(salary) from emp where manager_id in (105,106,107);
select avg(salary) from emp where dept_id in (20);
select count(emp_id) from emp where month(hire_date) in (1,3,7,10,11,8) and manager_id is not null;
select emp_name,avg(salary) from emp where salary>avg(salary);
select emp_name from emp where salary > (select avg(salary) from emp);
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
select distinct a.salary from emp a where 2=(select count(distinct b.salary) from emp b where a.salary<=b.salary);
select distinct a.salary from emp a where 3=(select count(distinct b.salary) from emp b where a.salary>=b.salary);
select*from (select*from emp) emp;
select*from (select*from emp orderby) emp;

select*from emp;