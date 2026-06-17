use mits;
create table department(
dept_id int primary key,
dept_name varchar(30),
location varchar(100)
);
insert into department values 
(10,'HR','Bangalore'),
(20,'IT','Hyderabad'),
(30,'Finance','Mumbai'),
(40,'Sales','Delhi');
update department set dept_name="operations" where dept_id=40;
alter table department add city varchar(50);
update department set city="mandya" where dept_id=10;
update department set city="mysore" where dept_id=20;
update department set city="manglore" where dept_id=30;
update department set city="hyderabad" where dept_id=40;
alter table department rename column city to distint;
alter table department rename column distint to district;
select district from department;
alter table department add column gender char(1);
update department set gender="hyderabad" where dept_id=40;
alter table department modify gender int;
alter table department rename column gender to age;
desc department;
select*from department;
select*from department where location="hyderabad" and dept_id%2=0;
alter table department drop column district;
alter table department drop column age;

