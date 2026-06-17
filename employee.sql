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
show tables;#shows all tables created in mits database/schema 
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



#use alter to add,modify,delete,rename columns 
alter table emp add hire_date date;
alter table emp modify emp_name varchar(25);
alter table emp add ammounts int;
alter table emp rename column ammounts to amount ;
alter table emp drop column amount;

INSERT INTO emp
(emp_id, emp_name, gender, salary, commission, dept_id, manager_id)
VALUES
(108,'reddy','M',75000,NULL,10,105);

#to update the values int the database use update
update emp set commission=(salary*0.12) where emp_id=108;
update emp set hire_date='2026-07-15' where emp_id=101;
update emp set hire_date='2026-07-15' where emp_id=102;
update emp set hire_date='2026-07-15' where emp_id=103;
update emp set hire_date='2026-07-15' where emp_id=104;
update emp set hire_date='2026-07-15' where emp_id=105;
update emp set hire_date='2026-07-15' where emp_id=106;
update emp set hire_date='2026-07-15' where emp_id=107;
update emp set hire_date='2023-07-15' where emp_id=107;
select*from emp where commission is null;
delete from emp where emp_id=108;
select gender from emp;
select *,gender,salary from emp;
select*,((salary*12)*0.26) as anual_salary from emp;
select*,(salary*6) as halfter_salary from emp where dept_id=20;
select*,(commission*0.13) as commission from emp where dept_id=20;
select*,salary-(commission*0.12) as 12_percent_deduction from emp where commission>0;
select distinct salary from emp;#to eliminate duplicate rows
select distinct(dept_id),salary from emp;
select * from emp where commission>0 and gender='M';
select *,salary*12 as anual_salary from emp where salary*12>500000;
select*,salary*3 as quorter_salary from emp where dept_id=20;
select*,((salary*12)+(salary*0.13)) as increment_salary from emp;
select*from emp where length(salary)>7;
select*from emp;

#special operators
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

#group/aggregate/multi-row functions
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

#joins 
select emp.emp_name, department.dept_name from emp inner join department on emp.dept_id=department.dept_id;
select e.emp_name,e.salary,d.dept_name, d.dept_id from emp e inner join department d on e.dept_id=d.dept_id;
select*from emp;
select e.emp_name, d.dept_name from emp e cross join department d;
select e.emp_name"empname",ep.emp_name"managername" from emp e join emp ep on e.manager_id=ep.emp_id;
select e.emp_name"empname",ep.emp_name"managername" from emp e join emp ep on e.manager_id=ep.emp_id where ep.emp_name='vikram';
select e.emp_name,d.dept_name,e.dept_id,e.salary,m.emp_name"managername", d1.dept_name,m.dept_id, m.salary 
from emp e inner join department d on e.dept_id=d.dept_id 
join emp m on e.manager_id=m.emp_id 
inner join department d1 on m.dept_id=d1.dept_id;
select d.dept_name, e.emp_name from department d right join emp e on e.dept_id=d.dept_id;
select d.* from emp e right join department d on e.dept_id=d.dept_id where e.emp_id is null;
select d.* from emp e right join department d on e.dept_id=d.dept_id;

#views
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

#groupby and having clauses
select max(e.salary) as 'max_salary',min(e.salary),d.dept_name as 'min_salary' from emp e inner join department d 
on e.dept_id=d.dept_id group by d.dept_name;
select count(e.emp_id),d.dept_name from emp e inner join department d on e.dept_id=d.dept_id group by d.dept_name having count(e.emp_id)>2;
select count(e.commission) as 'commission',d.dept_id from emp e inner join department d on e.dept_id=d.dept_id
group by d.dept_id having count(e.commission)>1;
select count(e.emp_id),avg(e.salary),d.dept_name from emp e inner join department d on e.dept_id=d.dept_id where e.salary
between 15000 and 200000 group by d.dept_name ;
select count(ep.emp_id),p.pro_name,p.pro_id from project p inner join emp_pro ep on p.pro_id=ep.pro_id
group by p.pro_id,p.pro_name having count(ep.emp_id)>1;

#windows functions
select emp_id,emp_name, row_number() over( order by emp_id,emp_name) as 'empwf' from emp;
select emp.*, row_number() over( order by salary desc) as 'empwf' from emp;
select emp.*, row_number() over( partition by dept_id order by salary desc) as 'empwf' from emp;
select*from( select emp.*, row_number() over( partition by dept_id order by salary desc) 
rn from emp)t where rn=1;
select emp_id,emp_name,salary, dense_rank() over(partition by dept_id order by salary asc) as rank_no from emp; 
select*from(select *, dense_rank() over(order by salary desc) rn from emp)t where rn=2; 
select emp.*,rank() over(partition by dept_id order by dept_id asc) as rank_no from emp; 
select emp.*,rank() over(partition by dept_id order by salary desc) as rank_no from emp; 
select emp.*,rank() over(order by salary asc) as rank_no from emp; 
select*from(select *, rank() over(order by salary desc)as rn from emp)t where rn=2; 
select emp.*,lag(salary,2) over(order by salary desc) as "row" from emp; 
select emp.*,lead(salary,3) over(order by salary desc) as 'row' from emp; 
select emp.*,lag(salary,2) over(partition by dept_id order by salary desc) as "row" from emp; 
select emp.*,lead(salary,3) over(partition by dept_id order by salary desc) as 'row' from emp; 
select emp.*,salary- lead(salary) over(order by salary desc) as 'row' from emp; 
